package com.college.chat.websocket;

import com.college.chat.dao.MessageDAO;
import com.college.chat.models.Message;
import com.college.chat.websocket.NotificationEndpoint;
import com.fasterxml.jackson.databind.ObjectMapper;

import javax.websocket.*;
import javax.websocket.server.PathParam;
import javax.websocket.server.ServerEndpoint;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

@ServerEndpoint("/chat/{grievanceId}/{senderType}")
public class ChatEndpoint {
    private static Set<Session> sessions = Collections.synchronizedSet(new HashSet<>());
    private MessageDAO messageDAO = new MessageDAO();
    private ObjectMapper objectMapper = new ObjectMapper();

    @OnOpen
    public void onOpen(Session session, @PathParam("grievanceId") String grievanceId,
            @PathParam("senderType") String senderType) {
        session.getUserProperties().put("grievanceId", grievanceId);
        session.getUserProperties().put("senderType", senderType);
        sessions.add(session);
    }

    @OnMessage
    public void onMessage(String messageJson, Session session) throws IOException, SQLException {
        Message incomingMsg = objectMapper.readValue(messageJson, Message.class);
        messageDAO.saveMessage(incomingMsg);

        String grievanceId = (String) session.getUserProperties().get("grievanceId");

        if ("STUDENT".equals(incomingMsg.getSenderType())) {
            NotificationEndpoint.sendNotification("NEW_MESSAGE|" + grievanceId + "|" + incomingMsg.getMessage());
        }

        synchronized (sessions) {
            for (Session s : sessions) {
                if (s.isOpen() && grievanceId.equals(s.getUserProperties().get("grievanceId"))) {
                    s.getBasicRemote().sendText(objectMapper.writeValueAsString(incomingMsg));
                }
            }
        }
    }

    @OnClose
    public void onClose(Session session) {
        sessions.remove(session);
    }

    @OnError
    public void onError(Session session, Throwable throwable) {
        throwable.printStackTrace();
    }

    // Notify all sessions for a specific grievance about status change
    public static void notifyStatusChange(int grievanceId, String status) {
        synchronized (sessions) {
            for (Session s : sessions) {
                if (s.isOpen() && String.valueOf(grievanceId).equals(s.getUserProperties().get("grievanceId"))) {
                    try {
                        String notification = "{\"type\":\"STATUS_UPDATE\",\"status\":\"" + status + "\"}";
                        s.getBasicRemote().sendText(notification);

                        // Close student connections if resolved
                        if ("Resolved".equals(status) && "STUDENT".equals(s.getUserProperties().get("senderType"))) {
                            s.close(new CloseReason(CloseReason.CloseCodes.NORMAL_CLOSURE, "Grievance resolved"));
                        }
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            }
        }
    }
}
