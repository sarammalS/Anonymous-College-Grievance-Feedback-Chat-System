package com.college.chat.dao;

import com.college.chat.models.Grievance;
import com.college.chat.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GrievanceDAO {

    public int createGrievance(Grievance grievance) throws SQLException {
        String sql = "INSERT INTO grievance (token, category, description, severity) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, grievance.getToken());
            stmt.setString(2, grievance.getCategory());
            stmt.setString(3, grievance.getDescription());
            stmt.setString(4, grievance.getSeverity());
            stmt.executeUpdate();

            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        }
        return -1;
    }

    public Grievance getGrievanceByToken(String token) throws SQLException {
        String sql = "SELECT * FROM grievance WHERE token = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, token);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToGrievance(rs);
                }
            }
        }
        return null;
    }

    public List<Grievance> getAllGrievances() throws SQLException {
        List<Grievance> grievances = new ArrayList<>();
        String sql = "SELECT * FROM grievance ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                grievances.add(mapResultSetToGrievance(rs));
            }
        }
        return grievances;
    }

    public void updateStatus(int grievanceId, String status) throws SQLException {
        String sql = "UPDATE grievance SET status = ? WHERE grievance_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, grievanceId);
            stmt.executeUpdate();
        }
    }

    private Grievance mapResultSetToGrievance(ResultSet rs) throws SQLException {
        Grievance g = new Grievance();
        g.setGrievanceId(rs.getInt("grievance_id"));
        g.setToken(rs.getString("token"));
        g.setCategory(rs.getString("category"));
        g.setDescription(rs.getString("description"));
        g.setSeverity(rs.getString("severity"));
        g.setStatus(rs.getString("status"));
        g.setCreatedAt(rs.getTimestamp("created_at"));
        return g;
    }
}
