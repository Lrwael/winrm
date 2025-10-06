#```powershell
# --- One-shot WinRM Configuration Script for Ansible ---

# 1. Set network profile to Private if needed (adjust InterfaceAlias if necessary)
Set-NetConnectionProfile -InterfaceAlias "Wi-Fi" -NetworkCategory Private

winrm quickconfig -force

# 2. Allow unencrypted traffic
Set-Item -Path WSMan:\localhost\Service\AllowUnencrypted -Value $true

# 3. Enable Basic authentication
Set-Item -Path WSMan:\localhost\Service\Auth\Basic -Value $true

# 4. Enable WinRM service
Restart-Service -Name WinRM

# 5. Create HTTP listener on port 5985 (ignore if already exists)
$listener = winrm enumerate winrm/config/listener | Where-Object { $_ -match "5985" }
if (-not $listener) {
    winrm create winrm/config/Listener?Address=*+Transport=HTTP
}

# 7. Display configuration summary
Write-Host "`nWinRM configuration completed!"
winrm get winrm/config
winrm enumerate winrm/config/listener
#```
