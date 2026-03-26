#!/usr/bin/expect -f

set timeout 60
set server_host "121.196.205.136"
set server_user "openclaw"
set server_password "Nayou88??88"
set server_path "/data/star-office-ui"
set local_path "/Users/nayou/.openclaw/workspace/Star-Office-UI"

puts "🚀 开始部署 Star-Office-UI 昨日小记排版修复..."

# 同步 index.html
puts "📤 同步 index.html..."
spawn scp -o StrictHostKeyChecking=no ${local_path}/frontend/index.html ${server_user}@${server_host}:${server_path}/frontend/index.html
expect {
    "password:" { send "${server_password}\r"; expect eof }
}

# 重启服务
puts "🔄 重启服务..."
spawn ssh -o StrictHostKeyChecking=no ${server_user}@${server_host}
expect {
    "password:" { send "${server_password}\r" }
}
expect "$ "
send "cd ${server_path}\r"
expect "$ "
send "pm2 restart star-office-ui 2>/dev/null || echo 'PM2 未运行'\r"
sleep 2
expect "$ "
send "echo \"✅ 服务已重启\"\r"
expect "$ "
send "exit\r"
expect eof

puts ""
puts "✅ 部署完成！"
puts "🌐 访问地址：http://${server_host}:20101"
puts ""
puts "📋 修复内容："
puts "  • 昨日小记面板改为横向布局"
puts "  • 日期和内容使用 padding 定位"
puts "  • 移除 absolute 偏移导致的排版漂移"
