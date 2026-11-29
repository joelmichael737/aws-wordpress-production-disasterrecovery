#!/bin/bash

# Update system packages
dnf update -y

# Install Apache, PHP and required packages
dnf install -y httpd php php-mysqlnd php-gd php-xml php-mbstring php-curl tar gzip

# Enable and start Apache
systemctl enable httpd
systemctl start httpd

# Download and install WordPress
cd /var/www/html
rm -rf *

echo "healthy" > healthy.html

curl -fSL https://wordpress.org/latest.tar.gz -o latest.tar.gz
tar -xzf latest.tar.gz --strip-components=1
rm -f latest.tar.gz

# Create uploads directory
mkdir -p wp-content/uploads

# Set permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

# Restart Apache
systemctl restart httpd
