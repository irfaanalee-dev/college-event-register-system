package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;

@WebServlet("/CreateEventServlet")
public class CreateEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userRole") == null
           || !session.getAttribute("userRole").equals("admin")) {
            response.sendRedirect("login.jsp");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String venue = request.getParameter("venue");
        String eventDate = request.getParameter("event_date");
        int totalSeats = Integer.parseInt(request.getParameter("total_seats"));

        Connection conn = null;

        try {
        	conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO events (title, description, venue, event_date, " +
                "total_seats, available_seats) VALUES (?, ?, ?, ?, ?, ?)");

            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, venue);
            ps.setString(4, eventDate);
            ps.setInt(5, totalSeats);
            ps.setInt(6, totalSeats);
            ps.executeUpdate();

            response.sendRedirect("admin/dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("error", 
                "❌ Error creating event: " + e.getMessage());
            RequestDispatcher rd = 
                request.getRequestDispatcher("admin/createEvent.jsp");
            rd.forward(request, response);
        } finally {
            try {
                if(conn != null) conn.close();
            } catch(SQLException e) {
                e.printStackTrace();
            }
        }
    }
}