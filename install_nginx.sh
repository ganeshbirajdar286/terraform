#!/bin/bash 

sudo apt update 
sudo apt install nginx -y
sudo systemctl start nginx 
sudo systemctl enable nginx


echo "<h1> terrafrm in one shot by Ganesh Birajdar  </h1> | sudo tee /var/ww/html/index.html"
