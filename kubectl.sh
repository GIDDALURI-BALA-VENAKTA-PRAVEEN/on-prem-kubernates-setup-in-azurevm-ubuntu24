#!/bin/bash
set -e

echo "=============================="
echo " Checking kubectl installation"
echo "=============================="

# Check if kubectl exists
if command -v kubectl >/dev/null 2>&1; then
    echo "kubectl already installed: $(kubectl version --client --short 2>/dev/null || echo 'version check skipped')"
    exit 0
fi

echo "kubectl not found. Installing..."

# Update system
sudo apt-get update -y

# Install dependencies
sudo apt-get install -y apt-transport-https ca-certificates curl gnupg

# Add Kubernetes repo key
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key \
  | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

# Add Kubernetes repo
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] \
https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /" \
| sudo tee /etc/apt/sources.list.d/kubernetes.list

# Update again
sudo apt-get update -y

# Install kubectl
sudo apt-get install -y kubectl

# Verify
echo "=============================="
echo " kubectl installed successfully"
echo "=============================="
kubectl version --client
