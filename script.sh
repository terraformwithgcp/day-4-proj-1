apt-get update -y
apt-get install -y nginx


cat > /var/www/html/index.nginx-debian.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to My Custom App!</title>
</head>
<body bgcolor="lightblue">
    <h1> Hello World from My Custom App deployed using Terraform and GCP VM Instance </h1>
    <p> This is a sample web page served by Nginx on a GCP VM instance. </p>
</body>
</html>
EOF


systemctl enable nginx
systemctl restart nginx