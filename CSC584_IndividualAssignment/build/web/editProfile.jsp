<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Personal Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="edit-page">
    <div class="container">
        <h2>Edit Personal Profile</h2>
        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="update">

            <div class="form-group">
                <label for="name">Full Name:</label>
                <input type="text" id="name" name="name" value="${profile.name}" required>
            </div>

            <div class="form-group">
                <label for="studentID">Student ID:</label>
                <input type="text" id="studentID" name="studentID" value="${profile.studentID}" readonly>
            </div>

            <div class="form-group">
                <label for="programme">Programme:</label>
                <input type="text" id="programme" name="programme" value="${profile.programme}" required>
            </div>

            <div class="form-group">
                <label for="email">Email Address:</label>
                <input type="email" id="email" name="email" value="${profile.email}" required>
            </div>

            <div class="form-group">
                <label for="hobbies">Hobbies:</label>
                <input type="text" id="hobbies" name="hobbies" value="${profile.hobbies}" required>
            </div>

            <div class="form-group">
                <label for="intro">Short Self-Introduction:</label>
                <textarea id="intro" name="intro" rows="4" required>${profile.intro}</textarea>
            </div>

            <button type="submit" class="btn btn-update">Update Profile</button>
        </form>
        <a href="ProfileServlet?action=view" class="btn-back btn-secondary">Cancel</a>
    </div>
</body>
</html>