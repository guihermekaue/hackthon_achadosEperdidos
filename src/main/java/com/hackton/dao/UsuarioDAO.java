package com.hackton.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.hackton.model.Usuario;

public class UsuarioDAO {
    
    // 1. MÉTODO PARA FAZER LOGIN (Valida se o email e senha batem)
    public Usuario validar(String email, String senha) {
        String sql = "SELECT * FROM usuarios WHERE email = ? AND senha = ?";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            stmt.setString(2, senha);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Usuario usuario = new Usuario();
                    usuario.setId(rs.getInt("id"));
                    usuario.setNome(rs.getString("nome"));
                    usuario.setEmail(rs.getString("email"));
                    return usuario; // Achou a Ana! Retorna o usuário logado
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // Não achou ninguém com esse email/senha
    }

    // 2. MÉTODO PARA FAZER CADASTRO (Salva um novo usuário no banco)
    public boolean cadastrar(Usuario usuario) {
        String sql = "INSERT INTO usuarios (nome, email, senha) VALUES (?, ?, ?)";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, usuario.getNome());
            stmt.setString(2, usuario.getEmail());
            stmt.setString(3, usuario.getSenha());
            
            int linhasAfetadas = stmt.executeUpdate();
            return linhasAfetadas > 0; // Retorna true se salvou com sucesso no banco
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}