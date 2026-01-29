package com.college.chat.models;

import java.sql.Timestamp;

public class Message {
    private int messageId;
    private int grievanceId;
    private String senderType; // STUDENT or ADMIN
    private String message;
    private Timestamp timestamp;

    public Message() {}

    public Message(int grievanceId, String senderType, String message) {
        this.grievanceId = grievanceId;
        this.senderType = senderType;
        this.message = message;
    }

    // Getters and Setters
    public int getMessageId() { return messageId; }
    public void setMessageId(int messageId) { this.messageId = messageId; }

    public int getGrievanceId() { return grievanceId; }
    public void setGrievanceId(int grievanceId) { this.grievanceId = grievanceId; }

    public String getSenderType() { return senderType; }
    public void setSenderType(String senderType) { this.senderType = senderType; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public Timestamp getTimestamp() { return timestamp; }
    public void setTimestamp(Timestamp timestamp) { this.timestamp = timestamp; }
}
