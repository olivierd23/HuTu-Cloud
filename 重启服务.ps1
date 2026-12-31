# 重启 copyparty 与 Macast
$baseDir = Split-Path -Parent $MyInvocation.MyCommand.Path
& (Join-Path $baseDir '停止服务.ps1')
Start-Sleep -Seconds 2
& (Join-Path $baseDir '启动服务.ps1')
