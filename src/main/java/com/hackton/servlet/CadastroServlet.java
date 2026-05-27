package com.hackton.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hackton.dao.UsuarioDAO;
import com.hackton.model.Usuario;

@WebServlet("/cadastro")
public class CadastroServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UsuarioDAO usuarioDAO = new UsuarioDAO();

    // Exibe a tela de cadastro
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/cadastro.jsp").forward(request, response);
    }

    // Processa os dados enviados pelo formulário de cadastro
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); // Garante que acentos fiquem certos
        
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        // Cria o objeto usuário com o que veio da tela
        Usuario novoUsuario = new Usuario();
        novoUsuario.setNome(nome);
        novoUsuario.setEmail(email);
        novoUsuario.setSenha(senha);

        // Tenta salvar no banco
        boolean cadastrou = usuarioDAO.cadastrar(novoUsuario);

        if (cadastrou) {
            // Se deu certo, manda o usuário para o login com aviso de sucesso
            request.setAttribute("sucesso", "Cadastro realizado! Faça seu login.");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
        } else {
            // Se deu erro (ex: e-mail repetido), avisa na tela de cadastro
            request.setAttribute("erro", "Erro ao cadastrar. Verifique os dados ou tente outro e-mail.");
            request.getRequestDispatcher("/WEB-INF/views/cadastro.jsp").forward(request, response);
        }
    }
}