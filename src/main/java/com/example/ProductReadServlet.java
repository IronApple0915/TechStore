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
import java.util.Optional;

@WebServlet("/admin/product/read")
public class ProductReadServlet extends AdminProductServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("products", dao.getAll());
        forward(req, resp, "product_read.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (rejectIfCsrfInvalid(req, resp)) return;

        String rawId = trim(req.getParameter("product_id"));
        String keyword = trim(req.getParameter("keyword"));

        if (!rawId.isEmpty()) {
            Optional<Integer> id = parseId(rawId);
            Optional<Products> found = id.flatMap(dao::get);
            if (found.isPresent()) {
                req.setAttribute("selected", found.get());
            } else {
                req.setAttribute("lookupError", "No product found with ID \"" + rawId + "\".");
            }
            req.setAttribute("products", dao.getAll());
        } else {
            req.setAttribute("products", dao.search(keyword));
            req.setAttribute("keyword", keyword);
        }
        forward(req, resp, "product_read.jsp");
    }
}
