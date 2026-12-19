<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.college.util.DBConnection" %>
<%
    HttpSession facultySession = request.getSession(false);
    if(facultySession == null || facultySession.getAttribute("userRole") == null
       || !facultySession.getAttribute("userRole").equals("faculty")) {
        response.sendRedirect("../index.jsp");
        return;
    }
    String facultyName = (String) facultySession.getAttribute("userName");
    String searchUMIS = request.getParameter("umis");
    String searchEventId = request.getParameter("eventId");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Faculty Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background-color: #f0f2f5; }
        .navbar { background-color: #8e44ad; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: white; text-decoration: none; background-color: #e74c3c; padding: 8px 15px; border-radius: 5px; font-size: 14px; }
        .container { padding: 30px; }
        .welcome { background-color: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .welcome h2 { color: #8e44ad; }
        .welcome p { color: #666; margin-top: 5px; }
        .section { background-color: white; padding: 25px; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .section h3 { color: #2c3e50; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 2px solid #f0f2f5; }
        table { width: 100%; border-collapse: collapse; }
        table th { background-color: #8e44ad; color: white; padding: 12px; text-align: left; }
        table td { padding: 10px 12px; border-bottom: 1px solid #ddd; }
        table tr:hover { background-color: #f5f5f5; }
        .search-box { display: flex; gap: 10px; margin-bottom: 20px; flex-wrap: wrap; }
        .search-box input, .search-box select { padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; flex: 1; }
        .search-box button { padding: 10px 20px; background-color: #8e44ad; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; }
        .badge { padding: 4px 10px; border-radius: 20px; font-size: 12px; color: white; }
        .badge-success { background-color: #27ae60; }
        .badge-warning { background-color: #f39c12; }
        .badge-danger { background-color: #e74c3c; }
        .result-box { background-color: #f8f9fa; padding: 15px; border-radius: 5px; margin-top: 10px; border-left: 4px solid #8e44ad; }
    </style>
</head>
<body>
<div class="navbar">
    <h1>🎓 College Event System — Faculty Portal</h1>
    <a href="../LogoutServlet">Logout</a>
</div>

<div class="container">
    <div class="welcome">
        <h2>Welcome, <%= facultyName %>! 👋</h2>
        <p>View student registrations and search by UMIS number.</p>
    </div>

    <!-- Search Section -->
    <div class="section">
        <h3>🔍 Search Student by UMIS Number</h3>
        <form action="dashboard.jsp" method="get">
            <div class="search-box">
                <input type="text" name="umis"
                       placeholder="Enter UMIS / Register Number"
                       value="<%= searchUMIS != null ? searchUMIS : "" %>"
                       required>
                <select name="eventId" id="facultyEventDropdown" data-auto-refresh>
                    <option value="">-- All Events --</option>
                    <%
                        Connection connSearch = null;
                        try {
                        	connSearch = DBConnection.getConnection();
                            ResultSet eventsRs = connSearch.createStatement()
                                .executeQuery("SELECT * FROM events ORDER BY event_date ASC");
                            while(eventsRs.next()) {
                    %>
                    <option value="<%= eventsRs.getInt("id") %>"
                        <%= searchEventId != null && searchEventId.equals(String.valueOf(eventsRs.getInt("id"))) ? "selected" : "" %>>
                        <%= eventsRs.getString("title") %>
                    </option>
                    <%
                            }
                        } catch(Exception e) {
                            e.printStackTrace();
                        } finally {
                            if(connSearch != null) connSearch.close();
                        }
                    %>
                </select>
                <button type="submit">Search</button>
            </div>
        </form>

        <!-- Search Results -->
        <div id="facultySearchResults" data-auto-refresh>
        <%
            if(searchUMIS != null && !searchUMIS.trim().isEmpty()) {
                Connection connResult = null;
                try {
                	connResult = DBConnection.getConnection();

                    // Find student by UMIS
                    PreparedStatement studentPs = connResult.prepareStatement(
                        "SELECT * FROM users WHERE register_number=? AND role='student'");
                    studentPs.setString(1, searchUMIS.trim());
                    ResultSet studentRs = studentPs.executeQuery();

                    if(studentRs.next()) {
                        int studentId = studentRs.getInt("id");
        %>
        <div class="result-box">
            <p><strong>Student Found:</strong></p>
            <p>Name: <strong><%= studentRs.getString("name") %></strong></p>
            <p>Email: <%= studentRs.getString("email") %></p>
            <p>Phone: <%= studentRs.getString("phone") %></p>
            <p>UMIS: <%= studentRs.getString("register_number") %></p>
        </div>

        <table style="margin-top:15px;">
            <tr>
                <th>Event Name</th>
                <th>Date</th>
                <th>Venue</th>
                <th>Registration Status</th>
                <th>Waiting Position</th>
            </tr>
            <%
                String regQuery;
                PreparedStatement regPs;
                if(searchEventId != null && !searchEventId.isEmpty()) {
                    regQuery = "SELECT r.*, e.title, e.event_date, e.venue " +
                               "FROM registrations r " +
                               "JOIN events e ON r.event_id = e.id " +
                               "WHERE r.student_id=? AND r.event_id=?";
                    regPs = connResult.prepareStatement(regQuery);
                    regPs.setInt(1, studentId);
                    regPs.setInt(2, Integer.parseInt(searchEventId));
                } else {
                    regQuery = "SELECT r.*, e.title, e.event_date, e.venue " +
                               "FROM registrations r " +
                               "JOIN events e ON r.event_id = e.id " +
                               "WHERE r.student_id=?";
                    regPs = connResult.prepareStatement(regQuery);
                    regPs.setInt(1, studentId);
                }
                ResultSet regRs = regPs.executeQuery();
                boolean hasReg = false;
                while(regRs.next()) {
                    hasReg = true;
            %>
            <tr>
                <td><%= regRs.getString("title") %></td>
                <td><%= regRs.getString("event_date") %></td>
                <td><%= regRs.getString("venue") %></td>
                <td>
                    <span class="badge <%= regRs.getString("status").equals("confirmed") ?
                        "badge-success" : "badge-warning" %>">
                        <%= regRs.getString("status").equals("confirmed") ?
                            "Confirmed" : "Waiting List" %>
                    </span>
                </td>
                <td>
                    <%= regRs.getString("status").equals("waiting") ?
                        "#" + regRs.getInt("waiting_position") : "-" %>
                </td>
            </tr>
            <%
                }
                if(!hasReg) {
            %>
            <tr>
                <td colspan="5" style="text-align:center; color:#e74c3c; padding:15px;">
                    ❌ Student not registered for
                    <%= searchEventId != null && !searchEventId.isEmpty() ?
                        "this event" : "any event" %>!
                </td>
            </tr>
            <%
                }
            %>
        </table>
        <%
                    } else {
        %>
        <div class="result-box" style="border-left-color:#e74c3c;">
            <p style="color:#e74c3c;">❌ No student found with UMIS: <strong><%= searchUMIS %></strong></p>
        </div>
        <%
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                } finally {
                    if(connResult != null) connResult.close();
                }
            }
        %>
        </div>
    </div>

    <!-- All Events Section -->
    <div class="section" id="facultyEvents" data-auto-refresh>
        <h3>📅 All Events Overview</h3>
        <table>
            <tr>
                <th>Event Name</th>
                <th>Date</th>
                <th>Venue</th>
                <th>Total Seats</th>
                <th>Available Seats</th>
                <th>Registered Students</th>
            </tr>
            <%
                Connection connEvents = null;
                try {
                	connEvents = DBConnection.getConnection();
                    ResultSet allEvents = connEvents.createStatement()
                        .executeQuery("SELECT * FROM events ORDER BY event_date ASC");
                    while(allEvents.next()) {
                        int eventId = allEvents.getInt("id");
                        PreparedStatement countReg = connEvents.prepareStatement(
                            "SELECT COUNT(*) FROM registrations WHERE event_id=? AND status='confirmed'");
                        countReg.setInt(1, eventId);
                        ResultSet countRs = countReg.executeQuery();
                        int regCount = 0;
                        if(countRs.next()) regCount = countRs.getInt(1);
            %>
            <tr>
                <td><%= allEvents.getString("title") %></td>
                <td><%= allEvents.getString("event_date") %></td>
                <td><%= allEvents.getString("venue") %></td>
                <td><%= allEvents.getInt("total_seats") %></td>
                <td>
                    <span class="badge <%= allEvents.getInt("available_seats") > 0 ?
                        "badge-success" : "badge-danger" %>">
                        <%= allEvents.getInt("available_seats") %>
                    </span>
                </td>
                <td><%= regCount %> students</td>
            </tr>
            <%
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                } finally {
                    if(connEvents != null) connEvents.close();
                }
            %>
        </table>
    </div>
</div>
<script src="../js/autoRefresh.js"></script>
</body>
</html>