# Aula 5 · Quarta, 02/12/2026

## CI/CD, controle de versão e ciclo de vida das aplicações

> **Problema gerador:** O que geramos de valor para a empresa usando pipelines de CI/CD?

**Slides:** [slides-aula-05.pdf](slides-aula-05.pdf)

**Leitura de apoio (material da Ada):** 08_ConceitosCICD.md, 09_CiclodasAplicacoes.md

**Exercícios oficiais:** [exercicios.md](exercicios.md) – questões 16, 17, 18

**Código dos exemplos:** [exemplos/aula05-ci-cd](exemplos/aula05-ci-cd)

### Tópicos

- Controle de versão e organização de repositórios (branches, Pull Requests)
- Integração contínua x entrega/implantação contínua; ferramentas (Jenkins, GitLab CI, GitHub Actions, Azure DevOps)
- Ciclo de vida das aplicações (ALM): governança, desenvolvimento e operações
- Apresentação do enunciado do Projeto Final

### Prática em Java

Pipeline completo para o hello-spring: JUnit com Maven, build da imagem, smoke test no /actuator/health e push para o Docker Hub, com branch protegida.

## Exercícios

### 1. Pipeline Java no GitHub Actions

1. Suba o projeto hello-spring para um repositório no GitHub com o teste JUnit.
2. Crie os secrets DOCKERHUB_USER e DOCKERHUB_TOKEN.
3. Adicione o workflow em .github/workflows/ci-cd.yml e acompanhe a aba Actions.
4. Ative a proteção da branch main exigindo o check verde.

```yaml
name: ci-cd

on:
  push:
    branches: [main]
  pull_request:

env:
  IMAGEM: ${{ secrets.DOCKERHUB_USER }}/hello-spring

jobs:
  build-test-push:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '21'
          cache: maven

      - name: Testes (JUnit)
        run: mvn -B verify

      - name: Build da imagem
        run: docker build -t $IMAGEM:${{ github.sha }} -t $IMAGEM:latest .

      - name: Smoke test - a aplicação sobe e responde?
        run: |
          docker run -d -p 8080:8080 --name app $IMAGEM:${{ github.sha }}
          for i in $(seq 1 30); do
            curl -sf localhost:8080/actuator/health && exit 0
            sleep 2
          done
          docker logs app
          exit 1

      - name: Login no Docker Hub
        if: github.ref == 'refs/heads/main'
        uses: docker/login-action@v3
        with:
          username: ${{ secrets.DOCKERHUB_USER }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}

      - name: Push
        if: github.ref == 'refs/heads/main'
        run: docker push --all-tags $IMAGEM
```

### 2. Teste JUnit

```java
package com.ada.hello;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class HelloControllerTest {

    @Test
    void deveResponderMensagemPadrao() {
        var resposta = new HelloController().hello();
        assertEquals("Olá do Spring Boot", resposta.get("mensagem"));
    }
}
```

### 3. Pesquisa individual

1. Encontre um fórum, blog ou documentação sobre CI/CD que você seguiria (ex.: docs do GitHub Actions, comunidade DevOps) e compartilhe no canal da turma com uma frase do que aprendeu.


## Dinâmica: Quebre o build do colega + proposta para a empresa

*Duplas, depois grupos · 35 min*

Em duplas, cada aluno abre um Pull Request no repositório do colega com uma "sabotagem" (teste que falha, Dockerfile com erro, porta errada); o dono diagnostica só pelos logs do Actions. Depois, em grupos (discussão do planejamento): como vocês sugeririam implantar CI/CD na empresa onde trabalham? Quais etapas, ferramentas e qual valor mostrar para a gestão (tempo de entrega, menos falhas em produção)?

## Exemplos mostrados nos slides

### Controle de versão no fluxo

Trunk-based com Pull Requests protegidos:

```
git switch -c feature/avaliacoes
# ... código + teste JUnit ...
git commit -m "feat: endpoint de avaliações"
git push -u origin feature/avaliacoes
# abre Pull Request -> Actions roda mvn verify + build
# revisão + check verde -> merge na main
# main -> push da imagem no Docker Hub (CD)

# Branch protection: exigir o check "build-test-push"
```

### Teste JUnit

O pipeline só segue se o mvn verify passar:

```
package com.ada.hello;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class HelloControllerTest {

    @Test
    void deveResponderMensagemPadrao() {
        var resposta = new HelloController().hello();
        assertEquals("Olá do Spring Boot", resposta.get("mensagem"));
    }
}
```

### Workflow Java (1/2)

.github/workflows/ci-cd.yml

```
on:
  push: { branches: [main] }
  pull_request:
env:
  IMAGEM: ${{ secrets.DOCKERHUB_USER }}/hello-spring
jobs:
  build-test-push:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '21'
          cache: maven
      - name: Testes (JUnit)
        run: mvn -B verify
```

### Workflow Java (2/2)

Build, smoke test e push (só na main):

```
      - name: Build da imagem
        run: docker build -t $IMAGEM:${{ github.sha }} -t $IMAGEM:latest .
      - name: Smoke test
        run: |
          docker run -d -p 8080:8080 --name app $IMAGEM:${{ github.sha }}
          for i in $(seq 1 30); do
            curl -sf localhost:8080/actuator/health && exit 0
            sleep 2
          done
          docker logs app; exit 1
      - uses: docker/login-action@v3
        if: github.ref == 'refs/heads/main'
        with:
          username: ${{ secrets.DOCKERHUB_USER }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}
      - run: docker push --all-tags $IMAGEM
        if: github.ref == 'refs/heads/main'
```

### Projeto Final – MovieFlix

Tudo que construímos vira o projeto:

```
Aula 1    Dockerfile Java multi-stage
Aula 2    Spring Boot (servidor embutido)
Aula 3    Nginx como proxy reverso
Aula 4    Domínio / hosts (opcional: DuckDNS)
Aula 5    GitHub Actions: teste -> build -> push
Aula 6    (opcional) deploy na nuvem
Aula 7-8  ETL Java: Data Lake -> DW -> Data Mart
Extra     Spring Boot + PostgreSQL com Docker Compose

Entrega: 25/12/2026 (sexta-feira) às 23:59
E-mail: raoni@srelabs.cloud
Assunto: Nome completo + Projeto final
```

---

← [Aula 4](../aula-04-dns/README.md) · [Início](../README.md) · [Aula 6](../aula-06-cloud/README.md) →
