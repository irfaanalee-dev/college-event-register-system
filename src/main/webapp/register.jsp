<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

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

<title>Student Registration | CollegeEvents</title>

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

/* Navigation bar */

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

.nav-login {
    background: var(--primary);
    color: white;
    padding: 12px 20px;
    border-radius: 12px;
}

.nav-links .nav-login:hover {
    background: #1D4ED8;
    color: white;
}

/* Main layout */

.main-container {
    width: 100%;
    max-width: 1440px;
    margin: auto;
    padding: 55px 6%;
    display: grid;
    grid-template-columns: minmax(0, 0.85fr) minmax(0, 1.15fr);
    align-items: center;
    gap: 65px;
    flex: 1;
}

/* Left section */

.hero-badge {
    display: inline-block;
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
    font-size: clamp(40px, 4.2vw, 62px);
    font-weight: 700;
    line-height: 1.15;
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
    max-width: 450px;
}

/* Feature cards */

.features {
    display: grid;
    gap: 14px;
    margin-top: 32px;
}

.feature-card {
    display: flex;
    align-items: center;
    gap: 16px;
    background: rgba(255,255,255,0.7);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 17px;
    transition: transform 0.2s, box-shadow 0.2s;
}

.feature-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(37,99,235,0.08);
}

.feature-icon {
    width: 44px;
    height: 44px;
    flex-shrink: 0;
    background: var(--light-blue);
    border-radius: 12px;
    display: grid;
    place-items: center;
    font-size: 21px;
}

.feature-title {
    font-size: 14px;
    font-weight: 800;
    margin-bottom: 5px;
}

.feature-description {
    font-size: 12px;
    color: var(--muted);
    line-height: 1.6;
}

/* Glass registration panel */

.register-container {
    background: rgba(255,255,255,0.80);
    backdrop-filter: blur(20px);
    border: 1px solid white;
    border-radius: 28px;
    padding: 35px;
    box-shadow: 0 20px 55px rgba(37,99,235,0.10);
}

.register-icon {
    width: 55px;
    height: 55px;
    display: grid;
    place-items: center;
    border-radius: 17px;
    background: linear-gradient(135deg, #DBEAFE, #EDE9FE);
    font-size: 26px;
    margin-bottom: 18px;
}

.register-title {
    font-family: 'Fraunces', Georgia, serif;
    font-size: 34px;
    font-weight: 700;
}

.subtitle {
    font-size: 14px;
    color: var(--muted);
    margin-top: 10px;
    margin-bottom: 26px;
    line-height: 1.7;
}

/* Registration form */

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px;
}

.form-group {
    min-width: 0;
}

