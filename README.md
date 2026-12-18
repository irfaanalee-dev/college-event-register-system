# College Event Registration System

## Project Overview

A web-based application designed to simplify college event management
and student registration. The system provides dedicated dashboards
for administrators, faculty members and students.

## Key Features

### Admin
- Create, edit and delete events.
- View registered students.
- Monitor event registrations and seat availability.
- Manage event waiting lists.

### Student
- Create an account and securely log in.
- Browse available events.
- Register for events and cancel registrations.
- View registration and waiting list status.

### Faculty
- Search students using their UMIS number.
- View student event registration status.

### System Features
- Automatic seat availability updates.
- FIFO waiting list management.
- Automatic promotion when seats become available.
- AJAX-based dashboard refresh every 5 seconds.
- BCrypt password hashing.
- Environment-based database configuration.
- Role-based dashboards.

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | HTML, CSS, JavaScript, JSP |
| Backend | Java Servlets, Jakarta Servlet API |
| Database | MySQL 8.0 |
| Server | Apache Tomcat 10.1 |
| Java | JDK 21 |
| Database Connectivity | JDBC |
| Password Security | BCrypt |
| IDE | Eclipse IDE |

## Database

The database consists of three tables:

- users
- events
- registrations

The database structure is available in `database/schema.sql`.

## Installation and Setup

1. Clone the repository.
2. Import the project into Eclipse IDE.
3. Configure JDK 21 and Apache Tomcat 10.1.
4. Import `database/schema.sql` into MySQL.
5. Configure the following environment variables in Tomcat:

   - `DB_URL` = `jdbc:mysql://localhost:3306/college_event_system`
   - `DB_USER` = Your MySQL username
   - `DB_PASSWORD` = Your MySQL password

6. Start the Tomcat server.
7. Open the application:

   http://localhost:8080/CollegeEventSystem/

## Initial Account Setup

The database schema contains only the table structures
and does not include existing user accounts.

- Students can create accounts through the registration page.
- To create an admin or faculty account, first register
  a new student account using the registration page.
- Open MySQL Workbench and update the account role.

For Admin:

    UPDATE users SET role = 'admin'
    WHERE email = 'your-admin@example.com';

For Faculty:

    UPDATE users SET role = 'faculty'
    WHERE email = 'your-faculty@example.com';

Replace the example email addresses with the registered
email addresses.

This method ensures passwords are securely hashed
using BCrypt before being stored in the database.

## Screenshots

### Homepage
![Homepage](screenshots/homepage.png)

### Student Registration
![Student Registration](screenshots/registration.png)

### Admin Dashboard
![Admin Dashboard](screenshots/admin-dashboard.png)

### Student Dashboard
![Student Dashboard](screenshots/student-dashboard.png)

### Faculty Dashboard
![Faculty Dashboard](screenshots/faculty-dashboard.png)

## Security

- Passwords are hashed using BCrypt.
- Database credentials are managed through environment variables.
- Prepared statements are used for database queries.

## Future Enhancements

- Email notifications.
- Event attendance management.
- Event participation analytics.

## Developer

Irfaan Alee

B.Tech Information Technology
