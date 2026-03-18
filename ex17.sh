#!/bin/bash

echo "UFW - Deletar regra número 5:"
sudo ufw delete 5

echo ""
echo "IPTABLES - Deletar regra número 5 da cadeia INPUT:"
sudo iptables -D INPUT 5