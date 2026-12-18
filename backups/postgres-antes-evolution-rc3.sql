--
-- PostgreSQL database dump
--

\restrict Jmq2raNDkPkUPAsNDfufRxk06xRPcpDqAjugeywx3OyjkLchsH7kyS7OA9bM0iZ

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: evolution_api; Type: SCHEMA; Schema: -; Owner: assistant
--

CREATE SCHEMA evolution_api;


ALTER SCHEMA evolution_api OWNER TO assistant;

--
-- Name: DeviceMessage; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."DeviceMessage" AS ENUM (
    'ios',
    'android',
    'web',
    'unknown',
    'desktop'
);


ALTER TYPE evolution_api."DeviceMessage" OWNER TO assistant;

--
-- Name: DifyBotType; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."DifyBotType" AS ENUM (
    'chatBot',
    'textGenerator',
    'agent',
    'workflow'
);


ALTER TYPE evolution_api."DifyBotType" OWNER TO assistant;

--
-- Name: InstanceConnectionStatus; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."InstanceConnectionStatus" AS ENUM (
    'open',
    'close',
    'connecting'
);


ALTER TYPE evolution_api."InstanceConnectionStatus" OWNER TO assistant;

--
-- Name: OpenaiBotType; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."OpenaiBotType" AS ENUM (
    'assistant',
    'chatCompletion'
);


ALTER TYPE evolution_api."OpenaiBotType" OWNER TO assistant;

--
-- Name: SessionStatus; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."SessionStatus" AS ENUM (
    'opened',
    'closed',
    'paused'
);


ALTER TYPE evolution_api."SessionStatus" OWNER TO assistant;

--
-- Name: TriggerOperator; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."TriggerOperator" AS ENUM (
    'contains',
    'equals',
    'startsWith',
    'endsWith',
    'regex'
);


ALTER TYPE evolution_api."TriggerOperator" OWNER TO assistant;

--
-- Name: TriggerType; Type: TYPE; Schema: evolution_api; Owner: assistant
--

CREATE TYPE evolution_api."TriggerType" AS ENUM (
    'all',
    'keyword',
    'none',
    'advanced'
);


ALTER TYPE evolution_api."TriggerType" OWNER TO assistant;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Chat; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Chat" (
    id text NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    labels jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "instanceId" text NOT NULL,
    name character varying(100),
    "unreadMessages" integer DEFAULT 0 NOT NULL
);


ALTER TABLE evolution_api."Chat" OWNER TO assistant;

--
-- Name: Chatwoot; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Chatwoot" (
    id text NOT NULL,
    enabled boolean DEFAULT true,
    "accountId" character varying(100),
    token character varying(100),
    url character varying(500),
    "nameInbox" character varying(100),
    "signMsg" boolean DEFAULT false,
    "signDelimiter" character varying(100),
    number character varying(100),
    "reopenConversation" boolean DEFAULT false,
    "conversationPending" boolean DEFAULT false,
    "mergeBrazilContacts" boolean DEFAULT false,
    "importContacts" boolean DEFAULT false,
    "importMessages" boolean DEFAULT false,
    "daysLimitImportMessages" integer,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    logo character varying(500),
    organization character varying(100),
    "ignoreJids" jsonb
);


ALTER TABLE evolution_api."Chatwoot" OWNER TO assistant;

--
-- Name: Contact; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Contact" (
    id text NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "pushName" character varying(100),
    "profilePicUrl" character varying(500),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Contact" OWNER TO assistant;

--
-- Name: Dify; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Dify" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    "botType" evolution_api."DifyBotType" NOT NULL,
    "apiUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    description character varying(255),
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."Dify" OWNER TO assistant;

--
-- Name: DifySetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."DifySetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "difyIdFallback" character varying(100),
    "instanceId" text NOT NULL,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."DifySetting" OWNER TO assistant;

--
-- Name: Evoai; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Evoai" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    description character varying(255),
    "agentUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Evoai" OWNER TO assistant;

--
-- Name: EvoaiSetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."EvoaiSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "evoaiIdFallback" character varying(100),
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."EvoaiSetting" OWNER TO assistant;

--
-- Name: EvolutionBot; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."EvolutionBot" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    description character varying(255),
    "apiUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."EvolutionBot" OWNER TO assistant;

--
-- Name: EvolutionBotSetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."EvolutionBotSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "botIdFallback" character varying(100),
    "instanceId" text NOT NULL,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."EvolutionBotSetting" OWNER TO assistant;

--
-- Name: Flowise; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Flowise" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    description character varying(255),
    "apiUrl" character varying(255),
    "apiKey" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."Flowise" OWNER TO assistant;

--
-- Name: FlowiseSetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."FlowiseSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "flowiseIdFallback" character varying(100),
    "instanceId" text NOT NULL,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."FlowiseSetting" OWNER TO assistant;

--
-- Name: Instance; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Instance" (
    id text NOT NULL,
    name character varying(255) NOT NULL,
    "connectionStatus" evolution_api."InstanceConnectionStatus" DEFAULT 'open'::evolution_api."InstanceConnectionStatus" NOT NULL,
    "ownerJid" character varying(100),
    "profilePicUrl" character varying(500),
    integration character varying(100),
    number character varying(100),
    token character varying(255),
    "clientName" character varying(100),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "profileName" character varying(100),
    "businessId" character varying(100),
    "disconnectionAt" timestamp without time zone,
    "disconnectionObject" jsonb,
    "disconnectionReasonCode" integer
);


ALTER TABLE evolution_api."Instance" OWNER TO assistant;

--
-- Name: IntegrationSession; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."IntegrationSession" (
    id text NOT NULL,
    "sessionId" character varying(255) NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "pushName" text,
    status evolution_api."SessionStatus" NOT NULL,
    "awaitUser" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    parameters jsonb,
    context jsonb,
    "botId" text,
    type character varying(100)
);


ALTER TABLE evolution_api."IntegrationSession" OWNER TO assistant;

--
-- Name: IsOnWhatsapp; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."IsOnWhatsapp" (
    id text NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "jidOptions" text NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    lid character varying(100)
);


ALTER TABLE evolution_api."IsOnWhatsapp" OWNER TO assistant;

--
-- Name: Kafka; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Kafka" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Kafka" OWNER TO assistant;

--
-- Name: Label; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Label" (
    id text NOT NULL,
    "labelId" character varying(100),
    name character varying(100) NOT NULL,
    color character varying(100) NOT NULL,
    "predefinedId" character varying(100),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Label" OWNER TO assistant;

--
-- Name: Media; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Media" (
    id text NOT NULL,
    "fileName" character varying(500) NOT NULL,
    type character varying(100) NOT NULL,
    mimetype character varying(100) NOT NULL,
    "createdAt" date DEFAULT CURRENT_TIMESTAMP,
    "messageId" text NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Media" OWNER TO assistant;

