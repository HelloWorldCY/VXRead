@echo off
echo 正在构建微信读书PC客户端 (Tauri轻量版)...

REM 检查是否安装了Rust
where cargo >nul 2>nul
if %errorlevel% neq 0 (
    echo 错误: 未找到Rust工具链
    echo 请先安装Rust: https://www.rust-lang.org/tools/install
    pause
    exit /b 1
)

REM 检查是否安装了Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo 错误: 未找到Node.js
    echo 请先安装Node.js: https://nodejs.org/
    pause
    exit /b 1
)

echo 正在安装Tauri CLI...
call npm install -g @tauri-apps/cli

echo 正在构建应用...
call npm run build

if %errorlevel% equ 0 (
    echo.
    echo 构建成功！
    echo 安装包位于: src-tauri\target\release\bundle\msi\
    echo.
    echo 应用体积预计: 5-15MB
) else (
    echo.
    echo 构建失败，请检查错误信息
)

pause