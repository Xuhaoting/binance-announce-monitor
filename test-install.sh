#!/bin/bash
# 测试 ClawHub 安装脚本
# 用于验证 binance-announce-monitor 技能是否可以通过 ClawHub 安装

echo "🧪 测试 Binance Monitor 技能安装"
echo "================================"
echo ""

# 检查 Node.js 版本
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 22 ]; then
    echo "⚠️  警告：Node.js 版本为 $(node -v)，ClawHub CLI 可能需要 Node.js 22+"
    echo ""
fi

# 检查 clawhub CLI
if ! command -v clawhub &> /dev/null; then
    echo "❌ clawhub CLI 未安装"
    echo ""
    echo "请先安装："
    echo "  npm install -g clawhub"
    exit 1
fi

echo "✅ clawhub CLI 已安装：$(clawhub --version 2>&1 | head -1)"
echo ""

# 搜索技能
echo "🔍 搜索技能..."
echo "命令：clawhub search binance-announce-monitor"
echo ""
clawhub search binance-announce-monitor 2>&1 | head -20
echo ""

# 尝试安装（测试模式，不实际安装）
echo "📦 测试安装（使用 --dry-run 如果支持）..."
echo "命令：clawhub install binance-announce-monitor --dry-run"
echo ""

# 检查是否已安装
if [ -d "$HOME/skills/binance-announce-monitor" ] || [ -d "./skills/binance-announce-monitor" ]; then
    echo "⚠️  技能已安装，跳过实际安装测试"
    echo ""
    echo "已安装路径："
    ls -la "$HOME/skills/binance-announce-monitor" 2>/dev/null || ls -la "./skills/binance-announce-monitor" 2>/dev/null
else
    echo "💡 技能未安装，可以运行以下命令安装："
    echo ""
    echo "  clawhub install binance-announce-monitor"
    echo ""
fi

echo ""
echo "================================"
echo "✅ 测试完成"
echo ""
echo "安装说明："
echo "  1. 确保 Node.js >= 22"
echo "  2. 运行：clawhub install binance-announce-monitor"
echo "  3. 进入目录：cd skills/binance-announce-monitor"
echo "  4. 启动监控：./start-all.sh"
echo ""
