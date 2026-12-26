#!/usr/bin/env bash
# Confere a bancada de ponta a ponta. Nao altera nenhuma configuracao;
# so aperta LIGA e, no fim, DESLIGA no motor simulado.
cd "$(dirname "$0")" || exit 1
falha() { echo "FALHOU: $1"; echo "  -> $2"; exit 1; }

echo "1) Containers"
for c in inversor-clp inversor-simulador inversor-painel; do
  [ "$(docker inspect -f '{{.State.Running}}' $c 2>/dev/null)" = true ] ||
    falha "$c nao esta rodando" "docker compose up -d --build ; docker logs $c"
done
echo "   ok"

echo "2) Programa gravado no CLP"
docker exec inversor-clp sh -c 'ls /workdir/build/libplc_*.so' >/dev/null 2>&1 ||
  falha "nao ha programa no CLP" "envie o projeto pelo OpenPLC Editor (Runtime v4)"
echo "   ok"

echo "3) Remote Device dentro do CLP"
docker exec inversor-clp grep -qE '^modbus_master,[^,]*,1,' /workdir/plugins.conf ||
  falha "o mestre Modbus esta desligado no CLP" "o envio foi sem o Remote Device InversorSim; envie de novo pelo Editor"
host=$(docker exec inversor-clp sh -c 'cat /workdir/core/src/drivers/plugins/python/modbus_master/modbus_master.json' |
  sed -n 's/.*"host": *"\([^"]*\)".*/\1/p' | head -1)
[ "$host" = 192.168.10.20 ] ||
  falha "o CLP procura o simulador em '$host'" "no Editor, InversorSim > Host = 192.168.10.20, salve e envie de novo"
echo "   ok ($host)"

echo "4) LIGA -> CLP -> motor (6 s)"
docker exec -i inversor-painel python - <<'PY'
import sys, time, urllib.request
from pymodbus.client import ModbusTcpClient
def post(p): urllib.request.urlopen(urllib.request.Request("http://127.0.0.1:8000" + p, method="POST"), timeout=3).read()
c = ModbusTcpClient("192.168.10.20", port=5020, timeout=2)
if not c.connect(): sys.exit("FALHOU: simulador nao responde")
if c.read_discrete_inputs(0, 1, slave=1).bits[0]:
    sys.exit("FALHOU: EMERGENCIA ativa\n  -> clique em LIBERAR EMERGENCIA no painel")
post("/ligar")
pulso = marcha = False; ref = 0; fim = time.time() + 6
while time.time() < fim:
    b = c.read_coils(0, 4, slave=1).bits
    pulso |= b[1]; marcha |= b[0]
    ref = max(ref, c.read_holding_registers(0, 1, slave=1).registers[0])
    time.sleep(0.05)
post("/desliga"); time.sleep(1.2)
print(f"   botao LIGA={pulso}  marcha={marcha}  referencia={ref} Hz")
if not pulso: sys.exit("FALHOU: o pulso do painel nao chegou ao simulador")
if not marcha: sys.exit("FALHOU: o CLP nao respondeu\n  -> veja se o Editor mostra PLC: RUNNING ; docker logs --tail 50 inversor-clp")
print("   ok")
PY
[ $? -eq 0 ] || exit 1
echo "TUDO OK"
