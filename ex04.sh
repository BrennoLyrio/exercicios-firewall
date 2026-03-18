#!/bin/bash

echo "UFW - Política padrão OUTPUT (ALLOW):"
sudo ufw default allow outgoing

echo ""
echo "IPTABLES - Política padrão OUTPUT (ACCEPT):"
sudo iptables -P OUTPUT ACCEPT