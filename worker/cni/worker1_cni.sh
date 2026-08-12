
# Download standard CNI plugins
# 1. Clean out the incorrect binaries
sudo rm -rf /opt/cni/bin/*
sudo mkdir -p /opt/cni/bin /etc/cni/net.d

# 2. Download ARM64 CNI plugins
cd /tmp
wget https://github.com/containernetworking/plugins/releases/download/v1.4.0/cni-plugins-linux-arm64-v1.4.0.tgz

# 3. Extract to /opt/cni/bin
sudo tar -C /opt/cni/bin -xzf cni-plugins-linux-arm64-v1.4.0.tgz

# 4. Cleanup tar file
rm cni-plugins-linux-arm64-v1.4.0.tgz

sudo bash -c 'cat <<EOF > /etc/cni/net.d/10-bridge.conf
{
    "cniVersion": "1.0.0",
    "name": "bridge",
    "type": "bridge",
    "bridge": "cnio0",
    "isGateway": true,
    "ipMasq": true,
    "ipam": {
        "type": "host-local",
        "ranges": [
          [{"subnet": "10.200.1.0/24"}]
        ],
        "routes": [{"dst": "0.0.0.0/0"}]
    }
}
EOF'
