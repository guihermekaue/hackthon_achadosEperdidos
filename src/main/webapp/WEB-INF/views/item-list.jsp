<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Objetos Perdidos - Achados e Perdidos</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
body { background-color: #f5f5f5; }
header { background-color: #111827; color: white; padding: 20px; }
header h1 { text-align: center; }
nav { margin-top: 15px; text-align: center; }
nav a { color: white; text-decoration: none; margin: 0 15px; font-weight: bold; }
nav a:hover { color: #93c5fd; }
.container { width: 95%; max-width: 1200px; margin: 30px auto; }
.toolbar { background-color: white; padding: 20px; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.06); margin-bottom: 20px; }
.toolbar form { display: flex; flex-wrap: wrap; gap: 12px; align-items: end; }
.toolbar .field { flex: 1; min-width: 150px; }
.toolbar label { display: block; font-size: 12px; color: #6b7280; font-weight: bold; margin-bottom: 4px; text-transform: uppercase; }
.toolbar input, .toolbar select { width: 100%; padding: 8px 10px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; }
.btn { background-color: #2563eb; color: white; padding: 9px 18px; border-radius: 6px; text-decoration: none; font-weight: bold; border: none; cursor: pointer; font-size: 14px; display: inline-block; }
.btn:hover { background-color: #1d4ed8; }
.btn-success { background-color: #16a34a; }
.btn-success:hover { background-color: #15803d; }
.btn-secondary { background-color: #6b7280; }
.btn-secondary:hover { background-color: #4b5563; }
.btn-sm { padding: 6px 10px; font-size: 12px; }
.header-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 18px; flex-wrap: wrap; gap: 12px; }
.header-bar h2 { color: #111827; }
.alert-success { background-color: #dcfce7; color: #166534; padding: 12px; border-radius: 6px; margin-bottom: 16px; border-left: 4px solid #16a34a; }
.table-card { background-color: white; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.06); overflow: hidden; }
table { width: 100%; border-collapse: collapse; }
thead { background-color: #f3f4f6; }
th, td { text-align: left; padding: 12px 14px; border-bottom: 1px solid #e5e7eb; font-size: 14px; }
th { color: #111827; font-size: 13px; text-transform: uppercase; }
tbody tr:hover { background-color: #f9fafb; }
.badge { display: inline-block; padding: 4px 10px; border-radius: 999px; font-size: 12px; font-weight: bold; }
.badge-achado { background-color: #fef3c7; color: #92400e; }
.badge-devolvido { background-color: #dcfce7; color: #166534; }
.empty { text-align: center; padding: 60px 20px; color: #6b7280; }
.empty h3 { margin-bottom: 8px; color: #111827; }
.actions-cell { white-space: nowrap; }
.actions-cell a { margin-right: 6px; }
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
    </nav>
</header>

<div class="container">

    <div class="header-bar">
        <h2>Objetos Perdidos</h2>
        <a class="btn btn-success" href="${pageContext.request.contextPath}/items/new">+ Registrar Objeto</a>
    </div>

    <c:if test="${param.msg == 'excluido'}">
        <div class="alert-success">Item excluido com sucesso.</div>
    </c:if>

    <div class="toolbar">
        <form method="GET" action="${pageContext.request.contextPath}/items">
            <div class="field">
                <label>Buscar por descricao</label>
                <input type="text" name="busca" value="<c:out value='${buscaFiltro}'/>" placeholder="Ex: iphone, carteira...">
            </div>
            <div class="field">
                <label>Status</label>
                <select name="status">
                    <option value="">Todos</option>
                    <option value="ACHADO"    <c:if test="${statusFiltro == 'ACHADO'}">selected</c:if>>Achado</option>
                    <option value="DEVOLVIDO" <c:if test="${statusFiltro == 'DEVOLVIDO'}">selected</c:if>>Devolvido</option>
                </select>
            </div>
            <div class="field">
                <label>Ordenar por</label>
                <select name="ordem">
                    <option value=""           <c:if test="${empty ordemFiltro}">selected</c:if>>Mais recentes (id)</option>
                    <option value="data"       <c:if test="${ordemFiltro == 'data'}">selected</c:if>>Data do encontro</option>
                    <option value="categoria"  <c:if test="${ordemFiltro == 'categoria'}">selected</c:if>>Categoria</option>
                </select>
            </div>
            <div>
                <button class="btn" type="submit">Filtrar</button>
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/items">Limpar</a>
            </div>
        </form>
    </div>

    <div class="table-card">
        <c:choose>
            <c:when test="${empty itens}">
                <div class="empty">
                    <h3>Nenhum objeto encontrado</h3>
                    <p>Tente ajustar os filtros ou cadastre um novo item.</p>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Descricao</th>
                            <th>Categoria</th>
                            <th>Local</th>
                            <th>Data</th>
                            <th>Status</th>
                            <th>Acoes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="i" items="${itens}">
                            <tr>
                                <td>${i.id}</td>
                                <td><c:out value="${i.descricao}"/></td>
                                <td><c:out value="${i.categoria}"/></td>
                                <td><c:out value="${i.localEncontro}"/></td>
                                <td>
                                    <c:if test="${not empty i.dataEncontro}">
                                        <c:out value="${i.dataEncontro}"/>
                                    </c:if>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${i.status == 'DEVOLVIDO'}">
                                            <span class="badge badge-devolvido">Devolvido</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-achado">Achado</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="actions-cell">
                                    <a class="btn btn-sm" href="${pageContext.request.contextPath}/items/detail?id=${i.id}">Ver Status</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

</div>

<footer>
    <p>Sistema de Achados e Perdidos &copy; 2026</p>
</footer>

</body>
</html>

