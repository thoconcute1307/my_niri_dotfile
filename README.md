# 🚀 My Niri Dotfiles

Kho lưu trữ cấu hình cá nhân (Dotfiles) được thiết kế để tự động hóa việc thiết lập môi trường làm việc trên Linux, sử dụng **Niri Window Manager**. 

Mọi thiết lập đều được quản lý và liên kết (symlink) tự động, an toàn và không gây mất mát dữ liệu cũ nhờ vào script cài đặt thông minh.

## ✨ Các thành phần (Features)

- **[Niri]**: Cấu hình Window Manager cuộn (scrollable tiling).
- **[Ghostty]**: Cấu hình Terminal emulator.
- **[Fastfetch]**: Tùy biến hiển thị thông tin hệ thống.
- **[Starship]**: Giao diện dấu nhắc lệnh (prompt) đẹp mắt và tiện dụng.
- **Font chữ**: Tự động kiểm tra và cài đặt **JetBrains Mono Nerd Font**.
- **Cursor**: Tự động clone, biên dịch và áp dụng con trỏ chuột **Bibata-Material-Lilac**.

## ⚙️ Yêu cầu hệ thống (Prerequisites)

Kịch bản cài đặt được tối ưu hóa cho các bản phân phối dựa trên **Arch Linux** (như Arch, CachyOS, EndeavourOS, v.v.) do sử dụng trình quản lý gói `pacman`.

Đảm bảo máy tính của bạn đã có sẵn:
- `git` (để tải mã nguồn)
- `fish` shell (cần thiết cho quá trình biên dịch con trỏ chuột)

## 🛠️ Hướng dẫn cài đặt (Installation)

**1. Clone kho lưu trữ này về máy**
Lấy cấu hình từ GitHub và đặt vào thư mục Home:
~~~bash
git clone https://github.com/Tên_Của_Bạn/my_niri_dotfile.git ~/my_niri_dotfile
cd ~/my_niri_dotfile
~~~

**2. Cấp quyền thực thi cho script**
~~~bash
chmod +x install.sh
~~~

**3. Khởi chạy quá trình tự động cài đặt**
~~~bash
./install.sh
~~~
*Lưu ý: Quá trình cài đặt có thể sẽ yêu cầu bạn nhập mật khẩu `sudo` để tự động tải các gói phụ thuộc (font, xorg-xcursorgen).*

## 🛡️ Cơ chế an toàn (Safe Backup)

Script `install.sh` sử dụng cơ chế an toàn tuyệt đối (Idempotent):
- Bạn có thể chạy script nhiều lần mà không lo bị lỗi.
- Nếu phát hiện máy tính đã có sẵn các file cấu hình cũ (ví dụ `~/.config/niri`), script sẽ **tự động sao lưu** thành một thư mục riêng đính kèm thời gian (ví dụ: `niri_backup_20260812_...`) trước khi tạo liên kết mới.

## 📂 Cấu trúc thư mục (Directory Structure)

~~~text
~/my_niri_dotfile/
├── niri/.config/niri/                 # Cấu hình Niri WM
├── ghostty/.config/ghostty/           # Cấu hình Ghostty Terminal
├── fastfetch/.config/fastfetch/       # Cấu hình Fastfetch
├── starship/.config/starship.toml     # File cấu hình Starship
└── install.sh                         # Kịch bản Auto-setup
~~~

## 💖 Ghi công (Credits)

- **Cursor Theme**: Bộ con trỏ chuột Bibata Material được tự động tải và biên dịch từ kho mã nguồn [material-bibata-cursor](https://github.com/SakibShahariar/material-bibata-cursor) của tác giả **SakibShahariar**.