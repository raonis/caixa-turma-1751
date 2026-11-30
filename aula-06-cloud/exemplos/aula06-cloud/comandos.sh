# Aula 6 - Levando a imagem Java para a nuvem (demonstração)
# A imagem hello-spring já foi publicada no Docker Hub pelo pipeline da Aula 5.

# Opção A - Azure Container Apps
az group create -n rg-aula-ada -l brazilsouth
az containerapp up --name hello-spring --resource-group rg-aula-ada \
  --image docker.io/<seu-usuario>/hello-spring:latest \
  --ingress external --target-port 8080

# Opção B - Google Cloud Run (injeta a variável PORT -> server.port=${PORT:8080})
gcloud run deploy hello-spring --image docker.io/<seu-usuario>/hello-spring:latest \
  --region southamerica-east1 --allow-unauthenticated

# Limpeza (evite custos!)
az group delete -n rg-aula-ada --yes
gcloud run services delete hello-spring --region southamerica-east1
