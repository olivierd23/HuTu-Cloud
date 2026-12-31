# 无黑框后台启动 copyparty 与 Macast
$ErrorActionPreference = 'SilentlyContinue'
$baseDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1. 启动 copyparty (使用 pythonw.exe + run_copyparty_silent.pyw 无黑框无闪窗)
$cpRunning = Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -like '*copyparty-sfx.py*' }
if (-not $cpRunning) {
    $pyw = (Get-Command pythonw -ErrorAction SilentlyContinue).Source
    if (-not $pyw) {
        $py = (Get-Command python -ErrorAction SilentlyContinue).Source
        if ($py) { $pyw = Join-Path (Split-Path $py -Parent) 'pythonw.exe' }
    }
    if ($pyw -and (Test-Path $pyw)) {
        $argStr = '"' + (Join-Path $baseDir 'run_copyparty_silent.pyw') + '"'
        Start-Process -FilePath $pyw -ArgumentList $argStr -WorkingDirectory $baseDir -WindowStyle Hidden
        Write-Host '[已启动] copyparty (后台无窗口)' -ForegroundColor Green
    } else {
        Write-Host '[错误] 未找到 pythonw.exe，请检查 Python 3.12 环境' -ForegroundColor Red
    }
} else {
    Write-Host '[跳过] copyparty 已在运行中' -ForegroundColor Yellow
}

# 2. 启动 Macast
$mcRunning = Get-Process -Name 'Macast-Windows-v0.7' -ErrorAction SilentlyContinue
if (-not $mcRunning) {
    $mcExe = Join-Path $baseDir 'Macast\Macast-Windows-v0.7.exe'
    if (Test-Path $mcExe) {
        Start-Process -FilePath $mcExe -WorkingDirectory (Split-Path $mcExe -Parent)
        Write-Host '[已启动] Macast (托盘驻留)' -ForegroundColor Green
    } else {
        Write-Host '[错误] 未找到 Macast-Windows-v0.7.exe' -ForegroundColor Red
    }
} else {
    Write-Host '[跳过] Macast 已在运行中' -ForegroundColor Yellow
}
