NODE_NAME=$(hostname)

cat <<EOF | sudo tee /var/lib/kubelet/kubelet-config.yaml
kind: KubeletConfiguration
apiVersion: kubelet.config.k8s.io/v1beta1
authentication:
  anonymous:
    enabled: false
  webhook:
    enabled: true
  x509:
    clientCAFile: "/var/lib/kubernetes/ca.crt"
authorization:
  mode: Webhook
clusterDomain: "cluster.local"
clusterDNS:
  - "10.32.0.10"
cgroupDriver: systemd
containerRuntimeEndpoint: "unix:///var/run/containerd/containerd.sock"
failSwapOn: false
serializeImagePulls: false
tlsCertFile: "/var/lib/kubelet/${NODE_NAME}.crt"
tlsPrivateKeyFile: "/var/lib/kubelet/${NODE_NAME}.key"
EOF
