#!/bin/bash

echo "UFW - Política padrão INPUT (DENY):"
sudo ufw default deny incoming

echo ""
echo "IPTABLES - Política padrão INPUT (DROP):"
sudo iptables -P INPUT DROP