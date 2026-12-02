#!/bin/bash
set -e

# Update & install Apache, MariaDB, PHP, and tools
dnf update -y
dnf install -y httpd mariadb105-server php php-mysqlnd php-gd php-xml php-mbstring wget tar

# Start and enable services
systemctl enable --now httpd
systemctl enable --now mariadb

# Create WordPress database and user (replace passwords before production use)
mysql -u root <<MYSQL_SCRIPT
CREATE DATABASE wordpress;
CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'StrongPasswordHere!';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';
FLUSH PRIVILEGES;
MYSQL_SCRIPT

# Download and extract WordPress
cd /var/www/html
wget -q https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz --strip-components=1
rm -f latest.tar.gz

# Configure wp-config.php
cp wp-config-sample.php wp-config.php
sed -i "s/database_name_here/wordpress/" wp-config.php
sed -i "s/username_here/wpuser/" wp-config.php
sed -i "s/password_here/StrongPasswordHere!/" wp-config.php

# Set permissions for Apache
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

systemctl restart httpd