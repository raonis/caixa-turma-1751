# Aula 6 · Sexta, 04/12/2026

## Cloud computing

> **Problema gerador:** Cloud computing: o que são? Onde vivem? Do que se alimentam?

**Slides:** [slides-aula-06.pdf](slides-aula-06.pdf)

**Leitura de apoio (material da Ada):** 10_CloudComputing.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 19, 20, 21

**Código dos exemplos:** [exemplos/aula06-cloud](exemplos/aula06-cloud)

### Tópicos

- On-premises x nuvem; definição do NIST
- Modelos de serviço (IaaS, PaaS, SaaS) e de implantação (pública, privada, híbrida)
- AWS, Azure e GCP: serviços equivalentes
- Aplicação Java pronta para nuvem (12-factor)

### Prática em Java

Deixar o hello-spring pronto para nuvem e publicá-lo (demonstração) no Azure Container Apps ou Google Cloud Run a partir da imagem do Docker Hub.

## Exercícios

### 1. Java pronto para a nuvem

1. Ajuste o application.properties (porta por variável, graceful shutdown, probes).
2. Use -XX:MaxRAMPercentage=75 no ENTRYPOINT e explique a relação com os cgroups da Aula 1.
3. Acompanhe a demonstração de deploy e liste o que mudaria para o MovieFlix (banco gerenciado, segredos, DNS).

```properties
spring.application.name=hello
# Pronto para nuvem (Aula 6): porta vem do ambiente
server.port=${PORT:8080}
server.shutdown=graceful
management.endpoints.web.exposure.include=health,info
management.endpoint.health.probes.enabled=true
```

### 2. Mapa de serviços equivalentes

1. Monte uma tabela com o serviço equivalente em AWS, Azure e GCP para: VM, contêiner gerenciado, banco PostgreSQL gerenciado, armazenamento de objetos, DNS e Data Warehouse.


## Dinâmica: Pitch de nuvem para a MovieFlix

*4 grupos · 25 min*

Cada grupo recebe um modelo (on-premises, IaaS/VM, contêiner gerenciado, PaaS/serverless) e tem 10 min para montar um pitch de 3 min para o "CTO" (professor): custo estimado, esforço de operação, escala e riscos. A turma vota na melhor proposta – que vira referência para o README do Projeto Final.

## Exemplos mostrados nos slides

### Java pronto para a nuvem

Configuração vem do ambiente; desligamento sem perder requisições:

```
# application.properties
server.port=${PORT:8080}
server.shutdown=graceful
management.endpoint.health.probes.enabled=true

# Dockerfile - heap proporcional ao limite do contêiner
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75",
            "-jar", "app.jar"]
```

### Do Docker Hub para a nuvem

A mesma imagem gerada no pipeline da Aula 5:

```
# Azure Container Apps
az containerapp up --name hello-spring \
  --resource-group rg-aula-ada \
  --image docker.io/<user>/hello-spring:latest \
  --ingress external --target-port 8080

# Google Cloud Run
gcloud run deploy hello-spring \
  --image docker.io/<user>/hello-spring:latest \
  --region southamerica-east1 --allow-unauthenticated

# Não esqueça de apagar os recursos depois!
```

---

← [Aula 5](../aula-05-ci-cd/README.md) · [Início](../README.md) · [Aula 7](../aula-07-arquitetura-de-dados/README.md) →
