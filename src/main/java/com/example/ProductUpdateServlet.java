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

@WebServlet("/admin/product/update")
public class ProductUpdateServlet extends AdminProductServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("products", dao.getAll());
        forward(req, resp, "product_update.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (rejectIfCsrfInvalid(req, resp)) return;
        req.setAttribute("products", dao.getAll());

        Optional<Integer> id = parseId(req.getParameter("product_id"));
        Optional<Products> existing = id.flatMap(dao::get);
        if (existing.isEmpty()) {
            req.setAttribute("errors", List.of("Please choose a valid product to update."));
            forward(req, resp, "product_update.jsp");
            return;
        }

        if ("save".equals(req.getParameter("action"))) {
            List<String> errors = newErrors();
            Products edited = readForm(req, errors);
            edited.setProductId(existing.get().getProductId());
            if (!errors.isEmpty()) {
                req.setAttribute("errors", errors);
                req.setAttribute("product", edited);
                forward(req, resp, "product_update.jsp");
                return;
            }
            dao.update(edited);
            flash(req, "success", "Product #" + edited.getProductId() + " \"" + edited.getProductName() + "\" was updated.");
            resp.sendRedirect(req.getContextPath() + "/admin/product/read");
            return;
        }

        req.setAttribute("product", existing.get());
        forward(req, resp, "product_update.jsp");
    }
}
