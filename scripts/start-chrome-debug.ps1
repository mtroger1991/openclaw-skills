# start-chrome-debug.ps1
# 启动 Chrome 调试模式

param(
    [int]$Port = 9222,
    [string]$ProfileDir = "$env:USERPROFILE\chrome-debug-profile"
)

Write-Host "Starting Chrome with debugging port $Port..." -ForegroundColor Cyan

# 检查 Chrome 路径
$chromePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"
if (-not (Test-Path $chromePath)) {
    $chromePath = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
}

if (-not (Test-Path $chromePath)) {
    Write-Error "Chrome not found!"
    exit 1
}

# 创建配置目录
if (-not (Test-Path $ProfileDir)) {
    New-Item -ItemType Directory -Path $ProfileDir -Force | Out-Null
    Write-Host "Created profile directory: $ProfileDir" -ForegroundColor Green
}

# 关闭现有 Chrome 进程
$chromeProcesses = Get-Process chrome -ErrorAction SilentlyContinue
if ($chromeProcesses) {
    Write-Host "Closing existing Chrome processes..." -ForegroundColor Yellow
    Stop-Process -Name chrome -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
}

# 启动 Chrome
Start-Process $chromePath -ArgumentList "--remote-debugging-port=$Port", "--user-data-dir=$ProfileDir"

# 等待端口监听
$maxWait = 10
$waited = 0
while ($waited -lt $maxWait) {
    Start-Sleep -Seconds 1
    $port = netstat -ano | Select-String ":$Port" | Select-String "LISTENING"
    if ($port) {
        Write-Host "Chrome debugging port $Port is ready!" -ForegroundColor Green
        
        # 测试连接
        try {
            $response = Invoke-WebRequest -Uri "http://127.0.0.1:$Port/json" -UseBasicParsing -TimeoutSec 5
            Write-Host "DevTools Protocol is responding!" -ForegroundColor Green
            return
        } catch {
            Write-Warning "Port is open but DevTools not ready yet..."
        }
    }
    $waited++
}

Write-Error "Failed to start Chrome debugging port within $maxWait seconds"
