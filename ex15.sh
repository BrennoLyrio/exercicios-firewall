#!/bin/bash

echo "IPTABLES - Bloquear pacotes INVALID:"
sudo iptables -A INPUT -m conntrack --ctstate INVALID -j DROP