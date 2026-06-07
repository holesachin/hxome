#!/bin/sh
set -e

kubectl apply -f kube/infrastructure/storage/
kubectl apply -f kube/infrastructure/traefik/
kubectl apply -f kube/apps/adguard/
