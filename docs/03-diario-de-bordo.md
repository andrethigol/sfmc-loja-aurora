# Diário de Bordo

Registro do que pratiquei, dos problemas que encontrei e de como resolvi. Entradas mais recentes primeiro.

---

## 2026-11-30 — Bulk API 2.0: carga em massa de contas

**Objetivo:** importar 500 contas no Salesforce via Bulk API 2.0 com o Postman (desafio Trailhead).

**Fluxo da Bulk API 2.0**

| Passo | Método | Endpoint | Resultado esperado |
| --- | --- | --- | --- |
| 1. Criar o job | POST | `/jobs/ingest` | `200 OK`, `state: Open` |
| 2. Enviar o CSV | PUT | `/jobs/ingest/{jobId}/batches` | `201 Created` |
| 3. Fechar o job | PATCH | `/jobs/ingest/{jobId}` com `{"state":"UploadComplete"}` | Processamento começa |
| 4. Acompanhar | GET | `/jobs/ingest/{jobId}` | `state: JobComplete` |

**Problemas e soluções**

| Sintoma | Causa | Solução |
| --- | --- | --- |
| `404 NOT_FOUND` no upload | Variável `{{_jobId}}` com ID errado | Usar o ID retornado pelo Create job |
| Job com `state: Failed` e 0 registros | `LineEnding is invalid on user data. Current LineEnding setting is CRLF` | O arquivo usa **LF**; criar o job com `"lineEnding": "LF"` |
| `401` em uma requisição isolada | Requisição com *Bearer Token* próprio em vez de herdar da coleção | Auth Type = **Inherit auth from parent** |

**Aprendizado:** o job só processa depois de fechado (`UploadComplete`). A configuração do arquivo (delimitador, quebra de linha) precisa bater com o arquivo real. É a mesma lógica da **Import Activity** do Marketing Cloud, que também exige definir delimitador e formato.

---

## 2026-11-27 — Conectando o Postman ao Salesforce (OAuth 2.0)

**Objetivo:** chamar a REST API do Salesforce com a coleção oficial do Postman.

**O que foi preciso**

1. Criar um **External Client App** na org, com callback `https://oauth.pstmn.io/v1/callback` e escopo `api`.
2. Preencher as variáveis da coleção: `clientId`, `clientSecret`, `url` e `_endpoint` (My Domain da org, terminando em `my.salesforce.com`).
3. Gerar o token em **Authorization → Get New Access Token**.

**Diagnóstico pelo código HTTP**

| Erro | O que significa |
| --- | --- |
| `Couldn't resolve host` | A URL está errada ou a variável do endpoint está vazia — a requisição nem saiu |
| `401 INVALID_SESSION_ID` | Chegou no Salesforce, mas sem token válido (ausente ou expirado) |
| `401 INVALID_AUTH_HEADER` | O cabeçalho de autorização foi enviado com valor inválido |
| `Authentication failed` no OAuth | Client ID/Secret ausentes ou app não configurado |

**Aprendizado:** ler o erro em camadas — rede, autenticação, autorização, dados — economiza muito tempo. Também criei a conta *Blackbeards Coconut Milk Emporium* via `POST /sobjects/Account`.

---

## 2026-11-26 — Fase 0

- Plano de estudos de 24 semanas definido.
- Repositório criado com a estrutura do projeto Loja Aurora.
- Primeira decisão de arquitetura registrada: [ADR-0001 — Subscriber Key](adr/0001-subscriber-key.md).
