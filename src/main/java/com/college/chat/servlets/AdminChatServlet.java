package com.college.chat.servlets;

import com.college.chat.dao.AttachmentDAO;
import com.college.chat.dao.GrievanceDAO;
import com.college.chat.dao.MessageDAO;
import com.college.chat.models.Grievance;
import com.college.chat.utils.JWTUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/chat")
public class AdminChatServlet extends HttpServlet {
    private GrievanceDAO grievanceDAO = new GrievanceDAO();

    private AttachmentDAO attachmentDAO = new AttachmentDAO();
    private MessageDAO messageDAO = new MessageDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String token = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("admin_token".equals(c.getName())) {
                    token = c.getValue();
                    break;
                }
            }
        }

        if (token == null || JWTUtil.validateToken(token) == null) {
            response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
            return;
        }

        String grievanceIdStr = request.getParameter("grievanceId");
        String studentToken = request.getParameter("token");

        if (grievanceIdStr != null && studentToken != null) {
            try {
                Grievance g = grievanceDAO.getGrievanceByToken(studentToken);
                if (g != null) {
                    request.setAttribute("grievance", g);
                    request.setAttribute("attachments", attachmentDAO.getAttachmentsByGrievance(g.getGrievanceId()));
                    request.setAttribute("messages", messageDAO.getMessagesByGrievance(g.getGrievanceId()));
                    request.getRequestDispatcher("/WEB-INF/views/admin/chat.jsp").forward(request, response);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Handle status updates
        String grievanceId = request.getParameter("grievanceId");
        String status = request.getParameter("status");

        try {
            grievanceDAO.updateStatus(Integer.parseInt(grievanceId), status);

            // Notify WebSocket clients about status change
            com.college.chat.websocket.ChatEndpoint.notifyStatusChange(Integer.parseInt(grievanceId), status);

            response.sendRedirect("chat?grievanceId=" + grievanceId + "&token=" + request.getParameter("token"));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
