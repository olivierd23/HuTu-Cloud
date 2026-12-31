# 需以管理员身份运行：仅针对“专用网络 (Private)”放行虎兔网盘与客厅音箱入站规则
#Requires -RunAsAdministrator

$rules = @(
    @{
        DisplayName = '虎兔网盘 copyparty HTTP与WebDAV (TCP 3923)'
        Direction   = 'Inbound'
        Action      = 'Allow'
        Protocol    = 'TCP'
        LocalPort   = 3923
        Profile     = 'Private'
        Description = '仅在专用局域网放行 copyparty 网页、WebDAV 与 PartyUP 服务端口 3923'
    },
    @{
        DisplayName = '虎兔客厅音箱 Macast 主程序'
        Direction   = 'Inbound'
        Action      = 'Allow'
        Program     = 'C:\Apps\HuTuCloud\Macast\Macast-Windows-v0.7.exe'
        Profile     = 'Private'
        Description = '仅在专用局域网放行 Macast DLNA 音频接收端主程序'
    },
    @{
        DisplayName = '虎兔客厅音箱 DLNA SSDP发现 (UDP 1900)'
        Direction   = 'Inbound'
        Action      = 'Allow'
        Protocol    = 'UDP'
        LocalPort   = 1900
        Profile     = 'Private'
        Description = '仅在专用局域网放行 DLNA/SSDP 局域网设备发现端口 UDP 1900'
    }
)

foreach ($r in $rules) {
    Get-NetFirewallRule -DisplayName $r.DisplayName -ErrorAction SilentlyContinue | Remove-NetFirewallRule
    New-NetFirewallRule @r | Out-Null
    Write-Host ('[已创建] ' + $r.DisplayName + ' (Profile: Private)') -ForegroundColor Green
}

Write-Host ''
Write-Host '当前已生效的虎兔相关防火墙规则：' -ForegroundColor Cyan
Get-NetFirewallRule | Where-Object { $_.DisplayName -like '虎兔*' } | Select-Object DisplayName, Direction, Action, Profile, Enabled | Format-Table -AutoSize
