#!/bin/bash
# GitHub 快速部署脚本

set -e

echo "🚀 开始部署 Mina Portfolio 到 GitHub..."

# 检查是否已初始化 git
if [ ! -d .git ]; then
    echo "❌ 请先初始化 git 仓库: git init"
    exit 1
fi

# 检查远程仓库
if ! git remote -v > /dev/null 2>&1; then
    echo "❌ 请先添加远程仓库:"
    echo "   git remote add origin https://github.com/你的用户名/mina-portfolio.git"
    exit 1
fi

echo "📦 添加文件..."
git add .

echo "💾 提交更改..."
git commit -m "Update portfolio - $(date '+%Y-%m-%d %H:%M:%S')"

echo "⬆️ 推送到 GitHub..."
git push origin main

echo "✅ 部署完成！"
echo "🌐 访问地址: https://$(git remote get-url origin | sed 's/.*github.com\///' | sed 's/\.git//' | sed 's/\//.github.io\//').github.io/"
