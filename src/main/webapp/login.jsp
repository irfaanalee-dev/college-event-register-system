<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>College Event Registration System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background-color: #f0f2f5; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-container { background-color: white; padding: 40px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); width: 400px; }
        h2 { text-align: center; color: #333; margin-bottom: 10px; }
        .subtitle { text-align: center; color: #666; margin-bottom: 25px; font-size: 14px; }
        .role-selector { display: flex; margin-bottom: 20px; border-radius: 5px; overflow: hidden; border: 1px solid #ddd; }
        .role-btn { flex: 1; padding: 10px; border: none; cursor: pointer; font-size: 14px; background-color: #f5f5f5; color: #666; }
        .role-btn.active { background-color: #4a90e2; color: white; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; color: #555; font-size: 14px; }
        .form-group input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .password-wrapper { position: relative; }
        .password-wrapper input { width: 100%; padding: 10px 40px 10px 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .eye-btn { position: absolute; right: 10px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; font-size: 18px; color: #666; }
        .login-btn { width: 100%; padding: 12px; background-color: #4a90e2; color: white; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; margin-top: 10px; }
        .login-btn:hover { background-color: #357abd; }
        .error-msg { color: red; text-align: center; margin-bottom: 10px; font-size: 14px; }
        .register-link { text-align: center; margin-top: 15px; font-size: 14px; color: #666; }
        .register-link a { color: #4a90e2; text-decoration: none; }
        #adminForm, #studentForm, #facultyForm {
    	display: none;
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
<div class="login-container">
    <h2>🎓 College Event System</h2>
    <p class="subtitle">Event Registration Portal</p>

    <div class="role-selector">
    <button class="role-btn active" id="adminBtn" onclick="showForm('admin')">👨‍💼 Admin</button>
    <button class="role-btn" id="facultyBtn" onclick="showForm('faculty')">👨‍🏫 Faculty</button>
    <button class="role-btn" id="studentBtn" onclick="showForm('student')">👨‍🎓 Student</button>
	</div>

    <% String error = (String) request.getAttribute("error");
       if(error != null){ %>
        <p class="error-msg"><%= error %></p>
    <% } %>

    <!-- Admin Login Form -->
    <div id="adminForm">
        <form action="LoginServlet" method="post">
            <input type="hidden" name="role" value="admin">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter admin email" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <div class="password-wrapper">
                    <input type="password" name="password" id="adminPass" placeholder="Enter password" required>
                    <button type="button" class="eye-btn" onclick="togglePass('adminPass', this)">👁️</button>
                </div>
            </div>
            <button type="submit" class="login-btn">Login as Admin</button>
        </form>
    </div>
	
	<!-- Faculty Login Form -->
	<div id="facultyForm">
	    <form action="LoginServlet" method="post">
	        <input type="hidden" name="role" value="faculty">
	        <div class="form-group">
	            <label>Email</label>
	            <input type="email" name="email"
	                   placeholder="Enter faculty email" required>
	        </div>
	        <div class="form-group">
	            <label>Password</label>
	            <div class="password-wrapper">
	                <input type="password" name="password" id="facultyPass"
	                       placeholder="Enter password" required>
	                <button type="button" class="eye-btn"
	                        onclick="togglePass('facultyPass', this)">👁️</button>
	            </div>
	        </div>
	        <button type="submit" class="login-btn"
	                style="background-color:#8e44ad;">
	            Login as Faculty
	        </button>
	    </form>
	</div>
	
    <!-- Student Login Form -->
    <div id="studentForm">
        <form action="LoginServlet" method="post">
            <input type="hidden" name="role" value="student">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>
            <div class="form-group">
                <label>Register Number / UMIS ID</label>
                <input type="text" name="register_number" placeholder="Enter register number" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <div class="password-wrapper">
                    <input type="password" name="password" id="studentPass" placeholder="Enter password" required>
                    <button type="button" class="eye-btn" onclick="togglePass('studentPass', this)">👁️</button>
                </div>
            </div>
            <button type="submit" class="login-btn">Login as Student</button>
        </form>
    </div>

    <div class="register-link">
        New Student? <a href="register.jsp">Register Here</a>
    </div>
</div>

<script>
    window.onload = function() { showForm('admin'); }

    function showForm(role) {
        document.getElementById('adminForm').style.display = 'none';
        document.getElementById('studentForm').style.display = 'none';
        document.getElementById('facultyForm').style.display = 'none';
        document.getElementById('adminBtn').classList.remove('active');
        document.getElementById('studentBtn').classList.remove('active');
        document.getElementById('facultyBtn').classList.remove('active');

        if(role === 'admin') {
            document.getElementById('adminForm').style.display = 'block';
            document.getElementById('adminBtn').classList.add('active');
        } else if(role === 'faculty') {
            document.getElementById('facultyForm').style.display = 'block';
            document.getElementById('facultyBtn').classList.add('active');
        } else {
            document.getElementById('studentForm').style.display = 'block';
            document.getElementById('studentBtn').classList.add('active');
        }
    }

    function togglePass(fieldId, btn) {
        var field = document.getElementById(fieldId);
        if(field.type === 'password') {
            field.type = 'text';
            btn.innerHTML = '🙈';
        } else {
            field.type = 'password';
            btn.innerHTML = '👁️';
        }
    }
</script>
</body>
</html>