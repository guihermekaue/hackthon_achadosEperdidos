package com.hackton.servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hackton.model.Item;
import com.hackton.service.ItemService;

@WebServlet("/items/new")
public class ItemCreateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ItemService service = new ItemService();

    private List<String> getCategorias() {

        return Arrays.asList(
            "Celular",
            "Documento",
            "Bolsa",
            "Eletronico",
            "Roupa",
            "Chave",
            "Outros"
        );
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setAttribute("categorias", getCategorias());

        req.getRequestDispatcher("/WEB-INF/views/item-form.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        Item item = new Item();

        item.setDescricao(req.getParameter("descricao"));
        item.setCategoria(req.getParameter("categoria"));
        item.setLocalEncontro(req.getParameter("localEncontro"));
        item.setObservacao(req.getParameter("observacao"));

        String dataStr = req.getParameter("dataEncontro");

        if (dataStr != null && !dataStr.trim().isEmpty()) {

            try {

                item.setDataEncontro(LocalDate.parse(dataStr));

            } catch (Exception e) {

                item.setDataEncontro(null);
            }
        }

        List<String> erros = service.validar(item);

        if (!erros.isEmpty()) {

            resp.setStatus(400);

            req.setAttribute("erros", erros);
            req.setAttribute("item", item);
            req.setAttribute("categorias", getCategorias());

            req.getRequestDispatcher("/WEB-INF/views/item-form.jsp")
               .forward(req, resp);

            return;
        }

        try {

            int id = service.cadastrar(item);

            resp.sendRedirect(
                req.getContextPath()
                + "/items/detail?id="
                + id
                + "&msg=cadastrado"
            );

        } catch (Exception e) {

            resp.setStatus(500);

            req.setAttribute(
                "errorMessage",
                "Erro ao cadastrar item: " + e.getMessage()
            );

            req.setAttribute("errorCode", 500);

            req.getRequestDispatcher("/WEB-INF/views/error.jsp")
               .forward(req, resp);
        }
    }
}