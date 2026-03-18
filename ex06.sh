#!/bin/bash

echo "UFW - Liberar HTTP (80/tcp):"
sudo ufw allow 80/tcp

echo ""
echo "IPTABLES - Liberar HTTP (80/tcp):"
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT