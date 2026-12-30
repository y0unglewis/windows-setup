$adv = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
$search = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search"

# Hiện đuôi file trong File Explorer & mở mặc định vào This PC
Set-ItemProperty -Path $adv -Name "HideFileExt" -Value 0
Set-ItemProperty -Path $adv -Name "LaunchTo" -Value 1

# Dọn Taskbar: tắt badge, tắt nhấp nháy, tắt Task View, tắt Widgets, ẩn ô Search
Set-ItemProperty -Path $adv -Name "TaskbarBadges" -Value 0
Set-ItemProperty -Path $adv -Name "TaskbarFlashing" -Value 0
Set-ItemProperty -Path $adv -Name "ShowTaskViewButton" -Value 0
Set-ItemProperty -Path $adv -Name "TaskbarDa" -Value 0
Set-ItemProperty -Path $search -Name "SearchboxTaskbarMode" -Value 0

# Khởi động lại Explorer để áp dụng ngay
Stop-Process -Name explorer -Force
Start-Process explorer