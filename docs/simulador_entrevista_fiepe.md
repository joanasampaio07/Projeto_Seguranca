# SIMULADOR DE ENTREVISTA: GERENTE DE CIBERSEGURANÇA (FIEPE)
## PREPARAÇÃO PARA PERGUNTAS DE ALTO NÍVEL

Este documento prepara você para as perguntas mais "espinhosas" que a diretoria ou o time técnico da FIEPE pode fazer, usando os dados reais que coletamos.

---

### ❓ Pergunta 1: O Orçamento e a Prioridade
**"Nossos sistemas ficaram fora do ar no ataque de ransomware. Se eu te der um orçamento limitado, você gasta em novas ferramentas de segurança ou na modernização da infraestrutura de legado (servidores antigos/compartilhados)?"**

*   **Diretriz de Resposta:** Não escolha um só. Foque em **Eficiência de Custo**.
*   **Argumento de Vitoria:** *"Não precisamos necessariamente de novas ferramentas caras de imediato. Meu diagnóstico mostrou que já temos recursos (como o CDN/NuCDN) que não estão sendo usados em sua totalidade (faltam cabeçalhos de segurança). Meu foco inicial seria o **Hardening da infraestrutura compartilhada** e a implementação de Segmentação de Rede. Ferramenta sem processo é apenas gasto; vou focar em otimizar o que temos e implementar governança via Wazuh/Sysmon, que são soluções de altíssimo ROI."*

---

### ❓ Pergunta 2: O Conflito com Operações
**"Você identificou que usamos plugins desatualizados e PHP em fim de vida. Se eu te disser que não podemos atualizar porque o sistema de folha de pagamento pode quebrar, o que você faz como Gerente?"**

*   **Diretriz de Resposta:** Mostre que você é um **Habilitador de Negócios**, não um bloqueador.
*   **Argumento de Vitoria:** *"Entendo que a continuidade do negócio é a prioridade. Minha estratégia não é a interrupção, mas o **Virtual Patching**. Enquanto o time de sistemas valida a atualização em um ambiente de homologação, eu utilizo o WAF (Web Application Firewall) para criar regras de proteção específicas para essas versões vulneráveis na borda. Dessa forma, protegemos a FIEPE hoje, sem quebrar a operação amanhã."*

---

### ❓ Pergunta 3: A Culpa do Usuário (O Phishing)
**"O incidente anterior começou com um e-mail de phishing. Por que eu deveria investir em segurança de rede se o erro foi do funcionário que clicou no link?"**

*   **Diretriz de Resposta:** Use o conceito de **Defesa em Profundidade**.
*   **Argumento de Vitoria:** *"O erro humano é uma variável constante, mas a catástrofe ocorre quando a rede não tem resiliência. O funcionário clicar é uma falha de Camada 8 (Pessoas), mas o ransomware se espalhar para IEL e SESI é uma falha de Camada 3 (Rede/Segmentação). Minha gestão focará em duas frentes: Conscientização contínua dos usuários (Social Engineering Defense) e uma infraestrutura **Zero Trust**, onde mesmo que um e-mail seja aberto, o vírus fica isolado em uma única estação e não derruba a federação inteira."*

---

## 🏆 Checklist Final para a Entrevista:
1.  **Cite dados reais:** Mencione o "Shared Node ID" e a versão do plugin de cache. Isso prova que você estudou o terreno.
2.  **Seja Proativo:** Fale do Wazuh/Sysmon como sua base de monitoramento.
3.  **Fale de LGPD:** Lembre que a FIEPE lida com dados de sindicatos e indústrias, e qualquer vazamento tem custos jurídicos altíssimos.
