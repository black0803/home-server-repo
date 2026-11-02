#!/bin/bash

kubectl create secret generic keycloak-admin-secret \
  --namespace sso \
  --from-literal=admin-password='YOUR_SUPER_SECURE_ADMIN_PASSWORD' # change this

kubectl create secret generic keycloak-db-secret \
  --namespace sso \
  --from-literal=postgres-password='YOUR_SUPER_SECURE_DB_PASSWORD' # change this

kubectl create secret tls homelab-tls \
  --namespace sso \
  --cert=./certs/tls.crt \
  --key=./certs/tls.key

kubectl create secret tls homelab-tls \
  --namespace observability \
  --cert=./certs/tls.crt \
  --key=./certs/tls.key

kubectl create secret tls homelab-tls \
  --namespace media \
  --cert=./certs/tls.crt \
  --key=./certs/tls.key
