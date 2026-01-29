package com.college.chat.websocket;

import javax.websocket.*;
import javax.websocket.server.ServerEndpoint;
import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

@ServerEndpoint("/notifications")
public class NotificationEndpoint {
    private static Set<Session> adminSessions = Collections.synchronizedSet(new HashSet<>());

    @OnOpen
    public void onOpen(Session session) {
        adminSessions.add(session);
    }

    @OnClose
    public void onClose(Session session) {
        adminSessions.remove(session);
    }

    public static void sendNotification(String message) {
        synchronized (adminSessions) {
            for (Session session : adminSessions) {
                if (session.isOpen()) {
                    try {
                        session.getBasicRemote().sendText(message);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            }
        }
    }
}
