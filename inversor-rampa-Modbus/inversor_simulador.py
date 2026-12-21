#!/usr/bin/env python3
"""
Simulador de inversor de frequencia com escravo Modbus TCP.

O CLP (OpenPLC, como mestre Modbus TCP) comanda o inversor:
  - escreve a referencia de velocidade (Hz) e o comando de marcha;
  - le a velocidade real, o estado e a entrada de emergencia.

O inversor simula a inercia do motor: a velocidade real persegue a
referencia com uma taxa limitada (rampa do inversor). Em emergencia,
ele para o motor com uma rampa mais rapida.

Mapa de dados (endereco Modbus, base 0):
  Coils            0  -> COMANDO DE MARCHA (1 = liga, 0 = desliga)   [CLP escreve]
  Coils            1  -> BOTAO LIGA do painel (pulso)                [painel escreve, CLP le]
  Coils            2  -> BOTAO DESLIGA do painel (1 = pressionado)   [painel escreve, CLP le]
  Coils            3  -> BOTAO EMERGENCIA do painel (1 = ativa)      [painel escreve]
  Discrete Input   0  -> EMERGENCIA ativa (1 = emergencia)           [CLP le]
  Holding Register 0  -> REFERENCIA de velocidade em Hz (0..60)      [CLP escreve]
  Input Register   0  -> VELOCIDADE REAL em Hz                       [CLP le]
  Input Register   1  -> ESTADO (0 parado, 1 regime, 2 acelerando,
                          3 desacelerando, 4 emergencia)              [CLP le]

Os coils 1, 2 e 3 sao os botoes do painel web (painel_web.py). O CLP le
liga/desliga pelo Remote Device (FC1, offset 1); a emergencia chega ao CLP
pela entrada discreta 0, que vale se o teclado OU o painel acionarem.

Emergencia: digite 'e' + Enter no terminal para ligar/desligar a
emergencia (simula o botao de emergencia). Digite 'q' + Enter para sair.

Uso:
  python3 inversor_simulador.py                 # porta 5020, unit id 1
  python3 inversor_simulador.py --porta 5020 --acel 10 --decel 10

A porta padrao e 5020 porque no macOS a porta 502 exige root e e
usada pelo proprio runtime do OpenPLC.
"""

import argparse
import asyncio
import os
import sys
import threading

from pymodbus.datastore import (
    ModbusSequentialDataBlock,
    ModbusServerContext,
    ModbusSlaveContext,
)
from pymodbus.server import StartAsyncTcpServer

# Enderecos (base 0)
COIL_MARCHA = 0
COIL_BTN_LIGA = 1
COIL_BTN_DESLIGA = 2
COIL_BTN_EMERG = 3
DI_EMERGENCIA = 0
HR_REFERENCIA = 0
IR_VELOCIDADE = 0
IR_ESTADO = 1

ESTADO_PARADO = 0
ESTADO_REGIME = 1
ESTADO_ACELERANDO = 2
ESTADO_DESACELERANDO = 3
ESTADO_EMERGENCIA = 4

NOMES_ESTADO = {
    ESTADO_PARADO: "PARADO",
    ESTADO_REGIME: "REGIME",
    ESTADO_ACELERANDO: "ACELERANDO",
    ESTADO_DESACELERANDO: "DESACELERANDO",
    ESTADO_EMERGENCIA: "EMERGENCIA",
}

REF_MAX_HZ = 60
PASSO_S = 0.1  # periodo da simulacao (s)


class Inversor:
    """Estado fisico do inversor, atualizado a cada passo."""

    def __init__(self, taxa_acel, taxa_decel, taxa_emerg):
        self.taxa_acel = taxa_acel        # Hz/s
        self.taxa_decel = taxa_decel      # Hz/s
        self.taxa_emerg = taxa_emerg      # Hz/s
        self.velocidade = 0.0             # Hz reais
        self.emergencia = False
        self.estado = ESTADO_PARADO
        self.lock = threading.Lock()

    def alterna_emergencia(self):
        with self.lock:
            self.emergencia = not self.emergencia
            return self.emergencia

    def passo(self, referencia, marcha, emergencia_painel=False):
        """Avanca a simulacao de um passo PASSO_S segundos."""
        with self.lock:
            emergencia = self.emergencia or emergencia_painel
            if emergencia:
                alvo = 0.0
                taxa = self.taxa_emerg
            elif marcha:
                alvo = float(min(max(referencia, 0), REF_MAX_HZ))
                taxa = self.taxa_acel if alvo > self.velocidade else self.taxa_decel
            else:
                alvo = 0.0
                taxa = self.taxa_decel

            delta = taxa * PASSO_S
            if alvo > self.velocidade:
                self.velocidade = min(alvo, self.velocidade + delta)
            elif alvo < self.velocidade:
                self.velocidade = max(alvo, self.velocidade - delta)

            if emergencia:
                self.estado = ESTADO_EMERGENCIA
            elif self.velocidade == 0.0:
                self.estado = ESTADO_PARADO
            elif alvo > self.velocidade:
                self.estado = ESTADO_ACELERANDO
            elif alvo < self.velocidade:
                self.estado = ESTADO_DESACELERANDO
            else:
                self.estado = ESTADO_REGIME

            return round(self.velocidade), self.estado


