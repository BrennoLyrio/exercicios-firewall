#!/bin/bash

echo "UFW:"
sudo ufw status

echo ""
echo "IPTABLES:"
sudo iptables -L