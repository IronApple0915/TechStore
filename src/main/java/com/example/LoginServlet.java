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

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

@WebServlet("/admin/login")
public class LoginServlet extends HttpServlet {

    private static final SecureRandom RANDOM = new SecureRandom();

    static String setting(String env, String prop, String fallback) {
        String v = System.getProperty(prop);
        if (v == null || v.isBlank()) v = System.getenv(env);
        return (v == null || v.isBlank()) ? fallback : v;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/admin/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String expectedUser = setting("TECHSTORE_ADMIN_USER", "techstore.admin.user", "admin");
        String expectedPass = setting("TECHSTORE_ADMIN_PASSWORD", "techstore.admin.password", null);
        if (expectedPass == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/login?error=config");
            return;
        }

        String user = req.getParameter("username");
        String pass = req.getParameter("password");
        if (user != null && pass != null && same(expectedUser, user) && same(expectedPass, pass)) {
            HttpSession session = req.getSession();
            req.changeSessionId();
            session.setAttribute("user", user);
            byte[] token = new byte[32];
            RANDOM.nextBytes(token);
            session.setAttribute("csrf", Base64.getUrlEncoder().withoutPadding().encodeToString(token));
            resp.sendRedirect(req.getContextPath() + "/admin/product/read");
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/login?error=1");
        }
    }


    private static boolean same(String a, String b) {
        return MessageDigest.isEqual(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    }
}
