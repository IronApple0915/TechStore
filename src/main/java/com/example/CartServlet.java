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
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    static final int MAX_QTY = 10;
    private final ProductsDAO dao = new ProductsDAO();

    /** One row on the cart page. */
    public static class CartLine {
        private final Products product;
        private final int quantity;
        CartLine(Products product, int quantity) { this.product = product; this.quantity = quantity; }
        public Products getProduct() { return product; }
        public int getQuantity() { return quantity; }
        public BigDecimal getLineTotal() { return product.getProductPrice().multiply(BigDecimal.valueOf(quantity)); }
    }

    @SuppressWarnings("unchecked")
    static Map<Integer, Integer> cart(HttpSession session) {
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    static void refreshCount(HttpSession session) {
        session.setAttribute("cartCount", cart(session).values().stream().mapToInt(Integer::intValue).sum());
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Map<Integer, Integer> cart = cart(session);
        List<CartLine> lines = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;
        for (Map.Entry<Integer, Integer> e : new ArrayList<>(cart.entrySet())) {
            Optional<Products> p = dao.get(e.getKey());
            if (p.isEmpty()) {            // product was deleted by the admin
                cart.remove(e.getKey());
                continue;
            }
            CartLine line = new CartLine(p.get(), e.getValue());
            lines.add(line);
            total = total.add(line.getLineTotal());
        }
        refreshCount(session);
        req.setAttribute("lines", lines);
        req.setAttribute("total", total);
        req.getRequestDispatcher("/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        Map<Integer, Integer> cart = cart(session);
        String action = req.getParameter("action");
        int id = parse(req.getParameter("product_id"), -1);
        int qty = parse(req.getParameter("quantity"), 1);

        switch (action == null ? "" : action) {
            case "add" -> {
                Optional<Products> p = id > 0 ? dao.get(id) : Optional.empty();
                if (p.isEmpty()) { resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found"); return; }
                int newQty = Math.min(MAX_QTY, cart.getOrDefault(id, 0) + Math.max(1, qty));
                cart.put(id, newQty);
                session.setAttribute("cartMsg", p.get().getProductName() + " was added to your cart.");
            }
            case "update" -> {
                if (qty <= 0) cart.remove(id);
                else if (cart.containsKey(id)) cart.put(id, Math.min(MAX_QTY, qty));
            }
            case "remove" -> cart.remove(id);
            case "clear" -> cart.clear();
            case "checkout" -> {
                if (!cart.isEmpty()) {
                    cart.clear();
                    session.setAttribute("orderPlaced", Boolean.TRUE);
                }
            }
            default -> { resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown cart action"); return; }
        }
        refreshCount(session);
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private static int parse(String raw, int fallback) {
        try { return Integer.parseInt(raw.trim()); } catch (RuntimeException e) { return fallback; }
    }
}
