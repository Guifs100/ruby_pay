#!/bin/bash
set -e

# Remove o arquivo de PID se ele tiver ficado pendente de uma execução anterior
rm -f /app/tmp/pids/server.pid

# Executa o comando principal do container (o CMD do Dockerfile)
exec "$@"
