# Windows 11 Setup & Dotfiles

---

## Cấu trúc thư mục

```text
windows-setup/
├── README.md                  # Tài liệu & checklist thiết lập tay
├── install.ps1                # Script cài app (WinGet) & VS Code extensions
├── tweaks.ps1                 # Script tinh chỉnh nhanh Taskbar & File Explorer
└── configs/
    ├── powertoys/             # File backup .ptb từ PowerToys
    ├── vscode/
    │   ├── settings.json      # Cấu hình giao diện VS Code
    │   └── extensions.txt     # Danh sách extensions
    ├── windhawk/
    │   └── taskbar-styler.json
    └── nilesoft-shell/
        ├── shell.nss
        └── theme.nss
```

---

## 1. Khởi tạo nhanh trên máy mới

Mở **Windows Terminal** với quyền **Administrator** và chạy lần lượt:

```powershell
# 1. Tạo điểm khôi phục hệ thống trước khi tinh chỉnh (khuyên dùng)
# Mở Start -> tìm "Create a restore point" -> bật cho ổ C: -> Create

# 2. Clone repo
git clone [https://github.com/](https://github.com/)<username>/windows-setup.git
cd windows-setup

# 3. Cho phép chạy script PowerShell tạm thời trong phiên hiện tại
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

# 4. Cài đặt toàn bộ app & VS Code extensions
.\install.ps1

# 5. Áp dụng các tinh chỉnh Registry cơ bản (Taskbar + File Explorer)
.\tweaks.ps1
```

---

## 2. Khôi phục cấu hình các công cụ giao diện & tiện ích

### PowerToys
- [ ] Mở **PowerToys → General**: bật **Run at startup**, **Always run as administrator**, chọn theme **Dark**.
- [ ] Vào **General → Backup & restore**: chọn thư mục `configs/powertoys/` → bấm **Restore** để nạp lại toàn bộ công tắc và phím tắt.
- [ ] Kiểm tra nhanh danh sách tiện ích đang bật:
  - **Bật:** `Advanced Paste`, `Always On Top`, `Color Picker`, `Command Palette`, `FancyZones`, `File Locksmith`, `Image Resizer`, `Peek`, `PowerRename`, `Text Extractor`, `Workspaces`.
  - **Tắt:** `Find My Mouse`, `Mouse Highlighter`, `Shortcut Guide`, `PowerToys Run` (đã có Command Palette thay thế).
- [ ] **Ghi chú Text Extractor:** Đã đổi phím tắt sang `___` (thay cho `Win + Shift + T` để tránh xung đột phím hệ thống). Nếu OCR tiếng Việt bị lỗi dấu, vào **Windows Settings → Time & language → Language & region** thêm gói ngôn ngữ Tiếng Việt.

### Windhawk (`Windows 11 Taskbar Styler`)
- [ ] Mở **Windhawk → Explore**, cài mod **Windows 11 Taskbar Styler**.
- [ ] Vào tab **Advanced** của mod → dán nội dung từ `configs/windhawk/taskbar-styler.json` vào mục **Mod settings** → **Save**.
- [ ] *(Tùy chọn)* Cài thêm mod phụ nếu cần: `Taskbar Volume Control`, `Taskbar Clock Customization`.

### Nilesoft Shell
- [ ] *(Nếu từng chỉnh Registry về menu chuột phải Win 10)* Chạy lệnh gỡ trước để tránh đè giao diện:
  ```powershell
  reg.exe delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f
  taskkill /f /im explorer.exe ; start explorer.exe
  ```
- [ ] Copy đè cấu hình giao diện menu chuột phải (Terminal quyền Admin):
  ```powershell
  Copy-Item ".\configs\nilesoft-shell\shell.nss" "C:\Program Files\Nilesoft Shell\" -Force
  Copy-Item ".\configs\nilesoft-shell\theme.nss" "C:\Program Files\Nilesoft Shell\imports\" -Force
  ```
- [ ] Giữ `Ctrl` + chuột phải ngoài Desktop → chọn **Restart Explorer** để áp dụng. *(Mẹo: giữ `Ctrl` khi chuột phải để mở tạm menu gốc Windows).*

### VS Code & Windows Terminal
- [ ] Đăng nhập GitHub trong VS Code để bật **Settings Sync** (hoặc dùng `configs/vscode/settings.json` và `extensions.txt` đã tự cài qua `install.ps1`).
- [ ] Theme ưu tiên: `Catppuccin` / `Tokyo Night` / `Rosé Pine` / `Vesper` / `GitHub Dark Dimmed`.
- [ ] Icon & Font: `Symbols` (hoặc `Material Icon Theme`) + font `JetBrains Mono` / `Geist Mono`.
- [ ] *(Tùy chọn)* Cài thêm **Oh My Posh** và bật gợi ý lệnh **PSReadLine** cho Windows Terminal.

---

## 3. Checklist thiết lập tay trên Windows Settings

