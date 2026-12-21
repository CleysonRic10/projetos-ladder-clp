#!/usr/bin/env python3
"""
Painel web (opcao B) do inversor simulado.

Abre uma pagina no navegador com:
  - botoes LIGA, DESLIGA e EMERGENCIA;
  - velocidade real, referencia, estado e grafico em tempo real.

Como funciona:
  o painel conversa com o simulador por Modbus TCP (como um mestre).
  Os botoes escrevem nos coils 1, 2 e 3 do simulador. O CLP le LIGA e
  DESLIGA pelo Remote Device e a logica do ladder decide o que acontece.
  Assim a rampa e o controle continuam no CLP, nao no painel.

Uso:
  python3 painel_web.py                      # pagina em http://127.0.0.1:8000
  python3 painel_web.py --porta-web 8080 --porta-modbus 5020

Usa apenas a biblioteca padrao do Python + pymodbus (ja instalado).
"""

import argparse
import collections
import json
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

from pymodbus.client import ModbusTcpClient

UNIT_ID = 1
COIL_MARCHA = 0
COIL_BTN_LIGA = 1
COIL_BTN_DESLIGA = 2
COIL_BTN_EMERG = 3
HR_REFERENCIA = 0
IR_VELOCIDADE = 0
IR_ESTADO = 1

NOMES_ESTADO = {0: "PARADO", 1: "REGIME", 2: "ACELERANDO",
                3: "DESACELERANDO", 4: "EMERGENCIA"}

PULSO_LIGA_S = 1.0     # tempo que o botao LIGA fica em 1 (o CLP precisa ler)
PULSO_DESLIGA_S = 1.0  # tempo que o botao DESLIGA fica em 1
PERIODO_LEITURA_S = 0.5
TAM_HISTORICO = 120    # 120 amostras x 0.5 s = 60 s de grafico


class Simulador:
    """Cliente Modbus do simulador. Um lock protege a conexao compartilhada."""

    def __init__(self, host, porta):
        self.cliente = ModbusTcpClient(host, port=porta, timeout=1)
        self.lock = threading.Lock()
        self.estado = {"conectado": False}
        self.historico = collections.deque(maxlen=TAM_HISTORICO)

    def _garante_conexao(self):
        if not self.cliente.connected:
            self.cliente.connect()
        return self.cliente.connected

    def ler(self):
        with self.lock:
            if not self._garante_conexao():
                self.estado = {"conectado": False}
                return self.estado
            ref = self.cliente.read_holding_registers(HR_REFERENCIA, count=1, slave=UNIT_ID)
            ir = self.cliente.read_input_registers(IR_VELOCIDADE, count=2, slave=UNIT_ID)
            bits = self.cliente.read_coils(COIL_MARCHA, count=4, slave=UNIT_ID)
            if ref.isError() or ir.isError() or bits.isError():
                self.cliente.close()
                self.estado = {"conectado": False}
                return self.estado
            real, estado = ir.registers[0], ir.registers[1]
            self.estado = {
                "conectado": True,
                "referencia": ref.registers[0],
                "velocidade": real,
                "estado": NOMES_ESTADO.get(estado, str(estado)),
                "marcha": bool(bits.bits[COIL_MARCHA]),
                "emergencia": bool(bits.bits[COIL_BTN_EMERG]),
            }
            self.historico.append(real)
            return self.estado

    def escreve_coil(self, endereco, valor):
        with self.lock:
            if not self._garante_conexao():
                return False
            r = self.cliente.write_coil(endereco, valor, slave=UNIT_ID)
            return not r.isError()

    def pulso(self, endereco, segundos):
        """Mantem o coil em 1 pelo tempo indicado e volta para 0."""
        if self.escreve_coil(endereco, True):
            time.sleep(segundos)
            self.escreve_coil(endereco, False)
            return True
        return False

    def alterna_emergencia(self):
        atual = self.estado.get("emergencia", False)
        return self.escreve_coil(COIL_BTN_EMERG, not atual)


