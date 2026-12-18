package com.college.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import com.college.util.DBConnection;
import com.college.util.PasswordUtil;

@WebServlet("/RegisterStudentServlet")
public class RegisterStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String registerNumber = request.getParameter("register_number");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");
        String phone = request.getParameter("phone");

        // Check passwords match
        if(!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match!");
            RequestDispatcher rd =
                request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);
            return;
        }

        Connection conn = null;

        try {
        	conn = DBConnection.getConnection();

            // Check if email already exists
            PreparedStatement checkPs = conn.prepareStatement(
                "SELECT * FROM users WHERE email=?");
            checkPs.setString(1, email);
            ResultSet checkRs = checkPs.executeQuery();

            if(checkRs.next()) {
                request.setAttribute("error",
                    "Email already registered! Please login.");
                RequestDispatcher rd =
                    request.getRequestDispatcher("register.jsp");
                rd.forward(request, response);
                return;
            }
            
         // Check if register number already exists
            PreparedStatement checkReg = conn.prepareStatement(
                "SELECT * FROM users WHERE register_number=?");
            checkReg.setString(1, registerNumber);
            ResultSet checkRegRs = checkReg.executeQuery();

            if(checkRegRs.next()) {
                request.setAttribute("error",
                    "Register Number already exists! Please check.");
                RequestDispatcher rd =
                    request.getRequestDispatcher("register.jsp");
                rd.forward(request, response);
                return;
            }

            // Check if phone already exists
            PreparedStatement checkPhone = conn.prepareStatement(
                "SELECT * FROM users WHERE phone=?");
            checkPhone.setString(1, phone);
            ResultSet checkPhoneRs = checkPhone.executeQuery();

            if(checkPhoneRs.next()) {
                request.setAttribute("error",
                    "Phone number already registered!");
                RequestDispatcher rd =
                    request.getRequestDispatcher("register.jsp");
                rd.forward(request, response);
                return;
            }

            // Insert new student
            PreparedStatement ps = conn.prepareStatement(
            	    "INSERT INTO users (name, email, password, role, register_number, phone) " +
            	    "VALUES (?, ?, ?, 'student', ?, ?)");
            	ps.setString(1, name);
            	ps.setString(2, email);
            	ps.setString(3, PasswordUtil.hashPassword(password));
            	ps.setString(4, registerNumber);
            	ps.setString(5, phone);
            	ps.executeUpdate();

            request.setAttribute("success",
                "Registration successful! Please login.");
            RequestDispatcher rd =
                request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("error",
                "Error: " + e.getMessage());
            RequestDispatcher rd =
                request.getRequestDispatcher("register.jsp");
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