# 启动脚本 - 解决PowerShell中不能使用&&命令的问题
# 用法: .\start-client.ps1 [端口号]

param(
    [int]$Port = 3000
)

Write-Host "正在启动CH32V307 Web文件管理器客户端..." -ForegroundColor Green

# 切换到客户端目录
Set-Location -Path "$PSScriptRoot\client"

# 设置环境变量，指定端口
if ($Port -ne 3000) {
    $Env:PORT = $Port
    Write-Host "将使用自定义端口: $Port" -ForegroundColor Yellow
}

# 检查是否已安装依赖
if (-not (Test-Path -Path "node_modules")) {
    Write-Host "正在安装依赖..." -ForegroundColor Cyan
    npm install
}

# 启动开发服务器
Write-Host "启动React开发服务器..." -ForegroundColor Green
npm start

# 捕获Ctrl+C信号并清理
try {
    while ($true) {
        Start-Sleep -Seconds 1
    }
} finally {
    Write-Host "关闭服务器..." -ForegroundColor Yellow
    # 清理工作
} 