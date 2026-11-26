/*
  Segmento: clientes de alto valor (gasto acima de R$ 1.000 nos últimos 12 meses)
  Destino:  DE Segmento_AltoValor  (ação: Overwrite)
*/
SELECT
    c.SubscriberKey,
    c.EmailAddress,
    c.PrimeiroNome,
    SUM(p.ValorTotal) AS GastoUltimos12Meses
FROM Clientes c
INNER JOIN Pedidos p
    ON p.SubscriberKey = c.SubscriberKey
WHERE p.Status = 'Concluido'
  AND p.DataPedido >= DATEADD(MONTH, -12, GETDATE())
GROUP BY
    c.SubscriberKey,
    c.EmailAddress,
    c.PrimeiroNome
HAVING SUM(p.ValorTotal) > 1000