--
-- Name: Message; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Message" (
    id text NOT NULL,
    key jsonb NOT NULL,
    "pushName" character varying(100),
    participant character varying(100),
    "messageType" character varying(100) NOT NULL,
    message jsonb NOT NULL,
    "contextInfo" jsonb,
    source evolution_api."DeviceMessage" NOT NULL,
    "messageTimestamp" integer NOT NULL,
    "chatwootMessageId" integer,
    "chatwootInboxId" integer,
    "chatwootConversationId" integer,
    "chatwootContactInboxSourceId" character varying(100),
    "chatwootIsRead" boolean,
    "instanceId" text NOT NULL,
    "webhookUrl" character varying(500),
    "sessionId" text,
    status character varying(30)
);


ALTER TABLE evolution_api."Message" OWNER TO assistant;

--
-- Name: MessageUpdate; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."MessageUpdate" (
    id text NOT NULL,
    "keyId" character varying(100) NOT NULL,
    "remoteJid" character varying(100) NOT NULL,
    "fromMe" boolean NOT NULL,
    participant character varying(100),
    "pollUpdates" jsonb,
    status character varying(30) NOT NULL,
    "messageId" text NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."MessageUpdate" OWNER TO assistant;

--
-- Name: N8n; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."N8n" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    description character varying(255),
    "webhookUrl" character varying(255),
    "basicAuthUser" character varying(255),
    "basicAuthPass" character varying(255),
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."N8n" OWNER TO assistant;

--
-- Name: N8nSetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."N8nSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "n8nIdFallback" character varying(100),
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."N8nSetting" OWNER TO assistant;

--
-- Name: Nats; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Nats" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Nats" OWNER TO assistant;

--
-- Name: OpenaiBot; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."OpenaiBot" (
    id text NOT NULL,
    "assistantId" character varying(255),
    model character varying(100),
    "systemMessages" jsonb,
    "assistantMessages" jsonb,
    "userMessages" jsonb,
    "maxTokens" integer,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "openaiCredsId" text NOT NULL,
    "instanceId" text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    "botType" evolution_api."OpenaiBotType" NOT NULL,
    description character varying(255),
    "functionUrl" character varying(500),
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."OpenaiBot" OWNER TO assistant;

--
-- Name: OpenaiCreds; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."OpenaiCreds" (
    id text NOT NULL,
    "apiKey" character varying(255),
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    name character varying(255)
);


ALTER TABLE evolution_api."OpenaiCreds" OWNER TO assistant;

--
-- Name: OpenaiSetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."OpenaiSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "openaiCredsId" text NOT NULL,
    "openaiIdFallback" character varying(100),
    "instanceId" text NOT NULL,
    "speechToText" boolean DEFAULT false,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."OpenaiSetting" OWNER TO assistant;

--
-- Name: Proxy; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Proxy" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    host character varying(100) NOT NULL,
    port character varying(100) NOT NULL,
    protocol character varying(100) NOT NULL,
    username character varying(100) NOT NULL,
    password character varying(100) NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Proxy" OWNER TO assistant;

--
-- Name: Pusher; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Pusher" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    "appId" character varying(100) NOT NULL,
    key character varying(100) NOT NULL,
    secret character varying(100) NOT NULL,
    cluster character varying(100) NOT NULL,
    "useTLS" boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Pusher" OWNER TO assistant;

--
-- Name: Rabbitmq; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Rabbitmq" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Rabbitmq" OWNER TO assistant;

--
-- Name: Session; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Session" (
    id text NOT NULL,
    "sessionId" text NOT NULL,
    creds text,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE evolution_api."Session" OWNER TO assistant;

--
-- Name: Setting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Setting" (
    id text NOT NULL,
    "rejectCall" boolean DEFAULT false NOT NULL,
    "msgCall" character varying(100),
    "groupsIgnore" boolean DEFAULT false NOT NULL,
    "alwaysOnline" boolean DEFAULT false NOT NULL,
    "readMessages" boolean DEFAULT false NOT NULL,
    "readStatus" boolean DEFAULT false NOT NULL,
    "syncFullHistory" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "wavoipToken" character varying(100)
);


ALTER TABLE evolution_api."Setting" OWNER TO assistant;

--
-- Name: Sqs; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Sqs" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Sqs" OWNER TO assistant;

--
-- Name: Template; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Template" (
    id text NOT NULL,
    "templateId" character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    template jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "webhookUrl" character varying(500)
);


ALTER TABLE evolution_api."Template" OWNER TO assistant;

--
-- Name: Typebot; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Typebot" (
    id text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    url character varying(500) NOT NULL,
    typebot character varying(100) NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone,
    "triggerType" evolution_api."TriggerType",
    "triggerOperator" evolution_api."TriggerOperator",
    "triggerValue" text,
    "instanceId" text NOT NULL,
    "debounceTime" integer,
    "ignoreJids" jsonb,
    description character varying(255),
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."Typebot" OWNER TO assistant;

--
-- Name: TypebotSetting; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."TypebotSetting" (
    id text NOT NULL,
    expire integer DEFAULT 0,
    "keywordFinish" character varying(100),
    "delayMessage" integer,
    "unknownMessage" character varying(100),
    "listeningFromMe" boolean DEFAULT false,
    "stopBotFromMe" boolean DEFAULT false,
    "keepOpen" boolean DEFAULT false,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    "debounceTime" integer,
    "typebotIdFallback" character varying(100),
    "ignoreJids" jsonb,
    "splitMessages" boolean DEFAULT false,
    "timePerChar" integer DEFAULT 50
);


ALTER TABLE evolution_api."TypebotSetting" OWNER TO assistant;

--
-- Name: Webhook; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Webhook" (
    id text NOT NULL,
    url character varying(500) NOT NULL,
    enabled boolean DEFAULT true,
    events jsonb,
    "webhookByEvents" boolean DEFAULT false,
    "webhookBase64" boolean DEFAULT false,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL,
    headers jsonb
);


ALTER TABLE evolution_api."Webhook" OWNER TO assistant;

--
-- Name: Websocket; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api."Websocket" (
    id text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    events jsonb NOT NULL,
    "createdAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL,
    "instanceId" text NOT NULL
);


ALTER TABLE evolution_api."Websocket" OWNER TO assistant;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: evolution_api; Owner: assistant
--

CREATE TABLE evolution_api._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE evolution_api._prisma_migrations OWNER TO assistant;

--
-- Data for Name: Chat; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Chat" (id, "remoteJid", labels, "createdAt", "updatedAt", "instanceId", name, "unreadMessages") FROM stdin;
\.


--
-- Data for Name: Chatwoot; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Chatwoot" (id, enabled, "accountId", token, url, "nameInbox", "signMsg", "signDelimiter", number, "reopenConversation", "conversationPending", "mergeBrazilContacts", "importContacts", "importMessages", "daysLimitImportMessages", "createdAt", "updatedAt", "instanceId", logo, organization, "ignoreJids") FROM stdin;
\.


