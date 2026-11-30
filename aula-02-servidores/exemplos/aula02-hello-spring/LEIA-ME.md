# hello-spring (Aulas 2, 5 e 6)

1. Gere o projeto em https://start.spring.io
   - Project: Maven | Language: Java | Java: 21
   - Group: com.ada | Artifact: hello | Package name: com.ada.hello
   - Dependencies: Spring Web, Spring Boot Actuator
2. Copie para dentro do projeto gerado:
   - src/main/java/com/ada/hello/HelloController.java
   - src/test/java/com/ada/hello/HelloControllerTest.java
   - src/main/resources/application.properties
   - Dockerfile
3. docker build -t <seu-usuario>/hello-spring:1.0 .
   docker run -d -p 8080:8080 <seu-usuario>/hello-spring:1.0
   curl localhost:8080 ; curl localhost:8080/actuator/health
