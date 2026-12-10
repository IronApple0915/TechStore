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

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/admin/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getRequestURI().substring(req.getContextPath().length());
        HttpSession session = req.getSession(false);
        boolean loggedIn = session != null && session.getAttribute("user") != null;
        boolean loginPage = path.equals("/admin/login") || path.equals("/admin/login.jsp");

        if (loggedIn || loginPage) {
            // Admin pages should never be served from the browser cache after logout.
            resp.setHeader("Cache-Control", "no-store");
            chain.doFilter(request, response);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
        }
    }
}
