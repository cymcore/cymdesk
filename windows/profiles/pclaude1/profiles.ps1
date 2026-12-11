$init__pclaude1__sysadmin = @{
    100 = { Set-StaticIpAddress -JsonFile "C:\Windows\Setup\Scripts\ansible_host_config.json" }
    120 = { Set-DnsServerAddresses -JsonFile "C:\Windows\Setup\Scripts\ansible_host_config.json" }
    140 = { Set-RdpOn }
    141 = { Set-RdpFirewallRuleAllowIp -JsonFile "C:\Windows\Setup\Scripts\ansible_host_config.json" -ResetAllowedRemoteAddresses}
    160 = { New-LocalSmbShare -DirPath "C:\xfer" -ShareName "xfer" }
    190 = { Set-AutoLogonCountFix }
    300 = { Set-InitialWingetEnvironment }
    301 = { Install-WingetApp -Id git.git -CustomArgs "--scope machine" }
    302 = { Install-WingetApp -Id Microsoft.PowerShell -CustomArgs "--source winget" }
    310 = { Install-WindowsOpenSSHServer }
    311 = { Set-SshFirewallRuleAllowIp -JsonFile "C:\Windows\Setup\Scripts\ansible_host_config.json" -ResetAllowedRemoteAddresses}
    312 = { Set-NetFirewallRule -Name OpenSSH-Server-In-TCP -Profile Any }
    313 = { Add-AuthorizedKey -PublicKeyFile "C:\Windows\Setup\Scripts\id_ed25519.pub"}
    920 = { powershell.exe -executionpolicy bypass -file $env:AUTOWINPATH\winauto.ps1 -action trigger ; powershell.exe -executionpolicy bypass -command "Start-Sleep -Seconds 10" }
    930 = { Install-MsiPackage -MsiPath "C:\Windows\Setup\Scripts\qemu-ga-x86_64.msi" -WingetDetectionString "qemu guest agent" }
    990 = { Restart-Computer -Force }
}

$pclaude1__sysadmin = @{
    100 = { if (!(Test-IsAdmin)) { Throw "Must run with elevated privs" } }
    110 = { Set-LocalUserEnableAndPassword -UserName "sysadmin" }
    200 = { New-LocalUserWithRandomPassword -UserName "cymcore.claude" -UserDescription "Claude Ai" }
    201 = { Set-LocalUserEnableAndPassword -UserName "cymcore.claude" }
    205 = { Add-LocalGroupMember -Group "Remote Desktop Users" -Member "cymcore.claude" -ErrorAction SilentlyContinue }
    300 = { Install-WingetApp -Id microsoft.visualstudiocode -CustomArgs "--override ""/VERYSILENT /SP- /MERGETASKS='!runcode,!desktopicon,addcontextmenufiles,addcontextmenufolders,associatewithfiles,addtopath\'""" }
    310 = { Set-ExecutionPolicy -Scope LocalMachine -ExecutionPolicy RemoteSigned }
}

${pclaude1__cymcore.claude} = @{
    220 = { Add-InitialGitConfig -UserName "cymcore.claude" -UserEmail "cymcore.claude@outlook.com" }
    300 = { Install-WingetApp -Id microsoft.visualstudiocode -CustomArgs "--override ""/VERYSILENT /SP- /MERGETASKS='!runcode,!desktopicon,addcontextmenufiles,addcontextmenufolders,associatewithfiles,addtopath\'""" }
    310 = { Install-WingetApp -Id Microsoft.Coreutils }
    380 = { Install-WingetApp -Id Anaconda.Miniconda3 ; Set-Location -Path C:\Users\$env:username\miniconda3\condabin; ./conda init }
    390 = { Install-WingetApp -Id Anthropic.Claude }
    600 = { Set-WindowsSystemAndAppDarkMode ; Set-WindowsFileExplorerHideFileExtensions -HideFileNameExtensions $false ; Set-WindowsFileExplorerShowHiddenItems -ShowHiddenItems $true }
}
