#!/bin/bash

# 启动数据库、后端和前端服务的脚本

# 检查docker-compose是否安装
if ! [ -x "$(command -v docker-compose)" ]; then
  echo '错误: 需要安装docker-compose' >&2
  exit 1
fi

# 启动所有服务
echo "启动地震波监测系统..."
docker-compose up -d

# 检查服务是否启动成功
echo "检查服务状态..."
docker-compose ps

echo "地震波监测系统已启动！"
echo "前端访问地址: http://localhost"
echo "后端API地址: http://localhost:5000/api" 