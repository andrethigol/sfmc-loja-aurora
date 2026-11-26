/*
  Deduplicação: mantém só o registro mais recente de cada cliente
  vindo de uma importação com duplicidades (DE Staging_Clientes).
  Destino: DE Clientes_Limpos  (ação: Update)
  Técnica: ROW_NUMBER() com PARTITION BY
*/
SELECT
    SubscriberKey,
    EmailAddress,
    PrimeiroNome,
    Cidade,
    DataAtualizacao
FROM (
    SELECT
        SubscriberKey,
        EmailAddress,
        PrimeiroNome,
        Cidade,
        DataAtualizacao,
        ROW_NUMBER() OVER (
            PARTITION BY SubscriberKey
            ORDER BY DataAtualizacao DESC
        ) AS Ordem
    FROM Staging_Clientes
    WHERE EmailAddress LIKE '%_@_%._%'
) x
WHERE x.Ordem = 1
