package com.college.chat.models;

import java.sql.Timestamp;

public class Grievance {
    private int grievanceId;
    private String token;
    private String category;
    private String description;
    private String severity;
    private String status;
    private Timestamp createdAt;

    public Grievance() {
    }

    public Grievance(String token, String category, String description, String severity) {
        this.token = token;
        this.category = category;
        this.description = description;
        this.severity = severity;
    }

    // Getters and Setters
    public int getGrievanceId() {
        return grievanceId;
    }

    public void setGrievanceId(int grievanceId) {
        this.grievanceId = grievanceId;
    }

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getSeverity() {
        return severity;
    }

    public void setSeverity(String severity) {
        this.severity = severity;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
