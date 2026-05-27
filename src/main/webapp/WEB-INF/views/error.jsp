<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Erro - Achados e Perdidos</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
body { background-color: #f5f5f5; }
header { background-color: #111827; color: white; padding: 20px; }
header h1 { text-align: center; }
nav { margin-top: 15px; text-align: center; }
nav a { color: white; text-decoration: none; margin: 0 15px; font-weight: bold; }
.container { width: 90%; max-width: 600px; margin: 60px auto; }
.card { background-color: white; padding: 40px; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.08); text-align: center; }
.card h2 { color: #dc2626; font-size: 64px; margin-bottom: 8px; }
.card h3 { color: #111827; margin-bottom: 16px; }
.card p { color: #6b7280; margin-bottom: 24px; line-height: 1.5; }
.btn { background-color: #2563eb; color: white; padding: 12px 22px; border-radius: 6px; text-decoration: none; font-weight: bold; }
.btn:hover { background-color: #1d4ed8; }
</style>
</head>
<body>

<header>
    <h1>Sistema de Achados e Perdidos</h1>
    <nav>
        <a href="${pageContext.request.contextPath}/index.jsp">Home</a>
        <a href="${pageContext.request.contextPath}/registrarObjeto.jsp">Registrar Objeto</a>
        <a href="${pageContext.request.contextPath}/objetosPerdidos.jsp">Objetos Perdidos</a>
    </nav>
</header>

<div class="container">
    <div class="card">
        <h2>
            <c:choose>
                <c:when test="${not empty errorCode}">${errorCode}</c:when>
                <c:otherwise>Ops!</c:otherwise>
            </c:choose>
        </h2>
        <h3>Algo deu errado</h3>
        <p>
            <c:choose>
                <c:when test="${not empty errorMessage}">
                    <c:out value="${errorMessage}"/>
                </c:when>
                <c:otherwise>Ocorreu um erro inesperado.</c:otherwise>
            </c:choose>
        </p>
        <a class="btn" href="${pageContext.request.contextPath}/items">Voltar para a lista</a>
    </div>
</div>

</body>
</html>

