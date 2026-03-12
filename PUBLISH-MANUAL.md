# 🚀 手动发布到 ClawHub 指南

由于当前 ClawHub CLI 与 Node.js v18 兼容性问题，需要使用以下方式发布：

---

## 方式 1：使用 Node.js 22+ 环境

### 安装 Node.js 22

```bash
# 使用 nvm 安装 Node.js 22
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install 22
nvm use 22

# 验证版本
node -v  # 应该显示 v22.x.x
```

### 登录并发布

```bash
# 登录 ClawHub
clawhub login

# 发布技能
cd /root/.openclaw/workspace/skills
clawhub publish binance-announce-monitor \
  --slug binance-announce-monitor \
  --name "Binance Monitor" \
  --version 1.1.0 \
  --changelog "Add X (Twitter) account monitoring for @binance and @binancezh"
```

---

## 方式 2：通过 ClawHub 网站发布

1. 访问 https://clawhub.com
2. 登录你的账号
3. 点击 "Publish Skill" 或 "创建新技能"
4. 填写信息：
   - **Name**: Binance Monitor
   - **Slug**: binance-announce-monitor
   - **Version**: 1.1.0
   - **Description**: 币安公告 + X 账号实时监控技能
   - **Category**: Finance / Monitoring
5. 上传文件：
   - 打包技能文件夹为 ZIP
   - 上传 `binance-announce-monitor.zip`
6. 提交审核

---

## 方式 3：使用 GitHub Actions 自动发布

创建 `.github/workflows/publish.yml`：

```yaml
name: Publish to ClawHub

on:
  release:
    types: [created]

jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js 22
        uses: actions/setup-node@v3
        with:
          node-version: '22'
      
      - name: Install ClawHub CLI
        run: npm i -g clawhub
      
      - name: Login to ClawHub
        run: clawhub login --token ${{ secrets.CLAWHUB_TOKEN }}
      
      - name: Publish Skill
        run: |
          cd skills/binance-announce-monitor
          clawhub publish . \
            --slug binance-announce-monitor \
            --name "Binance Monitor" \
            --version ${{ github.event.release.tag_name }}
```

---

## 发布后的安装命令

发布成功后，别人可以通过以下命令安装：

```bash
# 方式 1: 使用 clawhub CLI
clawhub install binance-announce-monitor

# 方式 2: 通过 OpenClaw 会话
skill install binance-announce-monitor

# 方式 3: 指定版本
clawhub install binance-announce-monitor --version 1.1.0
```

---

## 当前准备状态

✅ 所有文件已就绪
✅ package.json 配置正确
✅ README.md 文档完整
✅ LICENSE 文件已添加
✅ Git 仓库已初始化
⏳ 等待发布到 ClawHub

---

## 推荐方案

**最简单的方式：**

1. 在本地电脑安装 Node.js 22+
2. 运行 `npm i -g clawhub`
3. 运行 `clawhub login`
4. 运行 `clawhub publish ./binance-announce-monitor --slug binance-announce-monitor --name "Binance Monitor" --version 1.1.0`

或者使用 ClawHub 网站手动上传 ZIP 文件。
