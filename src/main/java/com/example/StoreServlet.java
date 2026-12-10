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
import entity.ProductsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/store")
public class StoreServlet extends HttpServlet {

    private final ProductsDAO dao = new ProductsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String rawId = req.getParameter("id");
        if (rawId != null) {
            Optional<Products> p;
            try {
                p = dao.get(Integer.parseInt(rawId.trim()));
            } catch (NumberFormatException e) {
                p = Optional.empty();
            }
            if (p.isEmpty()) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
                return;
            }
            req.setAttribute("product", p.get());
            req.getRequestDispatcher("/details.jsp").forward(req, resp);
            return;
        }

        String q = req.getParameter("q");
        req.setAttribute("q", q == null ? "" : q.trim());
        req.setAttribute("products", dao.search(q));
        req.getRequestDispatcher("/store.jsp").forward(req, resp);
    }
}
