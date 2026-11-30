# Aula 3 · Sexta, 27/11/2026

## Apache, Nginx e proxy reverso

> **Problema gerador:** Apache ou Nginx: qual o melhor servidor para cada caso?

**Slides:** [slides-aula-03.pdf](slides-aula-03.pdf)

**Leitura de apoio (material da Ada):** 04_Apache.md, 05_Nginx.md, 06_ProxyReverso.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 09, 10, 13

**Código dos exemplos:** [exemplos/aula03-nginx-balanceador](exemplos/aula03-nginx-balanceador)

### Tópicos

- Apache: MPMs, módulos, .htaccess e casos de uso
- Nginx: modelo event-driven, C10K e casos de uso
- Proxy reverso e balanceamento de carga (round robin, least_conn, ip_hash)

### Prática em Java

Três instâncias da imagem hello-java atrás de um Nginx: ver o round robin acontecer, derrubar uma instância ao vivo e ler o X-Forwarded-For no Java.

## Exercícios

### 1. Apache e Nginx no Docker

1. Suba um httpd e um nginx em portas diferentes e veja o conteúdo no navegador (prática do planejamento).


### 2. Balanceador com 3 instâncias Java

1. Crie a rede lab-proxy e suba app1, app2 e app3 com a imagem hello-java:2.0.
2. Suba o Nginx montando o nginx.conf e faça 6 requisições: qual host respondeu cada uma?
3. Derrube app2 e repita. Depois troque para least_conn e ip_hash e compare.

```nginx
upstream app_java {
    # Round Robin é o padrão. Experimente descomentar:
    # least_conn;
    # ip_hash;
    server app1:8080;
    server app2:8080;
    server app3:8080;
}

server {
    listen 80;

    location / {
        proxy_pass http://app_java;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

### 3. Desafio Java: quem é o cliente?

1. Altere o App.java para imprimir também o cabeçalho X-Forwarded-For (troca.getRequestHeaders().getFirst("X-Forwarded-For")).
2. Explique por que, sem esse cabeçalho, a aplicação só enxergaria o IP do proxy.


### 4. Atividade em dupla

1. Duas imagens personalizadas no Docker Hub + um proxy reverso (também imagem personalizada) roteando para as duas. Desenhe o fluxo da requisição.


### 5. Extra para o Projeto Final: Docker Compose

1. Estude a pasta extra-movieflix-compose: Spring Boot + PostgreSQL + Nginx em um único compose.yaml. É a base recomendada para o Projeto Final.


## Dinâmica: Debate Apache x Nginx + balanceador humano

*Dois grupos + turma toda · 25 min*

Debate do planejamento: um grupo defende o Apache, outro o Nginx, para três casos (hospedagem compartilhada com WordPress, API com milhares de conexões, proxy na frente de microsserviços). Em seguida, simulação: três voluntários são servidores, um é o Nginx e os demais enviam "requisições" no chat; um servidor fica "lento" e a turma escolhe a estratégia de balanceamento. Por fim, desenham juntos o proxy e reproduzem com os contêineres.

## Exemplos mostrados nos slides

### Java atrás do Nginx

upstream com três instâncias da imagem hello-java:

```
upstream app_java {
    # Round Robin é o padrão. Experimente descomentar:
    # least_conn;
    # ip_hash;
    server app1:8080;
    server app2:8080;
    server app3:8080;
}

server {
    listen 80;

    location / {
        proxy_pass http://app_java;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

### Mão na massa: balanceando

Observe o host mudar e o failover:

```
docker network create lab-proxy
for i in 1 2 3; do
  docker run -d --name app$i --network lab-proxy \
    <user>/hello-java:2.0
done
docker run -d --name proxy --network lab-proxy -p 8080:80 \
  -v "$PWD/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:1.27

for i in $(seq 1 6); do curl -s localhost:8080; done
docker stop app2   # e repita o curl
```

---

← [Aula 2](../aula-02-servidores/README.md) · [Início](../README.md) · [Aula 4](../aula-04-dns/README.md) →
