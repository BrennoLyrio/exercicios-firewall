#!/bin/bash

echo "UFW - Rejeitar porta 5432/tcp (REJECT):"
sudo ufw reject 5432/tcp

echo ""
echo "IPTABLES - Rejeitar porta 5432/tcp (REJECT):"
sudo iptables -A INPUT -p tcp --dport 5432 -j REJECT