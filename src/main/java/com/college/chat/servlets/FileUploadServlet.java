package com.college.chat.servlets;

import com.college.chat.dao.AttachmentDAO;
import com.college.chat.models.Attachment;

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

@WebServlet("/upload")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class FileUploadServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "uploads";
    private AttachmentDAO attachmentDAO = new AttachmentDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String grievanceId = request.getParameter("grievanceId");
        String token = request.getParameter("token");
        String isInternal = request.getParameter("internal");

        String uploadFilePath = request.getServletContext().getRealPath("/" + UPLOAD_DIR);
        if (uploadFilePath == null) {
            uploadFilePath = System.getProperty("user.dir") + File.separator + UPLOAD_DIR;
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
                attr.setGrievanceId(Integer.parseInt(grievanceId));
                attr.setFileName(fileName);
                attr.setFileType(part.getContentType());
                attr.setFilePath(UPLOAD_DIR + "/" + uniqueFileName);

                try {
                    attachmentDAO.saveAttachment(attr);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        if ("true".equals(isInternal)) {
            response.sendRedirect("admin/chat?grievanceId=" + grievanceId + "&token=" + token);
        } else {
            response.sendRedirect("submit-grievance?token=" + token);
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return null;
    }
}
