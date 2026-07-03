Name: Siddhi Mhasawade
PUid: 038410044

Project Title: TalentSync 
TalentSync is a lightweight search-based application
designed to help HR staff quickly identify employees
with the right skills for a given project. The system 
removes the need for manual searching by providing a
centralized MySQL database, a Flask backend, and a simple
HTML/CSS/JavaScript frontend, making it suitable even for
non-technical HR users.

The zip includes following files: 
client/        → Frontend (HTML, CSS, JS)
server/        → Backend (Python Flask)
database/      → SQL schema (central database)
README.txt     → Project instructions 

How to Run the Client:Open the following file in any browser:
client/index.html
The UI will load instantly.

Backend (Server):
Built using Python Flask and Handles:
-Keyword search processing
-Translation of keywords → SQL queries
-Employee-project skill matching
-HR authentication
-Secure retrieval of sensitive employee details

How to Run the Server
1. Create a virtual environment:
python3 -m venv venv

2.Activate it:
a.Mac/Linux
   source venv/bin/activate

b.Windows
   venv\Scripts\activate

3.Install backend dependencies:
pip install -r requirements.txt

4.Create a .env file inside server/ with your database information:
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=talentsync
FLASK_PORT=5000

5.Start the Flask backend:
python app.py

The server will run at:
http://127.0.0.1:5000/

Database Setup

TalentSync uses a centralized MySQL database with tables such as:
-Employees
-Skills
-EmployeeSkills
-Projects
-ProjectSkills
-Availability

ZIP file includes a .sql file, import it into MySQL Workbench to create
all required tables automatically.

Using the Application:
1.Start the Flask backend
2.Open index.html
3.Enter a skill (e.g., "Python", "SQL", "Java")
4.The system will:
-Fetch all employees matching the skill
-Filter out those who are Busy or Assigned
-Match employees whose skill level meets or exceeds project requirements
-Show sensitive details only to logged-in HR users

Security Features:
-HR login modal with session-based authentication
-Sensitive data visible only after successful HR login
-Other users see general data only