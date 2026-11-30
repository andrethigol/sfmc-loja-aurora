# Glossário SFMC

> Meta da Fase 1: 40 termos, escritos com as suas palavras. Os primeiros já estão como exemplo.

| Termo | O que é | Quando importa |
| --- | --- | --- |
| Business Unit (BU) | Divisão lógica de uma conta SFMC, com dados, conteúdo e usuários próprios | Empresas com marcas ou países diferentes |
| Subscriber Key | Identificador único do assinante em todos os canais | Definir no início do projeto; difícil de mudar depois |
| Contact Key | Identificador do contato no Contact Builder; normalmente igual ao Subscriber Key | Unificação de canais |
| All Subscribers | Lista mestre com o status de cada assinante de e-mail | Unsubscribe global |
| Data Extension (DE) | Tabela de dados do SFMC, com campos e chave primária definidos | Base de quase toda solução |
| Sendable DE | DE que pode ser usada como público de envio | Precisa de relacionamento com Subscriber Key |
| Publication List | Lista usada para controlar opt-out por tipo de comunicação | Central de preferências |
| Send Classification | Combina Sender Profile e Delivery Profile e define se o envio é comercial ou transacional | Compliance |
| OAuth 2.0 | Padrão de autorização em que o app recebe um token de acesso em vez de usar a senha do usuário | Toda integração por API (Salesforce e Marketing Cloud) |
| Access Token | Credencial temporária enviada no cabeçalho `Authorization: Bearer ...` | Expira; erros 401 costumam vir daqui |
| External Client App / Installed Package | App registrado na plataforma que fornece Client ID e Client Secret para integrações | No SFMC, o equivalente é o Installed Package |
| Bulk API 2.0 | API para carregar ou extrair grandes volumes de registros em jobs assíncronos | Cargas iniciais e migrações |
| Line Ending (CRLF / LF) | Tipo de quebra de linha de um arquivo: CRLF (Windows) ou LF (Linux/Mac) | Importações falham se a configuração não bater com o arquivo |
| Import Activity | Atividade do Automation Studio que carrega um arquivo do SFTP numa Data Extension | Integração por arquivo no SFMC |
| | | |
