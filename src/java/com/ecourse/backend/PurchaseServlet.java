package com.ecourse.backend;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/purchase")
public class PurchaseServlet extends HttpServlet {

    String findCourse = "SELECT course_id FROM courses WHERE title = ?";
    String checkEnroll = "SELECT enrollment_id FROM enrollments WHERE user_id = ? AND course_id = ?";
    String insertEnroll = "INSERT INTO enrollments (user_id, course_id, enrollment_date) VALUES (?, ?, NOW())";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession s = req.getSession(false);
        User u = (s != null) ? (User) s.getAttribute("loggedInUser") : null;
        String title = req.getParameter("courseTitle");
        String msg = "";

        if (u == null) {
            msg = "Please login first.";
            s.setAttribute("message", msg);
            res.sendRedirect("index.jsp");
            return;
        }

        if (title == null || title.trim().equals("")) {
            msg = "No course selected.";
            s.setAttribute("message", msg);
            res.sendRedirect("index.jsp");
            return;
        }

        String userId = u.getId();
        int courseId = -1;

        try (Connection con = DatabaseUtil.getConnection()) {

            try (PreparedStatement ps = con.prepareStatement(findCourse)) {
                ps.setString(1, title);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        courseId = rs.getInt("course_id");
                    }
                }
            }

            if (courseId == -1) {
                msg = "Course not found.";
            } else {
                boolean already = false;

                try (PreparedStatement ps = con.prepareStatement(checkEnroll)) {
                    ps.setString(1, userId);
                    ps.setInt(2, courseId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) already = true;
                    }
                }

                if (already) {
                    msg = "You are already enrolled.";
                } else {
                    try (PreparedStatement ps = con.prepareStatement(insertEnroll)) {
                        ps.setString(1, userId);
                        ps.setInt(2, courseId);
                        if (ps.executeUpdate() > 0) {
                            msg = "Purchase successful for " + title;
                        } else {
                            msg = "Purchase failed.";
                        }
                    }
                }
            }

        } catch (SQLException e) {
            msg = "Database error. Try again.";
        }

        s.setAttribute("message", msg);
        res.sendRedirect("index.jsp");
    }
}
