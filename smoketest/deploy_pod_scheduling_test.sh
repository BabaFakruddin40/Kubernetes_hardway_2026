kubectl create deployment nginx --image=nginx:latest --replicas=2
kubectl get pods -l app=nginx -o wide
