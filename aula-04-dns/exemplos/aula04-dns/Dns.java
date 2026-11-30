import java.net.InetAddress;

public class Dns {
    public static void main(String[] args) throws Exception {
        String host = args.length > 0 ? args[0] : "registro.br";
        long inicio = System.nanoTime();
        InetAddress[] enderecos = InetAddress.getAllByName(host);
        long ms = (System.nanoTime() - inicio) / 1_000_000;

        for (InetAddress a : enderecos) {
            System.out.println(host + " -> " + a.getHostAddress());
        }
        System.out.println("Resolvido em " + ms + " ms");
    }
}
