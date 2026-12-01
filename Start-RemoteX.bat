@echo off
start "RemoteX Relay" /D "D:\remote-desktop-relay" cmd /k ".venv\Scripts\python.exe app.py"
timeout /t 2 /nobreak >nul
set REMOTE_RELAY_URL=http://127.0.0.1:5000
start "RemoteX Host" /D "D:\remote-desktop-relay" cmd /k "set REMOTE_RELAY_URL=http://127.0.0.1:5000&& .venv\Scripts\python.exe host_agent.py"
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:5000"
