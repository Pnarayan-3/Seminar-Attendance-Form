#!/bin/bash
FRONTEND_IP=$(cd ../terraform && terraform output -raw frontend_ip)
ssh -o StrictHostKeyChecking=no -i ~/.ssh/devops1-key.pem ubuntu@$FRONTEND_IP <<'ENDSSH'
  sudo apt update && sudo apt install docker.io -y
  sudo docker pull yourdockerhub/seminar-frontend
  sudo docker run -d -p 80:80 yourdockerhub/seminar-frontend
ENDSSH

BACKEND_IP=$(cd ../terraform && terraform output -raw backend_private_ip)
ssh -o StrictHostKeyChecking=no -i ~/.ssh/devops1-key.pem -J ubuntu@$FRONTEND_IP ubuntu@$BACKEND_IP <<'ENDSSH'
  sudo apt update && sudo apt install docker.io -y
  echo '{ "dns": ["8.8.8.8", "1.1.1.1"] }' | sudo tee /etc/docker/daemon.json
  sudo systemctl restart docker
  sudo docker run --name mysql-db -e MYSQL_ROOT_PASSWORD=rootpassword -e MYSQL_DATABASE=seminar_db -d -p 3306:3306 mysql:5.7
  sleep 20
  echo "$(cat ~/backend/init.sql)" | sudo docker exec -i mysql-db mysql -uroot -prootpassword
  sudo docker pull yourdockerhub/seminar-backend
  sudo docker run -d -p 3000:3000 --link mysql-db:mysql yourdockerhub/seminar-backend
ENDSSH