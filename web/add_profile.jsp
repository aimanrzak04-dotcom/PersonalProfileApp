<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Add New Profile</title>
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
    </script>
</head>
<body>
    <div class="container">
        <!-- Centered Logo -->
        <div style="text-align: center; margin-bottom: 20px;">
            <img src="image/personalapp.png" class="logo" 
                 style="display: inline-block; max-width: 200px; height: auto;">
        </div>
        
        <h1>Add New Student Profile</h1>
        
        <form action="AddProfileServlet" method="post" onsubmit="return prepareProgramValue()">
            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" name="name" required placeholder="Enter full name">
            </div>
            
            <div class="form-group">
                <label>Student ID:</label>
                <input type="text" name="studentId" required placeholder="e.g., 2025123456">
            </div>
            
            <div class="form-group">
                <label>Program:</label>
                <select id="program" name="program" required onchange="toggleOtherProgram()">
                    <option value="">-- Select Program --</option>
                    <option value="Computer Science">Computer Science</option>
                    <option value="Information Technology">Information Technology</option>
                    <option value="Software Engineering">Software Engineering</option>
                    <option value="Data Science">Data Science</option>
                    <option value="Cyber Security">Cyber Security</option>
                    <option value="Artificial Intelligence">Artificial Intelligence</option>
                    <option value="Network Engineering">Network Engineering</option>
                    <option value="Multimedia Technology">Multimedia Technology</option>
                    <option value="Business Information System">Business Information System</option>
                    <option value="Other">Other (Specify)</option>
                </select>
                
                <!-- Hidden field to store final program value -->
                <input type="hidden" id="hiddenProgram" name="finalProgram">
                
                <!-- Other program input (hidden by default) -->
                <div id="otherProgramDiv" class="form-group" style="display: none; margin-top: 10px;">
                    <label>Specify Other Program:</label>
                    <input type="text" id="otherProgram" placeholder="Enter your program name">
                </div>
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" required placeholder="student@email.edu.my">
            </div>
            
            <div class="form-group">
                <label>Hobbies:</label>
                <textarea name="hobbies" rows="3" required placeholder="e.g., Football, Reading, Gaming"></textarea>
            </div>
            
            <div class="form-group">
                <label>Introduction:</label>
                <textarea name="introduction" rows="5" required placeholder="Tell us about yourself..."></textarea>
            </div>
            
            <div class="form-group">
                <input type="submit" value="Add Profile" class="btn">
                <a href="viewProfiles.jsp" class="btn-cancel">Back</a>
            </div>
        </form>
    </div>
</body>
</html>