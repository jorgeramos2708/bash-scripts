#!/bin/bash

# Sincronización de información

SOURCE="/srv/app/"
DEST="backup@192.168.1.50:/data/app/"
rsync -avz --delete "$SOURCE" "$DEST"

# SOURCE = Define la carpeta que se va a respaldar
# DEST = Define hacia donde se va a enviar el respaldo
# rsync -avz --delete "$SOURCE" "$DEST" = Transfiere solo los archivos y subcarpetas nuevos o modificados conservando permisos, propietarios, grupos y fechas originales de forma comprimida, ademas de eliminar los archivos en el destino que ya no estan en el origen