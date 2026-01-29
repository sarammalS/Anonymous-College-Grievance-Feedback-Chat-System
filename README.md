# Anonymous College Grievance & Feedback Chat System

A secure, anonymous, token-based platform for students to report grievances and communicate with college administrators in real-time.

## 🚀 Features

### For Students (Anonymous)
- **Token-Based Submission**: Submit grievances without revealing identity and receive a unique 8-digit token.
- **Real-Time Chat**: Communicate with administrators via WebSockets.
- **Media Attachments**: Upload images or documents (PDFs, etc.) to support claims.
- **Status Tracking**: Monitor grievance status (Under Review / Resolved).
- **Auto-Close on Resolution**: Chat automatically closes when grievance is resolved.

### For Administrators
- **JWT Authentication**: Secure login for staff using JSON Web Tokens.
- **Centralized Dashboard**: View and filter grievances by severity, category, or status.
- **Interactive Chat**: Response to students in real-time.
- **Grievance Resolution**: Update complaint status and automatically close student connections once resolved.

## 🛠️ Technology Stack
- **Frontend**: JSP, HTML5, CSS3 (Glassmorphism), Vanilla JavaScript.
- **Backend**: Java Servlets, JSR 356 (WebSocket API).
- **Security**: JWT (jjwt) for Admin Auth.
- **Database**: MySQL 8.0 with JDBC.
- **Server**: Apache Tomcat 9+.
- **Build Tool**: Maven.

## ⚙️ Setup Instructions

### 1. Database Setup
1. Create a MySQL database named `college_grievance`.
2. Execute the provided `schema.sql` to create tables and a default admin user.
   - **Default Admin**: `admin` / `admin123`

### 2. Configuration
- Update `com.college.chat.utils.DBConnection` with your MySQL `username` and `password`.

### 3. Build & Run
1. Build the project using Maven:
   ```bash
   mvn clean package
   ```
2. Deploy the generated `chat-system.war` to your Apache Tomcat `webapps` folder.
3. Access the portal at: `http://localhost:8080/chat-system`

## 🔒 Security & Privacy
- **Privacy-First**: No personal student data (Name, ID, Email) is stored.
- **Anonymity**: Communication is linked only to the generated random token.
- **Token Protection**: Once a token is lost, it cannot be recovered, ensuring total anonymity.
- **Secure Admin**: All admin endpoints are protected by JWT stored in HttpOnly cookies.
