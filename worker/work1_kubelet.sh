cd /home/ubuntu/
# On worker-1:
sudo cp worker-1.crt /var/lib/kubelet/
sudo cp worker-1.key /var/lib/kubelet/
sudo cp worker-1.kubeconfig /var/lib/kubelet/kubeconfig
sudo cp ca.crt /var/lib/kubernetes/
