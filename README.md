# 电影收藏网站 - 完整开发指南

这是一个使用 Supabase 和 Netlify 开发的电影收藏网站项目，适合初学者完成网站开发作业。

## 📋 项目要求

- ✅ 使用 Supabase（数据库存储与后端服务）
- ✅ 使用 Netlify（前端部署）
- ✅ 至少 3 个独立页面（首页、电影详情页、类型管理页）
- ✅ Supabase 中至少 3 张数据表（movies、genres、reviews）

## 🚀 完整开发步骤

### 第一步：创建 Supabase 项目

1. **注册 Supabase 账号**
   - 访问 [https://supabase.com](https://supabase.com)
   - 点击 "Start your project" 或 "Sign up"
   - 使用 GitHub 账号登录（推荐）或邮箱注册

2. **创建新项目**
   - 登录后点击 "New Project"
   - 填写项目信息：
     - **Name**: `movie-website`（或你喜欢的名字）
     - **Database Password**: 设置一个强密码（**请记住这个密码！**）
     - **Region**: 选择离你最近的区域（如 `Southeast Asia (Singapore)`）
   - 点击 "Create new project"
   - 等待 1-2 分钟，项目创建完成

3. **获取 API 密钥**
   - 项目创建完成后，点击左侧菜单的 "Settings"（⚙️ 图标）
   - 点击 "API"
   - 找到以下信息并**复制保存**：
     - **Project URL**: 类似 `https://xxxxx.supabase.co`
     - **anon public key**: 类似 `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`
   - 这些密钥需要填入到代码中

### 第二步：创建数据库表

1. **打开 SQL 编辑器**
   - 在 Supabase 左侧菜单点击 "SQL Editor"
   - 点击 "New query"

2. **执行 SQL 创建表**
   - 复制 `supabase_setup.sql` 文件中的全部 SQL 代码
   - 粘贴到 SQL 编辑器中
   - 点击 "Run" 或按 `Ctrl+Enter` 执行
   - 如果看到 "Success. No rows returned" 表示成功

3. **验证表是否创建成功**
   - 点击左侧菜单的 "Table Editor"
   - 应该能看到 3 张表：`genres`、`movies`、`reviews`

4. **设置表权限（重要！）**
   - 在 "Table Editor" 中，点击每张表右侧的 "..." 菜单
   - 选择 "View Policies" 或直接进入 "Authentication" > "Policies"
   - 为每张表添加以下策略（允许公开读取和写入）：
   
   **对于 `genres` 表：**
   - 点击 "New Policy" > "Create policy from scratch"
   - Policy name: `Allow public read`
   - Allowed operation: `SELECT`
   - Target roles: `public`
   - USING expression: `true`
   - 点击 "Review" > "Save policy"
   
   - 再次点击 "New Policy"
   - Policy name: `Allow public insert`
   - Allowed operation: `INSERT`
   - Target roles: `public`
   - WITH CHECK expression: `true`
   - 点击 "Review" > "Save policy"

   **对 `movies` 和 `reviews` 表重复相同操作**

   > 💡 **提示**：如果觉得设置策略太复杂，可以暂时使用以下 SQL 快速设置（在 SQL Editor 中执行）：
   ```sql
   -- 允许公开访问所有表
   ALTER TABLE genres ENABLE ROW LEVEL SECURITY;
   ALTER TABLE movies ENABLE ROW LEVEL SECURITY;
   ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;
   
   -- 创建允许所有操作的策略
   CREATE POLICY "Allow all operations" ON genres FOR ALL USING (true) WITH CHECK (true);
   CREATE POLICY "Allow all operations" ON movies FOR ALL USING (true) WITH CHECK (true);
   CREATE POLICY "Allow all operations" ON reviews FOR ALL USING (true) WITH CHECK (true);
   ```

### 第三步：配置前端代码

1. **更新 Supabase 连接信息**
   - 打开 `app.js` 文件
   - 将第 10-11 行的 `supabaseUrl` 和 `supabaseAnonKey` 替换为你从 Supabase 获取的值
   - 同样更新 `genres.html` 和 `movie.html` 中的 Supabase 配置

2. **测试本地运行**
   - 在项目文件夹中，右键点击 `index.html`
   - 选择 "Open with" > 选择浏览器（Chrome/Edge）
   - 或者使用 VS Code 的 Live Server 插件
   - 打开浏览器控制台（F12），查看是否有错误

### 第四步：准备部署到 Netlify

1. **创建 netlify.toml 配置文件**
   - 项目根目录已有 `netlify.toml` 文件
   - 这个文件告诉 Netlify 如何部署你的网站

2. **准备部署文件**
   - 确保所有文件都已保存
   - 检查文件结构：
     ```
     movie-website/
     ├── index.html
     ├── genres.html
     ├── movie.html
     ├── app.js
     ├── style.css
     ├── netlify.toml
     └── README.md
     ```

### 第五步：部署到 Netlify

#### 方法一：通过网页拖拽部署（最简单）

1. **注册 Netlify 账号**
   - 访问 [https://www.netlify.com](https://www.netlify.com)
   - 点击 "Sign up"，使用 GitHub 账号登录（推荐）

2. **部署网站**
   - 登录后，在 Dashboard 页面找到 "Sites" 区域
   - 找到 "Add new site" > "Deploy manually"
   - 或者直接拖拽整个项目文件夹到页面上的虚线框区域
   - 等待上传和部署完成（通常 1-2 分钟）

3. **获取网站链接**
   - 部署完成后，Netlify 会生成一个随机域名，类似 `https://random-name-123.netlify.app`
   - 点击这个链接即可访问你的网站
   - 可以点击 "Site settings" > "Change site name" 修改为自定义域名

#### 方法二：通过 GitHub 部署（推荐，便于更新）

1. **创建 GitHub 仓库**
   - 访问 [https://github.com](https://github.com)
   - 登录后点击右上角 "+" > "New repository"
   - Repository name: `movie-website`
   - 选择 "Public"（免费）
   - 点击 "Create repository"

2. **上传代码到 GitHub**
   - 在本地项目文件夹打开终端（或 Git Bash）
   - 执行以下命令：
     ```bash
     git init
     git add .
     git commit -m "Initial commit"
     git branch -M main
     git remote add origin https://github.com/你的用户名/movie-website.git
     git push -u origin main
     ```
   - 如果还没有安装 Git，先下载安装：[https://git-scm.com](https://git-scm.com)

3. **连接 Netlify 到 GitHub**
   - 在 Netlify Dashboard，点击 "Add new site" > "Import an existing project"
   - 选择 "GitHub"
   - 授权 Netlify 访问你的 GitHub
   - 选择你刚创建的 `movie-website` 仓库
   - 点击 "Deploy site"
   - 部署完成后即可访问

4. **自动更新**
   - 以后每次修改代码后，只需：
     ```bash
     git add .
     git commit -m "Update website"
     git push
     ```
   - Netlify 会自动重新部署你的网站

### 第六步：测试网站功能

部署完成后，测试以下功能：

1. **首页（index.html）**
   - 查看电影列表是否正常显示
   - 点击电影卡片跳转到详情页

2. **电影详情页（movie.html）**
   - 查看电影详细信息
   - 查看评论列表
   - 尝试添加一条新评论

3. **类型管理页（genres.html）**
   - 查看现有类型列表
   - 尝试添加新类型

### 第七步：添加初始数据（可选）

如果数据库是空的，可以通过以下方式添加数据：

1. **通过 Supabase 网页界面**
   - 在 Supabase 的 "Table Editor" 中
   - 选择 `genres` 表，点击 "Insert row" 添加类型
   - 选择 `movies` 表，点击 "Insert row" 添加电影

2. **通过 SQL 脚本**
   - 在 SQL Editor 中执行 `supabase_sample_data.sql` 中的 SQL 代码
   - 这会添加一些示例数据

## 📁 项目文件说明

- `index.html` - 首页，显示所有电影列表
- `genres.html` - 类型管理页面，可以添加和管理电影类型
- `movie.html` - 电影详情页，显示电影信息和评论
- `app.js` - Supabase 客户端初始化代码
- `style.css` - 网站样式文件
- `netlify.toml` - Netlify 部署配置文件
- `supabase_setup.sql` - 数据库表创建 SQL
- `supabase_sample_data.sql` - 示例数据 SQL（可选）

## 🔧 常见问题

### 1. Supabase 连接失败
- 检查 `app.js` 中的 URL 和 Key 是否正确
- 检查浏览器控制台是否有 CORS 错误
- 确认 Supabase 项目的 API 设置中允许了你的域名

### 2. 无法读取数据
- 检查表权限（Row Level Security）是否设置正确
- 在 Supabase 的 "Authentication" > "Policies" 中检查策略

### 3. Netlify 部署失败
- 检查 `netlify.toml` 文件格式是否正确
- 确保所有 HTML 文件都在根目录
- 查看 Netlify 的部署日志了解具体错误

### 4. 网站显示空白
- 打开浏览器控制台（F12）查看错误信息
- 检查 Supabase 连接是否正常
- 确认数据库中有数据

## 📚 学习资源

- [Supabase 官方文档](https://supabase.com/docs)
- [Netlify 部署指南](https://docs.netlify.com/)
- [JavaScript 基础教程](https://developer.mozilla.org/zh-CN/docs/Web/JavaScript)

## 🎉 完成！

恭喜你完成了网站开发！现在你有了：
- ✅ 一个功能完整的电影收藏网站
- ✅ 3 个独立页面
- ✅ 3 张数据库表
- ✅ 部署在 Netlify 上的在线网站

可以开始向老师展示你的作品了！

---

**提示**：记得在提交作业时，在代码注释或 README 中说明：
- Supabase 项目链接（如果需要）
- Netlify 网站链接
- 数据库表结构说明



