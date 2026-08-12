cd ../pki

# To Worker Node 1
scp worker-1.kubeconfig kube-proxy.kubeconfig ubuntu@worker-1:~/

# To Worker Node 2
scp worker-2.kubeconfig kube-proxy.kubeconfig ubuntu@worker-2:~/

# To Controller Node
scp admin.kubeconfig kube-controller-manager.kubeconfig kube-scheduler.kubeconfig ubuntu@controller:~/
