<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Check if admin is logged in
    HttpSession adminSession = request.getSession(false);
    if(adminSession == null || adminSession.getAttribute("userRole") == null 
       || !adminSession.getAttribute("userRole").equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String adminName = (String) adminSession.getAttribute("userName");
%>
<%@ page import="com.college.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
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
            background-color: #2c3e50;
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
            color: #2c3e50;
        }
        .welcome p {
            color: #666;
            margin-top: 5px;
        }
        .cards {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        .card {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            flex: 1;
            min-width: 200px;
            text-align: center;
        }
        .card h3 {
            font-size: 35px;
            color: #4a90e2;
        }
        .card p {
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
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
            margin-right: 10px;
            margin-bottom: 10px;
        }
        .btn-primary {
            background-color: #4a90e2;
            color: white;
        }
        .btn-success {
            background-color: #27ae60;
            color: white;
        }
        .btn-danger {
            background-color: #e74c3c;
            color: white;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        table th {
            background-color: #2c3e50;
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
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h1>🎓 College Event System — Admin Panel</h1>
    <a href="../LogoutServlet">Logout</a>
</div>

<div class="container">

    <!-- Welcome -->
    <div class="welcome">
        <h2>Welcome, <%= adminName %>! 👋</h2>
        <p>Manage events and student registrations from here.</p>
    </div>

    <!-- Stats Cards -->
    <%
        Connection conn = null;
        int totalEvents = 0;
        int totalStudents = 0;
        int totalRegistrations = 0;
        int totalWaiting = 0;
        try {
        	conn = DBConnection.getConnection();

            // Count events
            ResultSet rs1 = conn.createStatement()
                .executeQuery("SELECT COUNT(*) FROM events");
            if(rs1.next()) totalEvents = rs1.getInt(1);

            // Count students
            ResultSet rs2 = conn.createStatement()
                .executeQuery("SELECT COUNT(*) FROM users WHERE role='student'");
            if(rs2.next()) totalStudents = rs2.getInt(1);

            // Count registrations
            ResultSet rs3 = conn.createStatement()
                .executeQuery("SELECT COUNT(*) FROM registrations WHERE status='confirmed'");
            if(rs3.next()) totalRegistrations = rs3.getInt(1);
         	
            // Count waiting list registrations
            ResultSet rsWaiting = conn.createStatement()
                .executeQuery("SELECT COUNT(*) FROM registrations WHERE status='waiting'");
            if(rsWaiting.next()) totalWaiting = rsWaiting.getInt(1);
            
        } catch(Exception e) {
            e.printStackTrace();
        }
    %>

    <div class="cards" id="adminStats" data-auto-refresh>
        <div class="card">
            <h3><%= totalEvents %></h3>
            <p>📅 Total Events</p>
        </div>
        <div class="card">
            <h3><%= totalStudents %></h3>
            <p>👨‍🎓 Total Students</p>
        </div>
        <div class="card">
            <h3><%= totalRegistrations %></h3>
            <p>✅ Confirmed Registrations</p>
        </div>
        <div class="card">
		    <h3 style="color: #f39c12;"><%= totalWaiting %></h3>
		    <p>⏳ Waiting List</p>
		</div>
    </div>

    <!-- Event Management -->
    <div class="section">
        <h3>📅 Event Management</h3>
        <a href="createEvent.jsp" class="btn btn-primary">
            + Create New Event
        </a>
        <a href="viewEvents.jsp" class="btn btn-success">
            View All Events
        </a>

        <!-- Recent Events Table -->
		<table id="adminEvents" data-auto-refresh>
            <tr>
                <th>Event Name</th>
                <th>Date</th>
                <th>Venue</th>
                <th>Total Seats</th>
                <th>Available Seats</th>
                <th>Action</th>
            </tr>
            <%
                try {
                    ResultSet rs4 = conn.createStatement()
                        .executeQuery(
                            "SELECT * FROM events ORDER BY event_date DESC LIMIT 5");
                    while(rs4.next()) {
            %>
            <tr>
                <td><%= rs4.getString("title") %></td>
                <td><%= rs4.getString("event_date") %></td>
                <td><%= rs4.getString("venue") %></td>
                <td><%= rs4.getInt("total_seats") %></td>
                <td>
                    <span class="badge <%= rs4.getInt("available_seats") > 0 ? 
                        "badge-success" : "badge-warning" %>">
                        <%= rs4.getInt("available_seats") %>
                    </span>
                </td>
                <td>
                    <a href="editEvent.jsp?id=<%= rs4.getInt("id") %>" 
                       class="btn btn-primary">Edit</a>
                    <a href="../DeleteEventServlet?id=<%= rs4.getInt("id") %>"
  					   class="btn btn-danger"
   					   onclick="return confirm('Are you sure to delete?')">Delete</a>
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

    <!-- Student Registrations -->
    <div class="section">
        <h3>👨‍🎓 Quick Actions</h3>
        <a href="viewStudents.jsp" class="btn btn-primary">
            View All Students
        </a>
        <a href="viewRegistrations.jsp" class="btn btn-success">View Event Registrations</a>
        <a href="viewWaitingList.jsp" class="btn btn-warning" 
           style="background-color:#f39c12; color:white;">
            View Waiting List
        </a>
    </div>

</div>
<script src="../js/autoRefresh.js"></script>
</body>
</html>