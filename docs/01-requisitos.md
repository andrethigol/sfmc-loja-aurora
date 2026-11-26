# Documento de Requisitos — Loja Aurora

> Fase 1 e 5 do plano. Preencha conforme avança; os exemplos já preenchidos servem de modelo.

## 1. Contexto

| Item | Descrição |
| --- | --- |
| Cliente | Loja Aurora (fictícia) — e-commerce de moda |
| Patrocinador | Diretoria de Marketing |
| Sistemas atuais | Salesforce Sales Cloud (clientes), plataforma de e-commerce (pedidos) |
| Volume estimado | 500 mil contatos, 20 mil pedidos/mês |

## 2. Requisitos de negócio

| ID | Requisito | Indicador de sucesso |
| --- | --- | --- |
| RN-01 | Aumentar a recompra de clientes inativos | +10% de recompra em 6 meses |
| RN-02 | Recuperar carrinhos abandonados | Taxa de recuperação acima de 8% |
| RN-03 | Engajar novos cadastros | Primeira compra em até 30 dias |
| RN-04 | Cumprir a LGPD | 100% dos envios com base legal registrada |

## 3. Requisitos funcionais (user stories)

| ID | Como... | Quero... | Para... | Critério de aceite |
| --- | --- | --- | --- | --- |
| RF-01 | analista de marketing | enviar uma sequência de boas-vindas | apresentar a marca | 3 e-mails em 7 dias; sai da jornada se comprar |
| RF-02 | analista de marketing | receber clientes com carrinho abandonado na jornada | recuperar a venda | Entrada até 1 h após o abandono |
| RF-03 | cliente | escolher os temas que quero receber | controlar minhas comunicações | Preferências salvas e respeitadas no próximo envio |
| RF-04 | | | | |

## 4. Requisitos técnicos e não funcionais

| ID | Requisito | Observação |
| --- | --- | --- |
| RT-01 | Subscriber Key = Id do Contato no CRM | Evita duplicidade entre canais |
| RT-02 | Queries com execução abaixo de 30 min | Limite do Automation Studio |
| RT-03 | Autenticação de API via OAuth 2.0 Server-to-Server | Installed Package com escopo mínimo |
| RT-04 | Retenção de dados de carrinho: 90 dias | Data Retention Policy na DE |
| RT-05 | | |

## 5. Fora de escopo

- SMS e Push (fase futura)
- Publicidade (Advertising Studio)

## 6. Perguntas em aberto

- [ ] Qual o identificador único do cliente no e-commerce?
- [ ] Qual a frequência máxima de e-mails por semana por contato?
