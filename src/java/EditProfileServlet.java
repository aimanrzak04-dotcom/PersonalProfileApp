import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get form data
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        
        // Get program value - check finalProgram first, fallback to program
        String program = request.getParameter("finalProgram");
        if (program == null || program.trim().isEmpty()) {
            program = request.getParameter("program");
        }
        
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        // Update DB
        try (Connection conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/StudentProfileDB", "app", "app")) {

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE STUDENT SET NAME=?, STUDENT_ID=?, PROGRAM=?, EMAIL=?, HOBBIES=?, INTRODUCTION=? WHERE ID=?"
            );

            ps.setString(1, name);
            ps.setString(2, studentId);
            ps.setString(3, program); // Use the determined program value
            ps.setString(4, email);
            ps.setString(5, hobbies);
            ps.setString(6, introduction);
            ps.setInt(7, id);

            ps.executeUpdate();
            ps.close();

            response.sendRedirect("list_profile.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit_profile.jsp?id=" + id + "&error=" + e.getMessage());
        }
    }
}