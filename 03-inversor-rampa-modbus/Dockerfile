# Imagem unica para o simulador e o painel (o comando muda no docker-compose.yml)
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY inversor_simulador.py painel_web.py ./
