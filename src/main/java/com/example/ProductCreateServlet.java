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

@WebServlet("/admin/product/create")
public class ProductCreateServlet extends AdminProductServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        forward(req, resp, "product_create.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (rejectIfCsrfInvalid(req, resp)) return;

        List<String> errors = newErrors();
        Products p = readForm(req, errors);
        if (!errors.isEmpty()) {
            req.setAttribute("errors", errors);
            req.setAttribute("product", p);
            forward(req, resp, "product_create.jsp");
            return;
        }
        dao.insert(p);
        flash(req, "success", "Product #" + p.getProductId() + " \"" + p.getProductName() + "\" was created.");
        // Post/Redirect/Get prevents a duplicate insert if the page is refreshed.
        resp.sendRedirect(req.getContextPath() + "/admin/product/read");
    }
}
