# Queries SQL — Automation Studio

O SFMC usa **T-SQL (SQL Server)** nas Query Activities, só com `SELECT`. O resultado é gravado numa Data Extension de destino com a ação **Overwrite**, **Update** ou **Append**.

| Arquivo | Objetivo | Conceito praticado |
| --- | --- | --- |
| `01-clientes-inativos-90-dias.sql` | Segmento de reativação | JOIN, GROUP BY, HAVING, DATEADD |
| `02-clientes-alto-valor.sql` | Segmento VIP | SUM, filtro de período |
| `03-deduplicar-importacao.sql` | Limpeza de dados | ROW_NUMBER, PARTITION BY |
| `04-engajados-30-dias.sql` | Segmento de engajados | Data Views (_Open, _Subscribers) |

Meta da Fase 2: chegar a 10 queries comentadas.

## Boas práticas

- Limite de execução de **30 minutos** por query.
- Evite `SELECT *`: a DE de destino precisa ter os mesmos campos.
- Data Views guardam cerca de **6 meses** de histórico.
- Teste localmente no SQL Server Express com os CSVs de [`dados-ficticios/`](../dados-ficticios/).
