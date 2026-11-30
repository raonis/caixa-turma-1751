# Aula 4 · Segunda, 30/11/2026

## DNS, domínios e certificados

> **Problema gerador:** Tendo o conteúdo e o servidor, como comprar um domínio e colocá-lo para funcionar?

**Slides:** [slides-aula-04.pdf](slides-aula-04.pdf)

**Leitura de apoio (material da Ada):** 07_DNS.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 14, 15

**Código dos exemplos:** [exemplos/aula04-dns](exemplos/aula04-dns)

### Tópicos

- Hierarquia do DNS: raiz, TLD, autoritativo e recursivo
- Domínios públicos e privados, registros (A, AAAA, CNAME, MX, TXT) e certificados de segurança
- Provedores e gestão de domínios (Registro.br, GoDaddy, Azure DNS, Route 53, Cloudflare)

### Prática em Java

Resolver nomes com InetAddress, provar que o arquivo hosts "vence" o DNS (prática do planejamento) e entender o cache de DNS da JVM.

## Exercícios

### 1. Arquivo hosts (prática do planejamento)

1. Adicione 127.0.0.1 movieflix.local ao arquivo hosts.
2. Rode Dns.java movieflix.local e acesse http://movieflix.local:8080 com o hello-java rodando.
3. Aponte um site conhecido para outro IP, abra no navegador e explique o resultado. Remova as linhas ao final.

```bash
# Aula 4 - DNS na prática

# 1) Resolvendo nomes com Java (JDK 21 instalado ou via contêiner)
java Dns.java registro.br
java Dns.java google.com
docker run --rm -v "$PWD:/src" -w /src eclipse-temurin:21-jdk java Dns.java registro.br

# 2) Prática do planejamento: o arquivo hosts manda primeiro
#    Linux/macOS: sudo nano /etc/hosts
#    Windows (Bloco de Notas como administrador): C:\Windows\System32\drivers\etc\hosts
#    Adicione a linha:
#      127.0.0.1   movieflix.local
java Dns.java movieflix.local          # -> 127.0.0.1 (a JVM usa o resolvedor do sistema)
curl http://movieflix.local:8080       # com o hello-java da Aula 1 rodando na porta 8080
#    Desafio: aponte um site conhecido para 127.0.0.1, abra no navegador e explique o resultado.
#    IMPORTANTE: remova as linhas ao final da aula.

# 3) Caminho completo da resolução (raiz -> .br -> autoritativo)
dig +trace registro.br                 # Windows: nslookup -type=NS registro.br

# 4) DNS interno do Docker: suba o compose do material extra (extra-movieflix-compose)
#    e resolva o nome "db" pela rede do projeto (confira o nome com: docker network ls)
docker run --rm --network extra-movieflix-compose_default \
  -v "$PWD:/src" -w /src eclipse-temurin:21-jdk java Dns.java db
```

### 2. Resolvendo nomes com Java

1. Rode Dns.java para registro.br e google.com. Quantos endereços voltam?
2. Compare com dig +trace (ou nslookup) e identifique raiz, TLD e autoritativo.

```java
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
```

### 3. Apontamento em um provedor

1. Crie um subdomínio gratuito no DuckDNS (ou em um provedor de sua escolha) apontando para um IP e confira a propagação. Útil para o Projeto Final.


## Dinâmica: Post-mortem do ataque à Dyn (2016)

*4 grupos com papéis · 30 min*

Cada grupo assume um papel: Dyn, empresa cliente (Twitter/Netflix), usuário final e time de segurança. Pesquisam o ataque e apresentam em 4 min: o que viram, o impacto e o que fariam diferente (DNS secundário, TTL, múltiplos provedores). Fechamento: debate sobre quais provedores usariam para o domínio da MovieFlix e por quê.

## Exemplos mostrados nos slides

### DNS com Java

InetAddress consulta o resolvedor do sistema:

```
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
```

### Prática: o arquivo hosts

O hosts é consultado antes do servidor DNS:

```
# Linux/macOS: sudo nano /etc/hosts
# Windows (admin): C:\Windows\System32\drivers\etc\hosts
127.0.0.1   movieflix.local

$ java Dns.java movieflix.local
movieflix.local -> 127.0.0.1

$ curl http://movieflix.local:8080
Olá! Respondido pelo contêiner 3f2a9c...

# Atenção: a JVM faz cache de DNS
# (networkaddress.cache.ttl, padrão 30 s)
# Remova a linha do hosts ao final da aula!
```

---

← [Aula 3](../aula-03-apache-nginx-proxy/README.md) · [Início](../README.md) · [Aula 5](../aula-05-ci-cd/README.md) →
