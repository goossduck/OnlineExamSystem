@echo off
echo =============================================
echo 在线考试系统 - 数据库修复脚本
echo =============================================
echo.

REM 设置MySQL路径（根据实际安装路径调整）
set MYSQL_PATH="C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

REM 检查mysql是否可执行
if not exist %MYSQL_PATH% (
    set MYSQL_PATH=mysql
)

echo 正在修复数据库表结构...
echo.

%MYSQL_PATH% -u root -p123456 exam_system < fix_paper_table.sql

if %ERRORLEVEL% equ 0 (
    echo.
    echo 数据库修复成功！
    echo.
    echo 请重新启动服务器测试。
) else (
    echo.
    echo 数据库修复失败！
    echo 请检查MySQL服务是否运行，以及用户名密码是否正确。
)

pause