#expose service 
kubectl expose deployment nginx --port=80 --type=ClusterIP
#check svc 
kubectl get svc nginx
#dns 
kubectl run busybox --image=busybox:1.28 --rm -it --restart=Never -- nslookup nginx

#direct http
kubectl run busybox --image=busybox:1.28 --rm -it --restart=Never -- wget -qO- http://nginx
