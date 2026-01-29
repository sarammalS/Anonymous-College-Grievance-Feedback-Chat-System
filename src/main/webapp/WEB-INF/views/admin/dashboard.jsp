<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard | Grievance Management</title>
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
                padding: 40px;
            }

            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 40px;
            }

            h1 {
                font-size: 2rem;
            }

            .stats {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 20px;
                margin-bottom: 40px;
            }

            .stat-card {
                background: var(--glass);
                border: 1px solid var(--glass-border);
                padding: 24px;
                border-radius: 16px;
            }

            .stat-card h3 {
                color: #94a3b8;
                font-size: 0.9rem;
                margin-bottom: 8px;
            }

            .stat-card div {
                font-size: 1.5rem;
                font-weight: 600;
            }

            .table-container {
                background: var(--glass);
                border: 1px solid var(--glass-border);
                border-radius: 20px;
                overflow: hidden;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                background: rgba(255, 255, 255, 0.02);
                text-align: left;
                padding: 16px 24px;
                color: #94a3b8;
                font-weight: 400;
                border-bottom: 1px solid var(--glass-border);
            }

            td {
                padding: 16px 24px;
                border-bottom: 1px solid var(--glass-border);
            }

            tr:hover td {
                background: rgba(255, 255, 255, 0.02);
            }

            .badge {
                padding: 4px 10px;
                border-radius: 6px;
                font-size: 0.75rem;
                font-weight: 600;
            }

            .severity-Critical {
                color: #f43f5e;
                background: #f43f5e22;
            }

            .severity-Serious {
                color: #fbbf24;
                background: #fbbf2422;
            }

            .severity-Normal {
                color: #38bdf8;
                background: #38bdf822;
            }

            .status-Resolved {
                color: #10b981;
                background: #10b98122;
            }

            .status-Review {
                color: #94a3b8;
                background: #94a3b822;
            }

            .action-btn {
                background: var(--primary);
                color: white;
                padding: 8px 16px;
                border-radius: 8px;
                text-decoration: none;
                font-size: 0.85rem;
                transition: opacity 0.2s;
            }

            .action-btn:hover {
                opacity: 0.9;
            }

            .logout {
                color: #f43f5e;
                text-decoration: none;
                font-size: 0.9rem;
            }

            /* Toast Notifications */
            #toast-container {
                position: fixed;
                top: 24px;
                right: 24px;
                z-index: 9999;
                display: flex;
                flex-direction: column;
                gap: 12px;
            }

            .toast {
                background: rgba(30, 41, 59, 0.95);
                backdrop-filter: blur(8px);
                border: 1px solid var(--primary);
                color: white;
                padding: 16px 24px;
                border-radius: 12px;
                box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.3);
                display: flex;
                align-items: center;
                gap: 12px;
                animation: slideIn 0.3s ease-out;
                max-width: 350px;
            }

            @keyframes slideIn {
                from {
                    transform: translateX(100%);
                    opacity: 0;
                }

                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }

            .toast-icon {
                background: var(--primary);
                width: 32px;
                height: 32px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 0.8rem;
            }
        </style>
    </head>

    <body>

        <div class="header">
            <h1>Admin Dashboard</h1>
            <a href="index.jsp" class="logout">Logout</a>
        </div>

        <div class="stats">
            <div class="stat-card">
                <h3>Total Grievances</h3>
                <div>${grievances.size()}</div>
            </div>
            <div class="stat-card">
                <h3 style="color: var(--primary);">Create New Poll</h3>
                <form action="polls" method="POST" style="margin-top: 10px;">
                    <input type="hidden" name="action" value="create">
                    <input type="text" name="question" placeholder="Poll Question" required
                        style="width: 100%; background: #1e293b; border: 1px solid var(--glass-border); padding: 8px; border-radius: 8px; color: white; margin-bottom: 8px;">
                    <div id="options-container">
                        <input type="text" name="options" placeholder="Option 1" required
                            style="width: 100%; background: #1e293b; border: 1px solid var(--glass-border); padding: 8px; border-radius: 8px; color: white; margin-bottom: 8px;">
                        <input type="text" name="options" placeholder="Option 2" required
                            style="width: 100%; background: #1e293b; border: 1px solid var(--glass-border); padding: 8px; border-radius: 8px; color: white; margin-bottom: 8px;">
                    </div>
                    <button type="submit" class="action-btn" style="width: 100%; border: none; cursor: pointer;">Launch
                        Poll</button>
                </form>
            </div>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Token</th>
                        <th>Category</th>
                        <th>Severity</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="g" items="${grievances}">
                        <tr>
                            <td style="font-family: monospace; color: var(--primary);">${g.token}</td>
                            <td>${g.category}</td>
                            <td><span class="badge severity-${g.severity}">${g.severity}</span></td>
                            <td><span class="badge status-${g.status.replace(' ', '')}">${g.status}</span></td>
                            <td style="color: #94a3b8; font-size: 0.85rem;">${g.createdAt}</td>
                            <td>
                                <a href="admin/chat?grievanceId=${g.grievanceId}&token=${g.token}"
                                    class="action-btn">Open Chat</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div id="toast-container"></div>
        <audio id="notif-sound" src="https://assets.mixkit.co/active_storage/sfx/2869/2869-preview.mp3"
            preload="auto"></audio>

        <script>
            const wsProtocol = window.location.protocol === 'https:' ? 'wss://' : 'ws://';
            const wsUrl = wsProtocol + window.location.host + "${pageContext.request.contextPath}/notifications";
            const socket = new WebSocket(wsUrl);

            socket.onmessage = function (event) {
                const parts = event.data.split('|');
                const type = parts[0];

                if (type === 'NEW_GRIEVANCE') {
                    showToast("New Grievance", "A student submitted a " + parts[1] + " grievance. (Token: " + parts[2] + ")");
                } else if (type === 'NEW_MESSAGE') {
                    showToast("New Message", "Grievance #" + parts[1] + ": " + parts[2]);
                }
            };

            function showToast(title, body) {
                const container = document.getElementById('toast-container');
                if (!container) return;

                const toast = document.createElement('div');
                toast.className = 'toast';
                toast.style.cursor = 'pointer';
                toast.onclick = () => window.location.reload();
                toast.innerHTML =
                    '<div class="toast-icon">🔔</div>' +
                    '<div>' +
                    '<div style="font-weight: 600; font-size: 0.9rem;">' + title + '</div>' +
                    '<div style="font-size: 0.8rem; color: #94a3b8; margin-top: 2px;">' + body + '</div>' +
                    '</div>';

                container.appendChild(toast);

                const audio = document.getElementById('notif-sound');
                if (audio) {
                    audio.currentTime = 0;
                    audio.play().catch(e => console.log("Sound error:", e));
                }

                setTimeout(() => {
                    toast.style.opacity = '0';
                    toast.style.transform = 'translateX(100%)';
                    toast.style.transition = 'all 0.3s ease';
                    setTimeout(() => toast.remove(), 300);
                }, 8000);
            }
        </script>
    </body>

    </html>