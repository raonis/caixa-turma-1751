import com.sun.net.httpserver.HttpServer;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;

public class App {
    public static void main(String[] args) throws Exception {
        int porta = Integer.parseInt(System.getenv().getOrDefault("PORT", "8080"));
        String host = System.getenv().getOrDefault("HOSTNAME", "local");

        HttpServer server = HttpServer.create(new InetSocketAddress(porta), 0);
        server.createContext("/", troca -> {
            byte[] corpo = ("Olá! Respondido pelo contêiner " + host + "\n")
                    .getBytes(StandardCharsets.UTF_8);
            troca.getResponseHeaders().add("Content-Type", "text/plain; charset=utf-8");
            troca.sendResponseHeaders(200, corpo.length);
            try (OutputStream os = troca.getResponseBody()) {
                os.write(corpo);
            }
        });
        server.start();
        System.out.println("Ouvindo na porta " + porta);
    }
}
