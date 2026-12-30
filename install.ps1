# Danh sách app cài qua Winget (thêm hoặc bớt tùy nhu cầu của bạn)
$apps = @(
    "Microsoft.PowerToys",
    "RamenSoftware.Windhawk",
    "Nilesoft.Shell",
    "Microsoft.VisualStudioCode",
    "voidtools.Everything",
    "File-New-Project.EarTrumpet"
)

foreach ($app in $apps) {
    Write-Host "Installing $app..." -ForegroundColor Cyan
    winget install --id $app -e --accept-source-agreements --accept-package-agreements
}

# Cài lại toàn bộ VS Code extensions nếu có file
if (Test-Path ".\configs\vscode\extensions.txt") {
    Get-Content ".\configs\vscode\extensions.txt" | ForEach-Object {
        code --install-extension $_
    }
}

# Copy lại VS Code settings.json
if (Test-Path ".\configs\vscode\settings.json") {
    Copy-Item ".\configs\vscode\settings.json" "$env:APPDATA\Code\User\settings.json" -Force
}

Write-Host "Done! Restore them PowerToys (.ptb) va Windhawk JSON la xong." -ForegroundColor Green