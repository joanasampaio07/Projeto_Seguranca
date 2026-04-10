# PLANO DE REMEDIAÇÃO E HARDENING (TÉCNICO)
## ALVO: SISTEMA FIEPE
**Responsável:** [Seu Nome] - Gerente de Cibersegurança

---

## 1. INFRAESTRUTURA E REDE (Prioridade: CRÍTICA)

### 1.1 Eliminação do Risco de Movimentação Lateral
*   **Problema:** Domínios compartilhando o mesmo IP e Node ID (`098b22a3...`).
*   **Ação:** Migrar os domínios `ielpe.org.br`, `pe.sesi.org.br` e `fiepe.org.br` para instâncias isoladas (VPC/Subnets distintas) com firewalls internos (ACLs) bloqueando tráfego direto entre elas.
*   **Conceito Gerencial:** Implementação de **Arquitetura Zero Trust** e de Micro-segmentação.

### 1.2 Fechamento de Portas e Serviços
*   **Problema:** Embora tenhamos visto portas fechadas no scanner externo, é necessário garantir que portas de serviço (MySQL, SMB, RDP) só sejam acessíveis via **VPN Corporativa**.
*   **Ação:** Configurar o Firewall de Borda para `DENY ALL` por padrão e permitir apenas protocolos web (80/443) vindos do CDN.

---

## 2. SEGURANÇA NA CAMADA WEB (Prioridade: ALTA)

### 2.1 Hardening de Cabeçalhos (Security Headers)
*   **Problema:** Ausência de `HSTS`, `CSP`, `X-Frame-Options`.
*   **Ação:** Inserir os seguintes cabeçalhos no servidor web (Apache/Nginx):
    ```nginx
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header Content-Security-Policy "default-src 'self';";
    add_header X-Frame-Options "SAMEORIGIN";
    add_header X-Content-Type-Options "nosniff";
    ```

### 2.2 Ocultação de Informações (Anti-Recon)
*   **Problema:** Exposição de versão do WP e plugins (`W3 Total Cache 2.8.4`).
*   **Ação:** 
    - No WordPress: Instalar e configurar plugins de segurança (ex: Wordfence ou Sucuri) para ocultar a versão do WP.
    - No Servidor: Configurar `ServerTokens Prod` e `ServerSignature Off`.
    - Remover arquivos `readme.html` e `license.txt` da raiz.

---

## 3. GESTÃO DE APLICAÇÃO (Prioridade: ALTA)

### 3.1 Ciclo de Updates e Virtual Patching
*   **Problema:** Existência de plugins antigos ou EOL (End-of-Life).
*   **Ação:** 
    - Atualizar imediatamente o `W3 Total Cache` e demais plugins.
    - Implementar um **WAF (Web Application Firewall)** para aplicar "Virtual Patching" em vulnerabilidades conhecidas enquanto o time de desenvolvimento testa as atualizações oficiais.

### 3.2 Restrição da API WP-JSON
*   **Problema:** API exposta para enumeração.
*   **Ação:** Bloquear acesso ao `/wp-json/wp/v2/users` para desabilitar a enumeração de usuários por agentes não autenticados.

---

## 4. MONITORAMENTO CONTÍNUO (Prioridade: CONTÍNUA)

### 4.1 Integração SIEM (Wazuh)
*   **Ação:** Configurar agentes Wazuh nos servidores web para monitorar logs de acesso em tempo real, disparando alertas para tentativas de "Injeção de SQL", "XSS" e acessos a diretórios sensíveis (`/wp-admin`).

---
> [!TIP]
> **Dica Executiva:** Ao apresentar este plano, enfatize que a segurança não é um produto, mas um processo de melhoria contínua através do ciclo **P-D-C-A (Plan-Do-Check-Act)**.
