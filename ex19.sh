#!/bin/bash

echo "UFW - Limitar tentativas de SSH:"
sudo ufw limit 22/tcp

echo ""
echo "IPTABLES - Limitar tentativas de SSH:"

sudo iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -m limit --limit 3/min --limit-burst 5 -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 22 -j DROP