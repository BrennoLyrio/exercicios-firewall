#!/bin/bash

echo "UFW - Liberar porta 8080/tcp:"
sudo ufw allow 8080/tcp

echo ""
echo "IPTABLES - Liberar porta 8080/tcp:"
sudo iptables -A INPUT -p tcp --dport 8080 -j ACCEPT