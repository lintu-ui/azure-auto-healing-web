#!/bin/bash
apt-get update
apt-get install -y nginx
systemctl enable nginx
systemctl start nginx
echo "Welcome to Azure auto-healing web server" > /var/www/html/index.html