PAGINA = """<!DOCTYPE html>
<html lang="pt-BR"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Painel do inversor</title>
<style>
 body{font-family:system-ui,sans-serif;background:#f4f5f7;margin:0;padding:24px;color:#222}
 h1{font-size:22px;margin:0 0 16px}
 .card{background:#fff;border-radius:10px;padding:18px;max-width:720px;box-shadow:0 1px 3px #0002}
 .botoes{display:flex;gap:12px;margin-bottom:18px;flex-wrap:wrap}
 button{font-size:16px;padding:12px 22px;border:0;border-radius:8px;color:#fff;cursor:pointer}
 #liga{background:#1f9d55} #desliga{background:#c0392b}
 #emerg{background:#e67e22} #emerg.ativa{background:#7f1d1d}
 .leituras{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:14px}
 .valor{background:#f7f8fa;border-radius:8px;padding:10px}
 .valor small{color:#666;display:block}
 .valor b{font-size:24px}
 #aviso{color:#c0392b;min-height:20px;margin-bottom:6px}
 svg{width:100%;height:auto;background:#fbfbfc;border-radius:8px}
</style></head>
<body><div class="card">
<h1>Painel do inversor (CLP + Modbus)</h1>
<div class="botoes">
 <button id="liga">LIGA</button>
 <button id="desliga">DESLIGA</button>
 <button id="emerg">EMERGENCIA</button>
</div>
<div id="aviso"></div>
<div class="leituras">
 <div class="valor"><small>Velocidade real</small><b id="real">--</b> Hz</div>
 <div class="valor"><small>Referencia</small><b id="ref">--</b> Hz</div>
 <div class="valor"><small>Estado</small><b id="estado">--</b></div>
 <div class="valor"><small>Marcha</small><b id="marcha">--</b></div>
</div>
<svg id="grafico" viewBox="0 0 740 230"></svg>
</div>
<script>
async function post(url){
  const r = await fetch(url,{method:'POST'});
  const j = await r.json();
  if(!j.ok) document.getElementById('aviso').textContent = 'Falha ao enviar comando (simulador conectado?)';
  else document.getElementById('aviso').textContent = '';
}
// LIGA funciona enquanto o botao estiver pressionado (o ladder nao tem selo).
const botaoLiga = document.getElementById('liga');
const pressionaLiga = () => post('/ligar');
const soltaLiga = () => post('/soltar');
botaoLiga.addEventListener('mousedown', pressionaLiga);
botaoLiga.addEventListener('mouseup', soltaLiga);
botaoLiga.addEventListener('mouseleave', soltaLiga);
botaoLiga.addEventListener('touchstart', e => { e.preventDefault(); pressionaLiga(); });
botaoLiga.addEventListener('touchend', e => { e.preventDefault(); soltaLiga(); });
document.getElementById('desliga').onclick = () => post('/desliga');
document.getElementById('emerg').onclick = () => post('/emergencia');
async function atualiza(){
  try{
    const r = await fetch('/estado'); const e = await r.json();
    const ok = e.conectado;
    document.getElementById('aviso').textContent = ok ? '' : 'Simulador sem conexao (ligue o inversor_simulador.py)';
    document.getElementById('real').textContent = ok ? e.velocidade : '--';
    document.getElementById('ref').textContent = ok ? e.referencia : '--';
    document.getElementById('estado').textContent = ok ? e.estado : '--';
    document.getElementById('marcha').textContent = ok ? (e.marcha?'LIGADA':'DESLIGADA') : '--';
    const b = document.getElementById('emerg');
    b.classList.toggle('ativa', !!(ok && e.emergencia));
    b.textContent = (ok && e.emergencia) ? 'LIBERAR EMERGENCIA' : 'EMERGENCIA';
    const h = e.historico || [];
    // Escala fixa: Y 0-100 Hz, X 0-60 s (120 amostras de 0,5 s)
    const X0 = 40, L = 700, Y0 = 10, A = 180, N = 120, YMAX = 100, TMAX = 60;
    const yPos = v => Y0 + A - Math.min(Math.max(v,0),YMAX)*A/YMAX;
    let g = '';
    for(let hz=0; hz<=YMAX; hz+=20){
      const y = yPos(hz);
      g += '<line x1="'+X0+'" y1="'+y+'" x2="'+(X0+L)+'" y2="'+y+'" stroke="#e5e7eb"/>'+
           '<text x="'+(X0-6)+'" y="'+(y+4)+'" font-size="11" text-anchor="end" fill="#666">'+hz+'</text>';
    }
    for(let s=0; s<=TMAX; s+=10){
      const x = X0 + s*L/TMAX;
      g += '<line x1="'+x+'" y1="'+Y0+'" x2="'+x+'" y2="'+(Y0+A)+'" stroke="#e5e7eb"/>'+
           '<text x="'+x+'" y="'+(Y0+A+16)+'" font-size="11" text-anchor="middle" fill="#666">'+s+'</text>';
    }
    let pts = '';
    h.forEach((v,i)=>{ const x = X0 + L - (h.length-1-i)*(L/(N-1)); pts += x+','+yPos(v)+' '; });
    document.getElementById('grafico').innerHTML =
      g + '<polyline fill="none" stroke="#2563eb" stroke-width="3" points="'+pts+'"/>';
  }catch(err){
    document.getElementById('aviso').textContent = 'Painel sem resposta do servidor';
  }
}
setInterval(atualiza, 500); atualiza();
</script></body></html>
"""


