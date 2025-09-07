#!/bin/bash
set -e

# Install Docker
sudo apt update
# official docker process to install from its website
sudo apt install -y curl ca-certificates gnupg lsb-release
curl -fsSL https://get.docker.com | sh

#depricated command sometimes not work
#sudo apt install -y docker.io

# start and enable Docker
sudo systemctl start docker
sudo systemctl enable docker


# Pull latest frontend image from Docker Hub
sudo docker pull yourdockerhub/seminar-frontend

# Remove existing containers (if any)
sudo docker rm -f $(sudo docker ps -aq) || true

# Run the frontend container on port 80
sudo docker run -d -p 80:80 yourdockerhub/seminar-frontend
