#!/bin/bash

# Monitoreo de espacio en disco de las particiones principales, omitiendo particiones irrelevantes

THRESHOLD=80
df -h | grep -vE '^Filesystem|tmpfs|cdrom' | awk '{ print $1 " " $5 }' | while read output;
do
  partition=$(echo $output | awk '{ print $1}' )
  usep=$(echo $output | awk '{ print $2}' | cut -d'%' -f1 )
  if [ $usep -ge $THRESHOLD ]; then
    echo "¡Alerta! La partición \"$partition\" está al ${usep}% de su capacidad."
  fi
done

#usep = used percentage

#THRESHOLD = limite definido para el porcentaje de uso
#df -h | grep -vE '^Filesystem|tmpfs|cdrom = muestra el uso del espacio en disco, toma la salida anterior y la filtra excluyendo filesystem, tmpfs y cdrom
#| awk '{ print $5 " " $1 } = extrae unicamente los datos de las columnas 5 (porcentaje) y 1 (filesystem)
#while read output = bucle que guarda el resultado de porcentaje y filesystem y almacena el valor en la variable output
#partition=$(echo $output | awk '{ print $1}' ) = extrae solo el nombre de la particion
#usep=$(echo $output | awk '{ print $2}' | cut -d'%' -f1 ) = extrae solo el numero de porcentaje en uso
#cut -d'%' -f1 = corta el texto utilizando % como separador y solo deja el fragmento 1
#if [ $usep -ge $THRESHOLD ] = compara si el porcentaje de uso es mayor o igual al limite definido en threshold (80)