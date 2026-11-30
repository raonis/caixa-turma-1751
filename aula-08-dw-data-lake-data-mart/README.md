# Aula 8 · Quarta, 09/12/2026

## Data Warehouse, Data Lake e Data Mart

> **Problema gerador:** Como podemos responder problemas de negócio com dados?

**Slides:** [slides-aula-08.pdf](slides-aula-08.pdf)

**Leitura de apoio (material da Ada):** 12_DataWarehouse.md, 13_DataLake.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 25, 26, 27, 28, 29, 30

**Código dos exemplos:** [aula-07-arquitetura-de-dados/exemplos/aula07-08-etl-java](../aula-07-arquitetura-de-dados/exemplos/aula07-08-etl-java) (mesmo ETL da Aula 7)

### Tópicos

- Data Warehouse: OLAP x OLTP, camadas raw, metadados e dados agregados
- Data Marts e como se encaixam no Data Warehouse
- Data Lake: características, camadas (raw, staging, curated) e riscos
- Data Lakehouse (leitura complementar)

### Prática em Java

Completar o ETL: carga em lote via JDBC no PostgreSQL (Data Warehouse), Data Mart como VIEW e consultas analíticas; organizar o Data Lake em camadas.

## Exercícios

### 1. Carga no Data Warehouse

1. Suba o PostgreSQL "dw" e crie a tabela fato e a view do Data Mart (dw.sql).
2. Baixe o driver JDBC e rode a carga completa; consulte mart_vendas_por_produto.
3. Rode a carga de novo: o que o ON CONFLICT evita?

```sql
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
```

### 2. Diagrama de Data Warehouse para a área financeira (exercício do planejamento)

1. Em duplas ou trios: apresente o diagrama de um Data Warehouse para a área financeira de uma empresa, com produtores e estruturas de processamento, camadas do DW (raw, metadados, dados agregados) e os Data Marts que respondem às perguntas da área financeira.


## Dinâmica: Data Lake ao vivo

*Turma toda · 20 min*

O professor monta um diagrama base com um tema diferente do exercício (ex.: uma rede de academias). Em seguida, a turma cria ao vivo o schema de um Data Lake, sugerindo que tipos de dado entram em cada camada (CSV de vendas, logs, fotos, áudios de atendimento) e quais Data Marts sairiam dali.

## Exemplos mostrados nos slides

### Carga no Data Warehouse (Java + JDBC)

JDBC em lote, idempotente com ON CONFLICT:

```
String sql = "INSERT INTO fato_vendas VALUES (?,?,?,?,?,?) "
           + "ON CONFLICT (id_pedido) DO NOTHING";
try (Connection cn = DriverManager.getConnection(
         "jdbc:postgresql://localhost:5432/dw", "dw", "dw");
     PreparedStatement ps = cn.prepareStatement(sql)) {
    for (Venda v : vendas) {
        ps.setInt(1, v.id());
        ps.setString(2, v.cliente());
        // ... demais colunas
        ps.addBatch();
    }
    ps.executeBatch();
}

// java -cp postgresql.jar EtlVendas.java
```

### Do DW ao Data Mart

A view é a visão de negócio do time Comercial:

```
CREATE VIEW mart_vendas_por_produto AS
SELECT produto,
       COUNT(*)   AS pedidos,
       SUM(valor) AS receita,
       AVG(valor) AS ticket_medio
FROM fato_vendas
WHERE status = 'PAGO'
GROUP BY produto;

SELECT * FROM mart_vendas_por_produto
ORDER BY receita DESC;
```

### Data Lake: camadas na prática

Estrutura de pastas criada ao vivo com a turma:

```
datalake/
├── raw/        vendas_brutas.csv, logs/, imagens/   (como chegou)
├── staging/    vendas_limpas.parquet                (padronizado)
└── curated/    vendas_por_produto.parquet           (pronto p/ consumo)

# O ETL em Java lê de raw/, grava em staging/
# O Data Warehouse carrega de staging/ ou curated/
# Metadados: quem gerou, quando, quantas linhas, schema
```

---

← [Aula 7](../aula-07-arquitetura-de-dados/README.md) · [Início](../README.md) · [Aula 9](../aula-09-revisao/README.md) →
