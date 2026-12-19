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
    <title>View Students</title>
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
        <h3>All Students</h3>
        <table id="allStudents" data-auto-refresh>
            <tr>
                <th>S.No</th><th>Name</th><th>Email</th><th>Phone</th>
                <th>Register Number</th>
            </tr>
            <%
                Connection conn = null;
                try {
                	conn = DBConnection.getConnection();
                    ResultSet rs = conn.createStatement()
                        .executeQuery("SELECT * FROM users WHERE role='student'");
                    int serialNo = 1;
                    while(rs.next()) {
            %>
            <tr>
                <td><%= serialNo++ %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("register_number") %></td>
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