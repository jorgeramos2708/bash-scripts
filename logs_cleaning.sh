#!/bin/bash

# Eliminar archivos de logs con mas de 30 días en el sistema

LOG_DIR="/var/log"
DAYS=30

# Eliminar logs con más de 30 días
find $LOG_DIR -type f -name "*.log" -mtime +$DAYS -exec rm -f {} \;

# Vaciar el contenido de los logs actuales sin borrarlos
for log in $(find $LOG_DIR -name "*.log"); do
    truncate -s 0 $log
done

# LOG_DIR = directorio de los logs
# DAYS = dias de retencion
# find $LOG_DIR -name "*.log" -mtime +$DAYS -exec rm -f {} \; = busca archivos .log con mas de 30 dias de antigüedad y los elimina
# El bucle for toma la lista que genera el comando find y asigna el nombre de cada archivo a la variable log
# find $LOG_DIR -name "*.log" = busca todos los archivos .log en el directorio de logs
# truncate -s 0 $log = reduce el tamaño de los archivos a 0, solo los vacia no los elimina

# Es más recomendable utilizar truncate a diferencia de rm ya que si algún servicio productivo requiere estar escribiendo
# Constantemente en uno de estos archivos, el servicio no se pasme por no encontrarlo y no implique algun reinicio