package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;

@WebServlet("/CancelServlet")
public class CancelServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
                        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userRole") == null
           || !session.getAttribute("userRole").equals("student")) {
            response.sendRedirect("index.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("userId");
        int eventId = Integer.parseInt(request.getParameter("eventId"));

        Connection conn = null;

        try {
        	conn = DBConnection.getConnection();

            // Check current registration status
            PreparedStatement checkPs = conn.prepareStatement(
                "SELECT * FROM registrations WHERE student_id=? AND event_id=?");
            checkPs.setInt(1, studentId);
            checkPs.setInt(2, eventId);
            ResultSet checkRs = checkPs.executeQuery();

            if(checkRs.next()) {
                String status = checkRs.getString("status");

                // Delete the registration
                PreparedStatement deletePs = conn.prepareStatement(
                    "DELETE FROM registrations WHERE student_id=? AND event_id=?");
                deletePs.setInt(1, studentId);
                deletePs.setInt(2, eventId);
                deletePs.executeUpdate();

                if(status.equals("confirmed")) {
                    // Increase available seats back
                    PreparedStatement updatePs = conn.prepareStatement(
                        "UPDATE events SET available_seats = available_seats + 1 WHERE id=?");
                    updatePs.setInt(1, eventId);
                    updatePs.executeUpdate();

                    // Promote first waiting student to confirmed
                    PreparedStatement waitPs = conn.prepareStatement(
                        "SELECT * FROM registrations WHERE event_id=? " +
                        "AND status='waiting' ORDER BY waiting_position ASC LIMIT 1");
                    waitPs.setInt(1, eventId);
                    ResultSet waitRs = waitPs.executeQuery();

                    if(waitRs.next()) {
                        int waitingStudentId = waitRs.getInt("student_id");

                        // Promote to confirmed
                        PreparedStatement promotePs = conn.prepareStatement(
                            "UPDATE registrations SET status='confirmed', waiting_position=0 " +
                            "WHERE student_id=? AND event_id=?");
                        promotePs.setInt(1, waitingStudentId);
                        promotePs.setInt(2, eventId);
                        promotePs.executeUpdate();

                        // Decrease available seats again
                        PreparedStatement decreasePs = conn.prepareStatement(
                            "UPDATE events SET available_seats = available_seats - 1 WHERE id=?");
                        decreasePs.setInt(1, eventId);
                        decreasePs.executeUpdate();

                        // Update waiting positions for remaining students
                        PreparedStatement reorderPs = conn.prepareStatement(
                            "UPDATE registrations SET waiting_position = waiting_position - 1 " +
                            "WHERE event_id=? AND status='waiting'");
                        reorderPs.setInt(1, eventId);
                        reorderPs.executeUpdate();
                    }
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