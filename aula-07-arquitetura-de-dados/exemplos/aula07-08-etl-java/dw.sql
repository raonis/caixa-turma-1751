-- DATA WAREHOUSE: tabela fato com dados tratados
CREATE TABLE IF NOT EXISTS fato_vendas (
    id_pedido INT PRIMARY KEY,
    cliente   TEXT,
    produto   TEXT,
    valor     NUMERIC(10,2),
    data      DATE,
    status    TEXT
);

-- DATA MART: visão de negócio para o time Comercial
CREATE OR REPLACE VIEW mart_vendas_por_produto AS
SELECT produto,
       COUNT(*)   AS pedidos,
       SUM(valor) AS receita,
       AVG(valor) AS ticket_medio
FROM fato_vendas
WHERE status = 'PAGO'
GROUP BY produto;

-- Consulta analítica
SELECT * FROM mart_vendas_por_produto ORDER BY receita DESC;
