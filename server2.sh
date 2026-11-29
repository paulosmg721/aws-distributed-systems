# Specifies the Bash interpreter 
#!/bin/bash

# Install Apache web server
dnf install -y httpd

# Start Apache
systemctl start httpd

# Enable Apache on system startup
systemctl enable httpd

# Create the main webpage
echo "<h1>Server 2</h1>" > /var/www/html/index.html

# Create the health check endpoint
echo "OK" > /var/www/html/health.html
