# Projeto de Segurança FIEPE: Wazuh + Sysmon Suite (Metatron)

Este repositório contém a infraestrutura de código, configurações e documentação de segurança para o monitoramento e defesa dos ativos da FIEPE (FIEPE, IEL-PE, SESI-PE).

## 🚀 Visão Geral
O projeto implementa uma pilha de monitoramento de EDR/SIEM baseada em **Wazuh** integrada ao **Sysmon** (Windows e Linux) para detecção de ameaças em tempo real, como movimentação lateral de Ransomware (ex: Lockbit) e ataques a aplicações Web.

## 📁 Estrutura do Repositório
- `configs/`: Definições técnicas de monitoramento.
    - `sysmon/`: Configurações de filtros XML para Windows e Linux.
    - `wazuh/`: Arquivos `ossec.conf` customizados para agentes.
- `scripts/`: Ferramentas de automação.
    - `fiepe_scanner.sh`: Ferramenta de recon e avaliação de vulnerabilidades externa (Linux).
    - `setup_win.ps1`: Automação de deploy para endpoints Windows.
    - `setup_linux.sh`: Automação de deploy para servidores Linux.
- `docs/`: Documentação estratégica e políticas (NIST CSF, PAM, Remediação).
- `database/`: Esquema SQL para gestão de ativos e vulnerabilidades.

## 🛠️ Como Instalar

### 1. No Servidor (Manager)
Você deve ter um Wazuh Manager configurado. Certifique-se de que a porta `1514 (TCP)` está aberta para os agentes.

### 2. No Agente Windows
Execute o PowerShell como Administrador:
```powershell
.\scripts\setup_win.ps1
```

### 3. No Agente Linux
Execute o script bash como root:
```bash
chmod +x ./scripts/setup_linux.sh
sudo ./scripts/setup_linux.sh
```

## 🔍 Scanner de Vulnerabilidades
Para rodar um scan externo rápido nos domínios da FIEPE:
```bash
cd scripts/
./fiepe_scanner.sh
```

## 📄 Notas de Segurança
- Altere as credenciais no arquivo `database/metatron_db.sql` e o IP do Manager nos scripts de setup antes do deploy.
- Este projeto foi desenvolvido como parte de uma estratégia de defesa proativa contra incidentes de segurança.

---
**Responsável:** Projeto Metatron / FIEPE Security.
