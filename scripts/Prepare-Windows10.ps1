#Requires -RunAsAdministrator
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

Write-Host "Windows sürümü denetleniyor..." -ForegroundColor Cyan
$edition = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').EditionID
$rdpCapable = $edition -match 'Professional|Enterprise|Education|Server'

if (-not $rdpCapable) {
    Write-Warning "Bu Windows sürümü ($edition) gelen RDP bağlantılarını desteklemiyor. Windows 10 Home ise Pro/Enterprise/Education gerekir."
    Write-Host "Chrome Remote Desktop yine kullanılabilir: https://remotedesktop.google.com/access"
    exit 0
}

Write-Host "Uzak Masaüstü etkinleştiriliyor..." -ForegroundColor Cyan
Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Value 0
Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp' -Name UserAuthentication -Value 1

Write-Host "RDP güvenlik duvarı kuralları Tailscale ağıyla sınırlandırılıyor..." -ForegroundColor Cyan
$rules = Get-NetFirewallRule -DisplayGroup 'Remote Desktop' -ErrorAction SilentlyContinue
if ($rules) {
    $rules | Set-NetFirewallRule -Enabled True -Profile Any
    $rules | Get-NetFirewallAddressFilter | Set-NetFirewallAddressFilter -RemoteAddress '100.64.0.0/10'
} else {
    New-NetFirewallRule -DisplayName 'RDP over Tailscale only (TCP)' -Direction Inbound -Protocol TCP -LocalPort 3389 -Action Allow -Profile Any -RemoteAddress '100.64.0.0/10' | Out-Null
    New-NetFirewallRule -DisplayName 'RDP over Tailscale only (UDP)' -Direction Inbound -Protocol UDP -LocalPort 3389 -Action Allow -Profile Any -RemoteAddress '100.64.0.0/10' | Out-Null
}

Write-Host ""
Write-Host "Temel RDP ayarları tamamlandı." -ForegroundColor Green
Write-Host "1) Tailscale'i https://tailscale.com/download/windows adresinden kurun."
Write-Host "2) Tailscale'de oturum açın; telefonunuzda da aynı tailnet'i kullanın."
Write-Host "3) Windows makinenin Tailscale IP adresini bulun."
Write-Host "4) Telefonda Microsoft Remote Desktop / Windows App ile bu IP'ye bağlanın."
Write-Host "5) Tarayıcı erişimi için https://remotedesktop.google.com/access adresinden Chrome Remote Desktop kurulumunu tamamlayın."
Write-Host "Not: TCP 3389 portunu modem/router üzerinde internete yönlendirmeyin."
