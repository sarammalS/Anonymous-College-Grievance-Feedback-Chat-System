CREATE DATABASE IF NOT EXISTS college_grievance;
USE college_grievance;

-- 1. Grievance Table
CREATE TABLE IF NOT EXISTS grievance (
    grievance_id INT AUTO_INCREMENT PRIMARY KEY,
    token VARCHAR(50) UNIQUE NOT NULL,
    nickname VARCHAR(50) UNIQUE NOT NULL, -- Easy-to-remember identifier for students
    category VARCHAR(100) NOT NULL,
    severity ENUM('Normal', 'Serious', 'Critical') DEFAULT 'Normal',
    status ENUM('Under Review', 'Resolved') DEFAULT 'Under Review',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Messages Table
CREATE TABLE IF NOT EXISTS messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    grievance_id INT NOT NULL,
    sender_type ENUM('STUDENT', 'ADMIN') NOT NULL,
    message TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (grievance_id) REFERENCES grievance(grievance_id) ON DELETE CASCADE
);

-- 3. Attachments Table
CREATE TABLE IF NOT EXISTS attachments (
    attachment_id INT AUTO_INCREMENT PRIMARY KEY,
    grievance_id INT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (grievance_id) REFERENCES grievance(grievance_id) ON DELETE CASCADE
);

-- 4. Polls Table (DISABLED - Feature Removed)
-- CREATE TABLE IF NOT EXISTS polls (
--     poll_id INT AUTO_INCREMENT PRIMARY KEY,
--     question VARCHAR(500) NOT NULL,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- 5. Poll Options Table (DISABLED - Feature Removed)
-- CREATE TABLE IF NOT EXISTS poll_options (
--     option_id INT AUTO_INCREMENT PRIMARY KEY,
--     poll_id INT NOT NULL,
--     option_text VARCHAR(255) NOT NULL,
--     votes INT DEFAULT 0,
--     FOREIGN KEY (poll_id) REFERENCES polls(poll_id) ON DELETE CASCADE
-- );

-- 6. Poll Votes Table (DISABLED - Feature Removed)
-- CREATE TABLE IF NOT EXISTS poll_votes (
--     vote_id INT AUTO_INCREMENT PRIMARY KEY,
--     poll_id INT NOT NULL,
--     token VARCHAR(50) NOT NULL,
--     option_id INT NOT NULL,
--     FOREIGN KEY (poll_id) REFERENCES polls(poll_id) ON DELETE CASCADE,
--     FOREIGN KEY (option_id) REFERENCES poll_options(option_id) ON DELETE CASCADE,
--     UNIQUE KEY (poll_id, token) -- One vote per token per poll
-- );

-- 7. Admin Table (for JWT login)
CREATE TABLE IF NOT EXISTS admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL -- Use BCrypt hashed password
);

-- Insert a default admin (password: admin123)
-- Note: In a real app, use a hashed password.
INSERT IGNORE INTO admins (username, password) VALUES ('admin', 'admin123');
