#!/bin/bash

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
# 1. Kiểm tra và Cài đặt Font chữ (JetBrains Mono Nerd Font)
# ---------------------------------------------------------
echo "🔤 Đang kiểm tra Font JetBrains Mono..."

if ! fc-list | grep -qi "JetBrainsMono"; then
    echo "⬇️ Chưa có font JetBrains Mono Nerd Font. Đang tự động cài đặt qua pacman..."
    sudo pacman -S --noconfirm ttf-jetbrains-mono-nerd
    
    # Cập nhật lại bộ nhớ cache font của hệ thống
    fc-cache -fv &> /dev/null
    echo "✅ Cài đặt Font hoàn tất!"
else
    echo "✅ Font JetBrains Mono đã tồn tại, bỏ qua bước tải."
fi

# ---------------------------------------------------------
# 2. Liên kết các file cấu hình ứng dụng (~/.config)
# ---------------------------------------------------------
echo "📂 Đang thiết lập cấu hình ~/.config..."
APPS=("niri" "ghostty" "fastfetch")

for app in "${APPS[@]}"; do
    # Áp dụng cho cấu trúc lồng thư mục
    make_symlink "$DOTFILES_DIR/$app/.config/$app" "$CONFIG_DIR/$app"
done

# Liên kết riêng cho cấu hình dạng file lẻ (Starship)
make_symlink "$DOTFILES_DIR/starship/.config/starship.toml" "$CONFIG_DIR/starship.toml"

# ---------------------------------------------------------
# 3. Clone và Biên dịch Cursor trực tiếp từ GitHub
# ---------------------------------------------------------
echo "🖱️ Đang kiểm tra Con trỏ chuột (Cursor)..."

if [ ! -d "$ICONS_DIR/$CURSOR_THEME" ]; then
    echo "⬇️ Chưa có $CURSOR_THEME. Đang tiến hành cài đặt..."
    
    if ! command -v xcursorgen &> /dev/null; then
        echo "⚠️ Thiếu gói xorg-xcursorgen để biên dịch. Đang tự động cài đặt qua pacman..."
        sudo pacman -S --noconfirm xorg-xcursorgen
    fi
    
    git clone https://github.com/SakibShahariar/material-bibata-cursor.git /tmp/material-bibata-cursor
    
    cd /tmp/material-bibata-cursor || exit
    fish scripts/compile_bibata_material.fish
    
    cd "$DOTFILES_DIR" || exit
    rm -rf /tmp/material-bibata-cursor
    
    echo "✅ Cài đặt Cursor hoàn tất!"
else
    echo "✅ Cursor $CURSOR_THEME đã tồn tại, bỏ qua bước tải."
fi

# ---------------------------------------------------------
# 4. Áp dụng Theme hệ thống
# ---------------------------------------------------------
echo "🎨 Đang áp dụng theme hệ thống..."
gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME"
gsettings set org.gnome.desktop.interface cursor-size 24

echo "----------------------------------------"
echo "✨ Hoàn tất! Hệ thống đã sẵn sàng."