# GUIA TÉCNICO: SCANNER DE VULNERABILIDADES (KALI LINUX)
## PROJETO: AUDITORIA SISTEMA FIEPE
**Analista:** [Seu Nome]  
**Foco:** Reconhecimento Externo e Identificação de Brechas

---

## INTRODUÇÃO
Este guia descreve como utilizar as ferramentas nativas do Kali Linux para replicar o diagnóstico realizado na infraestrutura da FIEPE. Siga as fases na ordem apresentada.

---

## FASE 1: RECONHECIMENTO INICIAL (RECON)
O objetivo é identificar o IP real, provedores e superfícies expostas.

### 1.1 Resolução DNS e MX
Identifica quem cuida do e-mail e qual o IP do servidor.
```bash
dig +short fiepe.org.br
dig MX fiepe.org.br
```

### 1.2 Fingerprinting de Tecnologias (WhatWeb)
Descobre o que está rodando no site (CMS, Versão do Servidor).
```bash
whatweb -a 3 https://fiepe.org.br
```
*   **O que buscar:** Versões de WordPress, PHP e o campo `Server`. No caso da FIEPE, identificamos o **NuCDN (Beluga)**.

---

## FASE 2: SCAN DE REDE E SERVIÇOS (NMAP)
O Nmap é a ferramenta principal para descobrir quais "portas" estão abertas no servidor.

### 2.1 Scan Completo de Versão e Scripts Padrão
```bash
nmap -sV -sC -T4 -Pn fiepe.org.br
```
- `-sV`: Tenta detectar a versão exata do serviço.
- `-sC`: Roda scripts padrões do Nmap (NSE) para buscar falhas comuns.
- `-Pn`: Pula o "ping" (útil se o alvo estiver atrás de um firewall que bloqueia pings).

### 2.2 Verificação de Portas Críticas (Ransomware Vectors)
```bash
nmap -p 21,22,25,443,445,3389,8080 --open fiepe.org.br
```
*   **Atenção:** Se a porta **3389 (RDP)** ou **445 (SMB)** estiverem abertas para a internet, o risco de ransomware é **CRÍTICO**.

---

## FASE 3: ANÁLISE WEB (NIKTO & CURL)
Investigação profunda de diretórios e headers.

### 3.1 Scan de Vulnerabilidades Web (Nikto)
```bash
nikto -h https://fiepe.org.br
```
*   **O que buscar:** Arquivos `readme.html`, diretórios `/wp-admin/`, ou ausência de headers de segurança (X-Frame, CSP).

### 3.2 Análise Manual de Headers (Curl)
```bash
curl -I -k https://fiepe.org.br
```
*   **Foco Gerencial:** Busque o header `X-Powered-By`. Se ele revelar a versão exata do PHP (ex: 7.3), é uma falha de governança.

---

## FASE 4: ANÁLISE DE WORDPRESS
Como confirmamos que a FIEPE usa WordPress, use o `WPScan` (já vem no Kali).

```bash
wpscan --url https://fiepe.org.br --enumerate vp,v,u
```
- `vp`: Plugins vulneráveis.
- `v`: Versão do WordPress.
- `u`: Usuários (tenta descobrir logins válidos).

---

## 🚀 COMO APRESENTAR ESTES RESULTADOS (MODO GERENTE)
Não apresente apenas o "print" do terminal. Use a seguinte estrutura:

1.  **Observação:** "O WhatWeb identificou o plugin W3 Total Cache 2.8.4".
2.  **Risco:** "Esta versão possui vulnerabilidades de cache poisoning e exposição de dados".
3.  **Solução:** "Atualização imediata para versão 2.10+ e implementação da Política de Gestão de Vulnerabilidades."

---
> [!TIP]
> **Dica Pro:** No Kali, use o comando `searchsploit [tecnologia]` para encontrar exploits prontos para as versões que você descobrir no Nmap.
