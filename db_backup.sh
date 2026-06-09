#!/bin/bash

#Respaldo de base de datos

DB_NAME="mydb"
USER="root"
PASS="password"
DATE=$(date +%F)
mysqldump -u$USER -p$PASS $DB_NAME > /backup/db-$DATE.sql