#!/bin/bash

echo "UFW - Liberar SSH (22/tcp):"
sudo ufw allow 22/tcp

echo ""
echo "IPTABLES - Liberar SSH (22/tcp):"
sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT