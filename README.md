# Loja Aurora — Arquitetura de Referência em Salesforce Marketing Cloud

Projeto de portfólio que simula a implementação do **Salesforce Marketing Cloud Engagement (SFMC)** para um e-commerce de moda fictício, do levantamento de requisitos até a arquitetura de integração.

> Todos os dados, nomes e cenários deste repositório são fictícios. A "Loja Aurora" não é uma empresa real.

## O desafio de negócio

A Loja Aurora quer:

1. **Aumentar a recompra** de clientes que compraram uma vez e não voltaram.
2. **Reduzir carrinhos abandonados** com uma jornada de recuperação.
3. **Dar boas-vindas** a novos cadastros com uma sequência personalizada.
4. **Respeitar a LGPD**, com registro de consentimento e central de preferências.

Os dados de clientes estão no **Salesforce CRM** e os pedidos na **plataforma de e-commerce**.

## O que este repositório contém

| Pasta | Conteúdo | Fase |
| --- | --- | --- |
| [`docs/`](docs/) | Requisitos, arquitetura, glossário, decisões (ADRs) e [diário de bordo](docs/03-diario-de-bordo.md) | 1 a 5 |
| [`diagramas/`](diagramas/) | Modelo de dados e arquitetura de integração (Mermaid) | 2 e 4 |
| [`sql/`](sql/) | Queries de segmentação para Automation Studio | 2 |
| [`ampscript/`](ampscript/) | Templates de e-mail com personalização | 3 |
| [`cloudpages/`](cloudpages/) | Central de preferências com consentimento | 3 |
| [`api/`](api/) | Coleção Postman: autenticação, Data Extensions e eventos de jornada | 3 e 4 |
| [`dados-ficticios/`](dados-ficticios/) | CSVs de exemplo para importação e testes | 2 |

## Arquitetura em alto nível

```mermaid
flowchart LR
    CRM[Salesforce CRM<br/>Contas e Leads] -- Marketing Cloud Connect --> SDE[(Synchronized<br/>Data Extensions)]
    ECOM[E-commerce<br/>Pedidos e Carrinho] -- SFTP diário --> IMP[Import Activity]
    ECOM -- REST API em tempo real --> EVT[Journey Entry Event]
    IMP --> DE[(Data Extensions<br/>Pedidos / Itens / Produtos)]
    SDE --> SQL[Automation Studio<br/>Query Activities]
    DE --> SQL
    SQL --> SEG[(DEs de Segmento)]
    SEG --> JB[Journey Builder]
    EVT --> JB
    JB --> EMAIL[E-mails com AMPscript]
    CP[CloudPage<br/>Central de Preferências] --> CONS[(DE Consentimento)]
    CONS --> SQL
```

## Jornadas planejadas

| Jornada | Entrada | Objetivo |
| --- | --- | --- |
| Boas-vindas | Novo contato com opt-in | Primeira compra em 30 dias |
| Carrinho abandonado | Evento via API (carrinho sem pedido em 1 h) | Converter o carrinho |
| Reativação | Segmento SQL: sem compra há 90 dias | Recompra |

## Status do projeto

- [x] Fase 0 — Estrutura do repositório e plano
- [ ] Fase 1 — Glossário e templates de e-mail
- [x] Prática extra — REST API e Bulk API 2.0 do Salesforce com Postman ([diário](docs/03-diario-de-bordo.md))
- [ ] Fase 2 — Modelo de dados, queries SQL e desenho das jornadas
- [ ] Fase 3 — AMPscript, CloudPage e coleção de APIs
- [ ] Fase 4 — Arquitetura de integração e ADRs
- [ ] Fase 5 — Documento final de arquitetura e demo

## Tecnologias e conceitos

Journey Builder · Automation Studio · Email Studio · Content Builder · Contact Builder · Data Extensions · CloudPages · SQL (T-SQL) · AMPscript · SSJS · REST e SOAP API · Marketing Cloud Connect · LGPD

## Autor

**Andre Lira** ([@andrethigol](https://github.com/andrethigol)) — em formação para Arquiteto de Soluções Salesforce Marketing Cloud.
Acompanhe a jornada no LinkedIn.
