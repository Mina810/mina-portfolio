# 🚀 GitHub 部署详细指南

## 第一次部署（首次设置）

### 1. 创建 GitHub 仓库

1. 打开 [github.com/new](https://github.com/new)
2. 仓库名称填写：`mina-portfolio`
3. 选择 **Public**（公开）
4. 不要勾选任何初始化选项（README、.gitignore 等）
5. 点击 **Create repository**

### 2. 初始化本地仓库并推送

```bash
# 进入项目文件夹
cd mina-portfolio

# 初始化 git
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial portfolio deployment"

# 添加远程仓库（替换为你的用户名）
git remote add origin https://github.com/你的用户名/mina-portfolio.git

# 推送
git branch -M main
git push -u origin main
```

### 3. 启用 GitHub Pages

1. 打开仓库页面 → **Settings**
2. 左侧菜单 → **Pages**
3. **Source** 选择 **Deploy from a branch**
4. Branch 选择 `main` / `/(root)`
5. 点击 **Save**
6. 等待 1-2 分钟，访问 `https://你的用户名.github.io/mina-portfolio/`

---

## 后续更新

### 方法一：使用脚本（推荐）

**Mac/Linux:**
```bash
./deploy.sh
```

**Windows:**
```cmd
deploy.bat
```

### 方法二：手动推送

```bash
git add .
git commit -m "Update portfolio content"
git push origin main
```

---

## 自定义域名

### 1. 修改 CNAME 文件

编辑 `CNAME` 文件，添加你的域名：
```
minachen.com
```

### 2. 配置 DNS

在你的域名服务商处添加记录：

| 类型 | 主机 | 值 |
|------|------|-----|
| CNAME | @ | 你的用户名.github.io |
| CNAME | www | 你的用户名.github.io |

### 3. 启用 HTTPS

在 GitHub Pages 设置中勾选 **Enforce HTTPS**

---

## 常见问题

### Q: 页面显示 404
A: 检查 GitHub Pages 设置中的分支是否正确，等待 2-5 分钟再刷新

### Q: 图片不显示
A: 所有图片已内嵌为 Base64，无需额外配置。如仍有问题，检查浏览器控制台

### Q: 中文乱码
A: 文件已设置 UTF-8 编码，确保浏览器编码设置为 UTF-8

### Q: 如何修改内容
A: 直接编辑 `index.html`，然后重新部署

---

## 联系支持

如有问题，请通过以下方式联系：
- GitHub Issues: [创建 Issue](https://github.com/你的用户名/mina-portfolio/issues)
- 邮箱: [你的邮箱]
