package com.college.chat.dao;

import com.college.chat.models.Message;
import com.college.chat.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MessageDAO {

    public void saveMessage(Message msg) throws SQLException {
        String sql = "INSERT INTO messages (grievance_id, sender_type, message) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, msg.getGrievanceId());
            stmt.setString(2, msg.getSenderType());
            stmt.setString(3, msg.getMessage());
            stmt.executeUpdate();
        }
    }

    public List<Message> getMessagesByGrievance(int grievanceId) throws SQLException {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT * FROM messages WHERE grievance_id = ? ORDER BY timestamp ASC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, grievanceId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Message m = new Message();
                    m.setMessageId(rs.getInt("message_id"));
                    m.setGrievanceId(rs.getInt("grievance_id"));
                    m.setSenderType(rs.getString("sender_type"));
                    m.setMessage(rs.getString("message"));
                    m.setTimestamp(rs.getTimestamp("timestamp"));
                    messages.add(m);
                }
            }
        }
        return messages;
    }
}
