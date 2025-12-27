<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.profile.model.ProfileItem" %> <!-- CHANGE to ProfileItem -->
<%
    ProfileItem profile = (ProfileItem) request.getAttribute("profile");
    if (profile == null) {
        response.sendRedirect("add_profile.jsp");
        return;
    }
%>
<html>
<head>
    <title>Profile Saved</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <img src="image/personalapp.png" class="logo">
        <h1>Profile Saved Successfully!</h1>
        
        <div class="profile-card" style="max-width: 600px; margin: 20px auto;">
            <div class="profile-title"><%= profile.getName() %></div>
            <p><strong>Student ID:</strong> <%= profile.getStudentId() %></p>
            <p><strong>Program:</strong> <%= profile.getProgram() %></p>
            <p><strong>Email:</strong> <%= profile.getEmail() %></p>
            <p><strong>Hobbies:</strong> <%= profile.getHobbies() %></p>
            <p><strong>Introduction:</strong><br><%= profile.getIntroduction() %></p>
            
            <div style="margin-top: 20px;">
                <a href="add_profile.jsp">Add Another Profile</a>
                <a href="viewProfiles.jsp">View All Profiles</a>
                <a href="index.html">Home</a>
            </div>
        </div>
    </div>
</body>
</html>