### Taskbar & Giao diện
- [ ] **Settings → Personalization → Taskbar**:
  - **Taskbar items:** Search (`Hide` hoặc `Search icon only`), tắt `Task view`, tắt `Widgets`.
  - **Other system tray icons:** Ẩn các icon ít dùng vào menu `^`.
  - **Taskbar behaviors:**
    - Tắt `Show badges on taskbar apps` & `Show flashing on taskbar apps`.
    - Tắt `Share any window from my taskbar` (nếu không dùng Microsoft Teams).
    - Bật `Select the far corner of the taskbar to show the desktop`.
    - `Combine taskbar buttons and hide labels`: **Always**.
    - Kích thước taskbar: **Small**.
- [ ] **File Explorer**: Bật `View → Show → File name extensions`; vào `Options` đặt mở mặc định là **This PC** và bỏ chọn 2 ô hiển thị file/folder gần đây.
- [ ] **Settings → Personalization → Start**: Chọn bố cục **More pins**, tắt `Show recommendations for tips, shortcuts, new apps, and more`.
- [ ] **Settings → System → Clipboard**: Bật **Clipboard history** (`Win + V`).
- [ ] **Settings → System → Display → Night light**: Hẹn giờ lọc ánh sáng xanh buổi tối.
- [ ] **Settings → Accessibility → Visual effects**: Tùy chỉnh tắt `Transparency effects` / `Animation effects` nếu muốn tối đa độ mượt và pin.

### Thông báo & Tập trung (Do Not Disturb)
- [ ] **Settings → System → Notifications → Turn on do not disturb automatically**:
  - Bật `When duplicating your display (priority notification banners are also hidden)`.
  - Bật `When using an app in full-screen mode (priority notification banners are also hidden)`.
  - *(Lưu ý khi share màn hình qua Meet/Zoom/Discord: bấm `Win + N` rồi bật nhanh biểu tượng chuông **Do not disturb**).*
- [ ] **Notifications → Additional settings**: Bỏ chọn cả 3 ô gợi ý mẹo vặt của Microsoft.
- [ ] **Settings → Privacy & security → General**: Tắt cả 4 công tắc quảng cáo/theo dõi.
- [ ] **Settings → Privacy & security → Search permissions**: Tắt `Show search highlights`.

### Hiệu năng, Developer & Phần cứng
- [ ] **Settings → System → For developers**:
  - Bật **End task** (tắt nóng app trực tiếp khi chuột phải trên taskbar).
  - Đặt mục **Terminal** mặc định là **Windows Terminal**.
- [ ] **Settings → Apps → Startup** (hoặc Task Manager): Tắt các app không cần khởi động cùng máy.
- [ ] **Settings → System → Storage → Storage Sense**: Bật tự động dọn file tạm & Recycle Bin định kỳ.
- [ ] **Settings → Apps → Installed apps**: Chuyển *Background apps permissions* sang **Never** cho các app mặc định ít dùng (hoặc gỡ bằng `winget uninstall`).
- [ ] **Mạng (DNS over HTTPS)**: `Settings → Network & internet → Hardware properties → DNS server assignment (Manual)` → nhập `1.1.1.1` / `1.0.0.1` (Cloudflare) hoặc `94.140.14.14` / `94.140.15.15` (AdGuard) và bật **DNS over HTTPS**.
- [ ] **Chuột & Touchpad**: Tắt `Enhance pointer precision` trong `Control Panel → Mouse → Pointer Options`; chỉnh cử chỉ vuốt 3–4 ngón cho touchpad.
- [ ] **Pin laptop**: Bật giới hạn sạc 80% trong app của hãng máy (Vantage / MyASUS / Dell Power Manager...).
- [ ] *(Tùy chọn)* Tắt ngủ đông để giải phóng 4–10 GB ổ C nếu không dùng Hibernate:
  ```powershell
  powercfg -h off
  ```

---

## 4. Cập nhật repo khi có thay đổi mới

Mỗi khi cài thêm extension, đổi phím tắt PowerToys hay chỉnh lại giao diện, chạy nhanh các lệnh sau rồi push lên GitHub:

```powershell
# Cập nhật VS Code
code --list-extensions > configs/vscode/extensions.txt
Copy-Item "$env:APPDATA\Code\User\settings.json" "configs/vscode/settings.json" -Force

# Cập nhật Nilesoft Shell
Copy-Item "C:\Program Files\Nilesoft Shell\shell.nss" "configs/nilesoft-shell/" -Force
Copy-Item "C:\Program Files\Nilesoft Shell\imports\theme.nss" "configs/nilesoft-shell/" -Force

# (Nhớ bấm Back up lại trong PowerToys -> configs/powertoys/ nếu có đổi shortcut)

# Cập nhật phần mềm định kỳ trên máy hiện tại
winget upgrade --all

# Đẩy lên GitHub
git add .
git commit -m "chore: update configs"
git push
```