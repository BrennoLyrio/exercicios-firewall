#!/bin/bash

echo "UFW - Liberar DNS (53/udp):"
sudo ufw allow 53/udp

echo ""
echo "IPTABLES - Liberar DNS (53/udp):"
sudo iptables -A INPUT -p udp --dport 53 -j ACCEPT