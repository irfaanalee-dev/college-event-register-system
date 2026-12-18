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
    <title>View Events</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background-color: #f0f2f5; }
        .navbar { background-color: #2c3e50; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: white; text-decoration: none; background-color: #4a90e2; padding: 8px 15px; border-radius: 5px; font-size: 14px; margin-left: 10px; }
        .container { padding: 30px; }
        .section { background-color: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .section h3 { color: #2c3e50; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 2px solid #f0f2f5; }
        table { width: 100%; border-collapse: collapse; }
        table th { background-color: #2c3e50; color: white; padding: 12px; text-align: left; }
        table td { padding: 10px 12px; border-bottom: 1px solid #ddd; }
        table tr:hover { background-color: #f5f5f5; }
        .btn { padding: 8px 15px; border: none; border-radius: 5px; cursor: pointer; font-size: 13px; text-decoration: none; display: inline-block; margin-right: 5px; }
        .btn-danger { background-color: #e74c3c; color: white; }
        .btn-primary { background-color: #4a90e2; color: white; }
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
    <div class="section">
        <h3>All Events</h3>
        <table id="allEvents" data-auto-refresh>
            <tr>
                <th>ID</th><th>Event Name</th><th>Date</th>
                <th>Venue</th><th>Total Seats</th><th>Available</th><th>Action</th>
            </tr>
            <%
                Connection conn = null;
                try {
                	conn = DBConnection.getConnection();
                    ResultSet rs = conn.createStatement()
                        .executeQuery("SELECT * FROM events ORDER BY event_date ASC");
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("event_date") %></td>
                <td><%= rs.getString("venue") %></td>
                <td><%= rs.getInt("total_seats") %></td>
                <td><%= rs.getInt("available_seats") %></td>
                <td>
                    <a href="../DeleteEventServlet?id=<%= rs.getInt("id") %>"
                       class="btn btn-danger"
                       onclick="return confirm('Delete this event?')">Delete</a>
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
</div>
<script src="../js/autoRefresh.js"></script>
</body>
</html>