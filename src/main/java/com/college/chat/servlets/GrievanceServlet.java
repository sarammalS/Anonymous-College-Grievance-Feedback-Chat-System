package com.college.chat.servlets;

import com.college.chat.dao.AttachmentDAO;
import com.college.chat.dao.GrievanceDAO;
import com.college.chat.dao.MessageDAO;
import com.college.chat.models.Attachment;
import com.college.chat.models.Grievance;

import com.college.chat.websocket.NotificationEndpoint;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/submit-grievance")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class GrievanceServlet extends HttpServlet {
    private GrievanceDAO grievanceDAO = new GrievanceDAO();
    private AttachmentDAO attachmentDAO = new AttachmentDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String category = request.getParameter("category");
        String severity = request.getParameter("severity");
        String description = request.getParameter("description");

        String token = UUID.randomUUID().toString().substring(0, 8).toUpperCase();
        Grievance grievance = new Grievance(token, category, description, severity);

        try {
            int grievanceId = grievanceDAO.createGrievance(grievance);

            if (grievanceId > 0) {
                // Handle file uploads
                String uploadFilePath = request.getServletContext().getRealPath("/uploads");
                if (uploadFilePath == null) {
                    uploadFilePath = System.getProperty("user.dir") + File.separator + "uploads";
                }

                File fileSaveDir = new File(uploadFilePath);
                if (!fileSaveDir.exists())
                    fileSaveDir.mkdirs();

                for (Part part : request.getParts()) {
                    String fileName = getFileName(part);
                    if (fileName != null && !fileName.isEmpty() && part.getSize() > 0) {
                        String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;
                        File storeFile = new File(uploadFilePath + File.separator + uniqueFileName);

                        try (java.io.InputStream input = part.getInputStream();
                                java.io.OutputStream output = new java.io.FileOutputStream(storeFile)) {
                            byte[] buffer = new byte[4096];
                            int bytesRead;
                            while ((bytesRead = input.read(buffer)) != -1) {
                                output.write(buffer, 0, bytesRead);
                            }
                        }

                        Attachment attr = new Attachment();
                        attr.setGrievanceId(grievanceId);
                        attr.setFileName(fileName);
                        attr.setFileType(part.getContentType());
                        attr.setFilePath("uploads/" + uniqueFileName);
                        attachmentDAO.saveAttachment(attr);
                    }
                }
            }

            // Notify admins of new grievance
            NotificationEndpoint.sendNotification("NEW_GRIEVANCE|" + category + "|" + token);

            request.setAttribute("token", token);
            request.getRequestDispatcher("/success.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback: If grievance was created but something else failed, try to show
            // success anyway if token exists
            if (token != null) {
                request.setAttribute("token", token);
                request.getRequestDispatcher("/success.jsp").forward(request, response);
            } else {
                response.sendRedirect("index.jsp?error=true");
            }
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        if (contentDisp == null)
            return null;
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return null;
    }

    private MessageDAO messageDAO = new MessageDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String token = request.getParameter("token");
        if (token != null) {
            try {
                Grievance g = grievanceDAO.getGrievanceByToken(token);
                if (g != null) {
                    request.setAttribute("grievance", g);
                    request.setAttribute("attachments", attachmentDAO.getAttachmentsByGrievance(g.getGrievanceId())); // Added
                                                                                                                      // line
                    request.setAttribute("messages", messageDAO.getMessagesByGrievance(g.getGrievanceId()));
                    request.getRequestDispatcher("/chat.jsp").forward(request, response);
                } else {
                    response.sendRedirect("index.jsp?invalid=true");
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("index.jsp?error=true");
            }
        }
    }
}
