<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Simple Profile List</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <img src="image/personalapp.png" class="logo">
        <h1>Simple Profile List</h1>
        
        <div style="margin-bottom: 20px;">
            <a href="add_profile.jsp">Add New Profile</a>
            <a href="viewProfiles.jsp">View with Search/Filter</a>
            <a href="index.html">Home</a>
        </div>
        
        <div class="profile-wrapper">
            <%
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
            %>
            <div class="profile-card">
                <div class="profile-title"><%= rs.getString("NAME") %></div>
                <span><strong>Student ID:</strong> <%= rs.getString("STUDENT_ID") %></span>
                <span><strong>Program:</strong> <%= rs.getString("PROGRAM") %></span>
                <span><strong>Email:</strong> <%= rs.getString("EMAIL") %></span>
                <span><strong>Hobbies:</strong> <%= rs.getString("HOBBIES") %></span>
                <span><strong>Introduction:</strong> 
                    <% 
                        String intro = rs.getString("INTRODUCTION");
                        if (intro.length() > 100) {
                            out.print(intro.substring(0, 100) + "...");
                        } else {
                            out.print(intro);
                        }
                    %>
                </span>
                
                <div class="action-buttons">
                    <a href="edit_profile.jsp?id=<%= rs.getInt("ID") %>">Edit</a>
                    <a href="<%= request.getContextPath() %>/DeleteProfileServlet?id=<%= rs.getInt("ID") %>"
                       class="delete-btn"
                       onclick="return confirm('Delete this profile?')">Delete</a>
                </div>
            </div>
            <%
                    }
                } catch (Exception e) {
                    out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException e) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
                    if (conn != null) try { conn.close(); } catch (SQLException e) {}
                }
            %>
        </div>
    </div>
</body>
</html>