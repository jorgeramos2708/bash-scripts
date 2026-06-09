#!/bin/bash

# Renovación automática de certificados

certbot renew --quiet
if [ $? -eq 0 ]; then
  systemctl reload nginx
fi

# certbot renew --quiet = Verifica silenciosamente si hay certificados proximos a caducar y los renueva de ser necesario
# if [ $? -eq 0 ]; then = Valida si la salida es igual a 0, indica que el comando se ejecuto con exito y sin errores
# systemctl reload nginx = Si se cumple la condicion anterior, se ejecuta el reinicio del servicio

# ?0 evalua el codigo de salida del ultimo comando ejecutado, en este caso del certbot