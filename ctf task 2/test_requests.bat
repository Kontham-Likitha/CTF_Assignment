
@echo off
echo === Testing Secure API ===

echo.
echo 1) Registering user 'alice' ...
curl -X POST http://127.0.0.1:5000/register -H "Content-Type: application/json" -d "{\"username\":\"alice\",\"password\":\"mypassword\"}"

echo.
echo 2) Logging in as 'alice' ...
curl -X POST http://127.0.0.1:5000/login -H "Content-Type: application/json" -d "{\"username\":\"alice\",\"password\":\"mypassword\"}"

echo.
echo NOTE: Copy the access_token from above and replace <TOKEN> below manually.
pause

echo.
echo 3) Accessing profile (requires valid JWT) ...
curl -X GET http://127.0.0.1:5000/profile -H "Authorization: Bearer <TOKEN>"

echo.
echo === Test Completed ===
pause
