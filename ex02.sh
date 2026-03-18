#!/bin/bash

echo "UFW ENABLE:"
sudo ufw enable

echo ""
echo "UFW DISABLE:"
sudo ufw disable

echo ""
echo "IPTABLES:"

# O iptables não possui um comando "enable/disable" simples porque
# ele não é um serviço que pode ser ligado ou desligado.
# O iptables é um conjunto de regras aplicado diretamente no kernel do Linux,
# ou seja, ele está sempre ativo.
#
# Para "desativar" o firewall no iptables, removemos todas as regras
# e definimos políticas padrão como ACCEPT, permitindo todo o tráfego.

sudo iptables -F
sudo iptables -P INPUT ACCEPT
sudo iptables -P OUTPUT ACCEPT
sudo iptables -P FORWARD ACCEPT
sudo iptables -L #verificando que realmente funcionou