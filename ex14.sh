#!/bin/bash

echo "UFW - Permitir MySQL (3306) apenas na interface eth1:"
sudo ufw allow in on eth1 to any port 3306

echo ""
echo "IPTABLES - Permitir MySQL (3306) apenas na interface eth1:"
sudo iptables -A INPUT -i eth1 -p tcp --dport 3306 -j ACCEPT