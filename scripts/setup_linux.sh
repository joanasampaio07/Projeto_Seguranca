#!/bin/bash
# METATRON SETUP - LINUX AGENTS
# Instalação automatizada do Wazuh Agent e Sysmon for Linux

WAZUH_MANAGER_IP="192.168.1.100" # ALTERAR PARA O IP DO SEU MANAGER

echo "[*] Instalando dependências e Wazuh Agent..."
curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg
echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | tee -a /etc/apt/sources.list.d/wazuh.list
apt-get update
WAZUH_MANAGER="$WAZUH_MANAGER_IP" apt-get install wazuh-agent

echo "[*] Instalando Sysmon for Linux..."
wget -q https://packages.microsoft.com/config/ubuntu/$(lsb_release -rs)/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
dpkg -i packages-microsoft-prod.deb
apt-get update
apt-get install sysmonforlinux

echo "[*] Aplicando configuração do Sysmon..."
sysmon -i /C/Users/Admin/.gemini/antigravity/scratch/Projeto_Seguranca_FIEPE/configs/sysmon/linux/sysmon_linux.xml -accepteula

echo "[+] Instalação concluída!"
systemctl enable wazuh-agent
systemctl start wazuh-agent
