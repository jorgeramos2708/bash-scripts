#!/bin/bash

# Comprobación de puertos

PORTS=(22 80 443 5432)
for port in "${PORTS[@]}"; do
  if ! ss -tln | awk '{print $4}' | grep -q ":$port$"; then
    echo "ALERTA: puerto $port no está escuchando"
  fi
done

# PORTS = variable donde se define el arreglo con los puertos que se desean monitorear
# El bucle for evalua cada uno de los puertos
# ss -tln | awk '{print $4}' | grep -q ":$port$" = lista los puertos tcp (-t) en modo escucha (-l) y los muestra como numeros (-n), extrae solo la cuarta columna ($4) y busca silenciosamente (-q) coincidencia con :

# El simbolo ! indica negación, por lo tanto significa "si el puerto no se encuentra en la lista de puertos en escucha..."