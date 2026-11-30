# Aula 2 · Quarta, 25/11/2026

## Arquitetura de servidores, servidores de aplicação e web

> **Problema gerador:** Quais as diferenças entre servidores "comuns" e servidores de aplicação e web?

**Slides:** [slides-aula-02.pdf](slides-aula-02.pdf)

**Leitura de apoio (material da Ada):** 02_ArquiteturadeServidores.md, 03_ServidoresAplicacaoEWeb.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 07, 08, 11, 12

**Código dos exemplos:** [exemplos/aula02-tomcat](exemplos/aula02-tomcat), [exemplos/aula02-hello-spring](exemplos/aula02-hello-spring)

### Tópicos

- Arquiteturas monolíticas e de microsserviços
- Servidor de aplicação (WildFly, WebLogic, Tomcat) x servidor web (Apache, Nginx)
- Servidor embutido no Spring Boot
- Escalabilidade e manutenção em cada abordagem

### Prática em Java

O mesmo domínio em dois formatos: JSP no Tomcat (servidor de aplicação) e Spring Boot com Tomcat embutido; montar com a turma o MovieFlix monolítico e em microsserviços.

## Exercícios

### 1. Tomcat em contêiner (sem build)

1. Crie ROOT/index.jsp e o Dockerfile baseado em tomcat:10.1-jdk21-temurin.
2. Suba na porta 8080 e recarregue a página: o ID da sessão muda? Por quê?

```dockerfile
FROM tomcat:10.1-jdk21-temurin
RUN rm -rf /usr/local/tomcat/webapps/ROOT
COPY ROOT/ /usr/local/tomcat/webapps/ROOT/
EXPOSE 8080

<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<body>
  <h1>Olá do Tomcat!</h1>
  <p>Servidor: <%= application.getServerInfo() %></p>
  <p>Java: <%= System.getProperty("java.version") %></p>
  <p>Hora: <%= new java.util.Date() %></p>
  <p>ID da sessão: <%= session.getId() %></p>
</body>
</html>
```

### 2. Spring Boot com servidor embutido

1. Gere o projeto no start.spring.io (Java 21, Maven, Spring Web + Actuator, pacote com.ada.hello).
2. Adicione o HelloController e o Dockerfile multi-stage com Maven.
3. Compare as duas imagens: tamanho, tempo de subida (docker logs) e onde fica o servidor HTTP.

```java
package com.ada.hello;

import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("/")
    public Map<String, String> hello() {
        return Map.of(
                "mensagem", "Olá do Spring Boot",
                "host", System.getenv().getOrDefault("HOSTNAME", "local"));
    }
}

// Dockerfile
# Etapa 1: build com Maven
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml .
RUN mvn -q -B dependency:go-offline
COPY src ./src
RUN mvn -q -B package -DskipTests

# Etapa 2: runtime só com JRE
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /src/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]
```

### 3. Casos de uso: aplicação ou web?

1. Para cada cenário, decida se usaria servidor web, servidor de aplicação ou ambos: site institucional estático; sistema bancário legado em Java EE; API Spring Boot com 1 milhão de acessos/dia; WordPress; portal com SSO corporativo.


### 4. Para casa: wiki do seu hobby

1. Crie uma imagem nginx ou apache com uma wiki sobre um hobby seu, publique no Docker Hub e traga o link na próxima aula.


## Dinâmica: Tribunal da arquitetura

*Desenho coletivo + 2 grupos + júri · 30 min*

Primeiro, a turma desenha junto (Miro/Excalidraw) o MovieFlix como monólito e como microsserviços. Depois, cenário: um banco com um monólito Java em WebLogic precisa lançar um app novo. Grupo A defende manter tudo no servidor de aplicação; grupo B defende microsserviços Spring Boot em contêiner. 5 min de preparação, 3 min de defesa, 2 min de réplica. O júri decide com base em escalabilidade, manutenção, custo e risco.

## Exemplos mostrados nos slides

### Monólito x microsserviços em Java

O mesmo domínio MovieFlix, duas arquiteturas:

```
MONÓLITO (um .war no WildFly/WebLogic)
  movieflix.war
   ├── catalogo   (filmes)
   ├── avaliacoes (notas)
   └── usuarios
  -> 1 deploy, 1 banco, escala tudo junto

MICROSSERVIÇOS (um Spring Boot por contêiner)
  catalogo-service   :8081  -> banco catalogo
  avaliacao-service  :8082  -> banco avaliacoes
  usuario-service    :8083  -> banco usuarios
  Nginx / API Gateway na frente
  -> deploys independentes, escala só o que precisa
```

### Java: servidor de aplicação

Tomcat como contêiner de servlets – sem build, só copiar o JSP:

```
FROM tomcat:10.1-jdk21-temurin
RUN rm -rf /usr/local/tomcat/webapps/ROOT
COPY ROOT/ /usr/local/tomcat/webapps/ROOT/
EXPOSE 8080

<%-- ROOT/index.jsp --%>
<h1>Olá do Tomcat!</h1>
<p>Servidor: <%= application.getServerInfo() %></p>
<p>Sessão: <%= session.getId() %></p>
```

### Java: servidor embutido

No Spring Boot o Tomcat vem dentro do .jar:

```
@RestController
public class HelloController {

    @GetMapping("/")
    public Map<String, String> hello() {
        return Map.of(
            "mensagem", "Olá do Spring Boot",
            "host", System.getenv()
                .getOrDefault("HOSTNAME", "local"));
    }
}

// docker run -p 8080:8080 <user>/hello-spring:1.0
```

### Dockerfile Spring Boot

Build com Maven, runtime com JRE:

```
# Etapa 1: build com Maven
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml .
RUN mvn -q -B dependency:go-offline
COPY src ./src
RUN mvn -q -B package -DskipTests

# Etapa 2: runtime só com JRE
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /src/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]
```

---

← [Aula 1](../aula-01-docker/README.md) · [Início](../README.md) · [Aula 3](../aula-03-apache-nginx-proxy/README.md) →
