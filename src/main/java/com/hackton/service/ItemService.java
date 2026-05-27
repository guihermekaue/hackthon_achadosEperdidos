package com.hackton.service;

import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.hackton.dao.AuditLogDAO;
import com.hackton.dao.ItemDAO;
import com.hackton.model.AuditLog;
import com.hackton.model.Item;

/**
 * Camada de serviço — regras de negócio e validação.
 * Orquestra ItemDAO + AuditLogDAO.
 */
public class ItemService {

    private final ItemDAO itemDAO = new ItemDAO();
    private final AuditLogDAO auditLogDAO = new AuditLogDAO();

    // ==================== VALIDAÇÃO ====================

    public List<String> validar(Item item) {
        List<String> erros = new ArrayList<>();

        if (item.getDescricao() == null || item.getDescricao().trim().isEmpty()) {
            erros.add("Descrição é obrigatória.");
        } else if (item.getDescricao().trim().length() > 120) {
            erros.add("Descrição deve ter no máximo 120 caracteres.");
        }

        if (item.getCategoria() == null || item.getCategoria().trim().isEmpty()) {
            erros.add("Categoria é obrigatória.");
        } else if (item.getCategoria().trim().length() > 40) {
            erros.add("Categoria deve ter no máximo 40 caracteres.");
        }

        if (item.getLocalEncontro() == null || item.getLocalEncontro().trim().isEmpty()) {
            erros.add("Local é obrigatório.");
        } else if (item.getLocalEncontro().trim().length() > 80) {
            erros.add("Local deve ter no máximo 80 caracteres.");
        }

        if (item.getDataEncontro() == null) {
            erros.add("Data de encontro é obrigatória.");
        } else if (item.getDataEncontro().isAfter(LocalDate.now())) {
            erros.add("Data de encontro não pode ser no futuro.");
        }

        if (item.getObservacao() != null && item.getObservacao().trim().length() > 255) {
            erros.add("Observação deve ter no máximo 255 caracteres.");
        }

        return erros;
    }

    // ==================== OPERAÇÕES ====================

    public int cadastrar(Item item) throws SQLException {
        item.setStatus("ACHADO");
        int id = itemDAO.insert(item);
        auditLogDAO.insert(new AuditLog(id, "CADASTRO", "Item cadastrado: " + item.getDescricao()));
        return id;
    }

    public List<Item> listar(String statusFilter, String searchTerm, String orderBy) throws SQLException {
        return itemDAO.findAll(statusFilter, searchTerm, orderBy);
    }

    public Item buscarPorId(int id) throws SQLException {
        return itemDAO.findById(id);
    }

    public boolean marcarDevolvido(int id) throws SQLException {
        boolean ok = itemDAO.updateStatus(id, "DEVOLVIDO");
        if (ok) {
            auditLogDAO.insert(new AuditLog(id, "DEVOLUCAO", "Item marcado como devolvido"));
        }
        return ok;
    }

    public boolean desfazerDevolucao(int id) throws SQLException {
        boolean ok = itemDAO.updateStatus(id, "ACHADO");
        if (ok) {
            auditLogDAO.insert(new AuditLog(id, "DESFAZER_DEVOLUCAO", "Devolução desfeita — status voltou para ACHADO"));
        }
        return ok;
    }

    /**
     * Exclui item (F05).
     * Registra o log ANTES de excluir (item ainda existe no banco).
     * O audit_log é apagado junto via ON DELETE CASCADE — comportamento esperado.
     */
    public boolean excluir(int id) throws SQLException {
        // Busca descrição antes de deletar para logar
        Item item = itemDAO.findById(id);
        if (item == null) return false;

        // Loga primeiro (item ainda existe, FK é satisfeita)
        auditLogDAO.insert(new AuditLog(id, "EXCLUSAO", "Item excluído: " + item.getDescricao()));

        // Deleta o item (cascade apaga o log — OK, item sumiu do sistema)
        return itemDAO.delete(id);
    }

    public List<AuditLog> buscarAuditoria(int itemId) throws SQLException {
        return auditLogDAO.findByItemId(itemId);
    }
}
