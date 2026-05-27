package com.hackton.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebFilter;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter("/*")
public class LoginFilter implements Filter {

    @Override
    public void doFilter(
            javax.servlet.ServletRequest request,
            javax.servlet.ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String uri = req.getRequestURI();

        // ROTAS LIBERADAS
        boolean liberado =
                uri.endsWith("login")
                || uri.endsWith("cadastro")
                || uri.contains("css")
                || uri.contains("js")
                || uri.contains("images")
                || uri.contains("index.jsp");

        HttpSession sessao = req.getSession(false);

        boolean logado =
                sessao != null
                && sessao.getAttribute("usuarioLogado") != null;

        if (liberado || logado) {

            chain.doFilter(request, response);

        } else {

            resp.sendRedirect(
                    req.getContextPath() + "/login"
            );
        }
    }
}