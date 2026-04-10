# POLÍTICA DE GESTÃO DE ACESSOS PRIVILEGIADOS (PAM)
## SISTEMA FIEPE
**Versão:** 1.0  
**Status:** DRAFT (Para aprovação da diretoria)  
**ID:** POL-SEC-PAM-001  

---

## 1. OBJETIVO
Estabelecer diretrizes e controles para a proteção de identidades e contas que possuem privilégios elevados na infraestrutura de TI do Sistema FIEPE, mitigando riscos de acesso não autorizado, vazamento de dados e movimentação lateral de ameaças (ex: Ransomware).

## 2. ESCOPO
Esta política aplica-se a todos os colaboradores, prestadores de serviços e parceiros que acessem recursos críticos do Sistema FIEPE, incluindo:
- Servidores (Windows/Linux)
- Ativos de Redes (Firewalls, Switches)
- Ambientes de Nuvem (Cloud/SaaS)
- Aplicações críticas (ERP, Bases de Dados)

---

## 3. DIRETRIZES GERAIS

### 3.1 Princípio do Privilégio Mínimo (PoLP)
Todo usuário deve possuir apenas o nível de acesso estritamente necessário para realizar suas funções e pelo menor tempo possível.
> [!IMPORTANT]
> A utilização de contas genéricas como "admin" ou "root" é estritamente proibida. Todas as ações devem ser vinculadas a uma identidade nominal.

### 3.2 Autenticação Multi-Fator (MFA)
É obrigatória a implementação de MFA (Token, App, Biometria) para todos os acessos administrativos, sem exceções.

### 3.3 Acesso Just-In-Time (JIT)
Sempre que possível, o privilégio elevado deve ser concedido de forma temporária (On-Demand) e revogado automaticamente após o término da tarefa.

---

## 4. CONTROLES ESPECÍFICOS

### 4.1 Cofre de Senhas e Rotação
- Todas as senhas administrativas devem ser armazenadas em uma solução centralizada de Cofre de Senhas.
- A rotação de senhas deve ocorrer automaticamente a cada 30 dias ou imediatamente após o uso de uma conta crítica.

### 4.2 Segregação de Contas (Tiering Model)
Implementar o modelo de camadas para isolar identidades:
- **Tier 0:** Administradores de Domínio (Active Directory) - nunca acessam estações de trabalho.
- **Tier 1:** Administração de Servidores e Aplicações.
- **Tier 2:** Suporte a Usuários e Estações de Trabalho.

### 4.3 Gestão de Contas de Serviço
- Contas de serviço não devem possuir permissão de logon interativo (RDP/Console).
- Devem ter sua execução limitada aos scripts e binários autorizados.

---

## 5. MONITORAMENTO E AUDITORIA
- Todo acesso privilegiado deve gerar um log de auditoria centralizado (Integração com **SIEM Wazuh**).
- Revisões de acesso devem ser conduzidas trimestralmente pela Gerência de Cibersegurança.
- Alertas de "Login de Superusuário fora de horário comercial" devem ser considerados incidentes de Alta Prioridade.

---

## 6. SANÇÕES E PENALIDADES
O descumprimento redundará em sanções administrativas conforme o Regimento Interno e legislações vigentes (LGPD).

---
*Aprovado em: [Data]*  
*Responsável: [Nome do Candidato] - Gerente de Cibersegurança*
