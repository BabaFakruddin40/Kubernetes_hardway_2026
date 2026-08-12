# 1. Download ARM64 binary
curl -LO "https://dl.k8s.io/release/v1.28.0/bin/linux/arm64/kubectl"

# 2. Make executable & move to path
chmod +x kubectl
sudo mv kubectl /usr/local/bin/

# 3. Verify
kubectl version --client
