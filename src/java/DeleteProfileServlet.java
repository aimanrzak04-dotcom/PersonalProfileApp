import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class DeleteProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String idParam = request.getParameter("id");  // Get as String first
        
        // Add null/empty check
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("viewProfiles.jsp?error=No ID specified");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);  // Now parse to int
            
            Connection conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/StudentProfileDB", "app", "app");
            PreparedStatement ps = conn.prepareStatement("DELETE FROM STUDENT WHERE ID = ?");
            ps.setInt(1, id);
            
            int rowsDeleted = ps.executeUpdate();
            System.out.println("DEBUG: Rows deleted: " + rowsDeleted);
            
            ps.close();
            conn.close();
            
            response.sendRedirect("viewProfiles.jsp?deleted=true");
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("viewProfiles.jsp?error=Invalid ID format: " + idParam);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("viewProfiles.jsp?error=Database error: " + e.getMessage());
        } finally {
        }
    }
}