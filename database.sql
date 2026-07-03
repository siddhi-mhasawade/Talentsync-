USE employee_matching;

-- DROP IN CORRECT ORDER
DROP TABLE IF EXISTS ProjectSkills;
DROP TABLE IF EXISTS EmployeeSkills;
DROP TABLE IF EXISTS Projects;
DROP TABLE IF EXISTS Skills;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS HR_Users;

-- HR USERS (FOR HR LOGIN) 
CREATE TABLE HR_Users ( 
id INT AUTO_INCREMENT PRIMARY KEY, 
username VARCHAR(100) UNIQUE NOT NULL, 
password VARCHAR(255) NOT NULL
 );
 
 -- HR login 
 INSERT INTO HR_Users (username, password) 
 VALUES ('sarah@gmail.com', '123456789');

-- EMPLOYEES
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    department VARCHAR(50),
    experience INT,
    availability VARCHAR(20)
);

INSERT INTO Employees (name, email, phone, department, experience, availability) VALUES
('Alice Johnson', 'alice.johnson@gmail.com', '555-1001', 'Software', 4, 'Full-time'),
('Bob Smith', 'bob.smith@gmail.com', '555-1002', 'Frontend', 5, 'Full-time'),
('Charlie Brown', 'charlie.brown@gmail.com', '555-1003', 'Backend', 3, 'Part-time'),
('Diana Miller', 'diana.miller@gmail.com', '555-1004', 'QA', 4, 'Full-time'),
('Ethan Wilson', 'ethan.wilson@gmail.com', '555-1005', 'Data Science', 6, 'Full-time'),
('Fiona Davis', 'fiona.davis@gmail.com', '555-1006', 'Cloud', 5, 'Full-time'),
('George Harris', 'george.harris@gmail.com', '555-1007', 'Mobile', 3, 'Busy'),
('Hannah Lee', 'hannah.lee@gmail.com', '555-1008', 'Management', 7, 'Full-time'),
('Ivan Torres', 'ivan.torres@gmail.com', '555-1009', 'Software', 2, 'Part-time'),
('Julia White', 'julia.white@gmail.com', '555-1010', 'Frontend', 3, 'Full-time'),
('Kevin Brown', 'kevin.brown@gmail.com', '555-1011', 'Backend', 5, 'Full-time'),
('Laura Adams', 'laura.adams@gmail.com', '555-1012', 'Data Science', 4, 'Part-time'),
('Michael Green', 'michael.green@gmail.com', '555-1013', 'Cloud', 6, 'Full-time'),
('Nina Black', 'nina.black@gmail.com', '555-1014', 'Mobile', 3, 'Full-time'),
('Oscar King', 'oscar.king@gmail.com', '555-1015', 'QA', 4, 'Busy'),
('Paula Scott', 'paula.scott@gmail.com', '555-1016', 'Software', 5, 'Full-time'),
('Quinn Lewis', 'quinn.lewis@gmail.com', '555-1017', 'Frontend', 3, 'Full-time'),
('Rachel Young', 'rachel.young@gmail.com', '555-1018', 'Backend', 6, 'Full-time'),
('Sam Carter', 'sam.carter@gmail.com', '555-1019', 'Data Science', 2, 'Part-time'),
('Tina Evans', 'tina.evans@gmail.com', '555-1020', 'Cloud', 4, 'Full-time');



-- SKILLS
CREATE TABLE Skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    skill_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO Skills (skill_name) VALUES
('Python'), ('Java'), ('C++'), ('JavaScript'), ('React'), ('Angular'), ('Node.js'), 
('SQL'), ('AWS'), ('Docker'), ('Kubernetes'), ('Django'), ('Spring'), 
('Machine Learning'), ('Deep Learning'), ('Data Analysis'), ('Figma'), 
('UI/UX Design'), ('Android Development'), ('iOS Development');



-- EMPLOYEE SKILL MAPPING
CREATE TABLE EmployeeSkills (
    emp_id INT,
    skill_id INT,
    skill_level INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    FOREIGN KEY (skill_id) REFERENCES Skills(skill_id)
);

SELECT name, availability FROM Employees WHERE availability='Busy';


INSERT INTO EmployeeSkills (emp_id, skill_id, skill_level) VALUES
(1,1,5),(1,12,4),(1,8,4),(1,14,5),
(2,4,5),(2,5,4),(2,17,4),(2,18,5),
(3,2,4),(3,7,5),(3,8,4),(3,13,3),
(4,4,3),(4,8,4),(4,16,5),(4,18,4),
(5,1,5),(5,14,5),(5,16,4),(5,9,3),
(6,9,5),(6,10,4),(6,11,3),(6,7,4),
(7,19,5),(7,20,4),(7,1,3),
(8,2,5),(8,13,4),(8,8,3),
(9,1,4),(9,12,4),(9,14,3),(9,6,4),
(10,4,4),(10,5,4),(10,18,5),
(11,2,5),(11,7,4),(11,8,4),
(12,1,4),(12,14,3),(12,16,4),
(13,9,5),(13,10,4),(13,11,4),
(14,19,5),(14,20,4),(14,1,3),
(15,3,4),(15,2,5),(15,8,4),
(16,4,4),(16,5,4),(16,17,4),
(17,2,5),(17,13,4),(17,8,4),
(18,1,4),(18,14,3),(18,16,4),
(19,1,5),(19,12,5),(19,16,4),(19,6,4),
(20,9,5),(20,10,4),(20,11,4),
(5, 15, 4),(6, 15, 5);



-- PROJECTS
CREATE TABLE Projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    description TEXT
);

INSERT INTO Projects (project_name, description) VALUES
('AI Fraud Detection', 'ML-based fraud detection system'),
('E-Commerce Platform', 'Full-stack shopping platform'),
('Social Media App', 'Mobile app for Android & iOS'),
('Cloud Migration', 'Migrate infrastructure to AWS'),
('HR Management Portal', 'Internal HR web portal'),
('Real-time Chat App', 'Node.js + React chat system'),
('Fitness Tracker', 'Mobile app with ML analytics'),
('UI Revamp Project', 'Redesign UI/UX for web application'),
('C++ Game Engine', 'Game engine development in C++');



-- PROJECT SKILLS
CREATE TABLE ProjectSkills (
    project_id INT,
    skill_id INT,
    required_level INT,
    FOREIGN KEY (project_id) REFERENCES Projects(project_id),
    FOREIGN KEY (skill_id) REFERENCES Skills(skill_id)
);

INSERT INTO ProjectSkills (project_id, skill_id, required_level) VALUES
(1,1,5),(1,14,5),(1,16,4),(1,15,4),
(2,4,5),(2,5,4),(2,6,4),(2,7,4),(2,8,4),
(3,19,5),(3,20,4),(3,1,4),(3,2,3),
(4,9,5),(4,10,4),(4,11,3),
(5,1,4),(5,2,3),(5,8,4),(5,17,5),(5,18,4),
(6,4,4),(6,5,5),(6,7,4),(6,12,3),(6,13,3),
(7,1,5),(7,14,5),(7,16,4),(7,15,4),
(8,17,5),(8,18,4),(8,4,3),(8,5,3),(8,6,3),(9, 3, 4);




