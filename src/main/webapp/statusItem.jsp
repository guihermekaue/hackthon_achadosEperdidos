<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Atalho amigavel: se ?id=N -> ItemDetailServlet; senao -> ItemListServlet --%>
<%
    String id = request.getParameter("id");
    if (id != null && !id.trim().isEmpty()) {
%>
        <jsp:forward page="/items/detail">
            <jsp:param name="id" value="<%= id %>"/>
        </jsp:forward>
<%
    } else {
%>
        <jsp:forward page="/items"/>
<%
    }
%>
