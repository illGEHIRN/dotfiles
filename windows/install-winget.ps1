# INstall winget on Windows IoT LTSC Enterprise / systems without Microsoft Store
# Run in powershell as ADMINISTRARTOR!
#    powershell -ExecutionPolicy Bypass -File install-winget.ps1
# verify installation in net terminal with: winget --version

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Install-PackageProvider -Name NuGet -Force
Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery
Repair-WinGetPackageManager -AllUsers

# winget --version
