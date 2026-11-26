/*
  Segmento: contatos que abriram algum e-mail nos últimos 30 dias,
  excluindo quem está descadastrado no All Subscribers.
  Usa Data Views do sistema: _Open e _Subscribers
  Destino: DE Segmento_Engajados30  (ação: Overwrite)
*/
SELECT DISTINCT
    o.SubscriberKey,
    c.EmailAddress,
    c.PrimeiroNome
FROM _Open o
INNER JOIN Clientes c
    ON c.SubscriberKey = o.SubscriberKey
INNER JOIN _Subscribers s
    ON s.SubscriberKey = o.SubscriberKey
WHERE o.EventDate >= DATEADD(DAY, -30, GETDATE())
  AND o.IsUnique = 1
  AND s.Status = 'active'
