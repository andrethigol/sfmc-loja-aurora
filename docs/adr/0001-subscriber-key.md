# ADR-0001: Usar o Id do Contato do CRM como Subscriber Key

- **Status:** Aceita
- **Data:** 2026-11-26

## Contexto

O SFMC precisa de um identificador único por pessoa em todos os canais. Os clientes da Loja Aurora estão no Salesforce CRM, e o Marketing Cloud Connect será usado na integração. Usar o e-mail como chave causaria duplicidade quando o cliente troca de e-mail e impede o vínculo com o CRM.

## Opções consideradas

| Opção | Prós | Contras |
| --- | --- | --- |
| A. E-mail | Simples, já existe em todas as bases | Muda com o tempo; gera duplicidade; não liga ao CRM |
| B. Id do Contato/Lead do CRM | Estável; padrão do Marketing Cloud Connect; liga envios ao CRM | Leads convertidos exigem tratamento |
| C. Id do cliente no e-commerce | Disponível em tempo real | Não existe para leads; não é padrão do MC Connect |

## Decisão

Opção **B**: o Subscriber Key e o Contact Key serão o Id de 18 caracteres do Contato (ou Lead) no Salesforce CRM. O Id do e-commerce será guardado como atributo para fazer o JOIN com pedidos.

## Consequências

- Todo dado importado do e-commerce precisa do Id do CRM ou de uma tabela de-para.
- A conversão de Lead em Contato exige rotina para unificar o histórico.
- Relatórios de envio (Data Views) podem ser cruzados com o CRM sem transformação.
