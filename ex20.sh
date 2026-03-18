#!/bin/bash

echo "UFW - Log + bloquear porta 5432:"
sudo ufw logging on
sudo ufw deny 5432/tcp

echo ""
echo "IPTABLES - Log + bloquear porta 5432:"

sudo iptables -A INPUT -p tcp --dport 5432 -j LOG --log-prefix "IPTables-Blocked: "
sudo iptables -A INPUT -p tcp --dport 5432 -j DROP