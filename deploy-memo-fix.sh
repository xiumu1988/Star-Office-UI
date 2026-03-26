#!/bin/bash

# Star-Office-UI 昨日小记排版修复部署
SERVER_HOST="121.196.205.136"
SERVER_USER="openclaw"
SERVER_PASSWORD="Nayou88??88"

echo "🚀 开始部署 Star-Office-UI 昨日小记排版修复..."

# 使用 sshpass 同步文件
sshpass -p "$SERVER_PASSWORD" scp -o StrictHostKeyChecking=no \
    /Users/nayou/.openclaw/workspace/Star-Office-UI/frontend/index.html \
    ${SERVER_USER}@${SERVER_HOST}:/data/star-office-ui/frontend/index.html

echo "✅ 文件已同步"

# 重启服务
sshpass -p "$SERVER_PASSWORD" ssh -o StrictHostKeyChecking=no ${SERVER_USER}@${SERVER_HOST} << 'EOF'
cd /data/star-office-ui
pm2 restart star-office-ui 2>/dev/null || echo "PM2 未运行"
echo "✅ 服务已重启"
EOF

echo ""
echo "✅ 部署完成！"
echo "🌐 访问地址：http://121.196.205.136:20101"
echo ""
echo "📋 修复内容："
echo "  • 昨日小记面板改为横向布局"
echo "  • 日期和内容使用 padding 定位"
echo "  • 移除 absolute 偏移导致的排版漂移"
