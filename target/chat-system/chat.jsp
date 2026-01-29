<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chat Support | Anonymous Portal</title>
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #6366f1;
                --bg: #0f172a;
                --glass: rgba(255, 255, 255, 0.05);
                --glass-border: rgba(255, 255, 255, 0.1);
                --text: #f1f5f9;
            }

            body {
                background-color: var(--bg);
                color: var(--text);
                font-family: 'Outfit', sans-serif;
                margin: 0;
                display: flex;
                height: 100vh;
            }

            .sidebar {
                width: 300px;
                background: rgba(0, 0, 0, 0.2);
                border-right: 1px solid var(--glass-border);
                padding: 24px;
                display: flex;
                flex-direction: column;
            }

            .chat-main {
                flex: 1;
                display: flex;
                flex-direction: column;
            }

            .header {
                padding: 20px 40px;
                border-bottom: 1px solid var(--glass-border);
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .messages-container {
                flex: 1;
                padding: 24px 40px;
                overflow-y: auto;
                display: flex;
                flex-direction: column;
                gap: 16px;
            }

            .message {
                max-width: 70%;
                padding: 12px 18px;
                border-radius: 18px;
                font-size: 0.95rem;
                line-height: 1.5;
            }

            .message.student {
                align-self: flex-end;
                background: var(--primary);
                color: white;
                border-bottom-right-radius: 4px;
            }

            .message.admin {
                align-self: flex-start;
                background: var(--glass);
                border: 1px solid var(--glass-border);
                border-bottom-left-radius: 4px;
            }

            .input-area {
                padding: 24px 40px;
                border-top: 1px solid var(--glass-border);
                display: flex;
                gap: 16px;
            }

            input[type="text"] {
                flex: 1;
                background: var(--glass);
                border: 1px solid var(--glass-border);
                border-radius: 12px;
                padding: 14px 20px;
                color: white;
                outline: none;
            }

            .btn {
                background: var(--primary);
                color: white;
                border: none;
                border-radius: 12px;
                padding: 0 24px;
                font-weight: 600;
                cursor: pointer;
            }

            .status-badge {
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 0.75rem;
                font-weight: 600;
                text-transform: uppercase;
            }

            .status-review {
                background: #f59e0b22;
                color: #fbbf24;
                border: 1px solid #f59e0b44;
            }

            .status-resolved {
                background: #10b98122;
                color: #34d399;
                border: 1px solid #10b98144;
            }

            .token-display {
                font-family: monospace;
                background: rgba(255, 255, 255, 0.1);
                padding: 4px 8px;
                border-radius: 4px;
                color: #818cf8;
            }
        </style>
    </head>

    <body>

        <div class="sidebar">
            <h3>Grievance Info</h3>
            <div style="margin-top: 24px;">
                <label style="color: #94a3b8; font-size: 0.8rem;">TOKEN</label>
                <div class="token-display">${grievance.token}</div>
            </div>
            <div style="margin-top: 20px;">
                <label style="color: #94a3b8; font-size: 0.8rem;">CATEGORY</label>
                <div>${grievance.category}</div>
            </div>
            <div style="margin-top: 20px;">
                <label style="color: #94a3b8; font-size: 0.8rem;">DESCRIPTION</label>
                <div style="font-size: 0.85rem; max-height: 100px; overflow-y: auto; color: #cbd5e1;">
                    ${grievance.description}</div>
            </div>
            <div style="margin-top: 20px;">
                <label style="color: #94a3b8; font-size: 0.8rem;">SEVERITY</label>
                <div>${grievance.severity}</div>
            </div>
            <div style="margin-top: 20px;">
                <label style="color: #94a3b8; font-size: 0.8rem;">STATUS</label>
                <div style="margin-top: 4px;">
                    <span class="status-badge ${grievance.status == 'Resolved' ? 'status-resolved' : 'status-review'}">
                        ${grievance.status}
                    </span>
                </div>
            </div>

            <div style="margin-top: 30px; padding-top: 20px; border-top: 1px solid var(--glass-border);">
                <a href="polls?token=${grievance.token}" class="btn"
                    style="display: block; text-align: center; text-decoration: none; padding: 10px; margin-bottom: 20px;">
                    Anonymous Polls
                </a>
            </div>

            <div style="margin-top: 10px;">
                <label style="color: #94a3b8; font-size: 0.8rem;">ATTACHMENTS</label>
                <div style="margin: 10px 0; max-height: 150px; overflow-y: auto;">
                    <c:forEach var="a" items="${attachments}">
                        <div
                            style="font-size: 0.8rem; margin-bottom: 8px; background: rgba(255,255,255,0.05); padding: 6px; border-radius: 4px; display: flex; justify-content: space-between;">
                            <span
                                style="overflow: hidden; text-overflow: ellipsis; white-space: nowrap; max-width: 150px;">${a.fileName}</span>
                            <a href="${a.filePath}" target="_blank"
                                style="color: var(--primary); text-decoration: none;">View</a>
                        </div>
                    </c:forEach>
                </div>
                <form action="upload" method="POST" enctype="multipart/form-data" style="margin-top: 10px;">
                    <input type="hidden" name="grievanceId" value="${grievance.grievanceId}">
                    <input type="hidden" name="token" value="${grievance.token}">
                    <input type="file" name="file" id="fileInput" style="display: none;" onchange="this.form.submit()">
                    <button type="button" class="btn"
                        style="width: 100%; background: transparent; border: 1px solid var(--primary); color: var(--primary);"
                        onclick="document.getElementById('fileInput').click()">
                        + Attach Media
                    </button>
                </form>
            </div>

            <div style="margin-top: auto;">
                <a href="index.jsp" style="color: #94a3b8; text-decoration: none; font-size: 0.9rem;">← Exit Chat</a>
            </div>
        </div>

        <div class="chat-main">
            <div class="header">
                <h2>Live Support</h2>
                <div id="connection-status" style="font-size: 0.8rem; color: #10b981;">● Connected</div>
            </div>

            <div class="messages-container" id="messages">
                <!-- Initial Messages from Server -->
                <c:forEach var="m" items="${messages}">
                    <div class="message ${m.senderType.toLowerCase()}">
                        ${m.message}
                    </div>
                </c:forEach>

                <c:if test="${empty messages}">
                    <div class="message admin">
                        Hello! An admin will review your grievance soon. You can provide more details here.
                    </div>
                </c:if>
            </div>

            <div class="input-area">
                <input type="text" id="messageInput" placeholder="Type your message anonymously...">
                <button class="btn" onclick="sendMessage()">Send</button>
            </div>
        </div>

        <script>
            const grievanceId = "${grievance.grievanceId}";
            const senderType = "STUDENT";
            const grievanceStatus = "${grievance.status}";
            const wsProtocol = window.location.protocol === 'https:' ? 'wss://' : 'ws://';
            const wsUrl = wsProtocol + window.location.host + "${pageContext.request.contextPath}/chat/" + grievanceId + "/" + senderType;

            const messagesDiv = document.getElementById('messages');
            const messageInput = document.getElementById('messageInput');

            // Check if already resolved on page load
            if (grievanceStatus === 'Resolved') {
                disableChat();
                showResolvedMessage();
            }

            const socket = new WebSocket(wsUrl);

            socket.onmessage = function (event) {
                const data = JSON.parse(event.data);

                // Handle status update notifications
                if (data.type === 'STATUS_UPDATE') {
                    if (data.status === 'Resolved') {
                        disableChat();
                        showResolvedMessage();
                    }
                } else {
                    // Regular message
                    addMessage(data.message, data.senderType.toLowerCase());
                }
            };

            socket.onclose = function () {
                document.getElementById('connection-status').innerHTML = "● Disconnected";
                document.getElementById('connection-status').style.color = "#f43f5e";
                disableChat();
            };

            function sendMessage() {
                const text = messageInput.value.trim();
                if (text && socket.readyState === WebSocket.OPEN && grievanceStatus !== 'Resolved') {
                    const msg = {
                        grievanceId: parseInt(grievanceId),
                        senderType: senderType,
                        message: text
                    };
                    socket.send(JSON.stringify(msg));
                    messageInput.value = '';
                }
            }

            function addMessage(text, type) {
                const div = document.createElement('div');
                div.className = 'message ' + type;
                div.innerText = text;
                messagesDiv.appendChild(div);
                messagesDiv.scrollTop = messagesDiv.scrollHeight;
            }

            function showResolvedMessage() {
                const div = document.createElement('div');
                div.className = 'message admin';
                div.innerHTML = '✅ <strong>Your grievance has been resolved!</strong><br>Thank you for using our anonymous grievance system. This chat is now closed.';
                div.style.background = 'linear-gradient(135deg, #10b981 0%, #059669 100%)';
                div.style.color = 'white';
                div.style.fontWeight = '500';
                messagesDiv.appendChild(div);
                messagesDiv.scrollTop = messagesDiv.scrollHeight;
            }

            function disableChat() {
                messageInput.disabled = true;
                messageInput.placeholder = "This grievance has been resolved. Chat is closed.";
                messageInput.style.opacity = "0.5";
                messageInput.style.cursor = "not-allowed";

                const sendBtn = document.querySelector('.input-area .btn');
                if (sendBtn) {
                    sendBtn.disabled = true;
                    sendBtn.style.opacity = "0.5";
                    sendBtn.style.cursor = "not-allowed";
                }
            }

            messageInput.addEventListener('keypress', (e) => {
                if (e.key === 'Enter') sendMessage();
            });
        </script>
    </body>

    </html>