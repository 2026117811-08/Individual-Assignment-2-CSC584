<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.ProfileBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <video autoplay muted loop playsinline id="bg-video">
        <source src="${pageContext.request.contextPath}/video/video.mp4" type="video/mp4">
    </video>
    <div class="container profile-card">
        <h2>All Student Profiles</h2>

        <a href="index.html" class="btn">+ Add New Profile</a>
        <a href="searchProfile.jsp" class="btn btn-secondary">Search Profile</a>

        <hr class="profile-divider">

        <%
            List<ProfileBean> profileList = (List<ProfileBean>) request.getAttribute("profileList");
            if (profileList != null && !profileList.isEmpty()) {
                for (ProfileBean p : profileList) {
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
        <p style="text-align: center; color: #555;">No student profiles found.</p>
        <%
            }
        %>
    </div>
</body>
</html>
