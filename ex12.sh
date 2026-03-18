#!/bin/bash

echo "UFW - Bloquear IP 1.2.3.4:"
sudo ufw deny from 1.2.3.4

echo ""
echo "IPTABLES - Bloquear IP 1.2.3.4:"
sudo iptables -A INPUT -s 1.2.3.4 -j DROP