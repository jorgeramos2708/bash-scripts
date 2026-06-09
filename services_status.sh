#!/bin/bash

# Verificar estado de servicios

SERVICES=("nginx" "mysql" "ssh")

for service in "${SERVICES[@]}"; do
    if ! systemctl is-active --quiet $service; then
        echo "$(date): El servicio $service está caído. Intentando reiniciar..." >> /var/log/service_monitor.log
        systemctl restart $service
    fi
done

# SERVICES = variable de la declaracion de los servicios
# El bucle for verifica el estado de los servicios, si alguno esta caído entonces lo reinicia en automático, genera un registro en el archivo .log con la fecha/hora y el problema