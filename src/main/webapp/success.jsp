<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submission Successful | Anonymous Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #10b981;
            --bg: #0f172a;
            --glass: rgba(255, 255, 255, 0.05);
            --glass-border: rgba(255, 255, 255, 0.1);
            --text: #f1f5f9;
        }

        body {
            background-color: var(--bg);
            color: var(--text);
            font-family: 'Outfit', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }

        .card {
            background: var(--glass);
            backdrop-filter: blur(12px);
            border: 1px solid var(--glass-border);
            border-radius: 24px;
            padding: 40px;
            text-align: center;
            max-width: 450px;
            width: 100%;
        }

        .icon {
            font-size: 4rem;
            color: var(--primary);
            margin-bottom: 20px;
        }

        h1 {
            margin-bottom: 12px;
        }

        .token-box {
            background: rgba(0, 0, 0, 0.3);
            border: 2px dashed var(--primary);
            padding: 20px;
            border-radius: 12px;
            margin: 24px 0;
            font-size: 2rem;
            letter-spacing: 4px;
            font-weight: 700;
            color: var(--primary);
        }

        .warning {
            color: #f43f5e;
            font-size: 0.85rem;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            background: #6366f1;
            color: white;
            padding: 12px 30px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            transition: transform 0.2s;
        }

        .btn:hover {
            transform: scale(1.05);
        }
    </style>
</head>

<body>

    <div class="card">
        <div class="icon">✓</div>
        <h1>Submitted!</h1>
        <p>Your grievance has been safely recorded. Please save your unique access token:</p>

        <div class="token-box">${token}</div>

        <p class="warning">⚠️ Without this token, you cannot track or chat about this grievance. We do not store any
            identifying info to recover it.</p>

        <a href="submit-grievance?token=${token}" class="btn">Proceed to Chat</a>
    </div>

</body>

</html>