#!/bin/bash

# Monitoreo de velocidad de resolución DNS

DNS_SERVER="8.8.8.8"
DOMAIN="google.com"
dig @$DNS_SERVER $DOMAIN +stats | grep "Query time"