<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.ProfileBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Student Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container profile-card">
        <h2>Search Student Profile</h2>

        <form action="ProfileServlet" method="get">
            <input type="hidden" name="action" value="search">
            <div class="form-group">
                <label for="keyword">Student ID or Name:</label>
                <input type="text" id="keyword" name="keyword" value="${param.keyword}" required>
            </div>
            <button type="submit" class="btn btn-search">Search</button>
        </form>

        <hr class="profile-divider">

        <%
            String keyword = request.getParameter("keyword");
            List<ProfileBean> results = (List<ProfileBean>) request.getAttribute("searchResults");

            if (keyword != null && !keyword.trim().isEmpty()) {
                if (results != null && !results.isEmpty()) {
                    for (ProfileBean p : results) {
        %>
        <div class="profile-details">
            <p><strong>Name:</strong> <%= p.getName() %></p>
            <p><strong>Student ID:</strong> <%= p.getStudentID() %></p>
            <p><strong>Programme:</strong> <%= p.getProgramme() %></p>
            <p><strong>Email:</strong> <%= p.getEmail() %></p>
            <p><strong>Hobbies:</strong> <%= p.getHobbies() %></p>
            <div class="bio-section">
                <strong>Self-Introduction:</strong>
                <p class="bio-text"><%= p.getIntro() %></p>
            </div>
            <a href="ProfileServlet?action=edit&studentID=<%= p.getStudentID() %>" class="btn btn-edit">Edit Profile</a>
            <a href="ProfileServlet?action=confirmDelete&studentID=<%= p.getStudentID() %>" class="btn btn-delete">Delete Profile</a>
        </div>
        <hr class="profile-divider">
        <%
                    }
                } else {
        %>
        <p style="text-align: center; color: #555;">No matching profile found.</p>
        <%
                }
            }
        %>

        <a href="ProfileServlet?action=view" class="btn-back btn-secondary">← Back to All Profiles</a>
    </div>
</body>
</html>
