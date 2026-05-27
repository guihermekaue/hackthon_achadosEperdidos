package com.hackton.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.hackton.dao.UsuarioDAO;
import com.hackton.model.Usuario;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UsuarioDAO usuarioDAO = new UsuarioDAO();

    /**
     * Exibe a tela de login
     */
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/WEB-INF/views/login.jsp")
                .forward(request, response);
    }

    /**
     * Processa o login
     */
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        // Validação básica
        if (email == null || email.trim().isEmpty()
                || senha == null || senha.trim().isEmpty()) {

            request.setAttribute(
                    "erro",
                    "Preencha email e senha.");

            request.getRequestDispatcher(
                    "/WEB-INF/views/login.jsp")
                    .forward(request, response);

            return;
        }

        try {

            // Verifica no banco
            Usuario usuarioLogado =
                    usuarioDAO.validar(email, senha);

            if (usuarioLogado != null) {

                // Cria sessão
                HttpSession sessao =
                        request.getSession();

                sessao.setAttribute(
                        "usuarioLogado",
                        usuarioLogado);

                // Redireciona para página inicial
                response.sendRedirect(
                        request.getContextPath()
                        + "/index.jsp");

            } else {

                // Login inválido
                request.setAttribute(
                        "erro",
                        "Email ou senha incorretos.");

                request.getRequestDispatcher(
                        "/WEB-INF/views/login.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "erro",
                    "Erro interno no servidor.");

            request.getRequestDispatcher(
                    "/WEB-INF/views/login.jsp")
                    .forward(request, response);
        }
    }
}