# Tipos de funcao Modbus usados pelo contexto
FC_COIL = 1
FC_DISCRETE = 2
FC_HOLDING = 3
FC_INPUT = 4
UNIT_ID = 1


def cria_contexto():
    """Cria as tabelas Modbus (16 posicoes cada) e devolve (contexto, escravo)."""
    escravo = ModbusSlaveContext(
        di=ModbusSequentialDataBlock(0, [0] * 16),
        co=ModbusSequentialDataBlock(0, [0] * 16),
        hr=ModbusSequentialDataBlock(0, [0] * 16),
        ir=ModbusSequentialDataBlock(0, [0] * 16),
    )
    contexto = ModbusServerContext(slaves=escravo, single=True)
    return contexto, escravo


async def loop_simulacao(inv, escravo, mostrar_status):
    """Le comandos do CLP, atualiza a fisica e publica velocidade/estado."""
    ultimo_print = 0.0
    tempo = 0.0
    while True:
        marcha = bool(escravo.getValues(FC_COIL, COIL_MARCHA, 1)[0])
        referencia = escravo.getValues(FC_HOLDING, HR_REFERENCIA, 1)[0]
        emerg_painel = bool(escravo.getValues(FC_COIL, COIL_BTN_EMERG, 1)[0])

        velocidade, estado = inv.passo(referencia, marcha, emerg_painel)
        emergencia_ativa = inv.emergencia or emerg_painel
        escravo.setValues(FC_DISCRETE, DI_EMERGENCIA, [1 if emergencia_ativa else 0])
        escravo.setValues(FC_INPUT, IR_VELOCIDADE, [velocidade])
        escravo.setValues(FC_INPUT, IR_ESTADO, [estado])

        tempo += PASSO_S
        if mostrar_status and tempo - ultimo_print >= 1.0:
            ultimo_print = tempo
            print(
                f"ref={referencia:>3} Hz | marcha={int(marcha)} | "
                f"real={velocidade:>3} Hz | {NOMES_ESTADO[estado]:<13} | "
                f"emergencia={int(emergencia_ativa)}",
                flush=True,
            )
        await asyncio.sleep(PASSO_S)


def thread_teclado(inv):
    """Le 'e' (emergencia) e 'q' (sair) do terminal."""
    for linha in sys.stdin:
        comando = linha.strip().lower()
        if comando == "e":
            ativa = inv.alterna_emergencia()
            print(f"*** EMERGENCIA {'ATIVADA' if ativa else 'LIBERADA'} ***", flush=True)
        elif comando == "q":
            print("Encerrando simulador.", flush=True)
            os._exit(0)


async def principal(args):
    contexto, escravo = cria_contexto()
    # Estado inicial: referencia 0 e sem marcha.
    escravo.setValues(FC_HOLDING, HR_REFERENCIA, [0])
    escravo.setValues(FC_COIL, COIL_MARCHA, [0])

    inv = Inversor(args.acel, args.decel, args.emerg)

    threading.Thread(target=thread_teclado, args=(inv,), daemon=True).start()

    print(f"Inversor simulado em {args.host}:{args.porta} (unit id 1)")
    print("Digite 'e' + Enter para emergencia, 'q' + Enter para sair.\n", flush=True)

    tarefa_sim = asyncio.create_task(loop_simulacao(inv, escravo, not args.silencioso))
    await StartAsyncTcpServer(
        context=contexto,
        address=(args.host, args.porta),
    )
    tarefa_sim.cancel()


def le_argumentos():
    p = argparse.ArgumentParser(description="Simulador de inversor com escravo Modbus TCP")
    p.add_argument("--host", default="0.0.0.0", help="endereco de escuta (padrao 0.0.0.0)")
    p.add_argument("--porta", type=int, default=5020, help="porta Modbus TCP (padrao 5020)")
    p.add_argument("--acel", type=float, default=10.0, help="taxa de aceleracao do inversor, Hz/s")
    p.add_argument("--decel", type=float, default=10.0, help="taxa de desaceleracao, Hz/s")
    p.add_argument("--emerg", type=float, default=25.0, help="taxa de parada de emergencia, Hz/s")
    p.add_argument("--silencioso", action="store_true", help="nao imprimir o status a cada segundo")
    return p.parse_args()


if __name__ == "__main__":
    try:
        asyncio.run(principal(le_argumentos()))
    except KeyboardInterrupt:
        print("\nSimulador encerrado.")
