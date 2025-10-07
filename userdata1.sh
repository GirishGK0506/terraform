#!/bin/bash
# Update package list
sudo apt update -y

# Install Apache web server
sudo apt install -y apache2

# Get the EC2 instance ID from metadata
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

# Install AWS CLI
sudo apt install -y awscli

# Optional: Download images from S3 (uncomment if needed)
# aws s3 cp s3://myterraformprojectbucket2023/project.webp /var/www/html/project.png --acl public-read

# Create HTML page
sudo bash -c 'cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
  <title>My Portfolio</title>
  <style>
    @keyframes colorChange {
      0% { color: red; }
      50% { color: green; }
      100% { color: blue; }
    }
    h1 { animation: colorChange 2s infinite; }
  </style>
</head>
<body>
  <h1>Terraform Project Server 1</h1>
  <h2>Instance ID: <span style="color:green">'"$INSTANCE_ID"'</span></h2>
  <p>Welcome to CloudChamp'\''s Channel</p>
</body>
</html>
EOF'

# Start Apache and enable it to run on boot
sudo systemctl start apache2
sudo systemctl enable apache2
