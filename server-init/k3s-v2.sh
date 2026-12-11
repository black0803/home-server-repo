#!/bin/bash

curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server \
  --selinux \
  --write-kubeconfig-mode 644 \
  --kube-apiserver-arg=bind-address=127.0.0.1" sh -

sudo tee /var/lib/rancher/k3s/server/manifests/traefik-config.yaml <<EOF >/dev/null
apiVersion: helm.cattle.io/v1
kind: HelmChartConfig
metadata:
  name: traefik
  namespace: kube-system
spec:
  valuesContent: |-
    service:
      spec:
        loadBalancerIP: 127.0.0.1
EOF

curl -s https://fluxcd.io/install.sh | sudo bash

flux bootstrap github \
  --token-auth \
  --owner=black0803 \
  --repository=home-server-repo \
  --branch=main \
  --path=flux/cluster \
  --personal
