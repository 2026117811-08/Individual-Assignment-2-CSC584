<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Personal Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container profile-card">
        <h2>Delete Personal Profile</h2>
        <div class="profile-details">
            <p><strong>Name:</strong> ${profile.name}</p>
            <p><strong>Student ID:</strong> ${profile.studentID}</p>
            <p><strong>Programme:</strong> ${profile.programme}</p>
            <p><strong>Email:</strong> ${profile.email}</p>
            <p><strong>Hobbies:</strong> ${profile.hobbies}</p>
            <div class="bio-section">
                <strong>Self-Introduction:</strong>
                <p class="bio-text">${profile.intro}</p>
            </div>
        </div>
        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="studentID" value="${profile.studentID}">
            <button type="submit" class="btn btn-delete">Confirm Delete</button>
        </form>
        <a href="ProfileServlet?action=view" class="btn-back btn-secondary">Cancel</a>
    </div>
</body>
</html>