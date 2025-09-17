#!/bin/bash
# deploy_nginx_portfolio.sh
# Script to deploy static portfolio site on AWS EC2 with Nginx

# Update system
sudo yum update -y

# Install Nginx
sudo yum install nginx -y

# Start and enable nginx
sudo systemctl start nginx
sudo systemctl enable nginx

# Copy index.html and assets to nginx default directory
sudo cp index.html /usr/share/nginx/html/

# Restart Nginx
sudo systemctl restart nginx