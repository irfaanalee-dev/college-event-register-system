<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="com.college.util.DBConnection" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>College Event Registration System</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Fraunces:wght@600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>

:root {
    --primary: #2563EB;
    --blue: #4A90E2;
    --navy: #1E293B;
    --muted: #64748B;
    --lavender: #EDE9FE;
    --light-blue: #DBEAFE;
    --background: #F8FAFC;
    --white: #FFFFFF;
    --border: #DCE5F2;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Plus Jakarta Sans', sans-serif;
    color: var(--navy);
    background:
        radial-gradient(circle at 5% 15%, #DBEAFE 0%, transparent 35%),
        radial-gradient(circle at 95% 45%, #EDE9FE 0%, transparent 35%),
        #F8FAFC;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

button, input {
    font: inherit;
}

a {
    text-decoration: none;
    color: inherit;
}

/* Navigation */

.navbar {
    background: rgba(255,255,255,0.82);
    backdrop-filter: blur(15px);
    border-bottom: 1px solid var(--border);
}

.nav-content {
    max-width: 1440px;
    margin: auto;
    padding: 20px 6%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
}

.brand-icon {
    width: 46px;
    height: 46px;
    background: var(--primary);
    color: white;
    border-radius: 14px;
    display: grid;
    place-items: center;
    font-size: 24px;
}

.brand-name {
    font-family: 'Fraunces', Georgia, serif;
    font-size: 26px;
    font-weight: 700;
}

.brand-name span {
    color: var(--primary);
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 28px;
    font-size: 14px;
    font-weight: 600;
}

.nav-links a:hover {
    color: var(--primary);
}

.nav-register {
    background: var(--primary);
    color: white;
    padding: 12px 20px;
    border-radius: 12px;
}

.nav-links .nav-register:hover {
    background: #1D4ED8;
    color: white;
}

/* Main layout */

.main-container {
    width: 100%;
    max-width: 1440px;
    margin: auto;
    padding: 65px 6%;
    display: grid;
    grid-template-columns: minmax(0, 1.55fr) minmax(0, 1fr);
    gap: 55px;
    align-items: start;
    flex: 1;
}

.hero-badge {
    display: inline-flex;
    align-items: center;
    background: var(--light-blue);
    color: #1D4ED8;
    padding: 9px 16px;
    border-radius: 30px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 0.5px;
    margin-bottom: 24px;
}

.hero-title {
    font-family: 'Fraunces', Georgia, serif;
    font-size: clamp(42px, 4.5vw, 68px);
    font-weight: 700;
    line-height: 1.12;
    letter-spacing: -1.5px;
}

.hero-title span {
    color: var(--primary);
    display: block;
}

.hero-description {
    font-size: 16px;
    color: var(--muted);
    line-height: 1.85;
    margin-top: 22px;
    max-width: 560px;
}

/* Upcoming events */

.events-section {
    margin-top: 40px;
}

.section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 20px;
}

.section-title {
    font-family: 'Fraunces', Georgia, serif;
    font-size: 30px;
}

.live-label {
    font-size: 11px;
    font-weight: 700;
    color: var(--primary);
    background: var(--light-blue);
    padding: 8px 12px;
    border-radius: 20px;
}

.events-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 18px;
}

.event-card {
    background: rgba(255,255,255,0.92);
    border: 1px solid var(--border);
    border-radius: 20px;
    padding: 22px;
    box-shadow: 0 5px 18px rgba(30,41,59,0.04);
    transition: transform 0.2s, box-shadow 0.2s;
}

.event-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 28px rgba(37,99,235,0.10);
}

.event-icon {
    background: var(--light-blue);
    width: 44px;
    height: 44px;
    border-radius: 12px;
    display: grid;
    place-items: center;
    font-size: 21px;
    margin-bottom: 15px;
}

.event-name {
    font-size: 18px;
    font-weight: 800;
    line-height: 1.5;
    overflow-wrap: anywhere;
    margin-bottom: 12px;
}

.event-detail {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
    margin-bottom: 7px;
    overflow-wrap: anywhere;
}

.seat-info {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 10px;
    border-top: 1px solid var(--border);
    margin-top: 18px;
    padding-top: 16px;
}

.seat-box {
    background: #F0F5FF;
    border-radius: 12px;
    padding: 12px 5px;
    text-align: center;
}

