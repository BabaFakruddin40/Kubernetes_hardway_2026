sudo multipass launch 24.04 --name jumpstart --cpus 2 --memory 2G --disk 10G --timeout 600
sudo multipass launch 24.04 --name controller --cpus 2 --memory 4G --disk 20G --timeout 600
sudo multipass launch 24.04 --name worker-1 --cpus 2 --memory 4G --disk 20G --timeout 600
sudo multipass launch 24.04 --name worker-2 --cpus 2 --memory 4G --disk 20G --timeout 600

