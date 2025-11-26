 GigaPizza - Sistema de Gestão de Pedidos e Entregas

1. Identificação do Projeto
**Nome do Projeto:** GigaPizza - Sistema de Gestão de Pedidos e Entregas para a Pizzaria.
2. Descrição do Minimundo

O sistema "GigaPizza" é uma solução digital projetada para automatizar e otimizar o processo de recebimento, produção e entrega de pedidos de uma pizzaria. Ele gerencia o cardápio (sabores, tamanhos, preços), o cadastro de clientes, a criação de pedidos (incluindo pizzas de múltiplos sabores e adicionais) e a alocação de entregadores. O propósito do projeto é fornecer um banco de dados relacional (Modelo Lógico Normalizado em 3FN) que suporte as operações essenciais do negócio.

3. Tecnologias Utilizadas
* **Banco de Dados:** MySQL (ou qualquer SGBD compatível com SQL padrão)
* **Linguagem:** SQL (DDL e DML)
* **Ferramenta de Modelagem/Execução:** MySQL Workbench
* **Versionamento:** Git / GitHub

4. Estrutura do Banco de Dados
O modelo lógico é composto por 7 tabelas normalizadas (3FN): `CLIENTE`, `ENDERECO`, `ENTREGADOR`, `SABOR`, `PEDIDO`, `ITEM_PEDIDO`, e a tabela associativa `PIZZA_SABOR`.

5. Instruções de Execução

Para replicar e testar o projeto, siga a ordem de execução dos scripts na pasta `scripts_sql/`:

1.  **Configuração Inicial:** Abra o MySQL Workbench e crie um novo esquema (database) chamado `gigapizza_db`.
2.  **Criação da Estrutura (DDL):** Execute o script `01_ddl_gigapizza.sql`.
    * *Resultado:* Cria todas as 7 tabelas e define as chaves primárias e estrangeiras.
3.  **Povoamento de Dados (DML - INSERT):** Execute o script `02_insert_data.sql`.
    * *Resultado:* Insere dados de clientes, sabores, entregadores e cria pedidos e seus itens.
4.  **Testes de Consultas (DML - SELECT):** Execute o script `03_select_queries.sql`.
    * *Resultado:* Demonstra a recuperação de dados complexos usando JOIN, GROUP BY e outras cláusulas.
5.  **Manipulação de Dados (DML - UPDATE/DELETE):** Execute o script `04_update_delete.sql`.
    * *Resultado:* Aplica alterações e exclusões controladas, testando a integridade do banco de dados.

6. Detalhe dos Scripts SQL

| Arquivo | Conteúdo | Objetivo Principal |
| :--- | :--- | :--- |
| `01_ddl_gigapizza.sql` | `CREATE TABLE` | Criação da estrutura lógica (7 tabelas), aplicando PKs e FKs (incluindo `ON DELETE CASCADE` para simplificar exclusões em cascata). |
| `02_insert_data.sql` | `INSERT INTO` | Povoamento de dados realista, respeitando a ordem de dependência das chaves estrangeiras. |
| `03_select_queries.sql` | `SELECT` | Consultas essenciais para a gestão (Ex: Clientes mais gastadores, Sabores mais vendidos, Pedidos pendentes). |
| `04_update_delete.sql` | `UPDATE`, `DELETE` | Demonstração de comandos de manipulação controlada (`WHERE`), garantindo a integridade dos dados. |