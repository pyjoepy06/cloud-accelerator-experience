#!/bin/bash
set -euxo pipefail
dnf install -y httpd
cat > /var/www/html/index.html <<EOF
<!doctype html><html><head><title>Northstar Financial Services</title></head>
<body><h1>Northstar Financial Services</h1><p>Cloud Accelerator training lab</p>
<p>Application server: $(hostname)</p></body></html>
EOF
systemctl enable --now httpd
