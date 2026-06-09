#!/bin/bash

# Monitoreo de memoria RAM

THRESHOLD=85
mem_usage=$(free | awk '/Mem:/{printf("%.0f", $3/$2*100)}')
if [ "$mem_usage" -ge "$THRESHOLD" ]; then
  echo "ALERTA: uso de memoria al ${mem_usage}%"
fi

# mem_usage=$(free | awk '/Mem:/{printf("%.0f", $3/$2*100)}') = muestra el estado actual de la memoria, busca la linea Mem y muestra la columna 3 (memoria usada) y la divide entre la columna 2 (memoria total) y multiplica por 100 para obtener el porcentaje, redondea a numero entero sin decimales y almacena el valor en la variable mem_usage
# el condicional if compara el porcentaje actual ($mem_usage) si es mayor o igual al limite definido (THRESHOLD) y si rebasa el limite, envia una alerta