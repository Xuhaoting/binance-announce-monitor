# 🧪 安装测试指南

## 测试技能是否可以通过 ClawHub 安装

---

## ✅ 验证步骤

### 步骤 1：访问 ClawHub 页面

打开浏览器访问：
**https://clawhub.ai/skills/binance-announce-monitor**

如果能正常打开页面，说明技能已成功发布到 ClawHub！

---

### 步骤 2：使用 CLI 搜索技能

在终端中运行：

```bash
# 确保使用 Node.js 22+
node -v  # 应该显示 v22.x.x 或更高

# 搜索技能
clawhub search binance-announce-monitor
```

**预期输出：**
```
🔍 Searching ClawHub registry...

✅ Found: binance-announce-monitor
   Name: Binance Monitor
   Version: 1.1.0
   Description: 币安公告 + X 账号实时监控技能
   Author: OpenClaw Community
```

---

### 步骤 3：安装技能

运行安装命令：

```bash
clawhub install binance-announce-monitor
```

**预期输出：**
```
📦 Installing binance-announce-monitor...
✅ Downloaded: binance-announce-monitor v1.1.0
📁 Installed to: /path/to/skills/binance-announce-monitor
```

---

### 步骤 4：验证安装

```bash
# 进入技能目录
cd skills/binance-announce-monitor

# 查看文件
ls -la
```

**应该包含以下文件：**
- ✅ `monitor.js` - 公告监控脚本
- ✅ `x-monitor.js` - X 账号监控脚本
- ✅ `start-all.sh` - 一键启动脚本
- ✅ `README.md` - 完整文档
- ✅ `package.json` - 项目配置
- ✅ `config.example.json` - 配置示例

---

### 步骤 5：启动测试

```bash
# 配置（修改 targetUser 为你的飞书 open_id）
cp config.example.json config.json

# 启动监控
./start-all.sh
```

**预期输出：**
```
🚀 Binance Monitor - 完整监控启动
================================
✅ Node.js: v22.x.x

启动公告监控...
✅ 公告监控 PID: 12345
启动 X 账号监控...
✅ X 账号监控 PID: 12346

监控已全部启动：
- 公告监控：12345
- X 账号监控：12346
```

---

## 🎯 完整安装测试命令（一键执行）

```bash
# 1. 搜索
clawhub search binance-announce-monitor

# 2. 安装
clawhub install binance-announce-monitor

# 3. 进入目录
cd skills/binance-announce-monitor

# 4. 配置
cp config.example.json config.json
# 编辑 config.json，修改 targetUser

# 5. 启动
./start-all.sh
```

---

## ⚠️ 常见问题

### 问题 1：`clawhub` 命令未找到

**解决：**
```bash
npm install -g clawhub
```

### 问题 2：Node.js 版本过低

**错误信息：**
```
SyntaxError: Unexpected token 'with'
```

**解决：**
```bash
# 使用 nvm 升级 Node.js
nvm install 22
nvm use 22
```

### 问题 3：权限错误

**错误信息：**
```
EACCES: permission denied
```

**解决：**
```bash
# macOS/Linux
sudo npm install -g clawhub

# 或使用 nvm（推荐）
nvm install 22
nvm use 22
npm install -g clawhub
```

### 问题 4：技能未找到

**错误信息：**
```
❌ Skill not found: binance-announce-monitor
```

**解决：**
1. 确认技能已在 ClawHub 网站发布成功
2. 访问 https://clawhub.ai/skills/binance-announce-monitor 验证
3. 等待几分钟让 CDN 缓存更新

---

## 📝 测试报告模板

如果你帮测试，请提供以下信息：

```
✅ 测试结果：成功 / 失败

📋 环境信息：
- Node.js 版本：v__
- 操作系统：___
- ClawHub CLI 版本：___

🔍 搜索测试：
- 命令：clawhub search binance-announce-monitor
- 结果：成功找到 / 未找到

📦 安装测试：
- 命令：clawhub install binance-announce-monitor
- 安装位置：___
- 耗时：___秒

🚀 启动测试：
- 命令：./start-all.sh
- 结果：成功启动 / 失败

📬 通知测试：
- 是否收到测试通知：是 / 否
- 通知渠道：飞书 / 其他
```

---

## 🎉 成功标志

如果以下所有步骤都成功，说明技能可以正常安装：

- ✅ ClawHub 页面可访问
- ✅ `clawhub search` 能找到技能
- ✅ `clawhub install` 能下载安装
- ✅ 文件完整无缺失
- ✅ `./start-all.sh` 能启动监控

---

## 📞 反馈问题

如果测试中遇到任何问题，请提供：
1. 完整的错误信息
2. Node.js 版本
3. 操作系统信息
4. 执行的命令

---

**技能页面：** https://clawhub.ai/skills/binance-announce-monitor  
**GitHub:** https://github.com/your-repo/binance-announce-monitor
