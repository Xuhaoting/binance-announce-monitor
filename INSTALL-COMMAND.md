# 🚀 Binance Monitor 技能 - OpenClaw 安装指令

## 📬 发送给他人的安装指令

**复制以下指令，发送给你的 OpenClaw：**

```
请帮我安装 Binance Monitor 技能：

1. 从 https://clawhub.ai/skills/binance-announce-monitor 下载技能包
2. 解压到 ~/skills/binance-announce-monitor/
3. 配置飞书通知（targetUser 使用当前用户的 open_id）
4. 启动监控服务
```

---

## 🎯 更简单的指令（推荐）

**直接发送：**

```
skill install binance-announce-monitor
```

或者：

```
clawhub install binance-announce-monitor
```

---

## 📝 完整安装指令（包含配置）

**发送以下指令：**

```
帮我安装币安监控技能，步骤：

1. 创建目录：mkdir -p ~/skills/binance-announce-monitor
2. 下载技能包：curl -L https://clawhub.ai/api/download/binance-announce-monitor -o /tmp/binance.zip
3. 解压：unzip /tmp/binance.zip -d ~/skills/binance-announce-monitor/
4. 配置：cd ~/skills/binance-announce-monitor && cp config.example.json config.json
5. 启动：./start-all.sh

安装完成后告诉我监控状态
```

---

## 🔧 自定义配置指令

**如果要修改监控频率或通知对象：**

```
安装 binance-announce-monitor 技能，并修改配置：
- 公告检查间隔：60 秒
- X 账号检查间隔：120 秒
- 通知接收者：[你的飞书 open_id]
```

---

## ✅ 验证安装指令

**安装后验证：**

```
检查 binance-announce-monitor 技能是否正常运行
```

或者：

```
查看币安监控技能的状态
```

---

## 🛑 停止/重启指令

**停止监控：**

```
停止 binance-announce-monitor 技能
```

**重启监控：**

```
重启币安监控技能
```

---

## 📊 查看日志指令

**查看运行日志：**

```
查看 binance-announce-monitor 的运行日志
```

---

## 💡 一键安装指令（最简单）

**直接复制发送：**

```
安装 binance-announce-monitor 技能，监控币安公告和 X 账号动态
```

---

## 🎯 推荐指令模板

### 给朋友/同事：

```
帮我装个币安监控技能，有公告和新动态就飞书通知我
```

### 技术向用户：

```
clawhub install binance-announce-monitor && cd skills/binance-announce-monitor && ./start-all.sh
```

### 完整配置：

```
安装 Binance Monitor 技能：
- 技能名称：binance-announce-monitor
- 版本：1.1.0
- 功能：监控币安公告 + @binance 和 @binancezh 的 X 账号动态
- 通知方式：飞书私聊
- 检查频率：公告 30 秒，X 账号 60 秒
```

---

## 📞 技能信息

- **名称**: Binance Monitor
- **Slug**: binance-announce-monitor
- **版本**: 1.1.0
- ** ClawHub 页面**: https://clawhub.ai/skills/binance-announce-monitor
- **功能**: 币安公告 + X 账号实时监控
- **通知**: 飞书即时推送

---

## ⚠️ 注意事项

1. **Node.js 要求**: 需要 Node.js >= 18.0.0
2. **飞书配置**: 需要配置 targetUser 为飞书 open_id
3. **网络要求**: 需要能访问 binance.com 和 r.jina.ai
4. **后台运行**: 建议使用 nohup 或 screen 保持运行

---

## 🎉 安装成功标志

- ✅ 技能文件位于 `~/skills/binance-announce-monitor/`
- ✅ 两个监控进程运行中（公告 + X 账号）
- ✅ 日志显示正常检查
- ✅ 有新公告/动态时收到飞书通知

---

**最后更新**: 2026-03-13  
**技能版本**: v1.1.0
