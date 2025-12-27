package com.profile.view;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ListProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            // Connect to database
            Connection conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/StudentProfileDB", "app", "app"
            );
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM STUDENT");

            out.println("<html><head><title>Profiles</title></head><body>");
            out.println("<h1>Profile List</h1>");
            out.println("<table border='1'><tr><th>Name</th><th>Student ID</th><th>Program</th><th>Email</th><th>Hobbies</th><th>Introduction</th><th>Actions</th></tr>");

            while (rs.next()) {
                int id = rs.getInt("ID");
                out.println("<tr>");
                out.println("<td>" + rs.getString("NAME") + "</td>");
                out.println("<td>" + rs.getString("STUDENT_ID") + "</td>");
                out.println("<td>" + rs.getString("PROGRAM") + "</td>");
                out.println("<td>" + rs.getString("EMAIL") + "</td>");
                out.println("<td>" + rs.getString("HOBBIES") + "</td>");
                out.println("<td>" + rs.getString("INTRODUCTION") + "</td>");
                
                // Edit button
                out.println("<td><a href='edit_profile.jsp?id=" + id + "'>Edit</a></td>");
                
                out.println("</tr>");
            }

            out.println("</table>");
            out.println("<a href='index.html'>Back</a></body></html>");

            rs.close();
            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
