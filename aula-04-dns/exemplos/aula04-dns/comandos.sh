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
