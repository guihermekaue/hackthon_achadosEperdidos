package com.hackton.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hackton.model.Item;
import com.hackton.service.ItemService;

/**
 * B04 — Endpoint JSON /api/items (somente leitura).
 * GET /api/items         → todos os itens
 * GET /api/items?id=1    → item específico
 */
@WebServlet("/api/items")
public class ItemApiServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final ItemService service = new ItemService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");

        PrintWriter out = resp.getWriter();

        String idParam = req.getParameter("id");

        try {
            if (idParam != null && !idParam.trim().isEmpty()) {
                int id = Integer.parseInt(idParam);
                Item item = service.buscarPorId(id);

                if (item == null) {
                    resp.setStatus(404);
                    out.print("{\"erro\":\"Item nao encontrado\",\"id\":" + id + "}");
                } else {
                    out.print(itemToJson(item));
                }
            } else {
                String status = req.getParameter("status");
                String busca  = req.getParameter("busca");
                String ordem  = req.getParameter("ordem");

                List<Item> itens = service.listar(status, busca, ordem);
                out.print(listToJson(itens));
            }
        } catch (NumberFormatException e) {
            resp.setStatus(400);
            out.print("{\"erro\":\"ID invalido\"}");
        } catch (Exception e) {
            resp.setStatus(500);
            out.print("{\"erro\":\"Erro interno: " + escapeJson(e.getMessage()) + "\"}");
        }

        out.flush();
    }

    private String itemToJson(Item item) {
        StringBuilder sb = new StringBuilder();
        sb.append("{");
        sb.append("\"id\":").append(item.getId()).append(",");
        sb.append("\"descricao\":\"").append(escapeJson(item.getDescricao())).append("\",");
        sb.append("\"categoria\":\"").append(escapeJson(item.getCategoria())).append("\",");
        sb.append("\"localEncontro\":\"").append(escapeJson(item.getLocalEncontro())).append("\",");
        sb.append("\"dataEncontro\":\"").append(item.getDataEncontro()).append("\",");
        sb.append("\"status\":\"").append(escapeJson(item.getStatus())).append("\",");
        sb.append("\"observacao\":");
        if (item.getObservacao() != null) {
            sb.append("\"").append(escapeJson(item.getObservacao())).append("\"");
        } else {
            sb.append("null");
        }
        sb.append("}");
        return sb.toString();
    }

    private String listToJson(List<Item> itens) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < itens.size(); i++) {
            if (i > 0) sb.append(",");
            sb.append(itemToJson(itens.get(i)));
        }
        sb.append("]");
        return sb.toString();
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }
}
