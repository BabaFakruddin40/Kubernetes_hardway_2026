#Install OS Dependencies

sudo apt-get update
sudo apt-get install -y socat conntrack ipset iproute2

#Disable Swap
sudo swapoff -a
# Permanently disable swap across reboots
sudo sed -i '/ swap / s/^\(.*\)$/#\1/g' /etc/fstab

#Create Required System Directories
sudo mkdir -p \
  /etc/cni/net.d \
  /opt/cni/bin \
  /var/lib/kubelet \
  /var/lib/kube-proxy \
  /var/lib/kubernetes \
  /var/run/kubernetes

# Download CNI Plugins, containerd, runc, crictl, kube-proxy, and kubelet
wget -q --show-progress --https-only \
  "https://github.com/opencontainers/runc/releases/download/v1.1.12/runc.arm64" \
  "https://github.com/containernetworking/plugins/releases/download/v1.4.0/cni-plugins-linux-arm64-v1.4.0.tgz" \
  "https://github.com/containerd/containerd/releases/download/v1.7.13/containerd-1.7.13-linux-arm64.tar.gz" \
  "https://dl.k8s.io/v1.35.0/bin/linux/arm64/kubectl" \
  "https://dl.k8s.io/v1.35.0/bin/linux/arm64/kube-proxy" \
  "https://dl.k8s.io/v1.35.0/bin/linux/arm64/kubelet"

# Install CNI Plugins
sudo tar -xvf cni-plugins-linux-arm64-v1.4.0.tgz -C /opt/cni/bin/

# Install containerd
sudo tar -xvf containerd-1.7.13-linux-arm64.tar.gz -C /usr/local/

# Install runc
chmod +x runc.arm64
sudo mv runc.arm64 /usr/local/sbin/runc

# Install Kubernetes worker binaries
chmod +x kubectl kube-proxy kubelet
sudo mv kubectl kube-proxy kubelet /usr/local/bin/

# Clean up downloads
rm -rf cni-plugins-linux-arm64-v1.4.0.tgz containerd-1.7.13-linux-arm64.tar.gz

