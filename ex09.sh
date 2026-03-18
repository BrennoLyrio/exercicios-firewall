#!/bin/bash

echo "IPTABLES - Permitir loopback (lo):"
sudo iptables -A INPUT -i lo -j ACCEPT

# essas normalmente vem antes de tudo
#são base de qualquer firewall funcional

echo ""
echo "IPTABLES - Permitir conexões ESTABLISHED,RELATED:"
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT