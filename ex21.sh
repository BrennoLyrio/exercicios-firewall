#!/bin/bash

echo "UFW - Port Forwarding (80 -> 8080):"

# UFW exige configuração manual no arquivo before.rules para NAT
echo "Configuração de NAT no UFW deve ser feita em /etc/ufw/before.rules"

echo ""
echo "IPTABLES - Redirecionar porta 80 para 8080:"

sudo iptables -t nat -A PREROUTING -p tcp --dport 80 -j REDIRECT --to-port 8080