.full-width {
    grid-column: 1 / -1;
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
    font-size: 13px;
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

.field-hint {
    display: block;
    color: var(--muted);
    font-size: 11px;
    margin-top: 7px;
    line-height: 1.5;
}

/* Password visibility */

.password-wrapper {
    position: relative;
}

.password-wrapper input {
    padding-right: 60px;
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

/* Registration button */

.register-btn {
    width: 100%;
    padding: 15px;
    margin-top: 26px;
    background: linear-gradient(135deg, #2563EB, #4A90E2);
    border: none;
    border-radius: 12px;
    color: white;
    font-weight: 700;
    font-size: 14px;
    cursor: pointer;
    box-shadow: 0 7px 18px rgba(37,99,235,0.20);
    transition: transform 0.2s, box-shadow 0.2s;
}

.register-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 22px rgba(37,99,235,0.28);
}

/* Messages */

.error-msg {
    background: #FEF2F2;
    color: #B91C1C;
    border: 1px solid #FECACA;
    border-radius: 10px;
    padding: 12px;
    margin-bottom: 18px;
    font-size: 13px;
    line-height: 1.6;
}

.success-msg {
    background: #F0FDF4;
    color: #166534;
    border: 1px solid #BBF7D0;
    border-radius: 10px;
    padding: 12px;
    margin-bottom: 18px;
    font-size: 13px;
    line-height: 1.6;
}

/* Login link */

.login-link {
    text-align: center;
    font-size: 13px;
    color: var(--muted);
    border-top: 1px solid var(--border);
    margin-top: 25px;
    padding-top: 22px;
    line-height: 1.8;
}

.login-link a {
    color: var(--primary);
    font-weight: 800;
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

/* Responsive layout */

@media (max-width: 1000px) {

    .main-container {
        gap: 30px;
        padding: 40px 5%;
    }

    .register-container {
        padding: 25px;
    }
}

@media (max-width: 800px) {

    .main-container {
        grid-template-columns: 1fr;
    }

    .hero-description {
        max-width: 100%;
    }

    .features {
        display: none;
    }

    .register-container {
        width: 100%;
        max-width: 650px;
        margin: auto;
    }

    .footer {
        flex-direction: column;
        text-align: center;
    }
}

@media (max-width: 480px) {

    .form-grid {
        grid-template-columns: 1fr;
    }

    .brand-name {
        font-size: 20px;
    }

    .nav-links {
        display: none;
    }

    .hero-title {
        font-size: 38px;
    }

    .register-title {
        font-size: 28px;
    }

    .register-container {
        padding: 22px;
    }
}

@media (prefers-reduced-motion: reduce) {

    * {
        transition: none !important;
    }

    .feature-card:hover,
    .register-btn:hover {
        transform: none;
    }
}

/* Improved typography and readability */

body {
    font-size: 16px;
}

.login-container,
.register-container {
    font-family: 'Inter', Arial, sans-serif;
}

.login-title,
.register-title {
    font-family: 'Inter', Arial, sans-serif;
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -1px;
}

.login-subtitle,
.subtitle {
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
    color: #1E293B;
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

.login-btn,
.register-btn {
    font-size: 16px;
    font-weight: 700;
    padding: 16px;
}

.login-link,
.register-link {
    font-size: 15px;
    color: #475569;
}

.field-hint {
    font-size: 13px;
    color: #475569;
}

.error-msg,
.success-msg {
    font-size: 14px;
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

.seat-label {
    font-size: 13px;
}

.feature-title {
    font-size: 16px;
}

.feature-description {
    font-size: 14px;
    color: #475569;
}

.hero-badge,
.live-label {
    font-size: 12px;
}

.footer {
    font-size: 13px;
}

@media (max-width: 480px) {
    .login-title,
    .register-title {
        font-size: 26px;
    }

    .role-btn {
        font-size: 13px;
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

            <a href="index.jsp#events">Events</a>

            <a href="index.jsp#login" class="nav-login">
                Sign In
            </a>

        </div>

    </nav>

</header>

<!-- Main content -->

<main class="main-container">

    <!-- Left section -->

    <section>

        <div class="hero-badge">
            STUDENT REGISTRATION PORTAL
        </div>

        <h1 class="hero-title">
            Your campus journey
            <span>starts here.</span>
        </h1>

        <p class="hero-description">
            Create your student account to discover exciting
            college events, participate in new experiences
            and make the most of your campus life.
        </p>

        <div class="features">

            <div class="feature-card">

                <div class="feature-icon">📅</div>

                <div>
                    <h3 class="feature-title">
                        Discover Upcoming Events
                    </h3>

                    <p class="feature-description">
                        Explore workshops, symposiums and college activities.
                    </p>
                </div>

            </div>

            <div class="feature-card">

                <div class="feature-icon">🎟️</div>

                <div>
                    <h3 class="feature-title">
                        Easy Event Registration
                    </h3>

                    <p class="feature-description">
                        Register for events directly through your student portal.
                    </p>
                </div>

            </div>

            <div class="feature-card">

                <div class="feature-icon">📋</div>

                <div>
                    <h3 class="feature-title">
                        Track Your Registrations
                    </h3>

                    <p class="feature-description">
                        View confirmed registrations and waiting list updates.
                    </p>
                </div>

            </div>

        </div>

    </section>

    <!-- Right section: Registration -->

    <section class="register-container">

        <div class="register-icon">🎓</div>

        <h2 class="register-title">
            Create your account.
        </h2>

        <p class="subtitle">
            Fill in your details to get started with CollegeEvents.
        </p>

        <%
            String error =
                (String) request.getAttribute("error");

            String success =
                (String) request.getAttribute("success");

            if (error != null) {
        %>

            <p class="error-msg" role="alert">
                <%= escapeHtml(error) %>
            </p>

        <% } %>

        <% if (success != null) { %>

            <p class="success-msg" role="status">
                <%= escapeHtml(success) %>
            </p>

        <% } %>

        <form action="RegisterStudentServlet" method="post">

            <div class="form-grid">

                <!-- Full name -->

                <div class="form-group">

                    <label for="fullName">Full Name</label>

                    <input type="text"
                           id="fullName"
                           name="name"
                           placeholder="Enter your full name"
                           autocomplete="name"
                           required>

                </div>

                <!-- Email -->

                <div class="form-group">

                    <label for="email">Email Address</label>

                    <input type="email"
                           name="email"
                           id="email"
                           placeholder="example@gmail.com"
                           pattern="[a-z0-9._%+\-]+@gmail\.com"
                           title="Please enter a valid Gmail address"
                           autocomplete="email"
                           required>

                    <span class="field-hint">
                        Use a valid Gmail address.
                    </span>

                </div>

                <!-- Register number -->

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

                <!-- Phone number -->

                <div class="form-group">

                    <label for="phone">Phone Number</label>

                    <input type="text"
                           name="phone"
                           id="phone"
                           placeholder="10 digit phone number"
                           maxlength="10"
                           pattern="[0-9]{10}"
                           inputmode="numeric"
                           autocomplete="tel-national"
                           required>

                </div>

                <!-- Department -->

                <div class="form-group full-width">

                    <label for="department">Department</label>

                    <input type="text"
                           id="department"
                           name="department"
                           placeholder="Enter your department"
                           required>

                </div>

                <!-- Password -->

                <div class="form-group">

                    <label for="regPass">Password</label>

                    <div class="password-wrapper">

                        <input type="password"
                               name="password"
                               id="regPass"
                               placeholder="Create a password"
                               autocomplete="new-password"
                               required>

                        <button type="button"
                                class="eye-btn"
                                onclick="togglePass('regPass', this)">
                            Show
                        </button>

                    </div>

                </div>

                <!-- Confirm password -->

                <div class="form-group">

                    <label for="regConfPass">
                        Confirm Password
                    </label>

                    <div class="password-wrapper">

                        <input type="password"
                               name="confirm_password"
                               id="regConfPass"
                               placeholder="Confirm password"
                               autocomplete="new-password"
                               required>

                        <button type="button"
                                class="eye-btn"
                                onclick="togglePass('regConfPass', this)">
                            Show
                        </button>

                    </div>

                </div>

            </div>

            <button type="submit" class="register-btn">
                Create Account →
            </button>

        </form>

        <div class="login-link">

            Already have an account?

            <a href="index.jsp#login">
                Login Here
            </a>

        </div>

    </section>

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

// Phone number validation

document.getElementById('phone').addEventListener('input', function() {

    this.value = this.value.replace(/[^0-9]/g, '');

    if (this.value.length > 10) {

        this.value = this.value.slice(0, 10);

    }

});

// Gmail validation

var emailField = document.getElementById('email');

function validateEmail() {

    if (emailField.value !== '' &&
        !emailField.value.endsWith('@gmail.com')) {

        emailField.setCustomValidity(
            'Please enter a valid Gmail address ending with @gmail.com'
        );

    } else {

        emailField.setCustomValidity('');

    }

}

emailField.addEventListener('input', validateEmail);
emailField.addEventListener('blur', validateEmail);

</script>

</body>
</html>