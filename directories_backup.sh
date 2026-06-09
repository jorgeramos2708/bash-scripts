#!/bin/bash

#respaldo de informacion y borrado cada 7 días

BACKUP_DIR="/backup"
SOURCE_DIRS="/etc /var/www"
DATE=$(date +%Y-%m-%d)
DAYS_TO_KEEP=7

# Crear el directorio si no existe
mkdir -p $BACKUP_DIR

# Crear el archivo comprimido
tar -czf $BACKUP_DIR/backup-$DATE.tar.gz $SOURCE_DIRS

# Eliminar backups antiguos
find $BACKUP_DIR -type f -mtime +$DAYS_TO_KEEP -name "*.tar.gz" -exec rm -f {} \;

#BACKUP_DIR = variable del directorio donde se guardaran los respaldos
#SOURCE_DIRS = variable de los directorios a respaldar
#DATE = variable de la fecha en la que se guarda el respaldo
#DAYS_TO_KEEP = variable de los dias de retencion de los respaldos antes de su eliminacion
#mkdir -p $BACKUP_DIR = crear el directorio donde se guardaran los respaldos si no existe
#tar -czf $BACKUP_DIR/backup-$DATE.tar.gz $SOURCE_DIRS = comprime los respaldos en un archivo tar.gz
#find $BACKUP_DIR -type f -mtime +$DAYS_TO_KEEP -name "*.tar.gz" -exec rm -f {} \; = busca archivos tar.gz mayores al tiempo de retencion y los elimina