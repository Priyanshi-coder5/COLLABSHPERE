CREATE DATABASE collabsphere_db;
USE collabsphere_db;
 


 CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    role ENUM('student','mentor','admin'),
    password VARCHAR(255)
);

CREATE TABLE groups (
    group_id INT AUTO_INCREMENT PRIMARY KEY,
    group_name VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE group_members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    group_id INT,
    user_id INT,
    role_in_group ENUM('leader','member'),
    FOREIGN KEY (group_id) REFERENCES groups(group_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);




CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    group_id INT,
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status ENUM('ongoing','completed','pending'),
    FOREIGN KEY (group_id) REFERENCES groups(group_id)
);




CREATE TABLE tasks (
    task_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_title VARCHAR(200),
    task_description TEXT,
    deadline DATE,
    status ENUM('pending','in_progress','done'),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);




CREATE TABLE messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    sender_id INT,
    content TEXT,
    sent_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (sender_id) REFERENCES users(user_id)
);



CREATE TABLE reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    submitted_by INT,
    file_path VARCHAR(255),
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (submitted_by) REFERENCES users(user_id)
);

CREATE TABLE evaluations (
    evaluation_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    evaluator_id INT,
    score INT,
    feedback TEXT,
    evaluated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (evaluator_id) REFERENCES users(user_id)
);
