# Download etcd v3.5.26 binary for Linux ARM64
wget -q --show-progress --https-only \
  "https://github.com/etcd-io/etcd/releases/download/v3.5.26/etcd-v3.5.26-linux-arm64.tar.gz"

# Extract the archive
tar -xvf etcd-v3.5.26-linux-arm64.tar.gz

# Move binaries to /usr/local/bin
sudo mv etcd-v3.5.26-linux-arm64/etcd* /usr/local/bin/

# Clean up
rm -rf etcd-v3.5.26-linux-arm64*

#Configure Directories & TLS Certificates
# Create required configuration and data directories
sudo mkdir -p /etc/etcd /var/lib/etcd
sudo chmod 700 /var/lib/etcd

# Move certificates into /etc/etcd
sudo cp ../ca.crt ../kubernetes.key ../kubernetes.crt /etc/etcd/

#Create the etcd Systemd Service
cat <<EOF | sudo tee /etc/systemd/system/etcd.service
[Unit]
Description=etcd
Documentation=https://github.com/coreos
After=network.target

[Service]
Type=notify
ExecStart=/usr/local/bin/etcd \\
  --name controller \\
  --cert-file=/etc/etcd/kubernetes.crt \\
  --key-file=/etc/etcd/kubernetes.key\\
  --trusted-ca-file=/etc/etcd/ca.crt \\
  --peer-cert-file=/etc/etcd/kubernetes.crt \\
  --peer-key-file=/etc/etcd/kubernetes.key \\
  --peer-trusted-ca-file=/etc/etcd/ca.crt \\
  --peer-client-cert-auth \\
  --client-cert-auth \\
  --initial-advertise-peer-urls https://192.168.252.15:2380 \\
  --listen-peer-urls https://192.168.252.15:2380 \\
  --listen-client-urls https://192.168.252.15:2379,https://127.0.0.1:2379 \\
  --advertise-client-urls https://192.168.252.15:2379 \\
  --initial-cluster-token etcd-cluster-0 \\
  --initial-cluster controller=https://192.168.252.15:2380 \\
  --initial-cluster-state new \\
  --data-dir=/var/lib/etcd
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

#Start & Enable etcd
sudo systemctl daemon-reload
sudo systemctl enable etcd
sudo systemctl start etcd

