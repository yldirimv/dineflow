
import mysql.connector
import hashlib
import secrets
import getpass

username = "asahin"

root_password = getpass.getpass("MySQL root password: ")
new_password = getpass.getpass("New manager password (8+ chars): ")
confirm_password = getpass.getpass("Confirm new password: ")

if len(new_password) < 8:
    print("Password must be at least 8 characters.")
elif new_password != confirm_password:
    print("Passwords do not match.")
else:
    salt = secrets.token_hex(16)
    digest = hashlib.pbkdf2_hmac(
        "sha256",
        new_password.encode("utf-8"),
        salt.encode("utf-8"),
        260000
    ).hex()

    password_hash = f"pbkdf2_sha256$260000${salt}${digest}"

    conn = mysql.connector.connect(
        host="127.0.0.1",
        user="root",
        password=root_password,
        database="dineflow",
        port=3306
    )

    cursor = conn.cursor()
    cursor.execute(
        "UPDATE StaffAccount SET PasswordHash = %s WHERE Username = %s",
        (password_hash, username)
    )
    conn.commit()

    if cursor.rowcount == 1:
        print("Manager password updated successfully!")
    else:
        print("Account not found or not updated.")

    cursor.close()
    conn.close()