.seat-number {
    display: block;
    font-size: 27px;
    font-weight: 800;
    color: var(--primary);
}

.seat-label {
    font-size: 11px;
    color: var(--muted);
    font-weight: 600;
}

.empty-state {
    grid-column: 1 / -1;
    padding: 35px 20px;
    background: white;
    border: 1px dashed var(--border);
    border-radius: 18px;
    text-align: center;
    color: var(--muted);
    font-size: 14px;
}

/* Glass login panel */

.login-container {
    background: rgba(255,255,255,0.78);
    backdrop-filter: blur(20px);
    border: 1px solid white;
    border-radius: 28px;
    padding: 35px;
    box-shadow: 0 20px 55px rgba(37,99,235,0.10);
}

.login-icon {
    width: 55px;
    height: 55px;
    display: grid;
    place-items: center;
    border-radius: 17px;
    background: linear-gradient(135deg, #DBEAFE, #EDE9FE);
    font-size: 26px;
    margin-bottom: 20px;
}

.login-title {
    font-family: 'Fraunces', Georgia, serif;
    font-size: 34px;
}

.login-subtitle {
    font-size: 14px;
    color: var(--muted);
    margin-top: 10px;
    line-height: 1.7;
}

/* Role selector */

.role-selector {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    background: #EDF2FA;
    border-radius: 13px;
    padding: 5px;
    gap: 4px;
    margin: 26px 0;
}

.role-btn {
    border: none;
    background: transparent;
    padding: 12px 5px;
    border-radius: 10px;
    color: var(--muted);
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    transition: background 0.2s, color 0.2s;
}

.role-btn.active {
    background: white;
    color: var(--primary);
    box-shadow: 0 2px 8px rgba(30,41,59,0.08);
}

.role-form {
    display: none;
}

.role-form.active {
    display: block;
}

/* Login fields */

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-size: 13px;
    font-weight: 700;
    margin-bottom: 9px;
}

