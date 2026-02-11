#!/bin/bash

set -e  # Exit immediately if a command exits with a non-zero status
set -o pipefail

echo "🚀 Starting installation of Java and Jenkins..."

sudo apt update

sudo apt install fontconfig openjdk-21-jre -y

sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update

sudo apt install jenkins -y

touch jenkins-creds.txt

sudo cat /var/lib/jenkins/secrets/initialAdminPassword > /home/ubuntu/jenkins-creds.txt

sudo apt-get update -y
sudo apt-get install -y docker.io

echo "👤 Adding current user to docker group..."
sudo usermod -aG docker "$USER"

newgrp docker