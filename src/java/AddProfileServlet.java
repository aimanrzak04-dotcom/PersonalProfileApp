import com.profile.model.ProfileItem; 
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class AddProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Get program value - check finalProgram first, fallback to program
        String program = request.getParameter("finalProgram");
        if (program == null || program.trim().isEmpty()) {
            program = request.getParameter("program");
        }
        
        // Create ProfileItem object
        ProfileItem profile = new ProfileItem();
        profile.setName(request.getParameter("name"));
        profile.setStudentId(request.getParameter("studentId"));
        profile.setProgram(program); // Use the determined program value
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));
        
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/StudentProfileDB", "app","app");
            
            ps = conn.prepareStatement(
                "INSERT INTO STUDENT (NAME, STUDENT_ID, PROGRAM, EMAIL, HOBBIES, INTRODUCTION) " +
                "VALUES (?, ?, ?, ?, ?, ?)"
            );
            ps.setString(1, profile.getName());
            ps.setString(2, profile.getStudentId());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            
            int row = ps.executeUpdate();
            
            if (row > 0) {
                request.setAttribute("profile", profile);
                request.getRequestDispatcher("profile.jsp").forward(request, response);
            } else {
                response.sendRedirect("add_profile.jsp?error=Failed+to+save+profile");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("add_profile.jsp?error=" + e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
}