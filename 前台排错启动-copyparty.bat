@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo [前台排错模式] 正在启动 copyparty，按 Ctrl+C 退出...
python "%~dp0copyparty-sfx.py" -c "%~dp0party.conf"
pause
