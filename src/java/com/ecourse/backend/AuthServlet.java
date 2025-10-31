package com.ecourse.backend;

import java.io.IOException;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/Auth")
public class AuthServlet extends HttpServlet {
    
    private static final Logger LOGGER = Logger.getLogger(AuthServlet.class.getName());

    private static final String LOGIN_SQL = "SELECT user_id, name, email FROM users WHERE email = ? AND password = ?";
    private static final String SIGNUP_SQL = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String message = null;
        User user = null;

        if ("login".equals(action)) {
            user = login(email, password);
            if (user != null) {
                message = "Login successful.";
            } else {
                message = "Invalid email or password.";
            }
        } 
        else if ("signup".equals(action)) {
            String name = request.getParameter("name");
            if (register(name, email, password)) {
                user = login(email, password);
                message = "Registration successful.";
            } else {
                message = "Registration failed. Email may already exist.";
            }
        }

        HttpSession session = request.getSession();
        session.setAttribute("message", message);
        session.setAttribute("loggedInUser", user);

        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }

    private User login(String email, String password) {
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(LOGIN_SQL)) {

            stmt.setString(1, email);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new User(
                        rs.getString("user_id"),
                        rs.getString("name"),
                        rs.getString("email")
                    );
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Login error: " + email, e);
        }
        return null;
    }

    private boolean register(String name, String email, String password) {
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(SIGNUP_SQL)) {

            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, password);

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            if (e.getErrorCode() == 1062) {
                LOGGER.log(Level.WARNING, "Duplicate email: " + email);
            } else {
                LOGGER.log(Level.SEVERE, "Signup error", e);
            }
            return false;
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if ("logout".equals(request.getParameter("action"))) {
            request.getSession().invalidate();
            HttpSession newSession = request.getSession();
            newSession.setAttribute("message", "Logged out successfully.");
        }
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}
