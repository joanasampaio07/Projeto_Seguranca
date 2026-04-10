# METATRON SETUP - WINDOWS AGENTS
# Instalação automatizada do Wazuh Agent e Sysmon

$WazuhManagerIP = "192.168.1.100" # ALTERAR PARA O IP DO SEU MANAGER

Write-Host "[*] Baixando Sysmon..." -ForegroundColor Cyan
Invoke-WebRequest -Uri "https://download.sysinternals.com/files/Sysmon.zip" -OutFile "$env:TEMP\Sysmon.zip"
Expand-Archive -Path "$env:TEMP\Sysmon.zip" -DestinationPath "$env:TEMP\Sysmon" -Force

Write-Host "[*] Instalando Sysmon com configuração FIEPE..." -ForegroundColor Cyan
& "$env:TEMP\Sysmon\Sysmon64.exe" -i C:\Users\Admin\.gemini\antigravity\scratch\Projeto_Seguranca_FIEPE\configs\sysmon\windows\sysmon_config.xml -accepteula

Write-Host "[*] Baixando Wazuh Agent..." -ForegroundColor Cyan
Invoke-WebRequest -Uri "https://packages.wazuh.com/4.x/windows/wazuh-agent-4.7.2-1.msi" -OutFile "$env:TEMP\wazuh-agent.msi"

Write-Host "[*] Instalando Wazuh Agent..." -ForegroundColor Cyan
msiexec.exe /i "$env:TEMP\wazuh-agent.msi" /q WAZUH_MANAGER="$WazuhManagerIP" WAZUH_REGISTRATION_SERVER="$WazuhManagerIP"

Write-Host "[+] Instalação concluída! Verifique o serviço Wazuh e os logs do Sysmon." -ForegroundColor Green
