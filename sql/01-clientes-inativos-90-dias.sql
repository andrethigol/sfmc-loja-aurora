/*
  Segmento: clientes sem compra nos últimos 90 dias (Jornada de Reativação)
  Destino:  DE Segmento_Inativos90  (ação: Overwrite)
  Fase 2 do plano — Automation Studio > Query Activity
*/
SELECT
    c.SubscriberKey,
    c.EmailAddress,
    c.PrimeiroNome,
    MAX(p.DataPedido)  AS UltimaCompra,
    COUNT(p.IdPedido)  AS TotalPedidos
FROM Clientes c
INNER JOIN Pedidos p
    ON p.SubscriberKey = c.SubscriberKey
INNER JOIN Consentimento cs
    ON cs.SubscriberKey = c.SubscriberKey
WHERE p.Status = 'Concluido'
  AND cs.OptInEmail = 1
GROUP BY
    c.SubscriberKey,
    c.EmailAddress,
    c.PrimeiroNome
HAVING MAX(p.DataPedido) < DATEADD(DAY, -90, GETDATE())
