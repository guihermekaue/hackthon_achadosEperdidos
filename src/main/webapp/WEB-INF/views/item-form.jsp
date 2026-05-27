<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-BR">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Registrar Objeto - Achados e Perdidos</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background-color:#f5f5f5;
}

/* HEADER */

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

/* CONTAINER */

.container{
    width:90%;
    max-width:700px;
    margin:40px auto;
}

/* CARD */

.card{
    background:white;
    padding:32px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.1);
}

.card h2{
    color:#111827;
    margin-bottom:8px;
}

.subtitle{
    color:#6b7280;
    margin-bottom:24px;
}

/* FORM */

.form-group{
    margin-bottom:16px;
}

.form-group label{
    display:block;
    margin-bottom:6px;
    font-weight:bold;
    color:#111827;
}

.form-group input,
.form-group select,
.form-group textarea{
    width:100%;
    padding:10px 12px;
    border:1px solid #d1d5db;
    border-radius:6px;
    font-size:14px;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus{
    outline:none;
    border-color:#2563eb;
    box-shadow:0 0 0 3px rgba(37,99,235,0.15);
}

.form-group textarea{
    min-height:90px;
    resize:vertical;
}

.form-row{
    display:flex;
    gap:16px;
}

.form-row .form-group{
    flex:1;
}

/* BUTTONS */

.actions{
    display:flex;
    gap:10px;
    margin-top:24px;
}

.btn{
    background-color:#2563eb;
    color:white;
    padding:12px 22px;
    border:none;
    border-radius:6px;
    cursor:pointer;
    text-decoration:none;
    font-weight:bold;
    transition:0.2s;
}

.btn:hover{
    background-color:#1d4ed8;
}

.btn-secondary{
    background-color:#6b7280;
}

.btn-secondary:hover{
    background-color:#4b5563;
}

/* ALERT */

.alert{
    background-color:#fee2e2;
    color:#991b1b;
    padding:14px;
    border-radius:6px;
    margin-bottom:20px;
    border-left:4px solid #dc2626;
}

.alert ul{
    margin-left:20px;
}

/* FOOTER */

footer{
    margin-top:50px;
    background-color:#111827;
    color:white;
    text-align:center;
    padding:20px;
}

.required{
    color:#dc2626;
}

/* RESPONSIVO */

@media(max-width:600px){

    .form-row{
        flex-direction:column;
    }

    .actions{
        flex-direction:column;
    }

    .btn{
        width:100%;
        text-align:center;
    }

    nav a{
        display:block;
        margin:10px 0;
    }
}

</style>

</head>

<body>

<header>

    <h1>Sistema de Achados e Perdidos</h1>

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

    </nav>

</header>

<div class="container">

    <div class="card">

        <h2>Registrar Objeto</h2>

        <p class="subtitle">
            Preencha os dados abaixo para cadastrar um item encontrado.
        </p>

        <!-- ERROS -->

        <c:if test="${not empty erros}">

            <div class="alert">

                <strong>Corrija os seguintes erros:</strong>

                <ul>

                    <c:forEach var="erro" items="${erros}">

                        <li>
                            <c:out value="${erro}" />
                        </li>

                    </c:forEach>

                </ul>

            </div>

        </c:if>

        <!-- FORM -->

        <form method="POST"
              action="${pageContext.request.contextPath}/items/new">

            <!-- DESCRIÇÃO -->

            <div class="form-group">

                <label>
                    Descrição
                    <span class="required">*</span>
                </label>

                <input
                    type="text"
                    name="descricao"
                    maxlength="120"
                    required
                    placeholder="Ex: iPhone 13 preto com capa vermelha"
                    value="${item.descricao}">

            </div>

            <!-- LINHA -->

            <div class="form-row">

                <!-- CATEGORIA -->

                <div class="form-group">

                    <label>
                        Categoria
                        <span class="required">*</span>
                    </label>

                    <select name="categoria" required>

                        <option value="">
                            -- Selecione --
                        </option>

                        <c:forEach var="cat" items="${categorias}">

                            <option value="${cat}"
                                ${item.categoria == cat ? 'selected' : ''}>

                                ${cat}

                            </option>

                        </c:forEach>

                    </select>

                </div>

                <!-- DATA -->

                <div class="form-group">

                    <label>
                        Data do Encontro
                        <span class="required">*</span>
                    </label>

                    <input
                        type="date"
                        name="dataEncontro"
                        required
                        max="<%= java.time.LocalDate.now() %>"
                        value="${item.dataEncontro}">

                </div>

            </div>

            <!-- LOCAL -->

            <div class="form-group">

                <label>
                    Local onde foi encontrado
                    <span class="required">*</span>
                </label>

                <input
                    type="text"
                    name="localEncontro"
                    maxlength="80"
                    required
                    placeholder="Ex: Shopping - Praça de alimentação"
                    value="${item.localEncontro}">

            </div>

            <!-- OBSERVAÇÃO -->

            <div class="form-group">

                <label>Observação</label>

                <textarea
                    name="observacao"
                    maxlength="255"
                    placeholder="Detalhes adicionais (opcional)">${item.observacao}</textarea>

            </div>

            <!-- AÇÕES -->

            <div class="actions">

                <button type="submit" class="btn">
                    Cadastrar
                </button>

                <a href="${pageContext.request.contextPath}/items"
                   class="btn btn-secondary">

                    Cancelar

                </a>

            </div>

        </form>

    </div>

</div>

<footer>

    <p>
        Sistema de Achados e Perdidos &copy; 2026
    </p>

</footer>

</body>
</html>