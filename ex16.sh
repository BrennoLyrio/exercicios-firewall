#!/bin/bash

echo "UFW - Listar regras numeradas:"
sudo ufw status numbered

echo ""
echo "IPTABLES - Listar regras INPUT com números:"
sudo iptables -L INPUT --line-numbers