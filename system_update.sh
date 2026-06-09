#!/bin/bash

# Actualización del sistema

# Para distribuciones basadas en Debian/Ubuntu
apt-get update && apt-get upgrade -y && apt-get autoremove -y

# Para distribuciones basadas en RHEL/CentOS/AlmaLinux
# dnf update -y