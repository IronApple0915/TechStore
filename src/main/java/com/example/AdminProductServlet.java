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
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.security.MessageDigest;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;


public abstract class AdminProductServlet extends HttpServlet {

    protected final ProductsDAO dao = new ProductsDAO();

    static final int MAX_NAME = 100, MAX_DESC = 500, MAX_COLOR = 30, MAX_SIZE = 30;
    static final BigDecimal MAX_PRICE = new BigDecimal("99999999.99");

    protected boolean csrfValid(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        String expected = session == null ? null : (String) session.getAttribute("csrf");
        String actual = req.getParameter("csrf");
        return expected != null && actual != null
                && MessageDigest.isEqual(expected.getBytes(StandardCharsets.UTF_8), actual.getBytes(StandardCharsets.UTF_8));
    }

    protected boolean rejectIfCsrfInvalid(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (!csrfValid(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid or expired form. Please reload the page and try again.");
            return true;
        }
        return false;
    }

    protected void flash(HttpServletRequest req, String type, String message) {
        req.getSession().setAttribute("flashType", type);
        req.getSession().setAttribute("flash", message);
    }

    protected void forward(HttpServletRequest req, HttpServletResponse resp, String jsp) throws ServletException, IOException {
        req.getRequestDispatcher("/admin/" + jsp).forward(req, resp);
    }

    protected static String trim(String s) {
        return s == null ? "" : s.trim();
    }

    protected static Optional<Integer> parseId(String raw) {
        try {
            int id = Integer.parseInt(trim(raw));
            return id > 0 ? Optional.of(id) : Optional.empty();
        } catch (NumberFormatException e) {
            return Optional.empty();
        }
    }

    protected static Products readForm(HttpServletRequest req, List<String> errors) {
        Products p = new Products();
        p.setProductName(trim(req.getParameter("product_name")));
        p.setProductDescription(trim(req.getParameter("product_description")));
        p.setProductColor(trim(req.getParameter("product_color")));
        p.setProductSize(trim(req.getParameter("product_size")));

        check(p.getProductName(), "Name", MAX_NAME, errors);
        check(p.getProductDescription(), "Description", MAX_DESC, errors);
        check(p.getProductColor(), "Color", MAX_COLOR, errors);
        check(p.getProductSize(), "Size", MAX_SIZE, errors);

        String rawPrice = trim(req.getParameter("product_price"));
        try {
            BigDecimal price = new BigDecimal(rawPrice);
            if (price.signum() < 0 || price.compareTo(MAX_PRICE) > 0) {
                errors.add("Price must be between 0 and 99,999,999.99.");
            } else if (price.scale() > 2) {
                errors.add("Price can have at most two decimal places.");
            } else {
                p.setProductPrice(price);
            }
        } catch (NumberFormatException e) {
            errors.add("Price must be a number, e.g. 199.99.");
        }
        return p;
    }

    private static void check(String value, String label, int max, List<String> errors) {
        if (value.isEmpty()) errors.add(label + " is required.");
        else if (value.length() > max) errors.add(label + " must be " + max + " characters or fewer.");
    }

    protected static List<String> newErrors() {
        return new ArrayList<>();
    }
}
