# 安全停止 copyparty 与 Macast（不触碰 SoundKeeper 或其他 Python 进程）
$ErrorActionPreference = 'SilentlyContinue'

$cpProcs = Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -like '*copyparty-sfx.py*' -or $_.CommandLine -like '*run_copyparty_silent.pyw*' }
if ($cpProcs) {
    foreach ($p in $cpProcs) {
        Stop-Process -Id $p.ProcessId -Force
    }
    Write-Host '[已停止] copyparty' -ForegroundColor Green
} else {
    Write-Host '[提示] copyparty 未在运行' -ForegroundColor Yellow
}

$mcProcs = Get-Process -Name 'Macast-Windows-v0.7' -ErrorAction SilentlyContinue
if ($mcProcs) {
    $mcProcs | Stop-Process -Force
    Write-Host '[已停止] Macast' -ForegroundColor Green
} else {
    Write-Host '[提示] Macast 未在运行' -ForegroundColor Yellow
}

# 清理 Macast 拉起的 mpv 子进程
$mpvProcs = Get-CimInstance Win32_Process -Filter "Name = 'mpv.exe'" | Where-Object { $_.ExecutablePath -like '*_MEI*' }
if ($mpvProcs) {
    foreach ($p in $mpvProcs) { Stop-Process -Id $p.ProcessId -Force }
}
