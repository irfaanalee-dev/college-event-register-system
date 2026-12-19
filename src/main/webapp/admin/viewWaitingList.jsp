<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.college.util.DBConnection" %>
<%
    HttpSession adminSession = request.getSession(false);
    if(adminSession == null || adminSession.getAttribute("userRole") == null
       || !adminSession.getAttribute("userRole").equals("admin")) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Waiting List</title>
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
        table th { background-color: #f39c12; color: white; padding: 12px; text-align: left; }
        table td { padding: 10px 12px; border-bottom: 1px solid #ddd; }
        table tr:hover { background-color: #f5f5f5; }
        .badge { padding: 4px 10px; border-radius: 20px; font-size: 12px; color: white; background-color: #f39c12; }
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
        <h3>Waiting List</h3>
        <table id="waitingList" data-auto-refresh>
            <tr>
                <th>Position</th><th>Student Name</th><th>Email</th>
                <th>Event Name</th><th>Register Number</th>
            </tr>
            <%
                Connection conn = null;
                try {
                	conn = DBConnection.getConnection();
                    ResultSet rs = conn.createStatement().executeQuery(
                        "SELECT r.waiting_position, u.name, u.email, " +
                        "u.register_number, e.title " +
                        "FROM registrations r " +
                        "JOIN users u ON r.student_id = u.id " +
                        "JOIN events e ON r.event_id = e.id " +
                        "WHERE r.status='waiting' " +
                        "ORDER BY r.event_id, r.waiting_position ASC");
                    boolean hasData = false;
                    while(rs.next()) {
                        hasData = true;
            %>
            <tr>
                <td><span class="badge">#<%= rs.getInt("waiting_position") %></span></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("register_number") %></td>
            </tr>
            <%
                    }
                    if(!hasData) {
            %>
            <tr>
                <td colspan="5" style="text-align:center; color:#666; padding:20px;">
                    No students in waiting list!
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