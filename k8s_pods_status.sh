#!/bin/bash

# Monitoreo del estado de los pods en K8s

kubectl get pods --all-namespaces | grep -v 'Running'