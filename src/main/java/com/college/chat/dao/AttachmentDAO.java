package com.college.chat.dao;

import com.college.chat.models.Attachment;
import com.college.chat.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AttachmentDAO {

    public void saveAttachment(Attachment attr) throws SQLException {
        String sql = "INSERT INTO attachments (grievance_id, file_name, file_type, file_path) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, attr.getGrievanceId());
            stmt.setString(2, attr.getFileName());
            stmt.setString(3, attr.getFileType());
            stmt.setString(4, attr.getFilePath());
            stmt.executeUpdate();
        }
    }

    public List<Attachment> getAttachmentsByGrievance(int grievanceId) throws SQLException {
        List<Attachment> list = new ArrayList<>();
        String sql = "SELECT * FROM attachments WHERE grievance_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, grievanceId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Attachment a = new Attachment();
                    a.setAttachmentId(rs.getInt("attachment_id"));
                    a.setGrievanceId(rs.getInt("grievance_id"));
                    a.setFileName(rs.getString("file_name"));
                    a.setFileType(rs.getString("file_type"));
                    a.setFilePath(rs.getString("file_path"));
                    a.setUploadedAt(rs.getTimestamp("uploaded_at"));
                    list.add(a);
                }
            }
        }
        return list;
    }
}
