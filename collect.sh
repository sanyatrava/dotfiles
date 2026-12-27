#!/usr/bin/env bash
set -Eeuo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="${HOME:?HOME is not set}"

log() { printf '\033[1;34m[collect]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[collect]\033[0m %s\n' "$*" >&2; }
die() { printf '\033[1;31m[collect]\033[0m %s\n' "$*" >&2; exit 1; }

command -v pacman >/dev/null || die "Этот скрипт рассчитан на Arch Linux. Не найден pacman."
command -v rsync >/dev/null || die "Установи rsync: sudo pacman -S rsync"

mkdir -p "$REPO_ROOT/home/.config" "$REPO_ROOT/home/.local/bin" \
  "$REPO_ROOT/home/.local/share" "$REPO_ROOT/meta"

copy_path() {
  local source="$1"
  local relative="${source#"$HOME_DIR/"}"
  local destination="$REPO_ROOT/home/$relative"

  if [[ ! -e "$source" && ! -L "$source" ]]; then
    return 0
  fi

  mkdir -p "$(dirname -- "$destination")"
  if [[ -d "$source" && ! -L "$source" ]]; then
    mkdir -p "$destination"
    rsync -aH --delete "$source/" "$destination/"
  else
    rsync -aH "$source" "$destination"
  fi
  log "Скопировано $source"
}

# Конфиги, которые обычно нужны для Hyprland-сессии и рабочего окружения.
# Содержимое не преобразуется и не редактируется.
config_paths=(
  "$HOME_DIR/.config/hypr"
  "$HOME_DIR/.config/waybar"
  "$HOME_DIR/.config/kitty"
  "$HOME_DIR/.config/rofi"
  "$HOME_DIR/.config/wofi"
  "$HOME_DIR/.config/dunst"
  "$HOME_DIR/.config/mako"
  "$HOME_DIR/.config/swaync"
  "$HOME_DIR/.config/nvim"
  "$HOME_DIR/.config/helix"
  "$HOME_DIR/.config/tmux"
  "$HOME_DIR/.config/starship.toml"
  "$HOME_DIR/.config/fastfetch"
  "$HOME_DIR/.config/gtk-3.0"
  "$HOME_DIR/.config/gtk-4.0"
  "$HOME_DIR/.config/qt5ct"
  "$HOME_DIR/.config/qt6ct"
  "$HOME_DIR/.config/systemd/user"
  "$HOME_DIR/.config/mimeapps.list"
  "$HOME_DIR/.config/user-dirs.dirs"
  "$HOME_DIR/.config/user-dirs.conf"
  "$HOME_DIR/.local/bin"
  "$HOME_DIR/.local/share/fonts"
  "$HOME_DIR/.local/share/applications"
)

for path in "${config_paths[@]}"; do
  copy_path "$path"
done

# Основные пользовательские файлы. Историю команд и секретные файлы намеренно не собираем.
dotfiles=(
  "$HOME_DIR/.zshrc"
  "$HOME_DIR/.zprofile"
  "$HOME_DIR/.zshenv"
  "$HOME_DIR/.zlogin"
  "$HOME_DIR/.bashrc"
  "$HOME_DIR/.bash_profile"
  "$HOME_DIR/.profile"
  "$HOME_DIR/.gitconfig"
  "$HOME_DIR/.tmux.conf"
  "$HOME_DIR/.Xresources"
  "$HOME_DIR/.gtkrc-2.0"
)

for path in "${dotfiles[@]}"; do
  copy_path "$path"
done

pacman -Qqen | LC_ALL=C sort -u > "$REPO_ROOT/packages-pacman.txt"
pacman -Qqem | LC_ALL=C sort -u > "$REPO_ROOT/packages-aur.txt"



if systemctl --user list-unit-files >/dev/null 2>&1; then
  systemctl --user list-unit-files --state=enabled --no-legend \
    | awk '{print $1}' | sed '/^$/d' | LC_ALL=C sort -u > "$REPO_ROOT/meta/enabled-user-services.txt" || :
else
  : > "$REPO_ROOT/meta/enabled-user-services.txt"
fi

cat > "$REPO_ROOT/meta/collected-at.txt" <<EOF
$(date --iso-8601=seconds)
$(hostname)
EOF

cat > "$REPO_ROOT/.gitignore" <<'EOF'
# История, кеши и секреты
home/.zsh_history
home/.bash_history
home/.local/share/keyrings/
home/.config/*/Cookies
home/.config/*/Login Data
home/.config/*/Sessions/
home/.config/*/Cache/
home/.config/*/Code/Cache/
home/.config/*/Code/CachedData/
*.pem
*.key
*.p12
*.kdbx
*.env
EOF

log "Готово. Установщик: ./install.sh"
warn "Каталоги иконок и курсоров не собирались. SSH-ключи, токены и профили браузеров тоже не собирались."
warn "Перед публикацией проверь git diff и содержимое home/.config."
