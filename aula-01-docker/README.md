# Aula 1 · Segunda, 23/11/2026

## Virtualização, conteinerização e Docker

> **Problema gerador:** O que é virtualização/conteinerização e quais problemas elas resolvem?

**Slides:** [slides-aula-01-parte-1.pdf](slides-aula-01-parte-1.pdf), [slides-aula-01-parte-2.pdf](slides-aula-01-parte-2.pdf)

**Leitura de apoio (material da Ada):** 00_Introdução.md, 01_Docker.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 01, 02, 03, 04, 05, 06

**Código dos exemplos:** [exemplos/aula01-jvm-em-conteiner](exemplos/aula01-jvm-em-conteiner), [exemplos/aula01-hello-java](exemplos/aula01-hello-java)

### Tópicos

- Linha do tempo: máquinas virtuais, hypervisor, LXC, namespaces e cgroups
- Docker: imagens, contêineres, Docker Hub e "na minha máquina funciona"
- Comandos básicos (run, ps, logs, stop, rm, build, tag, push) e Dockerfile
- Boas práticas no uso de Docker para desenvolvimento e produção

### Prática em Java

Rodar Java 17 e 21 lado a lado sem instalar JDK, ver a JVM respeitar os cgroups e criar a primeira imagem Java (JDK → multi-stage JRE).

## Exercícios

### 1. Java 17 x Java 21 sem instalar nada

1. Abra um jshell com eclipse-temurin:17-jdk e outro com eclipse-temurin:21-jdk.
2. Nas duas, execute System.getProperty("java.version") e Thread.ofVirtual().start(...).join().
3. Rode com --cpus=1 -m 256m e consulte availableProcessors() e maxMemory(). Relacione com cgroups.

```bash
# Aula 1 - A JVM dentro do contêiner (nenhum JDK instalado na máquina!)

# 1) Duas versões de Java lado a lado
docker run -it --rm eclipse-temurin:17-jdk jshell
docker run -it --rm eclipse-temurin:21-jdk jshell

# Dentro do jshell, teste nas duas versões:
#   System.getProperty("java.version")
#   Thread.ofVirtual().start(() -> System.out.println("Thread virtual!")).join()
#   -> funciona no 21; no 17 dá erro "cannot find symbol"
#   /exit

# 2) A JVM respeita os limites do contêiner (cgroups)
docker run -it --rm --cpus=1 -m 256m eclipse-temurin:21-jdk jshell
#   Runtime.getRuntime().availableProcessors()
#   Runtime.getRuntime().maxMemory() / 1024 / 1024
# Compare com o mesmo comando SEM --cpus e -m.
```

### 2. Minha primeira imagem Java

1. Crie App.java e o Dockerfile; faça o build como <seu-usuario>/hello-java:1.0 e acesse com curl.
2. Crie a versão multi-stage (2.0) e compare o tamanho das imagens com docker images.
3. Rode com -e PORT=9090 e explique a diferença entre EXPOSE e -p.
4. Publique as duas tags no Docker Hub (a imagem 2.0 será usada nas Aulas 3 e 4).

```java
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
```

### 3. Para casa: desafio dos 3 Apaches

1. Suba apache01, apache02 e apache03 com a imagem httpd em portas diferentes e personalize a index de cada um com docker cp.


## Dinâmica: "Na minha máquina funciona" + perguntas-chave

*Roda de conversa + grupos de 3–4 · 25 min*

Abertura com perguntas instigadoras: cada aluno conta, em 1 minuto, um problema real de ambiente (versão de Java, variável de ambiente, banco local) e a turma decide se o Docker resolveria. No fim da aula, em grupos: o que é um contêiner? Diferença entre imagem e contêiner? Tudo no Docker Hub é confiável? Por que a imagem com JRE ficou menor? Use o exemplo do planejamento: uma loja de cestas personalizadas que recebe 10x mais acessos no Dia das Mães.

## Exemplos mostrados nos slides

### Java em contêiner

Duas versões do Java, nenhum JDK instalado na máquina:

```
docker run -it --rm eclipse-temurin:17-jdk jshell
docker run -it --rm eclipse-temurin:21-jdk jshell

jshell> System.getProperty("java.version")
jshell> Thread.ofVirtual()
   ...>   .start(() -> System.out.println("virtual!"))
   ...>   .join()
// Java 21: funciona | Java 17: cannot find symbol
jshell> /exit
```

### A JVM e os cgroups

A JVM lê os limites do contêiner para dimensionar threads e heap:

```
docker run -it --rm --cpus=1 -m 256m eclipse-temurin:21-jdk jshell

jshell> Runtime.getRuntime().availableProcessors()
$1 ==> 1
jshell> Runtime.getRuntime().maxMemory() / 1024 / 1024
// heap máximo calculado a partir dos 256 MB

# Compare rodando SEM --cpus e -m
```

### Hello Java em contêiner

Servidor HTTP só com o JDK (com.sun.net.httpserver):

```
HttpServer server = HttpServer.create(
        new InetSocketAddress(porta), 0);
server.createContext("/", troca -> {
    byte[] corpo = ("Olá! Respondido pelo contêiner "
            + host + "\n").getBytes(UTF_8);
    troca.sendResponseHeaders(200, corpo.length);
    try (var os = troca.getResponseBody()) {
        os.write(corpo);
    }
});
server.start();
```

### Dockerfile: JDK x multi-stage

Compile com JDK, rode só com JRE – compare com docker images:

```
# v1 - roda o código-fonte com o JDK
FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY App.java .
CMD ["java", "App.java"]

# v2 - multi-stage: compila com JDK, roda com JRE
FROM eclipse-temurin:21-jdk AS build
WORKDIR /src
COPY App.java .
RUN javac App.java

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /src/App.class .
CMD ["java", "App"]
```

### Boas práticas com Docker (Java)

O que muda entre "funciona" e "pronto para produção":

```
# 1. Imagem base oficial e versão fixa (nada de :latest)
FROM eclipse-temurin:21-jre
# 2. Multi-stage: o JDK e o Maven ficam fora da imagem final
# 3. Não rode como root
RUN useradd -r app
USER app
# 4. .dockerignore: target/, .git/, *.log
# 5. Um processo por contêiner; logs no stdout
# 6. Configuração por variável de ambiente (-e PORT=9090)
# 7. Nunca coloque senhas na imagem
```

### Exercício: publique sua imagem

Troque <seu-usuario> pelo seu usuário do Docker Hub:

```
# Troque <seu-usuario> pelo seu usuário do Docker Hub
docker build -t <seu-usuario>/hello-java:1.0 .
docker build -f Dockerfile.multistage -t <seu-usuario>/hello-java:2.0 .
docker images | grep hello-java          # compare os tamanhos!

docker run -d -p 8080:8080 --name hello <seu-usuario>/hello-java:2.0
curl localhost:8080
docker run -d -e PORT=9090 -p 9090:9090 --name hello9090 <seu-usuario>/hello-java:2.0
curl localhost:9090

docker login
docker push <seu-usuario>/hello-java:1.0
docker push <seu-usuario>/hello-java:2.0
```

---

[Início](../README.md) · [Aula 2](../aula-02-servidores/README.md) →
