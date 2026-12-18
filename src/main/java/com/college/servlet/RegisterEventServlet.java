package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;

@WebServlet("/RegisterEventServlet")
public class RegisterEventServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, 
                        HttpServletResponse response) 
                        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userRole") == null
           || !session.getAttribute("userRole").equals("student")) {
            response.sendRedirect("login.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("userId");
        int eventId = Integer.parseInt(request.getParameter("eventId"));

        Connection conn = null;

        try {
        	conn = DBConnection.getConnection();

            // Check if already registered
            PreparedStatement checkPs = conn.prepareStatement(
                "SELECT * FROM registrations WHERE student_id=? AND event_id=?");
            checkPs.setInt(1, studentId);
            checkPs.setInt(2, eventId);
            ResultSet checkRs = checkPs.executeQuery();

            if(checkRs.next()) {
                // Already registered
                response.sendRedirect("student/dashboard.jsp");
                return;
            }

            // Check available seats
            PreparedStatement eventPs = conn.prepareStatement(
                "SELECT * FROM events WHERE id=?");
            eventPs.setInt(1, eventId);
            ResultSet eventRs = eventPs.executeQuery();

            if(eventRs.next()) {
                int availableSeats = eventRs.getInt("available_seats");

                if(availableSeats > 0) {
                    // Seats available → Register as confirmed
                    PreparedStatement regPs = conn.prepareStatement(
                        "INSERT INTO registrations (student_id, event_id, status, waiting_position) " +
                        "VALUES (?, ?, 'confirmed', 0)");
                    regPs.setInt(1, studentId);
                    regPs.setInt(2, eventId);
                    regPs.executeUpdate();

                    // Decrease available seats
                    PreparedStatement updatePs = conn.prepareStatement(
                        "UPDATE events SET available_seats = available_seats - 1 WHERE id=?");
                    updatePs.setInt(1, eventId);
                    updatePs.executeUpdate();

                } else {
                    // No seats → Add to waiting list
                    // Get current waiting list count
                    PreparedStatement waitPs = conn.prepareStatement(
                        "SELECT COUNT(*) FROM registrations " +
                        "WHERE event_id=? AND status='waiting'");
                    waitPs.setInt(1, eventId);
                    ResultSet waitRs = waitPs.executeQuery();
                    int waitPosition = 1;
                    if(waitRs.next()) {
                        waitPosition = waitRs.getInt(1) + 1;
                    }

                    // Insert into waiting list
                    PreparedStatement waitInsert = conn.prepareStatement(
                        "INSERT INTO registrations (student_id, event_id, status, waiting_position) " +
                        "VALUES (?, ?, 'waiting', ?)");
                    waitInsert.setInt(1, studentId);
                    waitInsert.setInt(2, eventId);
                    waitInsert.setInt(3, waitPosition);
                    waitInsert.executeUpdate();
                }
            }

            response.sendRedirect("student/dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("student/dashboard.jsp");
        } finally {
            try {
                if(conn != null) conn.close();
            } catch(SQLException e) {
                e.printStackTrace();
            }
        }
    }
}