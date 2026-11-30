# Usa a imagem hello-java criada na Aula 1 (pasta aula01-hello-java)
docker network create lab-proxy

docker run -d --name app1 --network lab-proxy <seu-usuario>/hello-java:2.0
docker run -d --name app2 --network lab-proxy <seu-usuario>/hello-java:2.0
docker run -d --name app3 --network lab-proxy <seu-usuario>/hello-java:2.0

docker run -d --name proxy --network lab-proxy -p 8080:80 \
  -v "$PWD/nginx.conf:/etc/nginx/conf.d/default.conf:ro" nginx:1.27

for i in $(seq 1 6); do curl -s localhost:8080; done   # veja o host mudar

docker stop app2                                       # derrube uma instância
for i in $(seq 1 6); do curl -s localhost:8080; done   # o Nginx tira app2 da rota
