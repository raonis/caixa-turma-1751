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
