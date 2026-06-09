#!/bin/bash

# Monitoreo del sistema y recursos

echo "=== $(hostname) ==="
echo "Uptime: $(uptime -p)"
echo "CPU: $(nproc) cores - Load: $(cat /proc/loadavg | cut -d' ' -f1-3)"
echo "RAM: $(free -mh | awk '/Mem:/{print $3"/"$2}')"
echo "Disco: $(df -h / | awk 'NR==2{print $3"/"$2" ("$5")"}')"

echo ""
echo "=== Procesos de mayor consumo ==="
top -b -n1 | head -15

# $(hostname) = imprime el nombre del equipo
# $(uptime -p) = muestra el tiempo que lleva encendido el sistema de forma legible con -p
# $(nproc) cores - Load: $(cat /proc/loadavg | cut -d' ' -f1-3) = obtiene el numero de cores del cpu y muestra el promedio de carga del ultimo minuto, los ultimos 5 minutos y los ultimos 15 minutos
# $(free -h | awk '/Mem:/{print $3"/"$2}') = muestra los datos de la memoria filtrando por memoria usuada ($3) y memoria total ($2)
# $(df -h / | awk 'NR==2{print $3"/"$2" ("$5")"}') = analiza el espacio en disco, toma la segunda linea (size) y muestra el espacio usado ($3), espacio total ($2) y porcentaje de uso ($5)
# top -b -n1 | head -15 = muestra los 15 procesos que estan generando mayor consumo en el sistema, se ejecuta 1 sola vez