cd /home/ubuntu
# On worker-2:
sudo cp worker-2.crt /var/lib/kubelet/
sudo cp worker-2.key /var/lib/kubelet/
sudo cp worker-2.kubeconfig /var/lib/kubelet/kubeconfig
sudo cp ca.crt /var/lib/kubernetes/
