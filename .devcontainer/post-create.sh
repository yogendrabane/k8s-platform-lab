#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y age jq unzip

KIND_VERSION=$(curl -s https://api.github.com/repos/kubernetes-sigs/kind/releases/latest | jq -r .tag_name)
curl -Lo ./kind https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-amd64
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind

curl -s https://fluxcd.io/install.sh | sudo bash
