\# Secure API with JWT (Flask) — Task 2



\## Overview

This project is part of the CTF Assignment (Task 2).  

It demonstrates a secure REST API using \*\*Flask\*\* and \*\*JWT authentication\*\*.



\*\*Features:\*\*

\- User Registration (`/register`)

\- User Login with JWT (`/login`)

\- Protected Profile endpoint (`/profile`)



---



\## ⚙️ Setup Instructions (Windows)



\### 1. Navigate to project folder

```bat

cd C:\\CTF\\secure\_api

2\. Create and activate virtual environment

py -m venv venv

.\\venv\\Scripts\\activate



3\. Install dependencies

pip install -r requirements.txt



4\. Set environment variable for JWT secret

set JWT\_SECRET\_KEY=ThisIsAStrongSecret123!



5\. Run the API

python secure\_api.py





Server will start at:



http://127.0.0.1:5000



🚀 API Endpoints

1\. Register



POST /register



curl -X POST http://127.0.0.1:5000/register -H "Content-Type: application/json" -d "{\\"username\\":\\"alice\\",\\"password\\":\\"mypassword\\"}"





Response



{"msg": "User registered successfully"}



2\. Login



POST /login



curl -X POST http://127.0.0.1:5000/login -H "Content-Type: application/json" -d "{\\"username\\":\\"alice\\",\\"password\\":\\"mypassword\\"}"





Response



{"access\_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6..."}



3\. Profile (Protected)



GET /profile



curl -X GET http://127.0.0.1:5000/profile -H "Authorization: Bearer <TOKEN>"





Replace <TOKEN> with the token received from login.



Response



{"msg": "Hello, alice! This is your profile."}



Response



{"msg": "Hello, alice! This is your profile."}

📝 Notes



This is a demo app — users are stored in memory, not in a database.



Use environment variables for secrets. Never hardcode secrets in production.



For production:



Use HTTPS



Deploy with a WSGI server (e.g., Gunicorn)



Use a database for users (PostgreSQL, MySQL, etc.)



Rotate JWT secrets periodically

📌 Author



Kontham Likitha — CTF Assignment, Task-2 (Secure API)

