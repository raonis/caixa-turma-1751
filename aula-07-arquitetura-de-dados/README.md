# Aula 7 · Segunda, 07/12/2026

## Arquitetura de dados

> **Problema gerador:** Como começar a arquitetar meus dados?

**Slides:** [slides-aula-07.pdf](slides-aula-07.pdf)

**Leitura de apoio (material da Ada):** 11_ArquiteturaDados.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 22, 23, 24

**Código dos exemplos:** [exemplos/aula07-08-etl-java](exemplos/aula07-08-etl-java)

### Tópicos

- Por que pensar os dados de forma lógica e coesa; LGPD
- Ciclo de vida do dado
- Atores: produtores e consumidores
- Componentes: coleta/ingestão, processamento (ETL x ELT) e armazenamento
- Metadados

### Prática em Java

ETL em Java puro (records + streams) lendo o CSV bruto de vendas: limpeza, padronização e pseudonimização de nomes (LGPD), sem banco (--dry-run).

## Exercícios

### 1. ETL de vendas em Java (Extract + Transform)

1. Rode java EtlVendas.java --dry-run e explique por que o pedido 2 foi descartado.
2. Identifique no código o produtor, o processamento e onde ficaria o armazenamento.
3. Proponha quais metadados o ETL deveria registrar (linhas lidas, descartadas, data, origem).

```java
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.time.LocalDate;
import java.util.List;

public class EtlVendas {

    record Venda(int id, String cliente, String produto,
                 BigDecimal valor, LocalDate data, String status) {}

    public static void main(String[] args) throws Exception {
        boolean dryRun = args.length > 0 && args[0].equals("--dry-run");

        // EXTRACT: lê o arquivo bruto do "Data Lake"
        List<String> linhas = Files.readAllLines(Path.of("datalake/vendas_brutas.csv"));

        // TRANSFORM: limpa, padroniza e protege dados pessoais
        List<Venda> vendas = linhas.stream()
                .skip(1)                                    // cabeçalho
                .map(l -> l.split(",", -1))
                .filter(c -> !vazio(c[3]) && !vazio(c[5])) // descarta valor/status nulos
                .map(c -> new Venda(
                        (int) Double.parseDouble(c[0].trim()),  // "1.0" -> 1
                        mascarar(c[1].trim()),                  // LGPD
                        c[2].trim(),
                        new BigDecimal(c[3].trim()),
                        LocalDate.parse(c[4].trim().substring(0, 10)),
                        c[5].trim().toUpperCase()))
                .toList();

        System.out.println("Linhas brutas: " + (linhas.size() - 1) + " | válidas: " + vendas.size());
        vendas.forEach(System.out::println);
        if (dryRun) return;

        // LOAD: grava no "Data Warehouse" (PostgreSQL)
        String sql = "INSERT INTO fato_vendas VALUES (?,?,?,?,?,?) ON CONFLICT (id_pedido) DO NOTHING";
        try (Connection cn = DriverManager.getConnection(
                     "jdbc:postgresql://localhost:5432/dw", "dw", "dw");
             PreparedStatement ps = cn.prepareStatement(sql)) {
            for (Venda v : vendas) {
                ps.setInt(1, v.id());
                ps.setString(2, v.cliente());
                ps.setString(3, v.produto());
                ps.setBigDecimal(4, v.valor());
                ps.setObject(5, v.data());
                ps.setString(6, v.status());
                ps.addBatch();
            }
            System.out.println("Carregadas no DW: " + ps.executeBatch().length);
        }
    }

    static boolean vazio(String s) {
        return s == null || s.isBlank() || s.trim().equalsIgnoreCase("NULL");
    }

    // Pseudonimização simples: "Maria Silva" -> "M*** S***"
    static String mascarar(String nome) {
        StringBuilder sb = new StringBuilder();
        for (String parte : nome.split("\\s+")) {
            if (!sb.isEmpty()) sb.append(' ');
            sb.append(parte.charAt(0)).append("***");
        }
        return sb.toString();
    }
}
```

### 2. Diagrama de atores e componentes (exercício do planejamento)

1. Em duplas: desenhe a arquitetura de alto nível, com atores e componentes, para uma instituição bancária que quer usar os dados do extrato para construir um dashboard financeiro para seus clientes.


## Dinâmica: Troca de dados sujos

*Grupos · 20 min*

Cada grupo adiciona 5 linhas "sujas" ao vendas_brutas.csv (valor com vírgula, data em dd/mm/aaaa, status em minúsculas, nome vazio, linha duplicada) e entrega para outro grupo, que precisa adaptar o ETL. Fechamento: em quais casos valeria ELT (carregar cru e tratar no destino)? Onde a máscara de LGPD deveria acontecer?

## Exemplos mostrados nos slides

### Processamento em Java: Extract + Transform

Records + streams sobre o CSV bruto (produtor: sistema de vendas):

```
record Venda(int id, String cliente, String produto,
             BigDecimal valor, LocalDate data, String status) {}

List<Venda> vendas = Files.readAllLines(Path.of("datalake/vendas_brutas.csv"))
    .stream().skip(1)
    .map(l -> l.split(",", -1))
    .filter(c -> !vazio(c[3]) && !vazio(c[5]))   // descarta NULL
    .map(c -> new Venda(
        (int) Double.parseDouble(c[0]),          // "1.0" -> 1
        mascarar(c[1]),                          // LGPD: "M*** S***"
        c[2].trim(),
        new BigDecimal(c[3].trim()),
        LocalDate.parse(c[4].substring(0, 10)),
        c[5].trim().toUpperCase()))
    .toList();
```

### Rodando o ETL sem banco

java EtlVendas.java --dry-run

```
Linhas brutas: 3 | válidas: 2
Venda[id=1, cliente=M*** S***, produto=Camiseta Azul,
      valor=79.99, data=2023-01-02, status=PAGO]
Venda[id=3, cliente=A*** C***, produto=Camiseta Azul,
      valor=79.9, data=2023-01-03, status=PAGO]

# Perguntas para a turma:
# - Por que o pedido 2 sumiu? Deveria sumir ou ir para quarentena?
# - Onde guardar o metadado "linhas descartadas"?
# - A máscara de LGPD deveria acontecer aqui (ETL) ou no destino (ELT)?
```

---

← [Aula 6](../aula-06-cloud/README.md) · [Início](../README.md) · [Aula 8](../aula-08-dw-data-lake-data-mart/README.md) →
