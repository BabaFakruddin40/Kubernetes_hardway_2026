multipass exec jumpstart -- ssh-keygen -t rsa -b 4096 -f /home/ubuntu/.ssh/id_rsa -N ""
# 1. Grab jumpstart's public key
PUB_KEY=$(sudo multipass exec jumpstart -- cat /home/ubuntu/.ssh/id_rsa.pub)

# 2. Append it to controller, worker-1, and worker-2
sudo multipass exec controller -- bash -c "echo '$PUB_KEY' >> /home/ubuntu/.ssh/authorized_keys"
sudo multipass exec worker-1 -- bash -c "echo '$PUB_KEY' >> /home/ubuntu/.ssh/authorized_keys"
sudo multipass exec worker-2 -- bash -c "echo '$PUB_KEY' >> /home/ubuntu/.ssh/authorized_keys"

#setting up hostname 
sudo multipass exec jumpstart -- bash -c "cat hosts.ini|sudo tee -a /etc/hosts"
