package com.hackton.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hackton.model.AuditLog;
import com.hackton.model.Item;
import com.hackton.service.ItemService;

/**
 * F03 — Detalhar item
 * GET /items/detail?id=1
 */
@WebServlet("/items/detail")
public class ItemDetailServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ItemService service = new ItemService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String idParam = req.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {

            resp.setStatus(400);

            req.setAttribute(
                "errorMessage",
                "Parâmetro 'id' é obrigatório."
            );

            req.setAttribute("errorCode", 400);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);

            return;
        }

        try {

            int id = Integer.parseInt(idParam);

            Item item = service.buscarPorId(id);

            if (item == null) {

                resp.setStatus(404);

                req.setAttribute(
                    "errorMessage",
                    "Item #" + id + " não encontrado."
                );

                req.setAttribute("errorCode", 404);

                req.getRequestDispatcher("/WEB-INF/views/error.jsp")
                   .forward(req, resp);

                return;
            }

            List<AuditLog> logs = service.buscarAuditoria(id);

            req.setAttribute("item", item);
            req.setAttribute("auditLogs", logs);

            req.getRequestDispatcher("/WEB-INF/views/item-detail.jsp")
               .forward(req, resp);

        } catch (NumberFormatException e) {

            resp.setStatus(400);

            req.setAttribute(
                "errorMessage",
                "ID inválido: " + idParam
            );

            req.setAttribute("errorCode", 400);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);

        } catch (Exception e) {

            resp.setStatus(500);

            req.setAttribute(
                "errorMessage",
                "Erro ao buscar item: " + e.getMessage()
            );

            req.setAttribute("errorCode", 500);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);
        }
    }
}