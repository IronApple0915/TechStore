/**
 * Project: JavaTechStore
 * Purpose Details: A Mock Tech Store
 * Course: Java Programming
 * Author: Alex Beauchamp
 * Date Developed: 12/07/2026
 * Last Date Changed: 12/09/2026
 * Revision: 1.0
 */

package com.example;

import entity.Products;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/admin/product/delete")
public class ProductDeleteServlet extends AdminProductServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("products", dao.getAll());
        forward(req, resp, "product_delete.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (rejectIfCsrfInvalid(req, resp)) return;

        Optional<Integer> id = parseId(req.getParameter("product_id"));
        Optional<Products> existing = id.flatMap(dao::get);
        if (existing.isEmpty()) {
            req.setAttribute("products", dao.getAll());
            req.setAttribute("errors", List.of("Please choose a valid product to delete."));
            forward(req, resp, "product_delete.jsp");
            return;
        }

        if ("delete".equals(req.getParameter("action"))) {
            dao.delete(existing.get());
            flash(req, "warning", "Product #" + existing.get().getProductId() + " \"" + existing.get().getProductName() + "\" was deleted.");
            resp.sendRedirect(req.getContextPath() + "/admin/product/read");
            return;
        }

        req.setAttribute("products", dao.getAll());
        req.setAttribute("product", existing.get());
        forward(req, resp, "product_delete.jsp");
    }
}
