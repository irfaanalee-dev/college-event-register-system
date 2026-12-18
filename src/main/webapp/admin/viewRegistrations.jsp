<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.college.util.DBConnection" %>
<%
    HttpSession adminSession = request.getSession(false);
    if(adminSession == null || adminSession.getAttribute("userRole") == null
       || !adminSession.getAttribute("userRole").equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registrations Per Event</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background-color: #f0f2f5; }
        .navbar { background-color: #2c3e50; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: white; text-decoration: none; background-color: #4a90e2; padding: 8px 15px; border-radius: 5px; font-size: 14px; margin-left: 10px; }
        .container { padding: 30px; }
        .section { background-color: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .section h3 { color: #2c3e50; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 2px solid #f0f2f5; }
        .event-title { background-color: #2c3e50; color: white; padding: 10px 15px; border-radius: 5px; margin-bottom: 10px; font-size: 16px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        table th { background-color: #4a90e2; color: white; padding: 12px; text-align: left; }
        table td { padding: 10px 12px; border-bottom: 1px solid #ddd; }
        table tr:hover { background-color: #f5f5f5; }
        .badge { padding: 4px 10px; border-radius: 20px; font-size: 12px; color: white; }
        .badge-success { background-color: #27ae60; }
        .badge-warning { background-color: #f39c12; }
        .no-data { text-align: center; color: #666; padding: 15px; }
    </style>
</head>
<body>
<div class="navbar">
    <h1>College Event System — Admin Panel</h1>
    <div>
        <a href="dashboard.jsp">← Dashboard</a>
        <a href="../LogoutServlet">Logout</a>
    </div>
</div>
<div class="container">
    <div class="section" id="allRegistrations" data-auto-refresh>
        <h3>📋 Registered Students Per Event</h3>
        <%
            Connection conn = null;
            try {
            	conn = DBConnection.getConnection();

                ResultSet events = conn.createStatement()
                    .executeQuery("SELECT * FROM events ORDER BY event_date ASC");

                while(events.next()) {
                    int eventId = events.getInt("id");
                    String eventTitle = events.getString("title");
        %>
        <div class="event-title">
            📅 <%= eventTitle %> —
            Date: <%= events.getString("event_date") %> |
            Venue: <%= events.getString("venue") %> |
            Available Seats: <%= events.getInt("available_seats") %>/<%= events.getInt("total_seats") %>
        </div>
        <table>
            <tr>
                <th>Student Name</th>
                <th>Email</th>
                <th>Register Number</th>
                <th>Status</th>
                <th>Waiting Position</th>
            </tr>
            <%
                PreparedStatement regPs = conn.prepareStatement(
                    "SELECT r.*, u.name, u.email, u.register_number " +
                    "FROM registrations r " +
                    "JOIN users u ON r.student_id = u.id " +
                    "WHERE r.event_id = ? " +
                    "ORDER BY r.status DESC, r.waiting_position ASC");
                regPs.setInt(1, eventId);
                ResultSet regRs = regPs.executeQuery();
                boolean hasStudents = false;
                while(regRs.next()) {
                    hasStudents = true;
            %>
            <tr>
                <td><%= regRs.getString("name") %></td>
                <td><%= regRs.getString("email") %></td>
                <td><%= regRs.getString("register_number") %></td>
                <td>
                    <span class="badge <%= regRs.getString("status").equals("confirmed") ?
                        "badge-success" : "badge-warning" %>">
                        <%= regRs.getString("status").equals("confirmed") ?
                            "✅ Confirmed" : "⏳ Waiting" %>
                    </span>
                </td>
                <td>
                    <%= regRs.getString("status").equals("waiting") ?
                        "#" + regRs.getInt("waiting_position") : "-" %>
                </td>
            </tr>
            <%
                }
                if(!hasStudents) {
            %>
            <tr>
                <td colspan="5" class="no-data">No students registered for this event yet!</td>
            </tr>
            <%
                }
            %>
        </table>
        <%
                }
            } catch(Exception e) {
                e.printStackTrace();
            } finally {
                if(conn != null) conn.close();
            }
        %>
    </div>
</div>
<script src="../js/autoRefresh.js"></script>
</body>
</html>