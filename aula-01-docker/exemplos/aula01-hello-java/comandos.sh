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
