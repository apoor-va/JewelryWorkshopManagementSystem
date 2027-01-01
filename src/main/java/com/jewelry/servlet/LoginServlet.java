package com.jewelry.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String adminUsername = System.getenv("JEWELRY_ADMIN_USERNAME");
        String adminPassword = System.getenv("JEWELRY_ADMIN_PASSWORD");

        if (username != null && password != null
                && adminUsername != null && adminPassword != null
                && username.equals(adminUsername)
                && password.equals(adminPassword)) {

            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            response.sendRedirect("dashboard.jsp");

        } else {
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
