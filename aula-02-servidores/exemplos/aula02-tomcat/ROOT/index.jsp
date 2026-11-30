<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<body>
  <h1>Olá do Tomcat!</h1>
  <p>Servidor: <%= application.getServerInfo() %></p>
  <p>Java: <%= System.getProperty("java.version") %></p>
  <p>Hora: <%= new java.util.Date() %></p>
  <p>ID da sessão: <%= session.getId() %></p>
</body>
</html>
