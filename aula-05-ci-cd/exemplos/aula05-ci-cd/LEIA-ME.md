# CI/CD com GitHub Actions (Aula 5)

Use o projeto hello-spring da Aula 2 (pasta aula02-hello-spring).
1. Copie ci-cd.yml para .github/workflows/ci-cd.yml no seu repositório.
2. No GitHub: Settings > Secrets and variables > Actions
   - DOCKERHUB_USER  = seu usuário do Docker Hub
   - DOCKERHUB_TOKEN = Access Token criado em Docker Hub > Account settings > Personal access tokens
3. Faça um push na main e acompanhe a aba Actions.
4. Settings > Branches: exija o check "build-test-push" verde antes do merge.
