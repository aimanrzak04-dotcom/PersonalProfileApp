<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.profile.model.ProfileItem, java.util.List" %>
<%
    List<ProfileItem> searchResults = (List<ProfileItem>) request.getAttribute("searchResults");
    String searchType = (String) request.getAttribute("searchType");
    String keyword = (String) request.getAttribute("keyword");
%>
<html>
<head>
    <title>Search Results</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <img src="image/personalapp.png" class="logo">
        <h1>Search Results</h1>
        
        <p>
            Search Type: <strong><%= searchType %></strong> | 
            Keyword: <strong><%= keyword %></strong> |
            Results Found: <strong><%= searchResults.size() %></strong>
        </p>
        
        <% if (searchResults.isEmpty()) { %>
            <div class="profile-card">
                <p>No profiles found matching your search criteria.</p>
            </div>
        <% } else { %>
            <div class="profile-wrapper">
                <% for (ProfileItem profile : searchResults) { %>
                <div class="profile-card">
                    <div class="profile-title"><%= profile.getName() %></div>
                    <span><strong>Student ID:</strong> <%= profile.getStudentId() %></span>
                    <span><strong>Program:</strong> <%= profile.getProgram() %></span>
                    <span><strong>Email:</strong> <%= profile.getEmail() %></span>
                    <span><strong>Hobbies:</strong> <%= profile.getHobbies() %></span>
                    
                    <div class="action-buttons">
                        <a href="edit_profile.jsp?id=<%= profile.getId() %>">Edit</a>
                        <a href="viewProfiles.jsp">Back to All Profiles</a>
                    </div>
                </div>
                <% } %>
            </div>
        <% } %>
        
        <div style="margin-top: 20px;">
            <a href="viewProfiles.jsp">Back to All Profiles</a>
            <a href="index.html">Home</a>
        </div>
    </div>
</body>
</html>