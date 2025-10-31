package com.ecourse.backend;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Enrollment")
public class EnrollmentServlet extends HttpServlet {

    String query = "INSERT INTO enrollments (user_id, course_title) VALUES (?, ?)";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("loggedInUser");
        String courseTitle = request.getParameter("courseTitle");
        String msg;

        if (u == null) {
            msg = "Please login first.";
        } else if (courseTitle == null || courseTitle.trim().equals("")) {
            msg = "Please select a course.";
        } else {
            boolean ok = enroll(u.getId(), courseTitle);
            if (ok) {
                msg = "Enrollment successful for " + courseTitle;
            } else {
                msg = "Already enrolled or something went wrong.";
            }
        }

        session.setAttribute("message", msg);
        response.sendRedirect("index.jsp");
    }

    private boolean enroll(String userId, String courseTitle) {
        try (Connection con = DatabaseUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, userId);
            ps.setString(2, courseTitle);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            return false;
        }
    }
}
