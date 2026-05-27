<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Achados e Perdidos</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
body { background-color: #f5f5f5; }
header { background-color: #111827; color: white; padding: 20px; }
header h1 { text-align: center; }
nav { margin-top: 15px; text-align: center; }
nav a { color: white; text-decoration: none; margin: 0 15px; font-weight: bold; }
nav a:hover { color: #93c5fd; }
.container { width: 90%; max-width: 1100px; margin: 40px auto; }
.banner { background-color: white; padding: 40px; border-radius: 10px; text-align: center; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); }
.banner h2 { margin-bottom: 15px; color: #111827; }
.banner p { color: #555; margin-bottom: 20px; }
.btn { background-color: #2563eb; color: white; padding: 12px 20px; border-radius: 5px; text-decoration: none; font-weight: bold; display: inline-block; }
.btn:hover { background-color: #1d4ed8; }
.cards { display: flex; gap: 20px; margin-top: 40px; flex-wrap: wrap; }
.card { flex: 1; min-width: 250px; background-color: white; padding: 25px; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); transition: transform 0.15s; }
.card:hover { transform: translateY(-3px); }
.card h3 { margin-bottom: 10px; color: #111827; }
.card p { color: #555; margin-bottom: 15px; }
.card a { text-decoration: none; color: #2563eb; font-weight: bold; }
.card a:hover { text-decoration: underline; }
.search-box { background-color: white; padding: 24px; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.06); margin-top: 30px; }
.search-box h3 { margin-bottom: 12px; color: #111827; }
.search-box form { display: flex; gap: 10px; flex-wrap: wrap; }
.search-box input { flex: 1; min-width: 200px; padding: 10px 12px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; }
footer { margin-top: 50px; background-color: #111827; color: white; text-align: center; padding: 20px; }
</style>
</head>
<body>

<header>
    <h1>Sistema de Achados e Perdidos</h1>
    <nav>
        <a href="${pageContext.request.contextPath}/index.jsp">Home</a>
        <a href="${pageContext.request.contextPath}/registrarObjeto.jsp">Registrar Objeto</a>
        <a href="${pageContext.request.contextPath}/objetosPerdidos.jsp">Objetos Perdidos</a>
        <a href="${pageContext.request.contextPath}/statusItem.jsp">Status do Item</a>
    </nav>
</header>

<div class="container">

    <div class="banner">
        <h2>Bem-vindo ao Sistema</h2>
        <p>Encontre objetos perdidos ou registre itens encontrados.</p>
        <a class="btn" href="${pageContext.request.contextPath}/registrarObjeto.jsp">Registrar Objeto</a>
    </div>

    <div class="cards">
        <div class="card">
            <h3>Objetos Perdidos</h3>
            <p>Consulte todos os objetos perdidos cadastrados.</p>
            <a href="${pageContext.request.contextPath}/objetosPerdidos.jsp">Ver Objetos &rarr;</a>
        </div>

        <div class="card">
            <h3>Registrar Objeto</h3>
            <p>Cadastre um objeto perdido ou encontrado.</p>
            <a href="${pageContext.request.contextPath}/registrarObjeto.jsp">Registrar &rarr;</a>
        </div>

        <div class="card">
            <h3>Status do Item</h3>
            <p>Verifique o status de um objeto cadastrado.</p>
            <a href="${pageContext.request.contextPath}/statusItem.jsp">Consultar &rarr;</a>
        </div>
    </div>

    <div class="search-box">
        <h3>Consultar status pelo numero do item</h3>
        <form method="GET" action="${pageContext.request.contextPath}/statusItem.jsp">
            <input type="number" name="id" min="1" placeholder="Digite o ID do item (ex: 1)" required>
            <button class="btn" type="submit">Consultar Status</button>
        </form>
    </div>

</div>

<footer>
    <p>Sistema de Achados e Perdidos &copy; 2026</p>
</footer>

</body>
</html>
