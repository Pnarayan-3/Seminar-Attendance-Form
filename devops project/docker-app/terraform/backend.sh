#!/bin/bash
set -e

# Install Docker
sudo apt update
sudo apt install -y docker.io

# Enable and start Docker
sudo systemctl enable docker
sudo systemctl start docker

# Fix Docker DNS to avoid image pull issues
echo '{ "dns": ["8.8.8.8", "1.1.1.1"] }' | sudo tee /etc/docker/daemon.json
sudo systemctl restart docker

# Pull MySQL and backend images
sudo docker pull mysql:5.7
sudo docker pull yourdockerhub/seminar-backend

# Run MySQL container
sudo docker run --name mysql-db -e MYSQL_ROOT_PASSWORD=rootpassword \
  -e MYSQL_DATABASE=seminar_db -d -p 3306:3306 mysql:5.7

# Wait for DB to initialize
sleep 20

# Create seminar_attendance table
sudo docker exec -i mysql-db mysql -uroot -prootpassword seminar_db <<EOF
CREATE TABLE IF NOT EXISTS seminar_attendance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  roll VARCHAR(20),
  college VARCHAR(100)
);
EOF

# Run backend container and link to MySQL
sudo docker run -d -p 3000:3000 --link mysql-db:mysql yourdockerhub/seminar-backend
