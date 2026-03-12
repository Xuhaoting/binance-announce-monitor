# 📦 发布到 ClawHub 指南

## 前置准备

1. **ClawHub 账号**
   - 访问 https://clawhub.com 注册账号
   - 获取 API Token

2. **登录 ClawHub CLI**

```bash
clawhub login
```

按提示输入你的 API Token。

---

## 发布技能

### 方式 1：使用发布命令

```bash
cd /root/.openclaw/workspace/skills/binance-announce-monitor

clawhub publish . \
  --slug binance-announce-monitor \
  --name "Binance Monitor" \
  --version 1.1.0 \
  --changelog "Add X (Twitter) account monitoring for @binance and @binancezh"
```

### 方式 2：简化命令

```bash
cd /root/.openclaw/workspace/skills
clawhub publish binance-announce-monitor
```

---

## 发布后别人如何安装

### 直接安装命令

```bash
# 方式 1: 使用 clawhub CLI
clawhub install binance-announce-monitor

# 方式 2: 通过 OpenClaw 会话（如果配置了 skill 命令）
skill install binance-announce-monitor

# 方式 3: 指定版本
clawhub install binance-announce-monitor --version 1.1.0
```

### 安装后的文件位置

```
~/skills/binance-announce-monitor/
├── monitor.js
├── x-monitor.js
├── start-all.sh
├── README.md
└── ...
```

### 启动监控

```bash
cd ~/skills/binance-announce-monitor
./start-all.sh
```

---

## 更新技能

当你修改了技能后，可以发布新版本：

```bash
# 修改版本号 (package.json)
# 1.1.0 -> 1.2.0

# 提交 git
git add -A
git commit -m "feat: new feature"
git tag v1.2.0
git push --tags

# 发布到 ClawHub
clawhub publish . --version 1.2.0
```

别人更新技能：

```bash
clawhub update binance-announce-monitor
```

---

## 注意事项

1. **版本号**
   - 遵循语义化版本：主版本。次版本。补丁版本
   - 例如：1.1.0, 1.2.0, 2.0.0

2. **CHANGELOG**
   - 建议创建 CHANGELOG.md 文件记录更新内容
   - 发布时提供简短的更新说明

3. **许可证**
   - 已包含 MIT License (LICENSE 文件)
   - 确保你有权利发布所有代码

4. **依赖**
   - 确保 package.json 中列出所有依赖
   - 本技能无外部 npm 依赖（仅使用 Node.js 原生模块）

---

## 发布后的安装说明（给别人用）

### 安装

```bash
clawhub install binance-announce-monitor
```

### 配置

```bash
cd skills/binance-announce-monitor
cp config.example.json config.json
# 编辑 config.json，修改 targetUser 为你的飞书 open_id
```

### 启动

```bash
./start-all.sh
```

### 后台运行

```bash
nohup ./start-all.sh > monitor.log 2>&1 &
```

---

## 当前状态

✅ 技能文件已准备就绪
✅ README.md 文档完整
✅ LICENSE 文件已添加
✅ package.json 配置正确
⏳ 等待发布到 ClawHub

---

## 下一步

1. 运行 `clawhub login` 登录 ClawHub
2. 运行 `clawhub publish ./binance-announce-monitor --slug binance-announce-monitor --name "Binance Monitor" --version 1.1.0`
3. 发布成功后，别人就可以用 `clawhub install binance-announce-monitor` 安装了！
