sudo mkdir -p /etc/kubernetes/config /var/lib/kubernetes

# Download control plane binaries
wget -q --show-progress --https-only \
  "https://dl.k8s.io/v1.35.0/bin/linux/arm64/kube-apiserver" \
  "https://dl.k8s.io/v1.35.0/bin/linux/arm64/kube-controller-manager" \
  "https://dl.k8s.io/v1.35.0/bin/linux/arm64/kube-scheduler"

# Make them executable
chmod +x kube-apiserver kube-controller-manager kube-scheduler

# Move binaries to /usr/local/bin
sudo mv kube-apiserver kube-controller-manager kube-scheduler /usr/local/bin/
