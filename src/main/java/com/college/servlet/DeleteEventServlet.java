package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;

@WebServlet("/DeleteEventServlet")
public class DeleteEventServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
                        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userRole") == null
           || !session.getAttribute("userRole").equals("admin")) {
            response.sendRedirect("index.jsp");
            return;
        }

        int eventId = Integer.parseInt(request.getParameter("id"));
        Connection conn = null;

        try {
        	conn = DBConnection.getConnection();

            // Delete registrations first
            PreparedStatement ps1 = conn.prepareStatement(
                "DELETE FROM registrations WHERE event_id=?");
            ps1.setInt(1, eventId);
            ps1.executeUpdate();

            // Delete event
            PreparedStatement ps2 = conn.prepareStatement(
                "DELETE FROM events WHERE id=?");
            ps2.setInt(1, eventId);
            ps2.executeUpdate();

            response.sendRedirect("admin/dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/dashboard.jsp");
        } finally {
            try {
                if(conn != null) conn.close();
            } catch(SQLException e) {
                e.printStackTrace();
            }
        }
    }
}