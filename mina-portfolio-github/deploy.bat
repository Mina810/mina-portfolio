@echo off
chcp 65001 >nul
echo 🚀 开始部署 Mina Portfolio 到 GitHub...

if not exist .git (
    echo ❌ 请先初始化 git 仓库: git init
    exit /b 1
)

echo 📦 添加文件...
git add .

echo 💾 提交更改...
git commit -m "Update portfolio - %date% %time%"

echo ⬆️ 推送到 GitHub...
git push origin main

echo ✅ 部署完成！
echo 🌐 请访问 https://你的用户名.github.io/mina-portfolio/
pause