def cria_handler(sim):
    class Handler(BaseHTTPRequestHandler):
        def _json(self, dados, codigo=200):
            corpo = json.dumps(dados).encode()
            self.send_response(codigo)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(corpo)))
            self.end_headers()
            self.wfile.write(corpo)

        def do_GET(self):
            if self.path == "/":
                corpo = PAGINA.encode()
                self.send_response(200)
                self.send_header("Content-Type", "text/html; charset=utf-8")
                self.send_header("Content-Length", str(len(corpo)))
                self.end_headers()
                self.wfile.write(corpo)
            elif self.path == "/estado":
                dados = dict(sim.estado)
                dados["historico"] = list(sim.historico)
                self._json(dados)
            else:
                self._json({"erro": "nao encontrado"}, 404)

        def do_POST(self):
            # Os pulsos rodam em outra thread para nao travar a pagina.
            if self.path == "/ligar":
                self._json({"ok": sim.escreve_coil(COIL_BTN_LIGA, True)})
            elif self.path == "/soltar":
                self._json({"ok": sim.escreve_coil(COIL_BTN_LIGA, False)})
            elif self.path == "/desliga":
                threading.Thread(target=sim.pulso, args=(COIL_BTN_DESLIGA, PULSO_DESLIGA_S), daemon=True).start()
                self._json({"ok": True})
            elif self.path == "/emergencia":
                self._json({"ok": sim.alterna_emergencia()})
            else:
                self._json({"ok": False}, 404)

        def log_message(self, *args):
            return  # sem log de cada requisicao no terminal

    return Handler


def laco_leitura(sim):
    while True:
        sim.ler()
        time.sleep(PERIODO_LEITURA_S)


def le_argumentos():
    p = argparse.ArgumentParser(description="Painel web do inversor simulado")
    p.add_argument("--host-modbus", default="127.0.0.1", help="endereco do simulador")
    p.add_argument("--porta-modbus", type=int, default=5020, help="porta Modbus do simulador")
    p.add_argument("--host-web", default="127.0.0.1", help="endereco do painel")
    p.add_argument("--porta-web", type=int, default=8000, help="porta do painel web")
    return p.parse_args()


def main():
    args = le_argumentos()
    sim = Simulador(args.host_modbus, args.porta_modbus)
    threading.Thread(target=laco_leitura, args=(sim,), daemon=True).start()
    servidor = ThreadingHTTPServer((args.host_web, args.porta_web), cria_handler(sim))
    print(f"Painel em http://{args.host_web}:{args.porta_web}  (simulador {args.host_modbus}:{args.porta_modbus})")
    print("Ctrl+C para sair.")
    try:
        servidor.serve_forever()
    except KeyboardInterrupt:
        print("\nPainel encerrado.")


if __name__ == "__main__":
    main()
