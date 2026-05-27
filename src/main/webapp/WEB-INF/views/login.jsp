<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html lang="pt-BR">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Login - Achados e Perdidos</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:linear-gradient(135deg,#111827,#1e3a8a);
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
}

.login-container{
    width:100%;
    max-width:420px;
    padding:20px;
}

.card{
    background:white;
    border-radius:16px;
    padding:40px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

.logo{
    text-align:center;
    margin-bottom:25px;
}

.logo h1{
    color:#111827;
    margin-bottom:8px;
    font-size:28px;
}

.logo p{
    color:#6b7280;
    font-size:14px;
}

.form-group{
    margin-bottom:18px;
}

.form-group label{
    display:block;
    margin-bottom:6px;
    font-weight:bold;
    color:#111827;
}

.form-group input{
    width:100%;
    padding:12px 14px;
    border:1px solid #d1d5db;
    border-radius:8px;
    font-size:14px;
    transition:0.2s;
}

.form-group input:focus{
    outline:none;
    border-color:#2563eb;
    box-shadow:0 0 0 3px rgba(37,99,235,0.15);
}

.btn{
    width:100%;
    background:#2563eb;
    color:white;
    border:none;
    padding:14px;
    border-radius:8px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:0.2s;
}

.btn:hover{
    background:#1d4ed8;
}

.alert-error{
    background:#fee2e2;
    color:#991b1b;
    padding:12px;
    border-radius:8px;
    margin-bottom:18px;
    border-left:4px solid #dc2626;
}

.alert-success{
    background:#dcfce7;
    color:#166534;
    padding:12px;
    border-radius:8px;
    margin-bottom:18px;
    border-left:4px solid #16a34a;
}

.footer{
    margin-top:22px;
    text-align:center;
    font-size:14px;
}

.footer a{
    color:#2563eb;
    text-decoration:none;
    font-weight:bold;
}

.footer a:hover{
    text-decoration:underline;
}

.back-home{
    text-align:center;
    margin-top:18px;
}

.back-home a{
    color:#6b7280;
    text-decoration:none;
    font-size:14px;
}

.back-home a:hover{
    color:#111827;
}

</style>

</head>

<body>

<div class="login-container">

    <div class="card">

        <div class="logo">

            <h1>Achados & Perdidos</h1>

            <p>
                Entre no sistema para continuar
            </p>

        </div>

        <% if(request.getAttribute("erro") != null) { %>

            <div class="alert-error">

                <%= request.getAttribute("erro") %>

            </div>

        <% } %>

        <% if(request.getAttribute("sucesso") != null) { %>

            <div class="alert-success">

                <%= request.getAttribute("sucesso") %>

            </div>

        <% } %>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <div class="form-group">

                <label>Email</label>

                <input
                    type="email"
                    name="email"
                    placeholder="Digite seu email"
                    required>

            </div>

            <div class="form-group">

                <label>Senha</label>

                <input
                    type="password"
                    name="senha"
                    placeholder="Digite sua senha"
                    required>

            </div>

            <button type="submit"
                    class="btn">

                Entrar

            </button>

        </form>

        <div class="footer">

            Não possui conta?

            <a href="${pageContext.request.contextPath}/cadastro">

                Criar conta

            </a>

        </div>

        <div class="back-home">

            <a href="${pageContext.request.contextPath}/index.jsp">

                ← Voltar para Home

            </a>

        </div>

    </div>

</div>

</body>
</html>