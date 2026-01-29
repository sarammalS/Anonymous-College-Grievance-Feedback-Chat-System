package com.college.chat.servlets;

import com.college.chat.utils.DBConnection;
import com.college.chat.utils.JWTUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn
                        .prepareStatement("SELECT * FROM admins WHERE username = ? AND password = ?")) {
            stmt.setString(1, user);
            stmt.setString(2, pass); // Note: Should be hashed in real apps

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    String token = JWTUtil.generateToken(user);
                    Cookie jwtCookie = new Cookie("admin_token", token);
                    jwtCookie.setPath("/");
                    jwtCookie.setHttpOnly(true);
                    response.addCookie(jwtCookie);
                    response.sendRedirect(request.getContextPath() + "/admin-dashboard");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin-login.jsp?error=invalid");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin-login.jsp?error=server");
        }
    }
}
