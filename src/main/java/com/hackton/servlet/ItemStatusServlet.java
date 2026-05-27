package com.hackton.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hackton.service.ItemService;

/**
 * F04 — Alterar status do item
 * POST /items/status
 */
@WebServlet("/items/status")
public class ItemStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ItemService service = new ItemService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String idParam = req.getParameter("id");
        String acao = req.getParameter("acao");

        if (idParam == null || acao == null) {

            resp.setStatus(400);

            req.setAttribute(
                "errorMessage",
                "Parâmetros 'id' e 'acao' são obrigatórios."
            );

            req.setAttribute("errorCode", 400);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);

            return;
        }

        try {

            int id = Integer.parseInt(idParam);

            boolean ok;

            if ("devolver".equals(acao)) {

                ok = service.marcarDevolvido(id);

            } else if ("desfazer".equals(acao)) {

                ok = service.desfazerDevolucao(id);

            } else {

                resp.setStatus(400);

                req.setAttribute(
                    "errorMessage",
                    "Ação inválida: " + acao
                );

                req.setAttribute("errorCode", 400);

                req.getRequestDispatcher("/WEB-INF/views/error.jsp")
                   .forward(req, resp);

                return;
            }

            if (ok) {

                resp.sendRedirect(
                    req.getContextPath()
                    + "/items/detail?id="
                    + id
                    + "&msg="
                    + acao
                );

            } else {

                resp.setStatus(404);

                req.setAttribute(
                    "errorMessage",
                    "Item #" + id + " não encontrado."
                );

                req.setAttribute("errorCode", 404);

                req.getRequestDispatcher("/WEB-INF/views/error.jsp")
                   .forward(req, resp);
            }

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
                "Erro ao alterar status: " + e.getMessage()
            );

            req.setAttribute("errorCode", 500);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);
        }
    }
}