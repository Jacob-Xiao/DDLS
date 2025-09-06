from flask import Flask, request, jsonify
import pymysql
import bcrypt
from flask_cors import CORS
import datetime
import pytz

# 初始化 Flask 应用
app = Flask(__name__)
CORS(app)


def get_db_connection():
    return pymysql.connect(
        host='shu-ddls.rwlb.rds.aliyuncs.com',
        user='xqsss',
        password='Cptbtptp2002',
        db='shu_ddls',
        charset='utf8mb4',
        cursorclass=pymysql.cursors.DictCursor
    )


@app.route('/')
def home():
    return "Welcome to the Flask App!"


@app.route('/register', methods=['POST'])
def register():
    data = request.get_json()
    user_id = data['User_id']
    user_phone = data['User_phone']
    user_password = data['User_password']
    confirm_password = data['confirm_password']

    if not user_id or not user_password or not confirm_password or not user_phone:
        return jsonify({'message': 'All fields are required.', 'error_code': 'missing_fields'}), 400
    if user_password != confirm_password:
        return jsonify({'message': 'Passwords do not match.', 'error_code': 'password_mismatch'}), 400

    hashed_password = bcrypt.hashpw(user_password.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')

    try:
        conn = get_db_connection()
        with conn.cursor() as cursor:
            cursor.execute("SELECT * FROM Users_for_login WHERE User_id = %s", (user_id,))
            if cursor.fetchone() is not None:
                return jsonify({'message': 'User ID already exists.', 'error_code': 'user_exists'}), 400

            sql = "INSERT INTO Users_for_login (User_id, User_phone, User_password) VALUES (%s, %s, %s)"
            cursor.execute(sql, (user_id, user_phone, hashed_password))
            conn.commit()
        return jsonify({'message': 'User registered successfully!'}), 201
    except Exception as e:
        return jsonify({'message': f'An error occurred: {e}', 'error_code': 'internal_error'}), 500
    finally:
        conn.close()


@app.route('/login', methods=['POST'])
def login():
    data = request.get_json()
    user_id = data['User_id']
    user_password = data['User_password']

    # 获取请求者的IP地址
    user_ip = request.headers.get('X-Forwarded-For', request.remote_addr).split(',')[0].strip()

    if not user_id or not user_password:
        return jsonify({'message': '需要提供用户ID和密码', 'error_code': 'missing_fields'}), 400

    conn = get_db_connection()
    try:
        with conn.cursor() as cursor:
            # 验证用户密码
            cursor.execute("SELECT User_password, User_phone FROM Users_for_login WHERE User_id = %s", (user_id,))
            user = cursor.fetchone()
            if user and bcrypt.checkpw(user_password.encode('utf-8'), user['User_password'].encode('utf-8')):
                # 记录登录成功
                tz_shanghai = pytz.timezone('Asia/Shanghai')
                timestamp = datetime.datetime.now(tz_shanghai).strftime('%Y-%m-%d %H:%M:%S')
                cursor.execute("INSERT INTO login_records (User_id, timestamp, user_ip) VALUES (%s, %s, %s)",
                               (user_id, timestamp, user_ip))
                conn.commit()

                return jsonify({'message': '登录成功', 'user_phone': user['User_phone']}), 200
            else:
                return jsonify({'message': '用户ID或密码无效', 'error_code': 'invalid_credentials'}), 400
    except Exception as e:
        return jsonify({'message': f'发生错误: {e}', 'error_code': 'internal_error'}), 500
    finally:
        if conn:
            conn.close()


@app.route('/forgot_password', methods=['POST'])
def forgot_password():
    data = request.get_json()
    user_id = data['User_id']
    user_phone = data['User_phone']
    new_password = data['New_password']

    if not user_id or not user_phone or not new_password:
        return jsonify(
            {'message': 'User ID, phone, and new password are required.', 'error_code': 'missing_fields'}), 400

    try:
        conn = get_db_connection()
        with conn.cursor() as cursor:
            cursor.execute("SELECT User_phone FROM Users_for_login WHERE User_id = %s", (user_id,))
            user = cursor.fetchone()
            if not user or user['User_phone'] != user_phone:
                return jsonify({'message': 'Invalid User ID or phone.', 'error_code': 'invalid_credentials'}), 400

            hashed_password = bcrypt.hashpw(new_password.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')
            cursor.execute("UPDATE Users_for_login SET User_password = %s WHERE User_id = %s",
                           (hashed_password, user_id))
            conn.commit()
        return jsonify({'message': 'Password updated successfully!'}), 200
    except Exception as e:
        return jsonify({'message': f'An error occurred: {e}', 'error_code': 'internal_error'}), 500
    finally:
        conn.close()


@app.route('/change_password', methods=['POST'])
def change_password():
    data = request.get_json()
    user_id = data['user_id']
    new_password = data['new_password']

    if not user_id or not new_password:
        return jsonify({'message': 'User ID and new password are required.', 'error_code': 'missing_fields'}), 400

    try:
        conn = get_db_connection()
        with conn.cursor() as cursor:
            cursor.execute("SELECT User_id FROM Users_for_login WHERE User_id = %s", (user_id,))
            if cursor.fetchone() is None:
                return jsonify({'message': 'Invalid User ID.', 'error_code': 'invalid_credentials'}), 400

            hashed_password = bcrypt.hashpw(new_password.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')
            cursor.execute("UPDATE Users_for_login SET User_password = %s WHERE User_id = %s",
                           (hashed_password, user_id))
            conn.commit()
        return jsonify({'message': 'Password updated successfully!'}), 200
    except Exception as e:
        return jsonify({'message': f'An error occurred: {e}', 'error_code': 'internal_error'}), 500
    finally:
        conn.close()


@app.route('/get_user_phone', methods=['POST'])
def get_user_phone():
    data = request.get_json()
    user_id = data['user_id']

    if not user_id:
        return jsonify({'message': 'User ID is required', 'error_code': 'missing_fields'}), 400

    try:
        conn = get_db_connection()
        with conn.cursor() as cursor:
            cursor.execute("SELECT User_phone FROM Users_for_login WHERE User_id = %s", (user_id,))
            user = cursor.fetchone()
            if user:
                return jsonify({'user_phone': user['User_phone']}), 200
            else:
                return jsonify({'message': 'User not found', 'error_code': 'not_found'}), 404
    except Exception as e:
        return jsonify({'message': f'An error occurred: {e}', 'error_code': 'internal_error'}), 500
    finally:
        conn.close()


@app.route('/submit_advice', methods=['POST'])
def submit_advice():
    data = request.get_json()
    user_id = data['user_id']
    advice = data['advice']

    if not user_id or not advice:
        return jsonify({'message': 'User ID and advice are required.', 'error_code': 'missing_fields'}), 400

    try:
        tz_shanghai = pytz.timezone('Asia/Shanghai')
        timestamp = datetime.datetime.now(tz_shanghai).strftime('%Y-%m-%d %H:%M:%S')
        conn = get_db_connection()
        with conn.cursor() as cursor:
            sql = "INSERT INTO User_advice (user_id, timestamp, advice) VALUES (%s, %s, %s)"
            cursor.execute(sql, (user_id, timestamp, advice))
            conn.commit()
        return jsonify({'message': 'Advice submitted successfully!'}), 201
    except Exception as e:
        return jsonify({'message': f'An error occurred: {e}', 'error_code': 'internal_error'}), 500
    finally:
        conn.close()


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
