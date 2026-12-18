package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;
import com.college.util.PasswordUtil;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, 
                         HttpServletResponse response) 
                         throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        Connection conn = null;

        try {
            // Connect to MySQL
        	conn = DBConnection.getConnection();

            String registerNumber = request.getParameter("register_number");
            String sql;
            PreparedStatement ps;

            if (role.equals("admin") || role.equals("faculty")) {

                sql = "SELECT * FROM users WHERE email=? AND role=?";

                ps = conn.prepareStatement(sql);
                ps.setString(1, email);
                ps.setString(2, role);

            } else {

                sql = "SELECT * FROM users WHERE email=? AND role=? AND register_number=?";

                ps = conn.prepareStatement(sql);
                ps.setString(1, email);
                ps.setString(2, role);
                ps.setString(3, registerNumber);
            }

            ResultSet rs = ps.executeQuery();

            if (rs.next() && PasswordUtil.checkPassword(
                    password, rs.getString("password"))) {
                HttpSession session = request.getSession();
                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("userRole", role);

                if(role.equals("admin")) {
                    response.sendRedirect("admin/dashboard.jsp");
                } else if(role.equals("faculty")) {
                    response.sendRedirect("faculty/dashboard.jsp");
                } else {
                    response.sendRedirect("student/dashboard.jsp");
                }
            } else {
                request.setAttribute("error", 
                    "Invalid email or password!");
                RequestDispatcher rd = 
                		request.getRequestDispatcher("/index.jsp");
                rd.forward(request, response);
            }

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " 
                + e.getMessage());
            RequestDispatcher rd = 
            		request.getRequestDispatcher("/index.jsp");
            rd.forward(request, response);
        } finally {
            try { 
                if(conn != null) conn.close(); 
            } catch(SQLException e) { 
                e.printStackTrace(); 
            }
        }
    }
}