#```powershell
# --- Reset WinRM Configuration (Undo for Ansible setup) ---

# 1. Disable Basic authentication
Set-Item -Path WSMan:\localhost\Service\Auth\Basic -Value $false

# 2. Disallow unencrypted traffic
Set-Item -Path WSMan:\localhost\Service\AllowUnencrypted -Value $false

# 3. Delete the HTTP listener on port 5985 (if exists)
$listener = winrm enumerate winrm/config/listener | Where-Object { $_ -match "5985" }
if ($listener) {
    winrm delete winrm/config/Listener?Address=*+Transport=HTTP
}

winrm get winrm/config

# 4. Disable WinRM service
Stop-Service -Name WinRM -Force
Set-Service -Name WinRM -StartupType Disabled

Set-NetConnectionProfile -InterfaceAlias "Wi-Fi" -NetworkCategory Public

# 5. Display configuration summary
Write-Host "`nWinRM configuration reset to defaults!"

#```
