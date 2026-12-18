package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;

@WebServlet("/EditEventServlet")
public class EditEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userRole") == null
           || !session.getAttribute("userRole").equals("admin")) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String venue = request.getParameter("venue");
        String eventDate = request.getParameter("event_date");
        int totalSeats = Integer.parseInt(request.getParameter("total_seats"));

        Connection conn = null;
        try {
        	conn = DBConnection.getConnection();

            // Count confirmed registrations for this event
            PreparedStatement countPs = conn.prepareStatement(
                "SELECT COUNT(*) FROM registrations WHERE event_id=? AND status='confirmed'");
            countPs.setInt(1, id);
            ResultSet countRs = countPs.executeQuery();
            int confirmedCount = 0;
            if(countRs.next()) {
                confirmedCount = countRs.getInt(1);
            }

            // Validate seats not below confirmed count
            if(totalSeats < confirmedCount) {
                response.sendRedirect(request.getContextPath() +
                    "/admin/editEvent.jsp?id=" + id +
                    "&error=Cannot+reduce+seats+below+" + confirmedCount);
                return;
            }

            int newAvailableSeats = totalSeats - confirmedCount;

            // Update event
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE events SET title=?, description=?, venue=?, " +
                "event_date=?, total_seats=?, available_seats=? WHERE id=?");
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, venue);
            ps.setString(4, eventDate);
            ps.setInt(5, totalSeats);
            ps.setInt(6, newAvailableSeats);
            ps.setInt(7, id);
            ps.executeUpdate();

            // Promote waiting students if seats available
            PreparedStatement waitPs = conn.prepareStatement(
                "SELECT * FROM registrations WHERE event_id=? " +
                "AND status='waiting' ORDER BY waiting_position ASC");
            waitPs.setInt(1, id);
            ResultSet waitRs = waitPs.executeQuery();

            while(waitRs.next()) {
                PreparedStatement checkSeats = conn.prepareStatement(
                    "SELECT available_seats FROM events WHERE id=?");
                checkSeats.setInt(1, id);
                ResultSet seatsRs = checkSeats.executeQuery();

                if(seatsRs.next() && seatsRs.getInt("available_seats") > 0) {
                    PreparedStatement promotePs = conn.prepareStatement(
                        "UPDATE registrations SET status='confirmed', " +
                        "waiting_position=0 WHERE student_id=? AND event_id=?");
                    promotePs.setInt(1, waitRs.getInt("student_id"));
                    promotePs.setInt(2, id);
                    promotePs.executeUpdate();

                    PreparedStatement decreasePs = conn.prepareStatement(
                        "UPDATE events SET available_seats = available_seats - 1 " +
                        "WHERE id=?");
                    decreasePs.setInt(1, id);
                    decreasePs.executeUpdate();
                } else {
                    break;
                }
            }

            // Reorder waiting positions
            PreparedStatement reorderPs = conn.prepareStatement(
                "SELECT * FROM registrations WHERE event_id=? " +
                "AND status='waiting' ORDER BY waiting_position ASC");
            reorderPs.setInt(1, id);
            ResultSet reorderRs = reorderPs.executeQuery();
            int position = 1;
            while(reorderRs.next()) {
                PreparedStatement updatePos = conn.prepareStatement(
                    "UPDATE registrations SET waiting_position=? " +
                    "WHERE student_id=? AND event_id=?");
                updatePos.setInt(1, position++);
                updatePos.setInt(2, reorderRs.getInt("student_id"));
                updatePos.setInt(3, id);
                updatePos.executeUpdate();
            }

            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
        } finally {
            try {
                if(conn != null) conn.close();
            } catch(SQLException e) {
                e.printStackTrace();
            }
        }
    }
}