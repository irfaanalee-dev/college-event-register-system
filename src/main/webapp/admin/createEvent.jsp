<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    <title>Create Event</title>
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
            background-color: #4a90e2;
            padding: 8px 15px;
            border-radius: 5px;
            font-size: 14px;
            margin-left: 10px;
        }
        .container {
            padding: 30px;
            max-width: 600px;
            margin: 0 auto;
        }
        .form-box {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .form-box h2 {
            color: #2c3e50;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f2f5;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-size: 14px;
            font-weight: bold;
        }
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
            margin-right: 10px;
        }
        .btn-primary {
            background-color: #4a90e2;
            color: white;
        }
        .btn-secondary {
            background-color: #95a5a6;
            color: white;
        }
        .success-msg {
            color: green;
            text-align: center;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .error-msg {
            color: red;
            text-align: center;
            margin-bottom: 15px;
            font-size: 14px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h1>🎓 College Event System — Admin Panel</h1>
    <div>
        <a href="dashboard.jsp">← Dashboard</a>
        <a href="../LogoutServlet">Logout</a>
    </div>
</div>

<div class="container">
    <div class="form-box">
        <h2>📅 Create New Event</h2>

        <%
            String success = (String) request.getAttribute("success");
            String error = (String) request.getAttribute("error");
            if(success != null) {
        %>
            <p class="success-msg"><%= success %></p>
        <% } %>
        <% if(error != null) { %>
            <p class="error-msg"><%= error %></p>
        <% } %>

        <form action="../CreateEventServlet" method="post">
            <div class="form-group">
                <label>Event Title</label>
                <input type="text" name="title"
                       placeholder="Enter event title" required>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description"
                          placeholder="Enter event description"></textarea>
            </div>
            <div class="form-group">
                <label>Venue</label>
                <input type="text" name="venue"
                       placeholder="Enter venue" required>
            </div>
            <div class="form-group">
                <label>Event Date</label>
                <input type="date" name="event_date" required>
            </div>
            <div class="form-group">
                <label>Total Seats</label>
                <input type="number" name="total_seats"
                       placeholder="Enter total seats" min="1" required>
            </div>
            <button type="submit" class="btn btn-primary">
                ✅ Create Event
            </button>
            <a href="dashboard.jsp" class="btn btn-secondary">
                Cancel
            </a>
        </form>
    </div>
</div>

</body>
</html>