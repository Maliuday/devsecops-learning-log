
# Day 5 - Docker Commands

## Docker installation
- sudo apt update
- sudo apt install docker.io -y
- sudo service docker start
- sudo usermod -aG docker $USER
- newgrp docker

## Basic Docker commands
- docker run hello-world
- docker images
- docker ps
- docker ps -a

## Container practical
- docker run -it --name day5-ubuntu ubuntu:24.04 bash
- docker run -d --name nginx-test -p 8080:80 nginx
- curl http://localhost:8080

## Node.js application
- docker build -t devsecops-app:v3 .
- docker run -d --name devsecops-container -p 3000:3000 devsecops-app:v3
- curl http://localhost:3000
- docker exec devsecops-container whoami
- docker inspect devsecops-container

## Security scanning
- Used Trivy to scan Docker images.
- Checked HIGH and CRITICAL vulnerabilities.
- Generated a JSON scan report.

Note: Practical commands were executed in the
devsecops-secure-pipeline repository.
