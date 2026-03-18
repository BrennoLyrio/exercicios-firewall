#!/bin/bash

echo "UFW - Bloquear porta 3306/tcp (DROP):"
sudo ufw deny 3306/tcp

echo ""
echo "IPTABLES - Bloquear porta 3306/tcp (DROP):"
sudo iptables -A INPUT -p tcp --dport 3306 -j DROP