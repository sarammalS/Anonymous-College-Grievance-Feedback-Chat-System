package com.college.chat.servlets;

import com.college.chat.dao.PollDAO;
import com.college.chat.models.Poll;
import com.college.chat.utils.JWTUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/polls")
public class PollServlet extends HttpServlet {
    private PollDAO pollDAO = new PollDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String token = request.getParameter("token");
        try {
            List<Poll> polls = pollDAO.getAllPolls();
            request.setAttribute("polls", polls);
            request.setAttribute("token", token);
            request.getRequestDispatcher("/polls.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("vote".equals(action)) {
            String token = request.getParameter("token");
            int pollId = Integer.parseInt(request.getParameter("pollId"));
            int optionId = Integer.parseInt(request.getParameter("optionId"));

            try {
                pollDAO.vote(pollId, token, optionId);
                response.sendRedirect("polls?token=" + token + "&success=true");
            } catch (Exception e) {
                response.sendRedirect("polls?token=" + token + "&error=already_voted");
            }
        } else if ("create".equals(action)) {
            // Admin only
            if (!isAdmin(request)) {
                response.sendError(403);
                return;
            }

            String question = request.getParameter("question");
            String[] options = request.getParameterValues("options");

            try {
                pollDAO.createPoll(question, options);
                response.sendRedirect("admin-dashboard");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("admin-dashboard?error=poll_failed");
            }
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("admin_token".equals(c.getName())) {
                    return JWTUtil.validateToken(c.getValue()) != null;
                }
            }
        }
        return false;
    }
}
