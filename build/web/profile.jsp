<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="com.ecourse.backend.User"%>
<%@page import="com.ecourse.backend.DatabaseUtil"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>

<%
    User user = (User) session.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    List<String> enrolledCourses = new ArrayList<>();
    String sql = "SELECT c.title FROM courses c JOIN enrollments e ON c.course_id = e.course_id WHERE e.user_id = ?";

    try(Connection conn = DatabaseUtil.getConnection();
        PreparedStatement stmt = conn.prepareStatement(sql)) {

        stmt.setString(1, user.getId());
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {
            enrolledCourses.add(rs.getString("title"));
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    request.setAttribute("enrolledCourses", enrolledCourses);
    request.setAttribute("user", user);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - E-Course</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css">
    <link rel="stylesheet" href="profile.css">
</head>

<body>
    <div class="container">
        <h1>User Profile: <c:out value="${user.name}" /></h1>

        <div class="profile-info">
            <p><strong>User ID:</strong> <c:out value="${user.id}" /></p>
            <p><strong>Name:</strong> <c:out value="${user.name}" /></p>
            <p><strong>Email:</strong> <c:out value="${user.email}" /></p>
        </div>
        
        <h2>Enrolled Courses</h2>

        <c:choose>
            <c:when test="${not empty enrolledCourses}">
                <ul class="course-list">
                    <c:forEach var="course" items="${enrolledCourses}">
                        <li><i class="fa-solid fa-graduation-cap"></i> <c:out value="${course}" /></li>
                    </c:forEach>
                </ul>
            </c:when>

            <c:otherwise>
                <p>You are not currently enrolled in any courses. 
                    <a href="<%=request.getContextPath()%>/index.jsp#courses">Browse courses now</a>
                </p>
            </c:otherwise>
        </c:choose>

        <div class="profile-actions">
            <a href="<%= request.getContextPath() %>/Auth?action=logout" class="logout-btn">Logout</a>
            <a href="<%= request.getContextPath() %>/index.jsp" class="back-link">← Back to Home Page</a>
        </div>
    </div>
</body>
</html>