--
-- Data for Name: Contact; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Contact" (id, "remoteJid", "pushName", "profilePicUrl", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Dify; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Dify" (id, enabled, "botType", "apiUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId", description, "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: DifySetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."DifySetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "difyIdFallback", "instanceId", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: Evoai; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Evoai" (id, enabled, description, "agentUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "splitMessages", "timePerChar", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: EvoaiSetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."EvoaiSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "splitMessages", "timePerChar", "createdAt", "updatedAt", "evoaiIdFallback", "instanceId") FROM stdin;
\.


--
-- Data for Name: EvolutionBot; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."EvolutionBot" (id, enabled, description, "apiUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: EvolutionBotSetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."EvolutionBotSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "botIdFallback", "instanceId", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: Flowise; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Flowise" (id, enabled, description, "apiUrl", "apiKey", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: FlowiseSetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."FlowiseSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "flowiseIdFallback", "instanceId", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: Instance; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Instance" (id, name, "connectionStatus", "ownerJid", "profilePicUrl", integration, number, token, "clientName", "createdAt", "updatedAt", "profileName", "businessId", "disconnectionAt", "disconnectionObject", "disconnectionReasonCode") FROM stdin;
f0815e26-6a98-4522-b134-a1d5a2b40535	assistente-whatsapp	connecting	\N	\N	WHATSAPP-BAILEYS	\N	BBE4B0A5-9D10-4F3F-B714-B5675EE36FB6	evolution	2026-12-17 15:54:43.958	2026-12-17 16:15:21.164	\N	\N	\N	\N	\N
\.


--
-- Data for Name: IntegrationSession; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."IntegrationSession" (id, "sessionId", "remoteJid", "pushName", status, "awaitUser", "createdAt", "updatedAt", "instanceId", parameters, context, "botId", type) FROM stdin;
\.


--
-- Data for Name: IsOnWhatsapp; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."IsOnWhatsapp" (id, "remoteJid", "jidOptions", "createdAt", "updatedAt", lid) FROM stdin;
\.


--
-- Data for Name: Kafka; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Kafka" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Label; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Label" (id, "labelId", name, color, "predefinedId", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Media; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Media" (id, "fileName", type, mimetype, "createdAt", "messageId", "instanceId") FROM stdin;
\.


--
-- Data for Name: Message; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Message" (id, key, "pushName", participant, "messageType", message, "contextInfo", source, "messageTimestamp", "chatwootMessageId", "chatwootInboxId", "chatwootConversationId", "chatwootContactInboxSourceId", "chatwootIsRead", "instanceId", "webhookUrl", "sessionId", status) FROM stdin;
\.


--
-- Data for Name: MessageUpdate; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."MessageUpdate" (id, "keyId", "remoteJid", "fromMe", participant, "pollUpdates", status, "messageId", "instanceId") FROM stdin;
\.


--
-- Data for Name: N8n; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."N8n" (id, enabled, description, "webhookUrl", "basicAuthUser", "basicAuthPass", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "splitMessages", "timePerChar", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: N8nSetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."N8nSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "splitMessages", "timePerChar", "createdAt", "updatedAt", "n8nIdFallback", "instanceId") FROM stdin;
\.


--
-- Data for Name: Nats; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Nats" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: OpenaiBot; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."OpenaiBot" (id, "assistantId", model, "systemMessages", "assistantMessages", "userMessages", "maxTokens", expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "triggerType", "triggerOperator", "triggerValue", "createdAt", "updatedAt", "openaiCredsId", "instanceId", enabled, "botType", description, "functionUrl", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: OpenaiCreds; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."OpenaiCreds" (id, "apiKey", "createdAt", "updatedAt", "instanceId", name) FROM stdin;
\.


--
-- Data for Name: OpenaiSetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."OpenaiSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "debounceTime", "ignoreJids", "createdAt", "updatedAt", "openaiCredsId", "openaiIdFallback", "instanceId", "speechToText", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: Proxy; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Proxy" (id, enabled, host, port, protocol, username, password, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Pusher; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Pusher" (id, enabled, "appId", key, secret, cluster, "useTLS", events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Rabbitmq; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Rabbitmq" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Session; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Session" (id, "sessionId", creds, "createdAt") FROM stdin;
cmxrqppxw0003l47it2t6l3jl	f0815e26-6a98-4522-b134-a1d5a2b40535	"{\\"noiseKey\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"8NPcq9nfOCAEOfzPJCoZ/xuWaRMEJpSZpXY1KrdGJGE=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"1BrC4aPH6ECX/7i4mN6wrXcUuDXR9/ZW/aosYVuBdHU=\\"}},\\"pairingEphemeralKeyPair\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"GO5HFyOSsU5G4xjz/1h2sbO4jFiZtgJXq7Pm7gaLoWk=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"x3/Hq3r/PimDSB1U1+EtPp1aknwQ3OgHfugR2/LdlFg=\\"}},\\"signedIdentityKey\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"8Op48Pls0gz7bbwVG0ZyQ6sSnCjh53z53JmZ5oSR7Eo=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"/WEQ8o72T7fzF5NryTgHlkjJ7oLcrJuuXBjt4pt97wE=\\"}},\\"signedPreKey\\":{\\"keyPair\\":{\\"private\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"EFY+3g52DleTnANh7SM5IPfhkSm47TKHUS9DaylYY2w=\\"},\\"public\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"BxPHdtjiGDPQmLAMwrFWdGvru6DE9+XVr1S8zJsaFiU=\\"}},\\"signature\\":{\\"type\\":\\"Buffer\\",\\"data\\":\\"+vn6GeCKT+hgq94XDCObM046gc9wSg7ar1B8mDWQUPD/lnbaJpxJX4243KlwTQTHZ8aoCpiwMQH5nuYh6gBXhQ==\\"},\\"keyId\\":1},\\"registrationId\\":54,\\"advSecretKey\\":\\"zUD+FCgziuwDbzBAJZ00/1jmqOfWcLd2RELDdPam7hY=\\",\\"processedHistoryMessages\\":[],\\"nextPreKeyId\\":1,\\"firstUnuploadedPreKeyId\\":1,\\"accountSyncCounter\\":0,\\"accountSettings\\":{\\"unarchiveChats\\":false},\\"registered\\":false}"	2026-12-17 15:54:43.988
\.


--
-- Data for Name: Setting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Setting" (id, "rejectCall", "msgCall", "groupsIgnore", "alwaysOnline", "readMessages", "readStatus", "syncFullHistory", "createdAt", "updatedAt", "instanceId", "wavoipToken") FROM stdin;
cmxrqppx60001l47ifwpf6q7k	f		f	f	f	f	f	2026-12-17 15:54:43.962	2026-12-17 15:54:43.962	f0815e26-6a98-4522-b134-a1d5a2b40535	
\.


--
-- Data for Name: Sqs; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Sqs" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: Template; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Template" (id, "templateId", name, template, "createdAt", "updatedAt", "instanceId", "webhookUrl") FROM stdin;
\.


--
-- Data for Name: Typebot; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Typebot" (id, enabled, url, typebot, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "createdAt", "updatedAt", "triggerType", "triggerOperator", "triggerValue", "instanceId", "debounceTime", "ignoreJids", description, "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: TypebotSetting; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."TypebotSetting" (id, expire, "keywordFinish", "delayMessage", "unknownMessage", "listeningFromMe", "stopBotFromMe", "keepOpen", "createdAt", "updatedAt", "instanceId", "debounceTime", "typebotIdFallback", "ignoreJids", "splitMessages", "timePerChar") FROM stdin;
\.


--
-- Data for Name: Webhook; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Webhook" (id, url, enabled, events, "webhookByEvents", "webhookBase64", "createdAt", "updatedAt", "instanceId", headers) FROM stdin;
\.


--
-- Data for Name: Websocket; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api."Websocket" (id, enabled, events, "createdAt", "updatedAt", "instanceId") FROM stdin;
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: evolution_api; Owner: assistant
--

COPY evolution_api._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
1c8b9cd0-eb49-4daf-a009-e0c37d49a788	1af30cbbccd90152fbb1b99a458978e42428a792b822b4b5f9c9c7fffbf7264f	2026-12-16 14:53:28.161634-03	20240819154941_add_context_to_integration_session	\N	\N	2026-12-16 14:53:28.160497-03	1
9773d4ab-2d00-41d1-bff5-a504f444c11f	7507eff6b49fad53cdd0b3ace500f529597dfa1a8987afbb9807968a8ee8ef49	2026-12-16 14:53:28.03636-03	20240609181238_init	\N	\N	2026-12-16 14:53:28.003889-03	1
d6aafbc3-e21a-4aed-b253-42dc4dde3d3e	8c2a595975dc2f6dee831983304996e25c37014c48291576e7c8044078bfde32	2026-12-16 14:53:28.089-03	20240722173259_add_name_column_to_openai_creds	\N	\N	2026-12-16 14:53:28.087563-03	1
4d146c9e-7f68-44fe-80fc-32566726aeb5	914eeefb9eba0dacdbcb7cdbe47567abd957543d6f27c39db4eec6a40c864008	2026-12-16 14:53:28.038194-03	20240610144159_create_column_profile_name_instance	\N	\N	2026-12-16 14:53:28.036735-03	1
9e400023-3e40-4eba-afee-61c446ce22aa	50d6920345af06dbd5086959784b7e2b4d163a5b555ff1029e5f81678a454444	2026-12-16 14:53:28.040037-03	20240611125754_create_columns_whitelabel_chatwoot	\N	\N	2026-12-16 14:53:28.038593-03	1
debbbd14-209f-4c91-a02b-4e356ca20e53	c29ccc88930138c50091712466f3f97bff48f6a0f486dcec5b19dc08c3612973	2026-12-16 14:53:28.115322-03	20240729180347_modify_typebot_session_status_openai_typebot_table	\N	\N	2026-12-16 14:53:28.102955-03	1
70d368be-09b7-4cb3-a5b8-004d378111d1	b90c49299ed812fb46b71a4f0b9f818b7fc7109c52b1aff227a107236839d93c	2026-12-16 14:53:28.041843-03	20240611202817_create_columns_debounce_time_typebot	\N	\N	2026-12-16 14:53:28.040401-03	1
bc07cedf-94c7-4050-8192-1ba949fd4a74	20b3c04d93799c25fa8b2d0a85d10f9280e915a5d7519542492ed85ff082a3c0	2026-12-16 14:53:28.09053-03	20240722173518_add_name_column_to_openai_creds	\N	\N	2026-12-16 14:53:28.089304-03	1
baaa4ac5-bd1e-4dbd-9bad-84d2faf434d7	01303057a037f5dc28272ac513b60d5a75be71d1bf727e671ca538db3268fa2e	2026-12-16 14:53:28.04347-03	20240712144948_add_business_id_column_to_instances	\N	\N	2026-12-16 14:53:28.042198-03	1
d8b525ca-528d-46ea-89e0-359b8b6388cf	34235c250eb1f088c285489ad690b4c045680f1638076436cdc66de0ea382cc2	2026-12-16 14:53:28.04754-03	20240712150256_create_templates_table	\N	\N	2026-12-16 14:53:28.043848-03	1
1ebe7a24-e761-46c4-a0ab-e1d9ba7db2b1	0ba192ba428c9ab5a9b31d1f7d73603ee47b6192e2f8c590f6d93ade0dbdbccf	2026-12-16 14:53:28.049773-03	20240712155950_adjusts_in_templates_table	\N	\N	2026-12-16 14:53:28.047915-03	1
afca16d1-29ea-4350-b674-8ea98a37443e	7ffb91b84cb7aa17b1f488d580626144cd557ccdfaec6654515545401d1938af	2026-12-16 14:53:28.092131-03	20240723152648_adjusts_in_column_openai_creds	\N	\N	2026-12-16 14:53:28.090821-03	1
00bccca2-182c-4495-a78d-deb632a2b35f	426256b73f7ea52538dc91a890179c841325a9c387cf02885b81971d582af830	2026-12-16 14:53:28.053116-03	20240712162206_remove_templates_table	\N	\N	2026-12-16 14:53:28.050123-03	1
9446876b-9161-4dd5-aefb-dbae547470b1	3496739609829e80daf733baecd3d3e4e279bf318a99adc1ca3aa1c76f893b2f	2026-12-16 14:53:28.056635-03	20240712223655_column_fallback_typebot	\N	\N	2026-12-16 14:53:28.053553-03	1
58b592f0-0793-4bbe-80f8-263980a604d5	c8627bad5d72ee4ef774ed32c95a2524517b0c60c49fa67cd4ba9dff7cbdde3b	2026-12-16 14:53:28.141357-03	20240811021156_add_chat_name_column	\N	\N	2026-12-16 14:53:28.139897-03	1
30e16141-8403-42b9-9cd3-18e54d6cb3da	bea48f697c0c5db52ade4a3f26c1321e3f5611c80ea50384baa54e58c6b3a79e	2026-12-16 14:53:28.059519-03	20240712230631_column_ignore_jids_typebot	\N	\N	2026-12-16 14:53:28.057164-03	1
99add96b-03f7-4faf-9c27-db4d2a6fdacc	3056f8f1335e8933e4098f005e33cd4821190be2eb76520c0d01e2e13cf6e073	2026-12-16 14:53:28.093565-03	20240723200254_add_webhookurl_on_message	\N	\N	2026-12-16 14:53:28.092421-03	1
1e20be42-24d4-4e35-966f-b77665785582	1bac56740af5d2d6512b29e7a6e0721d69b2a290400f6660b92b6f2d8b30cd6e	2026-12-16 14:53:28.068862-03	20240713184337_add_media_table	\N	\N	2026-12-16 14:53:28.060089-03	1
77a535c9-5681-4fdf-bb63-30c314562cd5	bdd992b253321ca9a9556e30fea5e7760556cb8e80140aec34066301b55dc675	2026-12-16 14:53:28.08558-03	20240718121437_add_openai_tables	\N	\N	2026-12-16 14:53:28.069555-03	1
fd4427a0-3743-4c25-a36b-b96e8f9e79de	961a8627684fe1e4c7123565db3d16db30768df41881342032f9a2df16145eaf	2026-12-16 14:53:28.132997-03	20240730152156_create_dify_tables	\N	\N	2026-12-16 14:53:28.116083-03	1
72d59e2d-a0a4-4851-bad9-5892a569b9de	8147ec0cc86ac30ea1be05d461559ba5064273a3fcb3227af71ddcd895f5aebe	2026-12-16 14:53:28.087247-03	20240718123923_adjusts_openai_tables	\N	\N	2026-12-16 14:53:28.085885-03	1
3ce10fad-375c-4c41-9ef0-6d545be8933a	9d6c9b4ffe51483a851f6507f7aefd2fb34f54a7c28961856e3230fda4f87022	2026-12-16 14:53:28.096621-03	20240725184147_create_template_table	\N	\N	2026-12-16 14:53:28.093857-03	1
7d060a3f-2361-4987-bc44-d56ef7e0bf8f	94e2edb21107895c77b24402f41cd020c7f74dbb39b9a95664a45e62e2582be9	2026-12-16 14:53:28.098588-03	20240725202651_add_webhook_url_template_table	\N	\N	2026-12-16 14:53:28.096912-03	1
3fa6f515-042e-4698-b3d3-6b719ab78f43	d0da588e4204c50bde2e41a615b9301afca072991033545b6f4e3e34e088db87	2026-12-16 14:53:28.100847-03	20240725221646_modify_token_instance_table	\N	\N	2026-12-16 14:53:28.099031-03	1
5a448efd-7595-4adb-8f6c-4bf219242cae	b56b053451d564ff6282078fad4fc7bff4aa71e3b0b8d00bf219da4ed1bc4c86	2026-12-16 14:53:28.13504-03	20240801193907_add_column_speech_to_text_openai_setting_table	\N	\N	2026-12-16 14:53:28.13344-03	1
66873ef0-6fee-4e36-9712-3a83c684da9b	a80f5c27cd80d088ea69153f8d6f4879406770ffa5a7fd50b28da82bd020322e	2026-12-16 14:53:28.10259-03	20240729115127_modify_trigger_type_openai_typebot_table	\N	\N	2026-12-16 14:53:28.10131-03	1
123c5f97-6c4e-44b0-9f88-b86bc3ebd32e	428a9148f2a29f773e0c9813149e6d07bf51765e018652aeac0be2141a722b67	2026-12-16 14:53:28.147898-03	20240814173033_add_ignore_jids_chatwoot	\N	\N	2026-12-16 14:53:28.146489-03	1
b4876d91-64d6-4629-b541-adcdad4a6c85	2b963cbc826ea024f9a643af2d5d9fcea06717c90ec9bacb255d3836efa06aea	2026-12-16 14:53:28.137242-03	20240803163908_add_column_description_on_integrations_table	\N	\N	2026-12-16 14:53:28.135399-03	1
36c8a76b-fee6-44f0-9913-e15b4f4456d7	ee44f0420384d55de6d252fffb8f2cfa88479e5811e14cfe975d8edfcc6957e0	2026-12-16 14:53:28.143881-03	20240811183328_add_unique_index_for_remoted_jid_and_instance_in_contacts	\N	\N	2026-12-16 14:53:28.141805-03	1
9cabfca9-9c9f-4d43-9db3-eec7ec322fae	4d2dd947ebb7515c7c278472a10ebab6d5f41a5ef60e15df717a05d457d5d2aa	2026-12-16 14:53:28.13941-03	20240808210239_add_column_function_url_openaibot_table	\N	\N	2026-12-16 14:53:28.137636-03	1
ca83d482-6cb4-4c1b-a375-3e9fefc231d9	29c330029a48aaee63567e63c4f4e57b7c1f5344162b11fbf61a4dc194547861	2026-12-16 14:53:28.146141-03	20240813003116_make_label_unique_for_instance	\N	\N	2026-12-16 14:53:28.144283-03	1
a379bea9-9d67-4574-8dc1-1c69ce69c86d	bc5cd1c7fb4df72e88cb4856c9c49ea340284c9d8f389fe558008a921494ed82	2026-12-16 14:53:28.16021-03	20240817110155_add_trigger_type_advanced	\N	\N	2026-12-16 14:53:28.159105-03	1
c11ab033-faf1-422b-af3c-5f4fbecc710e	e1eb8997ac99fd555b8a9241c817b97fa5614124922b4e6b3cb1751e9e2199c7	2026-12-16 14:53:28.158778-03	20240814202359_integrations_unification	\N	\N	2026-12-16 14:53:28.148266-03	1
70b3fdf3-630a-4858-a564-a94820a12acb	a363a9ebc5bb526e504c4e6f71ed7702a5b6d317db6a9981f36c4560f9147fba	2026-12-16 14:53:28.166575-03	20240821120816_bot_id_integration_session	\N	\N	2026-12-16 14:53:28.161956-03	1
43fdde39-1792-4a18-a3e0-bc010b19b1c4	e31947e6c709ee3a62504980ae9ab1ffbfd9faf0cf9ac389cfd6435734c49902	2026-12-16 14:53:28.173194-03	20240821171327_add_generic_bot_table	\N	\N	2026-12-16 14:53:28.167064-03	1
34e42bed-b142-496d-8190-1e21191761a5	18dde8e48c49a97f33f5b789ccd919326253c26d43af72c77f6b13d4285ffba8	2026-12-16 14:53:28.182788-03	20240821194524_add_flowise_table	\N	\N	2026-12-16 14:53:28.173939-03	1
dd1b479e-a5f1-4e4e-a1de-18817f2d732f	0148a09e0e5eedafe5c5169c6351201a5c70ebaa853456693d75a7b82a851dbe	2026-12-16 14:53:28.18424-03	20240824161333_add_type_on_integration_sessions	\N	\N	2026-12-16 14:53:28.183154-03	1
c54ca435-accd-40fc-9574-4cd90ff6e482	710e7ee3aabf07aa6ee9bf2865c09f75d461efa5724dd83f5a6f324ea1e5e47c	2026-12-16 14:53:28.203729-03	20240825130616_change_to_evolution_bot	\N	\N	2026-12-16 14:53:28.184883-03	1
18ff8504-91b8-40bb-9e69-912006df56da	0a6034359b1cf68820e829d31402032eed0f77586fb1ee590a98f5a6c3e15847	2026-12-16 14:53:28.279937-03	20250514232744_add_n8n_table	\N	\N	2026-12-16 14:53:28.269091-03	1
275ea3d6-700c-4b48-8edb-ad7f594afc9b	d03a8a31df36eb0a07e80cd2a149b6d826e69bb2cb21fbe69943ae5ffba672ad	2026-12-16 14:53:28.208046-03	20240828140837_add_is_on_whatsapp_table	\N	\N	2026-12-16 14:53:28.20425-03	1
df1ff129-3457-498e-927c-613d5827eb67	e927e00343b622bee7dab1b9b5c9fdd95007bfaf9d705ec52db9ecb05fb3d078	2026-12-16 14:53:28.210078-03	20240828141556_remove_name_column_from_on_whatsapp_table	\N	\N	2026-12-16 14:53:28.208511-03	1
31cb4656-2ddc-431b-ab70-c246a98f458f	cf00d8ef2c28cf94aea51e7e2a80ddd65474a4f6c1113abc65dea6cc194c1a57	2026-12-16 14:53:28.215158-03	20240830193533_changed_table_case	\N	\N	2026-12-16 14:53:28.21052-03	1
0481f2f0-977f-418a-9881-a05e0ba13d8d	f9ddf352b22e52a1f466d40df95da7bd6f4bf51310c07911d9c990f720e1fe81	2026-12-16 14:53:28.291469-03	20250515211815_add_evoai_table	\N	\N	2026-12-16 14:53:28.280504-03	1
add8728b-78c6-4b40-baee-4538078b5f6c	1cc60b9c38db62b694f753e2ee4c155e95c66815b5800f6ddb6f7cddec23b1ad	2026-12-16 14:53:28.217761-03	20240906202019_add_headers_on_webhook_config	\N	\N	2026-12-16 14:53:28.215806-03	1
ef7d5d7d-40ea-4f9f-96e2-d090039daf41	7dff7227c1e013127210ab4f77b91dc24eae14bcd07f21fb27aaa2fa82b23865	2026-12-16 14:53:28.220417-03	20241001180457_add_message_status	\N	\N	2026-12-16 14:53:28.218439-03	1
07e4e5f7-5049-4ce7-a20e-abe3a6aa1c6e	07449acbac59175f82670f34664c1dcea4d34f9a1710f19bd3396e26868db09e	2026-12-16 14:53:28.228196-03	20241006130306_alter_status_on_message_table	\N	\N	2026-12-16 14:53:28.220983-03	1
9bc1fb1c-303b-4cb0-b84b-7b76cef85f94	7a03627d41844a016b28b4194e36eea0e52cd24be0061535fecba4ccbd0e72f4	2026-12-16 14:53:28.294021-03	20250516012152_remove_unique_atribute_for_file_name_in_media	\N	\N	2026-12-16 14:53:28.292178-03	1
41bef5aa-0dab-4a99-beec-0ce51ae4644d	7e9a7c45f05285e9fea38ccfa4266790a099107605299d81c309e689c06494ef	2026-12-16 14:53:28.232125-03	20241007164026_add_unread_messages_on_chat_table	\N	\N	2026-12-16 14:53:28.228865-03	1
936bc00b-a324-4ab8-b0c4-3ef8863bb154	7e3e4686eb8009cbf0f71e8606a442b1c2862673dbc654b3f36f39a36efcb586	2026-12-16 14:53:28.242854-03	20241011085129_create_pusher_table	\N	\N	2026-12-16 14:53:28.233082-03	1
53072c25-4994-409e-a267-3aee39f1539f	270e1e51c7b9d24c0e68708ad167cb5748d591fd194ad422486574a0e83c0b79	2026-12-16 14:53:28.252494-03	20241011100803_split_messages_and_time_per_char_integrations	\N	\N	2026-12-16 14:53:28.243428-03	1
1eb62349-3705-4a0d-8018-b0a56aa8735e	3fca4961d4e7fa8e1a99e3ec6b072d235bec706b7463ab699887be1084e3b656	2026-12-16 14:53:28.298851-03	20250612155048_add_coluns_trypebot_tables	\N	\N	2026-12-16 14:53:28.294487-03	1
4ed7e5bb-2d45-41a9-a8d1-6b82c9604747	e82282df963a32556a9c8cd5fd908dd5810d4c35f0d7765ab9e844ebad1106a2	2026-12-16 14:53:28.259382-03	20241017144950_create_index	\N	\N	2026-12-16 14:53:28.253282-03	1
b968a857-e713-47cb-9209-b4d321d044a9	668e44d3cd8caafa8f60f89805e9f80587c1c69b4d52a21dfc79f4b615125b1c	2026-12-16 14:53:28.261987-03	20250116001415_add_wavoip_token_to_settings_table	\N	\N	2026-12-16 14:53:28.259823-03	1
b161327e-d3a1-4eaf-95ea-6ae524210e15	17983175f27c61a0ee6aaa42c94d665cabb7e904ee91c33f867c657512210e1a	2026-12-16 14:53:28.268488-03	20250225180031_add_nats_integration	\N	\N	2026-12-16 14:53:28.262731-03	1
d42f456c-d001-44ec-b6cd-fe6af9dec29e	36a19fe7711b98d02b450aedb2de8802b5e2e635a1e530cbc42f1d184e89bec3	2026-12-16 14:53:28.301688-03	20250613143000_add_lid_column_to_is_onwhatsapp	\N	\N	2026-12-16 14:53:28.299609-03	1
0dae0b71-f858-4c37-bd1a-cb86fab0bfcb	2b9d50b837a154ee3a74284c130b21fbe10ecddc1159cb29dac74c4ba4cb6a5f	2026-12-16 14:53:28.308388-03	20250918182355_add_kafka_integration	\N	\N	2026-12-16 14:53:28.302561-03	1
a2130bfe-481e-4f1c-9e98-f9deed90d350	84053d218d69e85953f7533bbfced9171e762c02c88ab944aaaa75b17f18e161	2026-12-16 14:53:28.312887-03	20251122003044_add_chat_instance_remotejid_unique	\N	\N	2026-12-16 14:53:28.30897-03	1
\.


--
-- Name: Chat Chat_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Chat"
    ADD CONSTRAINT "Chat_pkey" PRIMARY KEY (id);


--
-- Name: Chatwoot Chatwoot_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Chatwoot"
    ADD CONSTRAINT "Chatwoot_pkey" PRIMARY KEY (id);


--
-- Name: Contact Contact_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Contact"
    ADD CONSTRAINT "Contact_pkey" PRIMARY KEY (id);


--
-- Name: DifySetting DifySetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."DifySetting"
    ADD CONSTRAINT "DifySetting_pkey" PRIMARY KEY (id);


--
-- Name: Dify Dify_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Dify"
    ADD CONSTRAINT "Dify_pkey" PRIMARY KEY (id);


--
-- Name: EvoaiSetting EvoaiSetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvoaiSetting"
    ADD CONSTRAINT "EvoaiSetting_pkey" PRIMARY KEY (id);


--
-- Name: Evoai Evoai_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Evoai"
    ADD CONSTRAINT "Evoai_pkey" PRIMARY KEY (id);


--
-- Name: EvolutionBotSetting EvolutionBotSetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvolutionBotSetting"
    ADD CONSTRAINT "EvolutionBotSetting_pkey" PRIMARY KEY (id);


--
-- Name: EvolutionBot EvolutionBot_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvolutionBot"
    ADD CONSTRAINT "EvolutionBot_pkey" PRIMARY KEY (id);


--
-- Name: FlowiseSetting FlowiseSetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."FlowiseSetting"
    ADD CONSTRAINT "FlowiseSetting_pkey" PRIMARY KEY (id);


--
-- Name: Flowise Flowise_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Flowise"
    ADD CONSTRAINT "Flowise_pkey" PRIMARY KEY (id);


--
-- Name: Instance Instance_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Instance"
    ADD CONSTRAINT "Instance_pkey" PRIMARY KEY (id);


--
-- Name: IntegrationSession IntegrationSession_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."IntegrationSession"
    ADD CONSTRAINT "IntegrationSession_pkey" PRIMARY KEY (id);


--
-- Name: IsOnWhatsapp IsOnWhatsapp_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."IsOnWhatsapp"
    ADD CONSTRAINT "IsOnWhatsapp_pkey" PRIMARY KEY (id);


--
-- Name: Kafka Kafka_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Kafka"
    ADD CONSTRAINT "Kafka_pkey" PRIMARY KEY (id);


--
-- Name: Label Label_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Label"
    ADD CONSTRAINT "Label_pkey" PRIMARY KEY (id);


--
-- Name: Media Media_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Media"
    ADD CONSTRAINT "Media_pkey" PRIMARY KEY (id);


--
-- Name: MessageUpdate MessageUpdate_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."MessageUpdate"
    ADD CONSTRAINT "MessageUpdate_pkey" PRIMARY KEY (id);


--
-- Name: Message Message_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Message"
    ADD CONSTRAINT "Message_pkey" PRIMARY KEY (id);


--
-- Name: N8nSetting N8nSetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."N8nSetting"
    ADD CONSTRAINT "N8nSetting_pkey" PRIMARY KEY (id);


--
-- Name: N8n N8n_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."N8n"
    ADD CONSTRAINT "N8n_pkey" PRIMARY KEY (id);


--
-- Name: Nats Nats_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Nats"
    ADD CONSTRAINT "Nats_pkey" PRIMARY KEY (id);


--
-- Name: OpenaiBot OpenaiBot_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiBot"
    ADD CONSTRAINT "OpenaiBot_pkey" PRIMARY KEY (id);


--
-- Name: OpenaiCreds OpenaiCreds_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiCreds"
    ADD CONSTRAINT "OpenaiCreds_pkey" PRIMARY KEY (id);


--
-- Name: OpenaiSetting OpenaiSetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_pkey" PRIMARY KEY (id);


--
-- Name: Proxy Proxy_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Proxy"
    ADD CONSTRAINT "Proxy_pkey" PRIMARY KEY (id);


--
-- Name: Pusher Pusher_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Pusher"
    ADD CONSTRAINT "Pusher_pkey" PRIMARY KEY (id);


--
-- Name: Rabbitmq Rabbitmq_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Rabbitmq"
    ADD CONSTRAINT "Rabbitmq_pkey" PRIMARY KEY (id);


--
-- Name: Session Session_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Session"
    ADD CONSTRAINT "Session_pkey" PRIMARY KEY (id);


--
-- Name: Setting Setting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Setting"
    ADD CONSTRAINT "Setting_pkey" PRIMARY KEY (id);


--
-- Name: Sqs Sqs_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Sqs"
    ADD CONSTRAINT "Sqs_pkey" PRIMARY KEY (id);


--
-- Name: Template Template_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Template"
    ADD CONSTRAINT "Template_pkey" PRIMARY KEY (id);


--
-- Name: TypebotSetting TypebotSetting_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."TypebotSetting"
    ADD CONSTRAINT "TypebotSetting_pkey" PRIMARY KEY (id);


--
-- Name: Typebot Typebot_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Typebot"
    ADD CONSTRAINT "Typebot_pkey" PRIMARY KEY (id);


--
-- Name: Webhook Webhook_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Webhook"
    ADD CONSTRAINT "Webhook_pkey" PRIMARY KEY (id);


--
-- Name: Websocket Websocket_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Websocket"
    ADD CONSTRAINT "Websocket_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: Chat_instanceId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Chat_instanceId_idx" ON evolution_api."Chat" USING btree ("instanceId");


--
-- Name: Chat_instanceId_remoteJid_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Chat_instanceId_remoteJid_key" ON evolution_api."Chat" USING btree ("instanceId", "remoteJid");


--
-- Name: Chat_remoteJid_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Chat_remoteJid_idx" ON evolution_api."Chat" USING btree ("remoteJid");


--
-- Name: Chatwoot_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Chatwoot_instanceId_key" ON evolution_api."Chatwoot" USING btree ("instanceId");


--
-- Name: Contact_instanceId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Contact_instanceId_idx" ON evolution_api."Contact" USING btree ("instanceId");


--
-- Name: Contact_remoteJid_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Contact_remoteJid_idx" ON evolution_api."Contact" USING btree ("remoteJid");


--
-- Name: Contact_remoteJid_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Contact_remoteJid_instanceId_key" ON evolution_api."Contact" USING btree ("remoteJid", "instanceId");


--
-- Name: DifySetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "DifySetting_instanceId_key" ON evolution_api."DifySetting" USING btree ("instanceId");


--
-- Name: EvoaiSetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "EvoaiSetting_instanceId_key" ON evolution_api."EvoaiSetting" USING btree ("instanceId");


--
-- Name: EvolutionBotSetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "EvolutionBotSetting_instanceId_key" ON evolution_api."EvolutionBotSetting" USING btree ("instanceId");


--
-- Name: FlowiseSetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "FlowiseSetting_instanceId_key" ON evolution_api."FlowiseSetting" USING btree ("instanceId");


--
-- Name: Instance_name_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Instance_name_key" ON evolution_api."Instance" USING btree (name);


--
-- Name: IsOnWhatsapp_remoteJid_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "IsOnWhatsapp_remoteJid_key" ON evolution_api."IsOnWhatsapp" USING btree ("remoteJid");


--
-- Name: Kafka_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Kafka_instanceId_key" ON evolution_api."Kafka" USING btree ("instanceId");


--
-- Name: Label_labelId_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Label_labelId_instanceId_key" ON evolution_api."Label" USING btree ("labelId", "instanceId");


--
-- Name: Media_messageId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Media_messageId_key" ON evolution_api."Media" USING btree ("messageId");


--
-- Name: MessageUpdate_instanceId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "MessageUpdate_instanceId_idx" ON evolution_api."MessageUpdate" USING btree ("instanceId");


--
-- Name: MessageUpdate_messageId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "MessageUpdate_messageId_idx" ON evolution_api."MessageUpdate" USING btree ("messageId");


--
-- Name: Message_instanceId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Message_instanceId_idx" ON evolution_api."Message" USING btree ("instanceId");


--
-- Name: N8nSetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "N8nSetting_instanceId_key" ON evolution_api."N8nSetting" USING btree ("instanceId");


--
-- Name: Nats_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Nats_instanceId_key" ON evolution_api."Nats" USING btree ("instanceId");


--
-- Name: OpenaiCreds_apiKey_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "OpenaiCreds_apiKey_key" ON evolution_api."OpenaiCreds" USING btree ("apiKey");


--
-- Name: OpenaiCreds_name_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "OpenaiCreds_name_key" ON evolution_api."OpenaiCreds" USING btree (name);


--
-- Name: OpenaiSetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "OpenaiSetting_instanceId_key" ON evolution_api."OpenaiSetting" USING btree ("instanceId");


--
-- Name: OpenaiSetting_openaiCredsId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "OpenaiSetting_openaiCredsId_key" ON evolution_api."OpenaiSetting" USING btree ("openaiCredsId");


--
-- Name: Proxy_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Proxy_instanceId_key" ON evolution_api."Proxy" USING btree ("instanceId");


--
-- Name: Pusher_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Pusher_instanceId_key" ON evolution_api."Pusher" USING btree ("instanceId");


--
-- Name: Rabbitmq_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Rabbitmq_instanceId_key" ON evolution_api."Rabbitmq" USING btree ("instanceId");


--
-- Name: Session_sessionId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Session_sessionId_key" ON evolution_api."Session" USING btree ("sessionId");


--
-- Name: Setting_instanceId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Setting_instanceId_idx" ON evolution_api."Setting" USING btree ("instanceId");


--
-- Name: Setting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Setting_instanceId_key" ON evolution_api."Setting" USING btree ("instanceId");


--
-- Name: Sqs_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Sqs_instanceId_key" ON evolution_api."Sqs" USING btree ("instanceId");


--
-- Name: Template_name_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Template_name_key" ON evolution_api."Template" USING btree (name);


--
-- Name: Template_templateId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Template_templateId_key" ON evolution_api."Template" USING btree ("templateId");


--
-- Name: TypebotSetting_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "TypebotSetting_instanceId_key" ON evolution_api."TypebotSetting" USING btree ("instanceId");


--
-- Name: Webhook_instanceId_idx; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE INDEX "Webhook_instanceId_idx" ON evolution_api."Webhook" USING btree ("instanceId");


--
-- Name: Webhook_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Webhook_instanceId_key" ON evolution_api."Webhook" USING btree ("instanceId");


--
-- Name: Websocket_instanceId_key; Type: INDEX; Schema: evolution_api; Owner: assistant
--

CREATE UNIQUE INDEX "Websocket_instanceId_key" ON evolution_api."Websocket" USING btree ("instanceId");


--
-- Name: Chat Chat_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Chat"
    ADD CONSTRAINT "Chat_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Chatwoot Chatwoot_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Chatwoot"
    ADD CONSTRAINT "Chatwoot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Contact Contact_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Contact"
    ADD CONSTRAINT "Contact_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: DifySetting DifySetting_difyIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."DifySetting"
    ADD CONSTRAINT "DifySetting_difyIdFallback_fkey" FOREIGN KEY ("difyIdFallback") REFERENCES evolution_api."Dify"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: DifySetting DifySetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."DifySetting"
    ADD CONSTRAINT "DifySetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Dify Dify_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Dify"
    ADD CONSTRAINT "Dify_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EvoaiSetting EvoaiSetting_evoaiIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvoaiSetting"
    ADD CONSTRAINT "EvoaiSetting_evoaiIdFallback_fkey" FOREIGN KEY ("evoaiIdFallback") REFERENCES evolution_api."Evoai"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: EvoaiSetting EvoaiSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvoaiSetting"
    ADD CONSTRAINT "EvoaiSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Evoai Evoai_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Evoai"
    ADD CONSTRAINT "Evoai_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EvolutionBotSetting EvolutionBotSetting_botIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvolutionBotSetting"
    ADD CONSTRAINT "EvolutionBotSetting_botIdFallback_fkey" FOREIGN KEY ("botIdFallback") REFERENCES evolution_api."EvolutionBot"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: EvolutionBotSetting EvolutionBotSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvolutionBotSetting"
    ADD CONSTRAINT "EvolutionBotSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EvolutionBot EvolutionBot_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."EvolutionBot"
    ADD CONSTRAINT "EvolutionBot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: FlowiseSetting FlowiseSetting_flowiseIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."FlowiseSetting"
    ADD CONSTRAINT "FlowiseSetting_flowiseIdFallback_fkey" FOREIGN KEY ("flowiseIdFallback") REFERENCES evolution_api."Flowise"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: FlowiseSetting FlowiseSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."FlowiseSetting"
    ADD CONSTRAINT "FlowiseSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Flowise Flowise_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Flowise"
    ADD CONSTRAINT "Flowise_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: IntegrationSession IntegrationSession_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."IntegrationSession"
    ADD CONSTRAINT "IntegrationSession_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Kafka Kafka_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Kafka"
    ADD CONSTRAINT "Kafka_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Label Label_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Label"
    ADD CONSTRAINT "Label_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Media Media_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Media"
    ADD CONSTRAINT "Media_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Media Media_messageId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Media"
    ADD CONSTRAINT "Media_messageId_fkey" FOREIGN KEY ("messageId") REFERENCES evolution_api."Message"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: MessageUpdate MessageUpdate_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."MessageUpdate"
    ADD CONSTRAINT "MessageUpdate_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: MessageUpdate MessageUpdate_messageId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."MessageUpdate"
    ADD CONSTRAINT "MessageUpdate_messageId_fkey" FOREIGN KEY ("messageId") REFERENCES evolution_api."Message"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Message Message_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Message"
    ADD CONSTRAINT "Message_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Message Message_sessionId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Message"
    ADD CONSTRAINT "Message_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES evolution_api."IntegrationSession"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: N8nSetting N8nSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."N8nSetting"
    ADD CONSTRAINT "N8nSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: N8nSetting N8nSetting_n8nIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."N8nSetting"
    ADD CONSTRAINT "N8nSetting_n8nIdFallback_fkey" FOREIGN KEY ("n8nIdFallback") REFERENCES evolution_api."N8n"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: N8n N8n_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."N8n"
    ADD CONSTRAINT "N8n_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Nats Nats_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Nats"
    ADD CONSTRAINT "Nats_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiBot OpenaiBot_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiBot"
    ADD CONSTRAINT "OpenaiBot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiBot OpenaiBot_openaiCredsId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiBot"
    ADD CONSTRAINT "OpenaiBot_openaiCredsId_fkey" FOREIGN KEY ("openaiCredsId") REFERENCES evolution_api."OpenaiCreds"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiCreds OpenaiCreds_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiCreds"
    ADD CONSTRAINT "OpenaiCreds_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiSetting OpenaiSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpenaiSetting OpenaiSetting_openaiCredsId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_openaiCredsId_fkey" FOREIGN KEY ("openaiCredsId") REFERENCES evolution_api."OpenaiCreds"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OpenaiSetting OpenaiSetting_openaiIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."OpenaiSetting"
    ADD CONSTRAINT "OpenaiSetting_openaiIdFallback_fkey" FOREIGN KEY ("openaiIdFallback") REFERENCES evolution_api."OpenaiBot"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Proxy Proxy_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Proxy"
    ADD CONSTRAINT "Proxy_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Pusher Pusher_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Pusher"
    ADD CONSTRAINT "Pusher_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Rabbitmq Rabbitmq_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Rabbitmq"
    ADD CONSTRAINT "Rabbitmq_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Session Session_sessionId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Session"
    ADD CONSTRAINT "Session_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Setting Setting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Setting"
    ADD CONSTRAINT "Setting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Sqs Sqs_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Sqs"
    ADD CONSTRAINT "Sqs_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Template Template_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Template"
    ADD CONSTRAINT "Template_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TypebotSetting TypebotSetting_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."TypebotSetting"
    ADD CONSTRAINT "TypebotSetting_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TypebotSetting TypebotSetting_typebotIdFallback_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."TypebotSetting"
    ADD CONSTRAINT "TypebotSetting_typebotIdFallback_fkey" FOREIGN KEY ("typebotIdFallback") REFERENCES evolution_api."Typebot"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Typebot Typebot_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Typebot"
    ADD CONSTRAINT "Typebot_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Webhook Webhook_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Webhook"
    ADD CONSTRAINT "Webhook_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Websocket Websocket_instanceId_fkey; Type: FK CONSTRAINT; Schema: evolution_api; Owner: assistant
--

ALTER TABLE ONLY evolution_api."Websocket"
    ADD CONSTRAINT "Websocket_instanceId_fkey" FOREIGN KEY ("instanceId") REFERENCES evolution_api."Instance"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Jmq2raNDkPkUPAsNDfufRxk06xRPcpDqAjugeywx3OyjkLchsH7kyS7OA9bM0iZ

