from flask import Flask, request, jsonify
from flask_cors import CORS
import pandas as pd
import mysql.connector
from datetime import datetime
from sklearn.linear_model import LinearRegression
import numpy as np

app = Flask(__name__)
CORS(app)

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="bi_dashboard"
)

cursor = db.cursor(dictionary=True)

#  LOGIN SYSTEM
@app.route('/login', methods=['POST'])
def login():
    data = request.json
    username = data['username']
    password = data['password']

    cursor.execute("SELECT * FROM users WHERE username=%s AND password=%s",
                   (username, password))
    user = cursor.fetchone()

    if user:
        # Track login
        cursor.execute("INSERT INTO user_logs (user_id, login_time) VALUES (%s, %s)",
                       (user['id'], datetime.now()))
        db.commit()

        return jsonify({"status": "success", "user_id": user['id'],"role": user['role']})
    return jsonify({"status": "fail"})


#  KPI ENGINE
@app.route('/kpis')
def kpis():
    cursor.execute("SELECT * FROM operations")
    rows = cursor.fetchall()

    df = pd.DataFrame(rows)

    df['cycle_time'] = (
        pd.to_datetime(df['end_time']) -
        pd.to_datetime(df['start_time'])
    ).dt.total_seconds() / 60

    avg_cycle = df['cycle_time'].mean()
    error_rate = df['is_error'].mean() * 100  

    total_time = df['cycle_time'].sum()
    productive = df[df['is_error'] == 0]['cycle_time'].sum()
    resource_util = (productive / total_time) * 100

    return jsonify({
        "cycle": round(avg_cycle, 2),
        "error": round(error_rate, 2),
        "resource": round(resource_util, 2)
    })


#  PRE vs POST ANALYSIS (FOR YOUR RESEARCH)
@app.route('/comparison')
def comparison():
    pre = pd.read_sql("SELECT * FROM operations WHERE start_time < '2026-02-15'", db)
    post = pd.read_sql("SELECT * FROM operations WHERE start_time >= '2026-02-15'", db)

    def calc(df):
        df['cycle'] = (pd.to_datetime(df['end_time']) -
                       pd.to_datetime(df['start_time'])).dt.total_seconds() / 60
        return df['cycle'].mean()

    return jsonify({
        "pre_cycle": calc(pre),
        "post_cycle": calc(post)
    })

  
@app.route('/predict')
def predict():
    cursor.execute("SELECT start_time, end_time FROM operations")
    rows = cursor.fetchall()

    df = pd.DataFrame(rows)

    df['cycle'] = (
        pd.to_datetime(df['end_time']) -
        pd.to_datetime(df['start_time'])
    ).dt.total_seconds() / 60

    X = np.arange(len(df)).reshape(-1, 1)
    y = df['cycle']

    model = LinearRegression()
    model.fit(X, y)

    next_value = model.predict([[len(df)]])[0]

    return jsonify({"prediction": round(next_value, 2)})


@app.route('/data')
def get_data():
    cursor.execute("SELECT * FROM operations")
    return jsonify(cursor.fetchall())

@app.route('/users')
def users():
    cursor.execute("SELECT * FROM users")
    return jsonify(cursor.fetchall())

@app.route('/logs')
def logs():
    cursor.execute("SELECT * FROM user_logs")
    return jsonify(cursor.fetchall())

@app.route('/logout', methods=['POST'])
def logout():
    data = request.json 
    user_id = data['user_id']

    cursor.execute("""
        UPDATE user_logs 
        SET logout_time=%s 
        WHERE user_id=%s AND logout_time IS NULL
    """, (datetime.now(), user_id))

    db.commit()
    return jsonify({"status": "logged out"})    


app.run(debug=True)
