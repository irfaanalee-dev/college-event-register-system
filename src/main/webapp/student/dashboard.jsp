<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.college.util.DBConnection" %>
<%
    HttpSession studentSession = request.getSession(false);
    if(studentSession == null || studentSession.getAttribute("userRole") == null 
       || !studentSession.getAttribute("userRole").equals("student")) {
        response.sendRedirect("../index.jsp");
        return;
    }
    String studentName = (String) studentSession.getAttribute("userName");
    int studentId = (int) studentSession.getAttribute("userId");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }
        body {
            background-color: #f0f2f5;
        }
        .navbar {
            background-color: #27ae60;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar h1 {
            font-size: 20px;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            background-color: #e74c3c;
            padding: 8px 15px;
            border-radius: 5px;
            font-size: 14px;
        }
        .container {
            padding: 30px;
        }
        .welcome {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .welcome h2 {
            color: #27ae60;
        }
        .welcome p {
            color: #666;
            margin-top: 5px;
        }
        .section {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .section h3 {
            color: #2c3e50;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f2f5;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table th {
            background-color: #27ae60;
            color: white;
            padding: 12px;
            text-align: left;
        }
        table td {
            padding: 10px 12px;
            border-bottom: 1px solid #ddd;
        }
        table tr:hover {
            background-color: #f5f5f5;
        }
        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary {
            background-color: #27ae60;
            color: white;
        }
        .btn-danger {
            background-color: #e74c3c;
            color: white;
        }
        .btn-warning {
            background-color: #f39c12;
            color: white;
        }
        .badge {
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            color: white;
        }
        .badge-success {
            background-color: #27ae60;
        }
        .badge-warning {
            background-color: #f39c12;
        }
        .badge-danger {
            background-color: #e74c3c;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h1>🎓 College Event System — Student Portal</h1>
    <a href="../LogoutServlet">Logout</a>
</div>

<div class="container">

    <!-- Welcome -->
    <div class="welcome">
    <h2>Welcome, <%= studentName %>! 👋</h2>
    <p>View and register for upcoming college events.</p>
</div>

<div id="studentNotifications" data-auto-refresh>
<%
    // Check if student was promoted from waiting list    
    Connection notifConn = null;
    try {
    	notifConn = DBConnection.getConnection();
        PreparedStatement notifPs = notifConn.prepareStatement(
            "SELECT e.title FROM registrations r " +
            "JOIN events e ON r.event_id = e.id " +
            "WHERE r.student_id = ? AND r.status = 'confirmed'");
        notifPs.setInt(1, studentId);
        ResultSet notifRs = notifPs.executeQuery();
        while(notifRs.next()) {
%>
<div style="background-color:#27ae60; color:white; padding:15px; 
            border-radius:10px; margin-bottom:15px; text-align:center;">
    🎉 You are confirmed for: <strong><%= notifRs.getString("title") %></strong>
</div>
<%
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(notifConn != null) notifConn.close();
    }
%>

</div>

	<!-- Available Events -->
	<div class="section" id="studentEvents" data-auto-refresh>
        <h3>📅 Available Events</h3>
        <table>
            <tr>
                <th>Event Name</th>
                <th>Date</th>
                <th>Venue</th>
                <th>Available Seats</th>
                <th>Action</th>
            </tr>
            <%
                Connection conn = null;
                try {
                	conn = DBConnection.getConnection();

                    ResultSet rs = conn.createStatement()
                        .executeQuery("SELECT * FROM events ORDER BY event_date ASC");
                    while(rs.next()) {
                        int eventId = rs.getInt("id");

                        // Check if student already registered
                        PreparedStatement checkPs = conn.prepareStatement(
                            "SELECT * FROM registrations WHERE student_id=? AND event_id=?");
                        checkPs.setInt(1, studentId);
                        checkPs.setInt(2, eventId);
                        ResultSet checkRs = checkPs.executeQuery();
                        boolean alreadyRegistered = checkRs.next();
                        String regStatus = alreadyRegistered ? 
                            checkRs.getString("status") : null;
            %>
            <tr>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("event_date") %></td>
                <td><%= rs.getString("venue") %></td>
                <td>
                    <span class="badge <%= rs.getInt("available_seats") > 0 ? 
                        "badge-success" : "badge-danger" %>">
                        <%= rs.getInt("available_seats") > 0 ? 
                            rs.getInt("available_seats") + " seats" : "Full" %>
                    </span>
                </td>
                <td>
                    <% if(alreadyRegistered) { %>
                        <span class="badge <%= regStatus.equals("confirmed") ? 
                            "badge-success" : "badge-warning" %>">
                            <%= regStatus.equals("confirmed") ? 
                                "✅ Registered" : "⏳ Waiting" %>
                        </span>
                        <a href="../CancelServlet?eventId=<%= eventId %>" 
                           class="btn btn-danger"
                           onclick="return confirm('Cancel registration?')">
                            Cancel
                        </a>
                    <% } else { %>
                        <a href="../RegisterEventServlet?eventId=<%= eventId %>" 
                           class="btn btn-primary">
                            Register
                        </a>
                    <% } %>
                </td>
            </tr>
            <%
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                } finally {
                    if(conn != null) conn.close();
                }
            %>
        </table>
    </div>

    <!-- My Registrations -->
    <div class="section" id="studentRegistrations" data-auto-refresh>
        <h3>📋 My Registrations</h3>
        <table>
            <tr>
                <th>Event Name</th>
                <th>Date</th>
                <th>Venue</th>
                <th>Status</th>
                <th>Waiting Position</th>
            </tr>
            <%
                Connection conn2 = null;
                try {
                	conn2 = DBConnection.getConnection();
                    PreparedStatement myPs = conn2.prepareStatement(
                        "SELECT r.*, e.title, e.event_date, e.venue " +
                        "FROM registrations r " +
                        "JOIN events e ON r.event_id = e.id " +
                        "WHERE r.student_id = ? " +
                        "ORDER BY r.registered_at DESC");
                    myPs.setInt(1, studentId);
                    ResultSet myRs = myPs.executeQuery();

                    boolean hasRegistrations = false;
                    while(myRs.next()) {
                        hasRegistrations = true;
            %>
            <tr>
                <td><%= myRs.getString("title") %></td>
                <td><%= myRs.getString("event_date") %></td>
                <td><%= myRs.getString("venue") %></td>
                <td>
                    <span class="badge <%= myRs.getString("status").equals("confirmed") ? 
                        "badge-success" : "badge-warning" %>">
                        <%= myRs.getString("status").equals("confirmed") ? 
                            "✅ Confirmed" : "⏳ Waiting List" %>
                    </span>
                </td>
                <td>
                    <%= myRs.getString("status").equals("waiting") ? 
                        "#" + myRs.getInt("waiting_position") : "-" %>
                </td>
            </tr>
            <%
                    }
                    if(!hasRegistrations) {
            %>
            <tr>
                <td colspan="5" style="text-align:center; color:#666; padding:20px;">
                    You have not registered for any events yet!
                </td>
            </tr>
            <%
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                } finally {
                    if(conn2 != null) conn2.close();
                }
            %>
        </table>
    </div>

</div>
<script src="../js/autoRefresh.js"></script>
</body>
</html>