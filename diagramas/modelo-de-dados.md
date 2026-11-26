# Modelo de Dados — Contact Builder

> Fase 2. Este é o ponto de partida; ajuste conforme estudar Data Designer e Attribute Groups.

```mermaid
erDiagram
    CLIENTES ||--o{ PEDIDOS : faz
    PEDIDOS ||--|{ ITENS_PEDIDO : contem
    PRODUTOS ||--o{ ITENS_PEDIDO : aparece_em
    CLIENTES ||--o{ CARRINHO : abandona
    CLIENTES ||--|| CONSENTIMENTO : tem

    CLIENTES {
        text SubscriberKey PK "Id do Contato no CRM (18)"
        email EmailAddress
        text PrimeiroNome
        text Cidade
        date DataCadastro
        text IdEcommerce
    }
    PEDIDOS {
        text IdPedido PK
        text SubscriberKey FK
        date DataPedido
        decimal ValorTotal
        text Status
    }
    ITENS_PEDIDO {
        text IdPedido PK
        text SKU PK
        number Quantidade
        decimal PrecoUnitario
    }
    PRODUTOS {
        text SKU PK
        text Nome
        text Categoria
        text UrlImagem
        text UrlProduto
    }
    CARRINHO {
        text IdCarrinho PK
        text SubscriberKey FK
        text SKU
        date DataAbandono
    }
    CONSENTIMENTO {
        text SubscriberKey PK
        boolean OptInEmail
        boolean Novidades
        boolean Promocoes
        date DataConsentimento
        text Origem
    }
```

## Data Extensions

| DE | Chave primária | Sendable? | Retenção | Origem |
| --- | --- | --- | --- | --- |
| Clientes | SubscriberKey | Sim | Sem expiração | MC Connect (sincronizada) |
| Pedidos | IdPedido | Não | 2 anos | Import via SFTP |
| ItensPedido | IdPedido + SKU | Não | 2 anos | Import via SFTP |
| Produtos | SKU | Não | Sem expiração | Import via SFTP |
| Carrinho | IdCarrinho | Sim | 90 dias | REST API |
| Consentimento | SubscriberKey | Não | Sem expiração | CloudPage |
