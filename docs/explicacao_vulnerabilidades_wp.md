# GUIA DE ARGUMENTAÇÃO: VULNERABILIDADES WORDPRESS (FIEPE)
## FOCO: ENTREVISTA DE GERÊNCIA
**Contexto:** Achados técnicos via WPScan e análise estratégica de riscos.

---

## 1. XML-RPC Habilitado (A "Porta das Sombras")
*   **O que é:** Um protocolo legando para comunicação externa com o WordPress.
*   **A Vulnerabilidade:** Ele permite o uso do método `system.multicall`. Com uma única requisição, um atacante pode tentar milhares de combinações de usuários e senhas.
*   **Como explicar na entrevista:**
    > *"Identifiquei que o arquivo `xmlrpc.php` está ativo. Do ponto de vista de gestão, isso é uma falha de **Redução de Superfície de Ataque**. Um atacante pode realizar ataques de brute force de alta velocidade sem ser detectado facilmente por bloqueios simples de IP. Minha recomendação é desativar este protocolo ou restringir seu acesso via WAF."*

## 2. Enumeração de Usuários (Reconhecimento de Alvos)
*   **O que é:** A capacidade de descobrir os logins válidos através de APIs públicas do WP (em nosso caso, via Oembed API).
*   **A Vulnerabilidade:** Revelamos logins como `suporte`, `Guilherme Oliveira` e `Raquel Freitas`. 
*   **Como explicar na entrevista:**
    > *"A facilidade com que descobri usernames válidos, especialmente o usuário `suporte`, mostra que o sistema está vulnerável a **Engenharia Social e Brute Force direcionado**. O atacante já tem metade da chave (o login). Isso justifica por que minha primeira ação como gerente será implementar **MFA Obrigatório** e restringir a visibilidade da API REST."*

## 3. WordPress Desatualizado (Falha de Processo)
*   **O que é:** Execução de uma versão (6.7.5) que já possui patches de segurança pendentes.
*   **A Vulnerabilidade:** Exposição a CVEs (vulnerabilidades e exposições comuns) que já foram corrigidas na versão mais recente.
*   **Como explicar na entrevista:**
    > *"Encontrei o WordPress rodando em uma versão desatualizada. Isso não é apenas um problema de software, é um problema de **Governance & Patch Management**. Significa que o ciclo de atualização não é ágil o suficiente. Como gerente, implementarei janelas de manutenção de segurança semanais e atualizações automáticas para correções de 'Critical Care'."*

## 4. Vazamento de Metadados (Information Leakage)
*   **O que é:** Arquivos como `readme.html` e `license.txt` acessíveis publicamente.
*   **A Vulnerabilidade:** Esses arquivos confirmam a versão exata e as bibliotecas utilizadas, removendo qualquer incerteza para um atacante.
*   **Como explicar na entrevista:**
    > *"Arquivos de metadados padrão estão expostos. Isso facilita o 'Recon' agressivo. Como diz o framework CIS, o controle de **Configurações Seguras** exige que removamos qualquer informação que facilite o mapeamento do ambiente pelo adversário. É uma 'higiene digital' básica que falta hoje na FIEPE."*

---

## 🛠️ Resumo da Solução Gerencial:
Se a banca perguntar: *"Como você resolve tudo isso de uma vez?"*, sua resposta deve ser:
> *"Vou implementar um **Hardening de CMS** padronizado, que inclui a desativação de protocolos desnecessários (XML-RPC), ofuscação de versões, restrição de API e, acima de tudo, a integração de logs de aplicação com o nosso **Wazuh** para detectar tentativas de login anômalas antes que se tornem um incidente."*
