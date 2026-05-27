<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Status do Item #${item.id} - Achados e Perdidos</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
body { background-color: #f5f5f5; }
header { background-color: #111827; color: white; padding: 20px; }
header h1 { text-align: center; }
nav { margin-top: 15px; text-align: center; }
nav a { color: white; text-decoration: none; margin: 0 15px; font-weight: bold; }
nav a:hover { color: #93c5fd; }
.container { width: 95%; max-width: 900px; margin: 30px auto; }
.card { background-color: white; padding: 28px; border-radius: 10px; box-shadow: 0px 0px 10px rgba(0,0,0,0.06); margin-bottom: 20px; }
.card h2 { color: #111827; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }
.badge { display: inline-block; padding: 4px 12px; border-radius: 999px; font-size: 13px; font-weight: bold; }
.badge-achado { background-color: #fef3c7; color: #92400e; }
.badge-devolvido { background-color: #dcfce7; color: #166534; }
.detail-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; margin-bottom: 24px; }
.detail-grid .full { grid-column: 1 / -1; }
.detail-item { background-color: #f9fafb; padding: 12px 14px; border-radius: 6px; border-left: 3px solid #2563eb; }
.detail-item .label { font-size: 12px; color: #6b7280; font-weight: bold; text-transform: uppercase; margin-bottom: 4px; }
.detail-item .value { color: #111827; font-size: 15px; word-break: break-word; }
.btn { background-color: #2563eb; color: white; padding: 10px 18px; border-radius: 6px; text-decoration: none; font-weight: bold; border: none; cursor: pointer; font-size: 14px; display: inline-block; }
.btn:hover { background-color: #1d4ed8; }
.btn-success { background-color: #16a34a; } .btn-success:hover { background-color: #15803d; }
.btn-warning { background-color: #f59e0b; } .btn-warning:hover { background-color: #d97706; }
.btn-danger  { background-color: #dc2626; } .btn-danger:hover  { background-color: #b91c1c; }
.btn-secondary { background-color: #6b7280; } .btn-secondary:hover { background-color: #4b5563; }
.actions-bar { display: flex; gap: 10px; flex-wrap: wrap; padding-top: 18px; border-top: 1px solid #e5e7eb; }
.actions-bar form { display: inline; }
.alert-success { background-color: #dcfce7; color: #166534; padding: 12px; border-radius: 6px; margin-bottom: 16px; border-left: 4px solid #16a34a; }
.alert-info    { background-color: #dbeafe; color: #1e40af; padding: 12px; border-radius: 6px; margin-bottom: 16px; border-left: 4px solid #2563eb; }
.timeline { list-style: none; }
.timeline li { padding: 12px; border-bottom: 1px solid #e5e7eb; display: flex; justify-content: space-between; gap: 12px; }
.timeline li:last-child { border-bottom: 0; }
.timeline .acao { font-weight: bold; color: #2563eb; min-width: 130px; }
.timeline .desc { flex: 1; color: #374151; }
.timeline .data { color: #6b7280; font-size: 13px; white-space: nowrap; }
.empty { text-align: center; color: #6b7280; padding: 16px; }
footer { margin-top: 50px; background-color: #111827; color: white; text-align: center; padding: 20px; }
@media (max-width: 600px) { .detail-grid { grid-template-columns: 1fr; } }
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

    <c:if test="${param.msg == 'cadastrado'}">
        <div class="alert-success">Item cadastrado com sucesso!</div>
    </c:if>
    <c:if test="${param.msg == 'devolver'}">
        <div class="alert-success">Item marcado como DEVOLVIDO.</div>
    </c:if>
    <c:if test="${param.msg == 'desfazer'}">
        <div class="alert-info">Devolucao desfeita - status voltou para ACHADO.</div>
    </c:if>

    <div class="card">
        <h2>
            Status do Item #${item.id}
            <c:choose>
                <c:when test="${item.status == 'DEVOLVIDO'}">
                    <span class="badge badge-devolvido">Devolvido</span>
                </c:when>
                <c:otherwise>
                    <span class="badge badge-achado">Achado</span>
                </c:otherwise>
            </c:choose>
        </h2>

        <div class="detail-grid">
            <div class="detail-item full">
                <div class="label">Descricao</div>
                <div class="value"><c:out value="${item.descricao}"/></div>
            </div>
            <div class="detail-item">
                <div class="label">Categoria</div>
                <div class="value"><c:out value="${item.categoria}"/></div>
            </div>
            <div class="detail-item">
                <div class="label">Data do Encontro</div>
                <div class="value"><c:out value="${item.dataEncontro}"/></div>
            </div>
            <div class="detail-item full">
                <div class="label">Local</div>
                <div class="value"><c:out value="${item.localEncontro}"/></div>
            </div>
            <div class="detail-item full">
                <div class="label">Observacao</div>
                <div class="value">
                    <c:choose>
                        <c:when test="${not empty item.observacao}">
                            <c:out value="${item.observacao}"/>
                        </c:when>
                        <c:otherwise>
                            <em style="color:#9ca3af;">Sem observacoes</em>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <div class="actions-bar">
            <a class="btn btn-secondary" href="${pageContext.request.contextPath}/items">&larr; Voltar</a>

            <c:choose>
                <c:when test="${item.status == 'ACHADO'}">
                    <form method="POST" action="${pageContext.request.contextPath}/items/status"
                          onsubmit="return confirm('Confirmar devolucao deste item?');">
                        <input type="hidden" name="id"   value="${item.id}">
                        <input type="hidden" name="acao" value="devolver">
                        <button type="submit" class="btn btn-success">Marcar como Devolvido</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <form method="POST" action="${pageContext.request.contextPath}/items/status"
                          onsubmit="return confirm('Desfazer devolucao? O status voltara para ACHADO.');">
                        <input type="hidden" name="id"   value="${item.id}">
                        <input type="hidden" name="acao" value="desfazer">
                        <button type="submit" class="btn btn-warning">Desfazer Devolucao</button>
                    </form>
                </c:otherwise>
            </c:choose>

            <form method="POST" action="${pageContext.request.contextPath}/items/delete"
                  onsubmit="return confirm('Excluir definitivamente este item? Esta acao nao pode ser desfeita.');">
                <input type="hidden" name="id" value="${item.id}">
                <button type="submit" class="btn btn-danger">Excluir</button>
            </form>
        </div>
    </div>

    <div class="card">
        <h2>Historico de Movimentacoes</h2>
        <c:choose>
            <c:when test="${empty auditLogs}">
                <div class="empty">Nenhuma movimentacao registrada para este item.</div>
            </c:when>
            <c:otherwise>
                <ul class="timeline">
                    <c:forEach var="log" items="${auditLogs}">
                        <li>
                            <span class="acao"><c:out value="${log.acao}"/></span>
                            <span class="desc"><c:out value="${log.detalhes}"/></span>
                            <span class="data"><c:out value="${log.dataHora}"/></span>
                        </li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
    </div>

</div>

<footer>
    <p>Sistema de Achados e Perdidos &copy; 2026</p>
</footer>

</body>
</html>

