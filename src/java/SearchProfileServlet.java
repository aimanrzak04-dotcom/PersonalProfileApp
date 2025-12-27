
import com.profile.model.ProfileItem;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class SearchProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String searchType = request.getParameter("searchType");
        String keyword = request.getParameter("keyword");
        
        List<ProfileItem> searchResults = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/StudentProfileDB", "app", "app");
            
            String sql = "";
            switch (searchType) {
                case "name":
                    sql = "SELECT * FROM STUDENT WHERE LOWER(NAME) LIKE ?";
                    break;
                case "studentId":
                    sql = "SELECT * FROM STUDENT WHERE STUDENT_ID LIKE ?";
                    break;
                case "program":
                    sql = "SELECT * FROM STUDENT WHERE LOWER(PROGRAM) LIKE ?";
                    break;
                case "hobby":
                    sql = "SELECT * FROM STUDENT WHERE LOWER(HOBBIES) LIKE ?";
                    break;
                default:
                    sql = "SELECT * FROM STUDENT WHERE LOWER(NAME) LIKE ? OR STUDENT_ID LIKE ?";
            }
            
            ps = conn.prepareStatement(sql);
            if (searchType.equals("default")) {
                ps.setString(1, "%" + keyword.toLowerCase() + "%");
                ps.setString(2, "%" + keyword + "%");
            } else {
                ps.setString(1, "%" + keyword.toLowerCase() + "%");
            }
            
            rs = ps.executeQuery();
            
            while (rs.next()) {
                ProfileItem profile = new ProfileItem(
                    rs.getInt("ID"),
                    rs.getString("NAME"),
                    rs.getString("STUDENT_ID"),
                    rs.getString("PROGRAM"),
                    rs.getString("EMAIL"),
                    rs.getString("HOBBIES"),
                    rs.getString("INTRODUCTION")
                );
                searchResults.add(profile);
            }
            
            request.setAttribute("searchResults", searchResults);
            request.setAttribute("searchType", searchType);
            request.setAttribute("keyword", keyword);
            request.getRequestDispatcher("searchResults.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("viewProfiles.jsp?error=" + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
}