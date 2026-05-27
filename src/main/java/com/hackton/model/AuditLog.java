package com.hackton.model;

import java.time.LocalDateTime;

/**
 * Modelo de domínio — Log de auditoria (Bonus B03).
 * Registra todas as ações realizadas sobre itens.
 */
public class AuditLog {

    private int id;
    private int itemId;
    private String acao;
    private String detalhes;
    private LocalDateTime dataHora;

    // Construtor vazio
    public AuditLog() {
    }

    // Construtor para INSERT
    public AuditLog(int itemId, String acao, String detalhes) {
        this.itemId = itemId;
        this.acao = acao;
        this.detalhes = detalhes;
        this.dataHora = LocalDateTime.now();
    }

    // ====== Getters e Setters ======

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getItemId() {
        return itemId;
    }

    public void setItemId(int itemId) {
        this.itemId = itemId;
    }

    public String getAcao() {
        return acao;
    }

    public void setAcao(String acao) {
        this.acao = acao;
    }

    public String getDetalhes() {
        return detalhes;
    }

    public void setDetalhes(String detalhes) {
        this.detalhes = detalhes;
    }

    public LocalDateTime getDataHora() {
        return dataHora;
    }

    public void setDataHora(LocalDateTime dataHora) {
        this.dataHora = dataHora;
    }

    @Override
    public String toString() {
        return "AuditLog{id=" + id + ", itemId=" + itemId + ", acao='" + acao + "'}";
    }
}
