<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Anonymous Grievance Portal | Secure & Private</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #6366f1;
            --primary-hover: #4f46e5;
            --bg: #0f172a;
            --glass: rgba(255, 255, 255, 0.05);
            --glass-border: rgba(255, 255, 255, 0.1);
            --text: #f1f5f9;
            --text-muted: #94a3b8;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Outfit', sans-serif;
        }

        body {
            background-color: var(--bg);
            background-image:
                radial-gradient(at 0% 0%, hsla(253, 16%, 7%, 1) 0, transparent 50%),
                radial-gradient(at 50% 0%, hsla(225, 39%, 30%, 1) 0, transparent 50%),
                radial-gradient(at 100% 0%, hsla(339, 49%, 30%, 1) 0, transparent 50%);
            color: var(--text);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            max-width: 500px;
            width: 100%;
            background: var(--glass);
            backdrop-filter: blur(12px);
            border: 1px solid var(--glass-border);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        h1 {
            font-size: 2rem;
            font-weight: 600;
            margin-bottom: 8px;
            background: linear-gradient(to right, #818cf8, #c084fc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-align: center;
        }

        p.subtitle {
            color: var(--text-muted);
            text-align: center;
            margin-bottom: 32px;
            font-size: 0.95rem;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        select,
        input,
        textarea {
            width: 100%;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid var(--glass-border);
            border-radius: 12px;
            padding: 12px 16px;
            color: var(--text);
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        select:focus,
        input:focus,
        textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.1);
        }

        .btn {
            width: 100%;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 12px;
            padding: 14px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn:hover {
            background: var(--primary-hover);
            transform: translateY(-1px);
        }

        .divider {
            height: 1px;
            background: var(--glass-border);
            margin: 30px 0;
            position: relative;
        }

        .divider::after {
            content: 'OR';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: var(--bg);
            padding: 0 10px;
            font-size: 0.75rem;
            color: var(--text-muted);
        }

        .track-section {
            text-align: center;
        }

        .track-section h2 {
            font-size: 1.25rem;
            margin-bottom: 16px;
        }

        .admin-link {
            display: block;
            margin-top: 24px;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.85rem;
            transition: color 0.3s;
        }

        .admin-link:hover {
            color: var(--primary);
        }
    </style>
</head>

<body>

    <div class="container">
        <h1>Submit Grievance</h1>
        <p class="subtitle">Your identity remains 100% anonymous. Secure & Private.</p>

        <form action="submit-grievance" method="POST" enctype="multipart/form-data">
            <div class="form-group">
                <label>Category</label>
                <select name="category" required>
                    <option value="Academic">Academic</option>
                    <option value="Facility">Facility & Infrastructure</option>
                    <option value="Harassment">Harassment / Bullying</option>
                    <option value="Hostel">Hostel</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Severity</label>
                <select name="severity" required>
                    <option value="Normal">Normal</option>
                    <option value="Serious">Serious</option>
                    <option value="Critical">Critical</option>
                </select>
            </div>

            <div class="form-group">
                <label>Problem Statement (Description)</label>
                <textarea name="description" placeholder="Describe your grievance in detail..." required
                    style="min-height: 100px; resize: vertical;"></textarea>
            </div>

            <div class="form-group">
                <label>Initial Attachments (Optional)</label>
                <input type="file" name="files" multiple style="padding: 10px 0;">
                <p style="font-size: 0.75rem; color: var(--text-muted); margin-top: 4px;">You can select multiple images
                    or documents.</p>
            </div>

            <button type="submit" class="btn">Submit & Get Token</button>
        </form>

        <div class="divider"></div>

        <div class="track-section">
            <h2>Already submitted?</h2>
            <form action="submit-grievance" method="GET">
                <div class="form-group">
                    <input type="text" name="token" placeholder="Enter your 8-digit token" required>
                </div>
                <button type="submit" class="btn"
                    style="background: transparent; border: 1px solid var(--primary); color: var(--primary);">Track &
                    Chat</button>
            </form>
        </div>

        <a href="admin-login.jsp" class="admin-link">Admin Staff Login</a>
    </div>

</body>

</html>