.form-group input {
    width: 100%;
    padding: 14px 15px;
    border: 1px solid var(--border);
    border-radius: 12px;
    background: rgba(255,255,255,0.9);
    color: var(--navy);
    font-size: 14px;
    outline: none;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-group input:focus {
    border-color: var(--blue);
    box-shadow: 0 0 0 4px rgba(74,144,226,0.12);
}

.form-group input::placeholder {
    color: #94A3B8;
}

.password-wrapper {
    position: relative;
}

.password-wrapper input {
    padding-right: 65px;
}

.eye-btn {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: transparent;
    color: var(--primary);
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
}

.login-btn {
    width: 100%;
    padding: 15px;
    background: linear-gradient(135deg, #2563EB, #4A90E2);
    border: none;
    border-radius: 12px;
    color: white;
    font-weight: 700;
    font-size: 14px;
    cursor: pointer;
    box-shadow: 0 7px 18px rgba(37,99,235,0.20);
    transition: box-shadow 0.2s, transform 0.2s;
}

.login-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 22px rgba(37,99,235,0.28);
}

.register-link {
    text-align: center;
    font-size: 13px;
    color: var(--muted);
    border-top: 1px solid var(--border);
    margin-top: 25px;
    padding-top: 22px;
    line-height: 1.8;
}

.register-link a {
    color: var(--primary);
    font-weight: 800;
}

.error-msg {
    background: #FEF2F2;
    color: #B91C1C;
    border: 1px solid #FECACA;
    border-radius: 10px;
    padding: 12px;
    margin-bottom: 18px;
    font-size: 13px;
}

/* Footer */

.footer {
    background: rgba(255,255,255,0.65);
    border-top: 1px solid var(--border);
    padding: 22px 6%;
    display: flex;
    justify-content: space-between;
    gap: 15px;
    color: var(--muted);
    font-size: 12px;
}

/* Responsive design */

@media (max-width: 1000px) {

    .main-container {
        gap: 30px;
        padding: 40px 5%;
    }

    .events-grid {
        grid-template-columns: 1fr;
    }

    .login-container {
        padding: 25px;
    }
}

@media (max-width: 760px) {

    .main-container {
        grid-template-columns: 1fr;
    }

    .nav-links {
        display: none;
    }

    .brand-name {
        font-size: 22px;
    }

    .events-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .login-container {
        width: 100%;
        max-width: 500px;
        margin: auto;
    }

    .footer {
        flex-direction: column;
        text-align: center;
    }
}

@media (max-width: 480px) {

    .events-grid {
        grid-template-columns: 1fr;
    }

    .hero-title {
        font-size: 40px;
    }

    .section-title {
        font-size: 25px;
    }
}

@media (prefers-reduced-motion: reduce) {

    * {
        transition: none !important;
    }

    .event-card:hover,
    .login-btn:hover {
        transform: none;
    }
}
/* Improved typography and readability */

body {
    font-family: 'Inter', Arial, sans-serif;
    font-size: 16px;
}

.login-title {
    font-size: 36px;
    font-weight: 700;
}

.login-subtitle {
    font-size: 16px;
    color: #475569;
    line-height: 1.7;
}

.form-group label {
    font-size: 15px;
    font-weight: 600;
    color: #1E293B;
}

.form-group input {
    font-size: 16px;
    padding: 15px 16px;
}

.form-group input::placeholder {
    color: #64748B;
    opacity: 1;
}

.password-wrapper input {
    padding-right: 70px;
}

.role-btn {
    font-size: 15px;
    font-weight: 600;
}

.eye-btn {
    font-size: 13px;
}

.login-btn {
    font-size: 16px;
    font-weight: 700;
    padding: 16px;
}

.register-link {
    font-size: 15px;
    color: #475569;
}

.hero-description {
    font-size: 17px;
    color: #475569;
}

.nav-links {
    font-size: 16px;
}

.event-name {
    font-size: 20px;
}

.event-detail {
    font-size: 15px;
    color: #475569;
}

.seat-number {
    font-size: 30px;
}

.seat-label {
    font-size: 13px;
}

.live-label {
    font-size: 12px;
}

.error-msg {
    font-size: 14px;
}

.footer {
    font-size: 13px;
}

@media (max-width: 480px) {
    .login-title {
        font-size: 28px;
    }

    .role-btn {
        font-size: 13px;
    }
}
/* Homepage motion animations */

@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateX(25px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes livePulse {
    0%, 100% {
        box-shadow: 0 0 0 0 rgba(22,163,74,0.3);
    }
    50% {
        box-shadow: 0 0 0 5px rgba(22,163,74,0);
    }
}

.hero-badge,
.hero-title,
.hero-description,
.events-section {
    animation: fadeUp 0.7s ease both;
}

.hero-title {
    animation-delay: 0.1s;
}

.hero-description {
    animation-delay: 0.2s;
}

.events-section {
    animation-delay: 0.3s;
}

.login-container {
    animation: slideIn 0.8s ease both;
}

.role-form.active {
    animation: fadeUp 0.3s ease both;
}

.live-label {
    display: inline-flex;
    align-items: center;
    gap: 7px;
}

.live-label::before {
    content: "";
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: #16A34A;
    animation: livePulse 2s infinite;
}

.event-card:hover {
    transform: translateY(-5px);
    border-color: #93C5FD;
}

html {
    scroll-behavior: smooth;
}

@media (prefers-reduced-motion: reduce) {
    * {
        animation: none !important;
        scroll-behavior: auto !important;
    }
}
</style>
</head>

<body>

<!-- Navigation -->

<header class="navbar">

    <nav class="nav-content">

        <a href="index.jsp" class="brand">

            <div class="brand-icon">🎓</div>

            <div class="brand-name">
                College<span>Events</span>
            </div>

        </a>

        <div class="nav-links">

            <a href="index.jsp">Home</a>

            <a href="#events">Events</a>

            <a href="register.jsp" class="nav-register">
                Student Registration
            </a>

        </div>

    </nav>

</header>

<!-- Main content -->

<main class="main-container">

    <!-- Left section -->

    <section>

        <div class="hero-badge">
            COLLEGE EVENT REGISTRATION PORTAL
        </div>

        <h1 class="hero-title">
            Discover. Participate.
            <span>Achieve.</span>
        </h1>

        <p class="hero-description">
            Explore upcoming college events, discover new
            opportunities and take the next step in your
            campus journey. Everything you need to participate,
            all in one place.
        </p>

        <!-- Upcoming events -->

        <section class="events-section" id="events">

            <div class="section-header">

                <h2 class="section-title">
                    Upcoming Events
                </h2>

                <span class="live-label">
                    Live Availability
                </span>

            </div>

            <div class="events-grid" id="publicEvents">

            <%
                
	            String sql =
	            "SELECT title, event_date, venue, " +
	            "total_seats, available_seats FROM events " +
	            "WHERE event_date >= CURDATE() " +
	            "ORDER BY event_date ASC, id ASC";
                boolean hasEvents = false;

	            try {
	
	                try (
	                    Connection conn = DBConnection.getConnection();

                        PreparedStatement ps =
                            conn.prepareStatement(sql);

                        ResultSet rs = ps.executeQuery()
                    ) {

                        while (rs.next()) {

                            hasEvents = true;

                            java.sql.Date eventDate =
                                rs.getDate("event_date");

                            String formattedDate =
                                eventDate.toLocalDate().format(
                                    DateTimeFormatter.ofPattern(
                                        "dd MMM yyyy",
                                        java.util.Locale.ENGLISH
                                    )
                                );

                            Object totalSeats =
                                rs.getObject("total_seats");

                            Object vacantSeats =
                                rs.getObject("available_seats");
            %>

                <article class="event-card">

                    <div class="event-icon">📅</div>

                    <h3 class="event-name">
                        <%= escapeHtml(rs.getString("title")) %>
                    </h3>

                    <p class="event-detail">
                        📅 <%= formattedDate %>
                    </p>

                    <p class="event-detail">
                        📍 <%= escapeHtml(rs.getString("venue")) %>
                    </p>

                    <div class="seat-info">

                        <div class="seat-box">

                            <span class="seat-number">
                                <%= totalSeats == null ? "-" : totalSeats %>
                            </span>

                            <span class="seat-label">
                                Total Seats
                            </span>

                        </div>

                        <div class="seat-box">

                            <span class="seat-number">
                                <%= vacantSeats == null ? "-" : vacantSeats %>
                            </span>

                            <span class="seat-label">
                                Vacant Seats
                            </span>

                        </div>

                    </div>

                </article>

            <%
                        }

                        if (!hasEvents) {
            %>

                <div class="empty-state">
                    No upcoming events at the moment.
                    Please check back later.
                </div>

            <%
                        }

                    }

                } catch (Exception e) {

                    application.log(
                        "Unable to load public events", e
                    );
            %>

                <div class="empty-state" data-load-error>
                    Events are temporarily unavailable.
                    Please try again later.
                </div>

            <%
                }
            %>

            </div>

        </section>

    </section>

    <!-- Right section: Login -->

    <aside class="login-container" id="login">

        <div class="login-icon">🔐</div>

        <h2 class="login-title">Welcome back.</h2>

        <p class="login-subtitle">
            Select your role and sign in to access your portal.
        </p>

        <div class="role-selector">

            <button type="button"
                    class="role-btn active"
                    id="adminBtn"
                    onclick="showForm('admin')">
                Admin
            </button>

            <button type="button"
                    class="role-btn"
                    id="facultyBtn"
                    onclick="showForm('faculty')">
                Faculty
            </button>

            <button type="button"
                    class="role-btn"
                    id="studentBtn"
                    onclick="showForm('student')">
                Student
            </button>

        </div>

        <%
            String error =
                (String) request.getAttribute("error");

            if (error != null) {
        %>

            <p class="error-msg">
                <%= escapeHtml(error) %>
            </p>

        <%
            }
        %>

        <!-- Admin login -->

        <div id="adminForm" class="role-form active">

            <form action="LoginServlet" method="post">

                <input type="hidden" name="role" value="admin">

                <div class="form-group">

                    <label for="adminEmail">Email address</label>

                    <input type="email"
                           id="adminEmail"
                           name="email"
                           placeholder="Enter admin email"
                           autocomplete="username"
                           required>

                </div>

                <div class="form-group">

                    <label for="adminPass">Password</label>

                    <div class="password-wrapper">

                        <input type="password"
                               name="password"
                               id="adminPass"
                               placeholder="Enter password"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                class="eye-btn"
                                onclick="togglePass('adminPass', this)">
                            Show
                        </button>

                    </div>

                </div>

                <button type="submit" class="login-btn">
                    Sign in as Admin →
                </button>

            </form>

        </div>

        <!-- Faculty login -->

        <div id="facultyForm" class="role-form">

            <form action="LoginServlet" method="post">

                <input type="hidden" name="role" value="faculty">

                <div class="form-group">

                    <label for="facultyEmail">Email address</label>

                    <input type="email"
                           id="facultyEmail"
                           name="email"
                           placeholder="Enter faculty email"
                           autocomplete="username"
                           required>

                </div>

                <div class="form-group">

                    <label for="facultyPass">Password</label>

                    <div class="password-wrapper">

                        <input type="password"
                               name="password"
                               id="facultyPass"
                               placeholder="Enter password"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                class="eye-btn"
                                onclick="togglePass('facultyPass', this)">
                            Show
                        </button>

                    </div>

                </div>

                <button type="submit" class="login-btn">
                    Sign in as Faculty →
                </button>

            </form>

        </div>

        <!-- Student login -->

        <div id="studentForm" class="role-form">

            <form action="LoginServlet" method="post">

                <input type="hidden" name="role" value="student">

                <div class="form-group">

                    <label for="studentEmail">Email address</label>

                    <input type="email"
                           id="studentEmail"
                           name="email"
                           placeholder="Enter your email"
                           autocomplete="username"
                           required>

                </div>

                <div class="form-group">

                    <label for="registerNumber">
                        Register Number / UMIS ID
                    </label>

                    <input type="text"
                           id="registerNumber"
                           name="register_number"
                           placeholder="Enter register number"
                           required>

                </div>

                <div class="form-group">

                    <label for="studentPass">Password</label>

                    <div class="password-wrapper">

                        <input type="password"
                               name="password"
                               id="studentPass"
                               placeholder="Enter password"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                class="eye-btn"
                                onclick="togglePass('studentPass', this)">
                            Show
                        </button>

                    </div>

                </div>

                <button type="submit" class="login-btn">
                    Sign in as Student →
                </button>

            </form>

        </div>

        <div class="register-link">

            New student?

            <a href="register.jsp">
                Create an account
            </a>

        </div>

    </aside>

</main>

<!-- Footer -->

<footer class="footer">

    <span>
        © <%= java.time.Year.now().getValue() %>
        College Event Registration System
    </span>

    <span>
        Discover opportunities. Build experiences.
    </span>

</footer>

<script>

// Role selection

function showForm(role) {

    var roles = ['admin', 'faculty', 'student'];

    roles.forEach(function(item) {

        document.getElementById(item + 'Form')
            .classList.toggle('active', item === role);

        document.getElementById(item + 'Btn')
            .classList.toggle('active', item === role);

    });

}

// Password visibility

function togglePass(fieldId, btn) {

    var field = document.getElementById(fieldId);

    if (field.type === 'password') {

        field.type = 'text';
        btn.textContent = 'Hide';

    } else {

        field.type = 'password';
        btn.textContent = 'Show';

    }

}

// Retain the selected role after a failed login
// when LoginServlet forwards to this page.

var requestedRole =
    '<%= "student".equals(request.getParameter("role")) ? "student" :
         "faculty".equals(request.getParameter("role")) ? "faculty" :
         "admin" %>';

showForm(requestedRole);

// Automatic event refresh

let isRefreshing = false;

async function refreshPublicEvents() {

    if (isRefreshing || document.hidden) {
        return;
    }

    isRefreshing = true;

    try {

        const response = await fetch(
            '<%= request.getContextPath() %>/index.jsp',
            { cache: 'no-store' }
        );

        if (!response.ok || response.redirected) {
            return;
        }

        const html = await response.text();

        const parser = new DOMParser();

        const newDocument =
            parser.parseFromString(html, 'text/html');

        const currentEvents =
            document.getElementById('publicEvents');

        const newEvents =
            newDocument.getElementById('publicEvents');

        if (
            newEvents &&
            !newEvents.querySelector('[data-load-error]') &&
            currentEvents.innerHTML !== newEvents.innerHTML
        ) {

            currentEvents.innerHTML = newEvents.innerHTML;

        }

    } catch (error) {

        console.error('Event refresh failed:', error);

    } finally {

        isRefreshing = false;

    }

}

// Update only event cards every 30 seconds.

setInterval(refreshPublicEvents, 30000);

document.addEventListener('visibilitychange', function() {

    if (!document.hidden) {

        refreshPublicEvents();

    }

});

</script>

</body>
</html>