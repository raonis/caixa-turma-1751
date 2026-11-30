# Arquitetura de Serviços e Dados – Turma 1751

Material do módulo **Arquitetura de Serviços e Dados** (Ada), turma remota de 23/11 a 11/12/2026, com o professor Raoni Sortica. Os exemplos práticos são em **Java 21** (com Spring Boot), Docker e GitHub Actions.

## Estrutura do repositório

```
.
├── README.md                          este arquivo
├── aula-01-docker/                    uma pasta por dia de aula
│   ├── README.md                      roteiro da aula: tópicos, práticas e dinâmica
│   ├── exercicios.md                  exercícios de fixação
│   ├── slides-aula-01-parte-1.pdf     slides da aula
│   └── exemplos/                      código Java usado na aula
├── aula-02-servidores/
├── ...
├── aula-09-revisao/
└── projeto-final/
    ├── README.md                      enunciado do Projeto Final – MovieFlix Analytics
    ├── github-actions/                modelo de pipeline CI/CD
    └── extra-movieflix-compose/       Spring Boot + PostgreSQL + Nginx com Docker Compose
```

## Cronograma

| Aula | Data | Tema | Pasta |
|---|---|---|---|
| 1 | Seg 23/11 | Virtualização, conteinerização e Docker | [aula-01-docker](aula-01-docker/) |
| 2 | Qua 25/11 | Arquitetura de servidores, servidores de aplicação e web | [aula-02-servidores](aula-02-servidores/) |
| 3 | Sex 27/11 | Apache, Nginx e proxy reverso | [aula-03-apache-nginx-proxy](aula-03-apache-nginx-proxy/) |
| 4 | Seg 30/11 | DNS, domínios e certificados | [aula-04-dns](aula-04-dns/) |
| 5 | Qua 02/12 | CI/CD, controle de versão e ciclo de vida das aplicações | [aula-05-ci-cd](aula-05-ci-cd/) |
| 6 | Sex 04/12 | Cloud computing | [aula-06-cloud](aula-06-cloud/) |
| 7 | Seg 07/12 | Arquitetura de dados | [aula-07-arquitetura-de-dados](aula-07-arquitetura-de-dados/) |
| 8 | Qua 09/12 | Data Warehouse, Data Lake e Data Mart | [aula-08-dw-data-lake-data-mart](aula-08-dw-data-lake-data-mart/) |
| 9 | Sex 11/12 | Devolutiva por rubrica, autoavaliação e revisão | [aula-09-revisao](aula-09-revisao/) |

## Projeto Final

Enunciado em [projeto-final/](projeto-final/README.md). **Entrega até 25/12/2026 (sexta-feira) às 23:59**, por e-mail para raoni@srelabs.cloud, com o assunto "Seu nome completo + Projeto final".

## Antes da primeira aula

- Docker Desktop (ou Docker Engine no Linux) funcionando: `docker run hello-world`
- Visual Studio Code ou IntelliJ IDEA Community
- Conta gratuita no Docker Hub e no GitHub
- Opcional: JDK 21 (Eclipse Temurin). Não é obrigatório – rodamos Java dentro de contêineres.

## Como usar

Clone o repositório e acompanhe pela pasta do dia:

```bash
git clone https://github.com/raonis/caixa-turma-1751.git
cd caixa-turma-1751/aula-01-docker
```

Os comandos de cada exemplo estão em `comandos.sh` ou `LEIA-ME.md` dentro de `exemplos/`. Troque `<seu-usuario>` pelo seu usuário do Docker Hub.
