# Arquitetura

WhatsApp -> Baileys/Evolution API -> webhook FastAPI -> autorização e validação
-> Ollama para interpretação -> serviços de domínio -> Google Calendar API.

O LLM não executa operações diretamente. O backend valida parâmetros, autorização,
conflitos e confirmação explícita antes de executar operações de escrita.

O scheduler enviará resumo diário e lembretes 20 minutos antes. A chave de idempotência
deve ser persistida no PostgreSQL para evitar duplicidade após reinicializações.

Fuso horário da aplicação: America/Bahia. Persistir instantes em UTC e converter
para o fuso local ao interpretar e exibir horários.

Portas publicadas somente em loopback:
- FastAPI: 127.0.0.1:8000
- Evolution API: 127.0.0.1:8081

PostgreSQL, Redis e Ollama não publicam portas no host.
