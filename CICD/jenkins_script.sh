#!/bin/bash

echo Update...
sudo apt-get update
echo Done!
echo

# upgrade 
echo Upgrade...
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y
echo Done!
echo

# install nginx
echo Install nginx...
sudo DEBIAN_FRONTEND=noninteractive apt install nginx -y
echo Done!
echo

# configure nginx
echo Restart nginx...
sudo systemctl restart nginx
echo Done!
echo

# Ensure curl is present for NodeSource (harmless if already installed)
echo Ensure curl is installed...
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y curl
echo Done!
echo

# Download script
echo Download script to update things to install node js v20...
curl -sL https://deb.nodesource.com/setup_20.x -o nodesource_setup.sh
echo Done!
echo

# Update things prior to installing node js v20
echo Run script to update things to install node js v20...
sudo DEBIAN_FRONTEND=noninteractive bash nodesource_setup.sh
echo Done!
echo

# Install node js v20
echo Install node js v20...
sudo DEBIAN_FRONTEND=noninteractive apt install -y nodejs
echo Done!
echo

# run npm install
echo Installing dependencies...
npm install
echo Done!
echo

# install pm2
echo Installing PM2...
sudo npm install -g pm2
echo Done!
echo

# Reverse Proxy
# back up first (overwrites backup each time)
sudo cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.bak
echo Removing need to port to port 3000....
# Replace only the try_files line INSIDE the location block with proxy_pass
sudo sed -i 's|^\s*try_files\s\+\$uri\s\+\$uri/\s\+=404;|proxy_pass http://localhost:3000;|' /etc/nginx/sites-available/default
echo Done!
echo

# configure nginx
echo Restart nginx...
sudo systemctl restart nginx
echo Done!
echo