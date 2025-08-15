#!/bin/bash

# 停止数据库、后端和前端服务的脚本

# 检查docker-compose是否安装
if ! [ -x "$(command -v docker-compose)" ]; then
  echo '错误: 需要安装docker-compose' >&2
  exit 1
fi

# 停止所有服务
echo "停止地震波监测系统..."
docker-compose down

echo "地震波监测系统已停止！" 