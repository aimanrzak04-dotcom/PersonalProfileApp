<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.profile.model.ProfileItem, java.util.*" %>
<%
    
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;}
        
    List<ProfileItem> profiles = new ArrayList<ProfileItem>();
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    
    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        conn = DriverManager.getConnection(
            "jdbc:derby://localhost:1527/StudentProfileDB", "app", "app");
        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT * FROM STUDENT ORDER BY NAME");
        
        while (rs.next()) {
                ProfileItem profile = new ProfileItem();  // Use default constructor
                    profile.setId(rs.getInt("ID"));
                    profile.setName(rs.getString("NAME"));
                    profile.setStudentId(rs.getString("STUDENT_ID"));
                    profile.setProgram(rs.getString("PROGRAM"));
                    profile.setEmail(rs.getString("EMAIL"));
                    profile.setHobbies(rs.getString("HOBBIES"));
                    profile.setIntroduction(rs.getString("INTRODUCTION"));
                    profiles.add(profile);
                    }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>
<html>
<head>
    <title>All Profiles</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .filter-form {
            background: white;
            padding: 20px;
            margin: 20px auto;
            width: 80%;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .filter-form input, .filter-form select {
            margin: 5px 10px;
            padding: 8px;
        }
        .action-buttons a {
            margin: 0 5px;
            padding: 5px 10px;
            font-size: 14px;
        }
        .delete-btn {
            background-color: #ff4444;
        }
        .delete-btn:hover {
            background-color: #cc0000;
        }
        .search-btn {
            background-color: #4CAF50;
        }
        .search-btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <img src="image/personalapp.png" class="logo">
        <h1>All Student Profiles</h1>
        
        <!-- SEARCH/FILTER FORM (Unique Feature) -->
        <div class="filter-form">
            <form method="get" action="viewProfiles.jsp">
                <h3>Search & Filter Profiles</h3>
                Search by Name: 
                <input type="text" name="searchName" 
                       value="<%= request.getParameter("searchName") != null ? request.getParameter("searchName") : "" %>">
                
                Search by Student ID: 
                <input type="text" name="searchId" 
                       value="<%= request.getParameter("searchId") != null ? request.getParameter("searchId") : "" %>">
                
                Filter by Program:
                 <select name="filterProgram">
                    <option value="">All Programs</option>
                    <option value="Computer Science" <%= "Computer Science".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Computer Science</option>
                    <option value="Information Technology" <%= "Information Technology".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Information Technology</option>
                    <option value="Software Engineering" <%= "Software Engineering".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Software Engineering</option>
                    <option value="Data Science" <%= "Data Science".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Data Science</option>
                    <option value="Cyber Security" <%= "Cyber Security".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Cyber Security</option>
                    <option value="Artificial Intelligence" <%= "Artificial Intelligence".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Artificial Intelligence</option>
                    <option value="Network Engineering" <%= "Network Engineering".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Network Engineering</option>
                    <option value="Engineering" <%= "Engineering".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Engineering</option>
                    <option value="Mechanical Engineering" <%= "Mechanical Engineering".equals(request.getParameter("filterProgram")) ? "selected" : "" %>>Mechanical Engineering</option>

                </select>
                
                <button type="submit" class="search-btn">Search/Filter</button>
                <a href="viewProfiles.jsp" class="search-btn">Clear Filters</a>
            </form>
        </div>
        
        <!-- Profile Count -->
        <p>Total Profiles: <%= profiles.size() %></p>
        
        <!-- Profiles List -->
        <div class="profile-wrapper">
            <%
                String searchName = request.getParameter("searchName");
                String searchId = request.getParameter("searchId");
                String filterProgram = request.getParameter("filterProgram");
                
                for (ProfileItem profile : profiles) {
                    // Apply filters if specified
                    if (searchName != null && !searchName.isEmpty() && 
                        !profile.getName().toLowerCase().contains(searchName.toLowerCase())) {
                        continue;
                    }
                    if (searchId != null && !searchId.isEmpty() && 
                        !profile.getStudentId().toLowerCase().contains(searchId.toLowerCase())) {
                        continue;
                    }
                    if (filterProgram != null && !filterProgram.isEmpty() && 
                        !profile.getProgram().equalsIgnoreCase(filterProgram)) {
                        continue;
                    }
            %>
            <div class="profile-card">
                <div class="profile-title"><%= profile.getName() %></div>
                <span><strong>Student ID:</strong> <%= profile.getStudentId() %></span>
                <span><strong>Program:</strong> <%= profile.getProgram() %></span>
                <span><strong>Email:</strong> <%= profile.getEmail() %></span>
                <span><strong>Hobbies:</strong> <%= profile.getHobbies() %></span>
                <span><strong>Introduction:</strong> <%= profile.getIntroduction().length() > 100 ? 
                    profile.getIntroduction().substring(0, 100) + "..." : profile.getIntroduction() %></span>
                
                <div class="action-buttons">
                        <a href="edit_profile.jsp?id=<%= profile.getId() %>">Edit</a>
                        <a href="<%= request.getContextPath() %>/DeleteProfileServlet?id=<%= profile.getId() %>"
                        class="delete-btn"
                        onclick="return confirm('Are you sure you want to delete this profile?')">Delete</a>
                </div>
            </div>
            <%
                }
            %>
        </div>
        
        <div style="margin-top: 20px;">
            <a href="add_profile.jsp">Add New Profile</a>
            <a href="index.html">Home</a>
        </div>
    </div>
</body>
</html>
