<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>

<meta charset="UTF-8">

<title>Achados e Perdidos</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background-color:#f5f5f5;
}

header{
    background-color:#111827;
    color:white;
    padding:20px;
}

header h1{
    text-align:center;
}

nav{
    margin-top:15px;
    text-align:center;
}

nav a{
    color:white;
    text-decoration:none;
    margin:0 15px;
    font-weight:bold;
    transition:0.2s;
}

nav a:hover{
    color:#93c5fd;
}

.container{
    width:90%;
    max-width:1100px;
    margin:40px auto;
}

.banner{
    background-color:white;
    padding:40px;
    border-radius:10px;
    text-align:center;
    box-shadow:0px 0px 10px rgba(0,0,0,0.1);
}

.banner h2{
    margin-bottom:15px;
    color:#111827;
}

.banner p{
    color:#555;
    margin-bottom:20px;
}

.btn{
    background-color:#2563eb;
    color:white;
    padding:12px 20px;
    border-radius:5px;
    text-decoration:none;
    font-weight:bold;
    display:inline-block;
    border:none;
    cursor:pointer;
    transition:0.2s;
}

.btn:hover{
    background-color:#1d4ed8;
}

.btn-logout{
    background-color:#dc2626;
}

.btn-logout:hover{
    background-color:#b91c1c;
}

.cards{
    display:flex;
    gap:20px;
    margin-top:40px;
    flex-wrap:wrap;
}

.card{
    flex:1;
    min-width:250px;
    background-color:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.1);
    transition:0.2s;
}

.card:hover{
    transform:translateY(-3px);
}

.card h3{
    margin-bottom:10px;
    color:#111827;
}

.card p{
    color:#555;
    margin-bottom:15px;
}

.card a{
    text-decoration:none;
    color:#2563eb;
    font-weight:bold;
}

.card a:hover{
    text-decoration:underline;
}

.search-box{
    background-color:white;
    padding:24px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.06);
    margin-top:30px;
}

.search-box h3{
    margin-bottom:12px;
    color:#111827;
}

.search-box form{
    display:flex;
    gap:10px;
    flex-wrap:wrap;
}

.search-box input{
    flex:1;
    min-width:200px;
    padding:10px 12px;
    border:1px solid #d1d5db;
    border-radius:6px;
}

footer{
    margin-top:50px;
    background-color:#111827;
    color:white;
    text-align:center;
    padding:20px;
}

.usuario{
    text-align:center;
    margin-top:10px;
    color:#d1d5db;
}

</style>

</head>

<body>

<header>

    <h1>Sistema de Achados e Perdidos</h1>

    <div class="usuario">

        Bem-vindo,
        ${usuarioLogado.nome}

    </div>

    <nav>

        <a href="${pageContext.request.contextPath}/index.jsp">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/items/new">
            Registrar Objeto
        </a>

        <a href="${pageContext.request.contextPath}/items">
            Objetos Perdidos
        </a>

        <a href="${pageContext.request.contextPath}/login">
            Login
        </a>

        <a href="${pageContext.request.contextPath}/cadastro">
            Cadastro
        </a>

        <a href="${pageContext.request.contextPath}/logout"
           class="btn btn-logout">

            Logout

        </a>

    </nav>

</header>

<div class="container">

    <div class="banner">

        <h2>Bem-vindo ao Sistema</h2>

        <p>
            Encontre objetos perdidos ou registre itens encontrados.
        </p>

        <a class="btn"
           href="${pageContext.request.contextPath}/items/new">

            Registrar Objeto

        </a>

    </div>

    <div class="cards">

        <div class="card">

            <h3>Objetos Perdidos</h3>

            <p>
                Consulte todos os objetos cadastrados.
            </p>

            <a href="${pageContext.request.contextPath}/items">

                Ver Objetos →

            </a>

        </div>

        <div class="card">

            <h3>Registrar Objeto</h3>

            <p>
                Cadastre um objeto perdido ou encontrado.
            </p>

            <a href="${pageContext.request.contextPath}/items/new">

                Registrar →

            </a>

        </div>

        <div class="card">

            <h3>Minha Conta</h3>

            <p>
                Gerencie seu acesso ao sistema.
            </p>

            <a href="${pageContext.request.contextPath}/logout">

                Sair do Sistema →

            </a>

        </div>

    </div>

</div>

<footer>

    <p>
        Sistema de Achados e Perdidos &copy; 2026
    </p>

</footer>

</body>
</html>