cd ../
# Move certificates and encryption configuration
sudo cp -fv ca.crt ca.key kubernetes.crt kubernetes.key \
  service-account.crt service-account.key \
  encryption-config.yaml /var/lib/kubernetes/

# Move controller manager and scheduler kubeconfigs
sudo cp -fv kube-controller-manager.kubeconfig kube-scheduler.kubeconfig /var/lib/kubernetes/
