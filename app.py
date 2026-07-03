from flask import Flask, render_template, request, jsonify, session
import mysql.connector
from mysql.connector import Error

app = Flask(__name__)
app.secret_key = "supersecretkey"   # Needed for sessions

# DB CONFIG 
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'sid@0077',
    'database': 'employee_matching',
    'autocommit': True
}

def get_db_connection():
    try:
        return mysql.connector.connect(**DB_CONFIG)
    except Error as e:
        print("DB connection error:", e)
        return None


# HOME PAGE 
@app.route('/', methods=['GET'])
def index():
    return render_template('index.html')


# SEARCH EMPLOYEES 
@app.route('/search', methods=['POST'])
def search():
    keyword = request.form.get('skill', '').strip()
    if not keyword:
        return render_template('index.html', error="Please enter a skill.")

    conn = get_db_connection()
    if not conn:
        return render_template('index.html', error="DB connection failed.")

    cur = conn.cursor(dictionary=True)

    # Get matching skills
    cur.execute("SELECT skill_id, skill_name FROM Skills WHERE LOWER(skill_name) LIKE %s",
                (f"%{keyword.lower()}%",))
    skills = cur.fetchall()

    if not skills:
        cur.close()
        conn.close()
        return render_template('index.html', error=f"No skill found matching '{keyword}'")

    results = []

    for skill in skills:
        skill_id = skill['skill_id']
        skill_name = skill['skill_name']

        # Fetch ALL employees with this skill (including Busy/Assigned)
        cur.execute("""
            SELECT e.emp_id, e.name, e.email, e.phone, es.skill_level, e.availability
            FROM Employees e
            JOIN EmployeeSkills es ON e.emp_id = es.emp_id
            WHERE es.skill_id = %s
            ORDER BY e.name
        """, (skill_id,))
        all_employees = cur.fetchall()

        # Fetch only AVAILABLE employees for matching
        cur.execute("""
            SELECT e.emp_id, e.name, e.email, e.phone, es.skill_level, e.availability
            FROM Employees e
            JOIN EmployeeSkills es ON e.emp_id = es.emp_id
            WHERE es.skill_id = %s
            AND e.availability NOT IN ('Busy', 'Assigned')
            ORDER BY e.name
        """, (skill_id,))
        available_employees = cur.fetchall()

        # Fetch projects requiring this skill
        cur.execute("""
            SELECT p.project_id, p.project_name, ps.required_level
            FROM Projects p
            JOIN ProjectSkills ps ON p.project_id = ps.project_id
            WHERE ps.skill_id = %s
            ORDER BY p.project_name
        """, (skill_id,))
        projects = cur.fetchall()

        # Match employees per project
        project_matches = []
        for p in projects:
            req = p['required_level']
            matched = []

            for emp in available_employees:
                lvl = emp['skill_level']
                if lvl >= req:
                    matched.append({'name': emp['name'], 'level': lvl})

            project_matches.append({
                'project_id': p['project_id'],
                'project_name': p['project_name'],
                'required_level': req,
                'matches': matched
            })

        # Add to final result
        results.append({
            'skill_id': skill_id,
            'skill_name': skill_name,
            'employees': all_employees,      # show all employees in table
            'projects': project_matches      # match only available employees
        })

    cur.close()
    conn.close()
    return render_template('results.html', keyword=keyword, results=results, hr_logged_in=session.get('hr_logged_in', False))


#  HR AUTH 
@app.route('/hr_auth', methods=['POST'])
def hr_auth():
    email = request.form.get('email', '').strip()
    password = request.form.get('password', '').strip()

    if not email or not password:
        return jsonify({'status': 'fail', 'message': 'Please enter both email and password.'})

    conn = get_db_connection()
    if not conn:
        return jsonify({'status': 'error', 'message': 'DB connection failed.'})

    try:
        cur = conn.cursor(dictionary=True)
        query = "SELECT * FROM HR_Users WHERE username = %s AND password = %s"
        cur.execute(query, (email, password))
        hr_user = cur.fetchone()

        if hr_user:
            session['hr_logged_in'] = True
            return jsonify({'status': 'success'})
        else:
            return jsonify({'status': 'fail', 'message': 'Invalid credentials.'})

    except Exception as e:
        print("HR login error:", e)
        return jsonify({'status': 'error', 'message': 'Server error.'})

    finally:
        cur.close()
        conn.close()


#  HR-PROTECTED DETAILS 
@app.route('/employee_details/<int:emp_id>')
def employee_details(emp_id):

    if not session.get('hr_logged_in'):
        return jsonify({'status': 'fail', 'message': 'unauthorized'})

    conn = get_db_connection()
    cur = conn.cursor(dictionary=True)

    cur.execute("""
        SELECT emp_id, name, email, phone, department, experience, availability
        FROM Employees
        WHERE emp_id = %s
    """, (emp_id,))
    data = cur.fetchone()

    cur.close()
    conn.close()

    if data:
        return jsonify({'status': 'success', 'data': data})
    else:
        return jsonify({'status': 'fail', 'message': 'Employee not found'})


# HR LOGOUT
@app.route('/hr_logout', methods=['POST'])
def hr_logout():
    session.pop('hr_logged_in', None)
    return jsonify({'status': 'success', 'message': 'Logged out successfully'})


#  RUN APP 
if __name__ == '__main__':
    app.run(debug=True, use_reloader=False )
