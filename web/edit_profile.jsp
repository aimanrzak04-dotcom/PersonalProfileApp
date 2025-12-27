<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<html>
<head>
    <title>Edit Profile</title>
    <link rel="stylesheet" href="style.css">
    <script>
        function toggleOtherProgram() {
            var programSelect = document.getElementById("program");
            var otherProgramDiv = document.getElementById("otherProgramDiv");
            var otherProgramInput = document.getElementById("otherProgram");
            
            if (programSelect.value === "Other") {
                otherProgramDiv.style.display = "block";
                otherProgramInput.required = true;
            } else {
                otherProgramDiv.style.display = "none";
                otherProgramInput.required = false;
                otherProgramInput.value = "";
            }
        }
        
        function prepareProgramValue() {
            var programSelect = document.getElementById("program");
            var otherProgramInput = document.getElementById("otherProgram");
            var hiddenProgram = document.getElementById("hiddenProgram");
            
            if (programSelect.value === "Other" && otherProgramInput.value.trim() !== "") {
                hiddenProgram.value = otherProgramInput.value.trim();
            } else {
                hiddenProgram.value = programSelect.value;
            }
            return true;
        }
        
        // Initialize on page load
        window.onload = function() {
            toggleOtherProgram();
        };
    </script>
</head>
<body>
    <div class="container">
        <div style="text-align: center; margin-bottom: 20px;">
            <img src="image/personalapp.png" class="logo" 
                 style="display: inline-block; max-width: 200px; height: auto;">
        </div>
        
        <h1>Edit Profile</h1>
        
        <%
            if (session.getAttribute("user") == null) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            int id = Integer.parseInt(request.getParameter("id"));
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            
            try {
                conn = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/StudentProfileDB", "app", "app");
                ps = conn.prepareStatement("SELECT * FROM STUDENT WHERE ID=?");
                ps.setInt(1, id);
                rs = ps.executeQuery();
                
                if (rs.next()) {
                    String currentProgram = rs.getString("PROGRAM");
                    
                    // Check if current program is in the standard list
                    boolean isStandardProgram = false;
                    String[] standardPrograms = {
                        "Computer Science", "Information Technology", "Software Engineering",
                        "Data Science", "Cyber Security", "Artificial Intelligence",
                        "Network Engineering", "Multimedia Technology", "Business Information System"
                    };
                    
                    for(String prog : standardPrograms) {
                        if(prog.equals(currentProgram)) {
                            isStandardProgram = true;
                            break;
                        }
                    }
                    
                    // Determine initial values
                    String selectValue = isStandardProgram ? currentProgram : "Other";
                    String otherValue = isStandardProgram ? "" : currentProgram;
        %>
        
        <form action="EditProfileServlet" method="post" onsubmit="return prepareProgramValue()">
            <input type="hidden" name="id" value="<%= rs.getInt("ID") %>">
            
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="name" value="<%= rs.getString("NAME") %>" required>
            </div>
            
            <div class="form-group">
                <label>Student ID:</label>
                <input type="text" name="studentId" value="<%= rs.getString("STUDENT_ID") %>" required>
            </div>
            
            <div class="form-group">
                <label>Program:</label>
                <select id="program" name="program" required onchange="toggleOtherProgram()">
                    <option value="">-- Select Program --</option>
                    <option value="Computer Science" <%= "Computer Science".equals(currentProgram) ? "selected" : "" %>>Computer Science</option>
                    <option value="Information Technology" <%= "Information Technology".equals(currentProgram) ? "selected" : "" %>>Information Technology</option>
                    <option value="Software Engineering" <%= "Software Engineering".equals(currentProgram) ? "selected" : "" %>>Software Engineering</option>
                    <option value="Data Science" <%= "Data Science".equals(currentProgram) ? "selected" : "" %>>Data Science</option>
                    <option value="Cyber Security" <%= "Cyber Security".equals(currentProgram) ? "selected" : "" %>>Cyber Security</option>
                    <option value="Artificial Intelligence" <%= "Artificial Intelligence".equals(currentProgram) ? "selected" : "" %>>Artificial Intelligence</option>
                    <option value="Network Engineering" <%= "Network Engineering".equals(currentProgram) ? "selected" : "" %>>Network Engineering</option>
                    <option value="Multimedia Technology" <%= "Multimedia Technology".equals(currentProgram) ? "selected" : "" %>>Multimedia Technology</option>
                    <option value="Business Information System" <%= "Business Information System".equals(currentProgram) ? "selected" : "" %>>Business Information System</option>
                    <option value="Other" <%= !isStandardProgram ? "selected" : "" %>>Other (Specify)</option>
                </select>
                
                <!-- Hidden field to store final program value -->
                <input type="hidden" id="hiddenProgram" name="finalProgram">
                
                <!-- Other program input -->
                <div id="otherProgramDiv" class="form-group" style="margin-top: 10px;">
                    <label>Specify Other Program:</label>
                    <input type="text" id="otherProgram" value="<%= otherValue %>" placeholder="Enter your program name">
                </div>
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" value="<%= rs.getString("EMAIL") %>" required>
            </div>
            
            <div class="form-group">
                <label>Hobbies:</label>
                <textarea name="hobbies" rows="3" required><%= rs.getString("HOBBIES") %></textarea>
            </div>
            
            <div class="form-group">
                <label>Introduction:</label>
                <textarea name="introduction" rows="5" required><%= rs.getString("INTRODUCTION") %></textarea>
            </div>
            
            <div class="form-group">
                <input type="submit" value="Update" class="btn">
                <a href="list_profile.jsp" class="btn-cancel">Back</a>
            </div>
        </form>
        
        <script>
            // Set initial values after page loads
            document.addEventListener('DOMContentLoaded', function() {
                var programSelect = document.getElementById("program");
                var otherProgramDiv = document.getElementById("otherProgramDiv");
                var otherProgramInput = document.getElementById("otherProgram");
                
                if (programSelect.value === "Other") {
                    otherProgramDiv.style.display = "block";
                    otherProgramInput.required = true;
                } else {
                    otherProgramDiv.style.display = "none";
                    otherProgramInput.required = false;
                }
            });
        </script>
        
        <%
                } else {
                    out.println("<p>Profile not found.</p>");
                }
            } catch (Exception e) {
                out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            } finally {
                if (rs != null) try { rs.close(); } catch (SQLException e) {}
                if (ps != null) try { ps.close(); } catch (SQLException e) {}
                if (conn != null) try { conn.close(); } catch (SQLException e) {}
            }
        %>
    </div>
</body>
</html>