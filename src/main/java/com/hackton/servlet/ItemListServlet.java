package com.hackton.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hackton.model.Item;
import com.hackton.service.ItemService;

/**
 * F02 — Listar itens
 * GET /items
 */
@WebServlet("/items")
public class ItemListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ItemService service = new ItemService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String status = req.getParameter("status");
        String busca = req.getParameter("busca");
        String ordem = req.getParameter("ordem");

        try {

            List<Item> itens = service.listar(status, busca, ordem);

            req.setAttribute("itens", itens);
            req.setAttribute("statusFiltro", status);
            req.setAttribute("buscaFiltro", busca);
            req.setAttribute("ordemFiltro", ordem);

            req.getRequestDispatcher("/WEB-INF/views/item-list.jsp")
               .forward(req, resp);

        } catch (Exception e) {

            resp.setStatus(500);

            req.setAttribute(
                "errorMessage",
                "Erro ao listar itens: " + e.getMessage()
            );

            req.setAttribute("errorCode", 500);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);
        }
    }
}