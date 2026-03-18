#!/bin/bash

echo "UFW - Resetar firewall:"
sudo ufw reset

echo ""
echo "IPTABLES - Limpar todas as regras e zerar políticas:"

sudo iptables -F
sudo iptables -X
sudo iptables -Z

sudo iptables -P INPUT ACCEPT
sudo iptables -P OUTPUT ACCEPT
sudo iptables -P FORWARD ACCEPT