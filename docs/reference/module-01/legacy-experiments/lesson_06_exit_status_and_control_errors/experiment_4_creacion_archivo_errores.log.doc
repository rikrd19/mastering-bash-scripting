#!/usr/bin/env bash

LOG_FILE="deploy-$(date +%Y-%m-%d).log"

# Función para loguear con timestamp
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >> "$LOG_FILE"
}

# Redirigir TODO (stdout y stderr) al log, y también a la pantalla
exec > >(tee -a "$LOG_FILE") 2>&1

# A partir de aquí, todo lo que imprimas va al log y a la pantalla
echo "Iniciando despliegue..."
comando_que_puede_fallar
log "ERROR: Algo falló"