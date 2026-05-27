package com.hackton.model;

import java.time.LocalDate;

/**
 * Modelo de domínio — Item de Achados & Perdidos.
 * Campos mapeiam diretamente a tabela 'item' no MySQL.
 */
public class Item {

    private int id;
    private String descricao;
    private String categoria;
    private String localEncontro;
    private LocalDate dataEncontro;
    private String status;       // ACHADO | DEVOLVIDO
    private String observacao;

    // Construtor vazio
    public Item() {
    }

    // Construtor completo (sem id — para INSERT)
    public Item(String descricao, String categoria, String localEncontro,
                LocalDate dataEncontro, String observacao) {
        this.descricao = descricao;
        this.categoria = categoria;
        this.localEncontro = localEncontro;
        this.dataEncontro = dataEncontro;
        this.status = "ACHADO";
        this.observacao = observacao;
    }

    // ====== Getters e Setters ======

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    public String getLocalEncontro() {
        return localEncontro;
    }

    public void setLocalEncontro(String localEncontro) {
        this.localEncontro = localEncontro;
    }

    public LocalDate getDataEncontro() {
        return dataEncontro;
    }

    public void setDataEncontro(LocalDate dataEncontro) {
        this.dataEncontro = dataEncontro;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getObservacao() {
        return observacao;
    }

    public void setObservacao(String observacao) {
        this.observacao = observacao;
    }

    @Override
    public String toString() {
        return "Item{id=" + id + ", descricao='" + descricao + "', status='" + status + "'}";
    }
}
