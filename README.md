# WhatsApp Personal Assistant

Assistente pessoal executado localmente no Ubuntu, com WhatsApp, Google Calendar e IA local.

## Stack

- **Evolution API + Baileys:** API REST e webhooks para enviar/receber mensagens pelo WhatsApp Web.
- **Python + FastAPI:** backend HTTP, regras de negócio, validações e integrações.
- **Ollama:** runtime local que disponibiliza modelos de linguagem por API HTTP.
- **Qwen 2.5 3B:** modelo inicial para classificar intenções e extrair dados de mensagens.
- **PostgreSQL:** persistência de operações, confirmações, auditoria e notificações.
- **Redis:** estado temporário e suporte a processamento assíncrono.
- **APScheduler:** agendamento de resumo diário e lembretes.
- **Docker Compose:** execução dos serviços.
- **VS Code:** IDE, com recomendações em `.vscode/extensions.json`.

## Funcionalidades previstas

1. Consultar eventos e disponibilidade.
2. Criar, alterar e cancelar compromissos.
3. Criar tarefas com data e horário.
4. Interpretar mensagens em português natural.
5. Confirmar antes de criar, alterar ou excluir eventos.
6. Enviar resumo diário e lembretes 20 minutos antes.
7. Usar o fuso `America/Bahia`.
8. Restringir o uso ao número autorizado e evitar notificações duplicadas.

## Requisitos

- Ubuntu 24.04.
- Docker Engine e Docker Compose.
- NVIDIA Container Toolkit para aceleração GPU no Ollama (opcional para iniciar, necessário para usar a GPU NVIDIA no container).
- Internet para WhatsApp, Google APIs e download do modelo.

## Preparar

Na raiz do projeto:

```bash
cp .env.example .env
```

Gere três segredos:

```bash
openssl rand -hex 32
openssl rand -hex 32
openssl rand -hex 32
```

Preencha `POSTGRES_PASSWORD`, `EVOLUTION_API_KEY` e `WEBHOOK_SHARED_SECRET`.
Defina `ALLOWED_WHATSAPP_NUMBER` com seu número internacional, somente dígitos.
Nunca versione o arquivo `.env`.

## Iniciar

```bash
docker compose config
docker compose up -d --build
docker compose ps
docker compose logs -f api evolution ollama
```

Endpoints locais:
- FastAPI health: http://127.0.0.1:8000/healthz
- FastAPI docs: http://127.0.0.1:8000/docs
- Evolution API: http://127.0.0.1:8081

PostgreSQL, Redis e Ollama não têm portas publicadas no host.

## Baixar o modelo

```bash
docker compose exec ollama ollama pull qwen2.5:3b
docker compose exec ollama ollama list
```

A tag `qwen2.5:3b` é o ponto de partida. Consumo de VRAM depende da quantização,
contexto e runtime. A RTX 3050 Laptop tem 6 GB; acompanhe `nvidia-smi`.
O Ollama pode distribuir camadas entre GPU e RAM.

## WhatsApp

A Evolution API envia eventos para:
`http://api:8000/webhooks/evolution/<WEBHOOK_SHARED_SECRET>`

O segredo no caminho é uma proteção inicial. Antes de processar mensagens reais,
implemente allowlist, filtro de mensagens próprias/grupos, deduplicação por ID e
validação completa do payload. Baileys é uma integração não oficial e pode sofrer
desconexões ou restrições do WhatsApp.

## Google Calendar e tarefas

OAuth 2.0 e operações do Calendar ainda serão implementados na próxima fase.
Tarefas sem horário podem usar Google Tasks. Tarefas com horário serão eventos
em uma agenda separada do Calendar, pois Google Tasks `due` não representa horário.

## Fuso horário

Usar `America/Bahia` para interpretar e exibir datas. Persistir instantes em UTC
e converter para o fuso local nas mensagens e notificações.

## VS Code

```bash
code .
```

Extensões recomendadas em `.vscode/extensions.json`.

## Estado deste starter

Este ZIP contém estrutura inicial, Docker Compose e módulos-base. Ainda não é a
aplicação completa: OAuth Google, CRUD de calendário, máquina de estados de
confirmação, scheduler persistente, deduplicação e processamento completo de
mensagens serão desenvolvidos nas próximas etapas.

## Referências

- Evolution API: https://github.com/evolution-foundation/evolution-api
- Baileys: https://github.com/WhiskeySockets/Baileys
- FastAPI: https://fastapi.tiangolo.com/
- Ollama: https://ollama.com/
- Qwen 2.5: https://ollama.com/library/qwen2.5
- Google Calendar API: https://developers.google.com/workspace/calendar/api/guides/overview
- Docker Compose: https://docs.docker.com/compose/
