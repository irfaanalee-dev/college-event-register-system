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
    int eventId = Integer.parseInt(request.getParameter("id"));
    Connection conn = null;
    String title = "", description = "", venue = "", eventDate = "";
    int totalSeats = 0;
    try {
    	conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM events WHERE id=?");
        ps.setInt(1, eventId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            title = rs.getString("title");
            description = rs.getString("description");
            venue = rs.getString("venue");
            eventDate = rs.getString("event_date");
            totalSeats = rs.getInt("total_seats");
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(conn != null) conn.close();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Event</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background-color: #f0f2f5; }
        .navbar { background-color: #2c3e50; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: white; text-decoration: none; background-color: #4a90e2; padding: 8px 15px; border-radius: 5px; font-size: 14px; margin-left: 10px; }
        .container { padding: 30px; max-width: 600px; margin: 0 auto; }
        .form-box { background-color: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .form-box h2 { color: #2c3e50; margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; color: #555; font-size: 14px; font-weight: bold; }
        .form-group input, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .form-group textarea { height: 100px; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; text-decoration: none; display: inline-block; margin-right: 10px; }
        .btn-primary { background-color: #4a90e2; color: white; }
        .btn-secondary { background-color: #95a5a6; color: white; }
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
    <div class="form-box">
        <h2>Edit Event</h2>
        <%
    String editError = request.getParameter("error");
    if(editError != null) {
%>
<div style="background-color:#ffe6e6; color:#e74c3c; 
            padding:15px; border-radius:5px; 
            margin-bottom:15px; text-align:center;
            border: 1px solid #e74c3c;">
    ❌ <%= editError.replace("+", " ") %>
</div>
<% } %>
        <form action="../EditEventServlet" method="post">
            <input type="hidden" name="id" value="<%= eventId %>">
            <div class="form-group">
                <label>Event Title</label>
                <input type="text" name="title" value="<%= title %>" required>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description"><%= description %></textarea>
            </div>
            <div class="form-group">
                <label>Venue</label>
                <input type="text" name="venue" value="<%= venue %>" required>
            </div>
            <div class="form-group">
                <label>Event Date</label>
                <input type="date" name="event_date" value="<%= eventDate %>" required>
            </div>
            <div class="form-group">
                <label>Total Seats</label>
                <input type="number" name="total_seats" value="<%= totalSeats %>" required>
            </div>
            <button type="submit" class="btn btn-primary">Update Event</button>
            <a href="dashboard.jsp" class="btn btn-secondary">Cancel</a>
        </form>
    </div>
</div>
</body>
</html>