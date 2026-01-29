<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Anonymous Polls | Student Portal</title>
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
                display: flex;
                flex-direction: column;
                align-items: center;
            }

            .container {
                max-width: 600px;
                width: 100%;
            }

            h1 {
                margin-bottom: 32px;
                text-align: center;
            }

            .poll-card {
                background: var(--glass);
                border: 1px solid var(--glass-border);
                padding: 32px;
                border-radius: 20px;
                margin-bottom: 24px;
            }

            .poll-question {
                font-size: 1.25rem;
                font-weight: 600;
                margin-bottom: 20px;
            }

            .option {
                background: rgba(255, 255, 255, 0.03);
                border: 1px solid var(--glass-border);
                padding: 16px;
                border-radius: 12px;
                margin-bottom: 12px;
                cursor: pointer;
                display: flex;
                justify-content: space-between;
                align-items: center;
                transition: all 0.2s;
            }

            .option:hover {
                background: rgba(255, 255, 255, 0.06);
                border-color: var(--primary);
            }

            .votes {
                color: #94a3b8;
                font-size: 0.85rem;
            }

            .back-link {
                color: #94a3b8;
                text-decoration: none;
                display: inline-block;
                margin-top: 40px;
            }

            .alert {
                padding: 12px;
                border-radius: 8px;
                margin-bottom: 20px;
                text-align: center;
                font-size: 0.9rem;
            }

            .alert-success {
                background: #10b98122;
                color: #34d399;
            }

            .alert-error {
                background: #f43f5e22;
                color: #fb7185;
            }
        </style>
    </head>

    <body>

        <div class="container">
            <h1>Active Polls</h1>

            <c:if test="${param.success == 'true'}">
                <div class="alert alert-success">Vote recorded successfully!</div>
            </c:if>
            <c:if test="${param.error == 'already_voted'}">
                <div class="alert alert-error">You have already voted in this poll.</div>
            </c:if>

            <c:forEach var="poll" items="${polls}">
                <div class="poll-card">
                    <div class="poll-question">${poll.question}</div>
                    <form action="polls" method="POST">
                        <input type="hidden" name="action" value="vote">
                        <input type="hidden" name="token" value="${token}">
                        <input type="hidden" name="pollId" value="${poll.pollId}">

                        <c:forEach var="opt" items="${poll.options}">
                            <button type="submit" name="optionId" value="${opt.optionId}" class="option"
                                style="width: 100%; text-align: left;">
                                <span>${opt.optionText}</span>
                                <span class="votes">${opt.votes} votes</span>
                            </button>
                        </c:forEach>
                    </form>
                </div>
            </c:forEach>

            <a href="submit-grievance?token=${token}" class="back-link">← Back to Chat</a>
        </div>

    </body>

    </html>