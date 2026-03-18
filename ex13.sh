#!/bin/bash

echo "UFW - Permitir SSH apenas para 192.168.1.100:"
sudo ufw allow from 192.168.1.100 to any port 22 proto tcp

echo ""
echo "IPTABLES - Permitir SSH apenas para 192.168.1.100:"
sudo iptables -A INPUT -p tcp -s 192.168.1.100 --dport 22 -j ACCEPT