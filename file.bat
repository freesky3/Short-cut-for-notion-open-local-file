@echo off
setlocal enabledelayedexpansion

:: 检查是否提供了文件路径
if "%~1"=="" (
    echo 错误：请通过Win+R提供文件路径
    timeout /t 3 >nul
    exit /b 1
)

:: 移除路径两端的引号（如果存在）
set "clean_path=%~1"

:: 替换反斜杠为斜杠（可选，根据服务器需求）
set "url_path=%clean_path:\=/%"

:: 构建完整URL
set "final_url=http://localhost:8000/open?%clean_path%"

:: 使用PowerShell将URL复制到剪贴板
powershell -Command "Set-Clipboard -Value '%final_url%'"

:: 验证提示（可选）
echo URL已复制到剪贴板:%final_url%
timeout /t 2 >nul