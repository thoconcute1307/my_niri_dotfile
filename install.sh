xorg-xcursorge#!/bin/bash

# Khai báo đường dẫn gốc
DOTFILES_DIR="$HOME/my_niri_dotfile"
CONFIG_DIR="$HOME/.config"
ICONS_DIR="$HOME/.icons"
CURSOR_THEME="Bibata-Material-Lilac"

echo "🚀 Bắt đầu thiết lập hệ thống Dotfiles..."
echo "----------------------------------------"

# ---------------------------------------------------------
# Hàm tạo symlink thông minh
# ---------------------------------------------------------
make_symlink() {
    local SOURCE="$1"
    local TARGET="$2"

    mkdir -p "$(dirname "$TARGET")"

    if [ -e "$TARGET" ] && [ ! -L "$TARGET" ]; then
        echo "📦 Backup: $TARGET -> ${TARGET}_backup_$(date +%Y%m%d_%H%M%S)"
        mv "$TARGET" "${TARGET}_backup_$(date +%Y%m%d_%H%M%S)"
    fi

    echo "🔗 Liên kết: $(basename "$TARGET")"
    ln -sfn "$SOURCE" "$TARGET"
}

# ---------------------------------------------------------
# 1. Liên kết các file cấu hình ứng dụng (~/.config)
# ---------------------------------------------------------
echo "📂 Đang thiết lập cấu hình ~/.config..."
APPS=("niri" "ghostty" "fastfetch")

for app in "${APPS[@]}"; do
    make_symlink "$DOTFILES_DIR/$app/.config/$app" "$CONFIG_DIR/$app"
done

# ---------------------------------------------------------
# 2. Clone và Biên dịch Cursor trực tiếp từ GitHub
# ---------------------------------------------------------
echo "🖱️ Đang kiểm tra Con trỏ chuột (Cursor)..."

# Script sẽ kiểm tra xem máy đã có theme này chưa
if [ ! -d "$ICONS_DIR/$CURSOR_THEME" ]; then
    echo "⬇️ Chưa có $CURSOR_THEME. Đang tiến hành cài đặt..."
    
    # Kiểm tra xem máy có lệnh xcursorgen chưa, nếu chưa thì tự động cài
    if ! command -v xcursorgen &> /dev/null; then
        echo "⚠️ Thiếu gói xorg-xcursorgen để biên dịch. Đang tự động cài đặt qua pacman..."
        sudo pacman -S --noconfirm xorg-xcursorgen
    fi
    
    # Clone thẳng vào thư mục tạm của hệ thống
    git clone https://github.com/SakibShahariar/material-bibata-cursor.git /tmp/material-bibata-cursor
    
    # Nhảy vào thư mục tạm và chạy lệnh biên dịch bằng fish
    cd /tmp/material-bibata-cursor || exit
    fish scripts/compile_bibata_material.fish
    
    # Dọn dẹp rác sau khi cài xong
    cd "$DOTFILES_DIR" || exit
    rm -rf /tmp/material-bibata-cursor
    
    echo "✅ Cài đặt Cursor hoàn tất!"
else
    echo "✅ Cursor $CURSOR_THEME đã tồn tại, bỏ qua bước tải."
fi

# ---------------------------------------------------------
# 3. Áp dụng Theme hệ thống
# ---------------------------------------------------------
echo "🎨 Đang áp dụng theme hệ thống..."
gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME"
gsettings set org.gnome.desktop.interface cursor-size 24

echo "----------------------------------------"
echo "✨ Hoàn tất! Hệ thống đã sẵn sàng."