#!/usr/bin/env bash
set -Eeuo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="${HOME:?HOME is not set}"

log() { printf '\033[1;34m[install]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[install]\033[0m %s\n' "$*" >&2; }
die() { printf '\033[1;31m[install]\033[0m %s\n' "$*" >&2; exit 1; }

[[ "$(id -u)" -ne 0 ]] || die "Запускай установщик обычным пользователем, не root."
command -v pacman >/dev/null || die "Не найден pacman."
command -v rsync >/dev/null || die "Установи rsync: sudo pacman -S rsync"
command -v sudo >/dev/null || die "Не найден sudo."

sudo -v

read_packages() {
  local file="$1"
  [[ -f "$file" ]] || return 0
  grep -Ev '^[[:space:]]*(#|$)' "$file" || :
}

mapfile -t native_packages < <(read_packages "$REPO_ROOT/packages-pacman.txt")
if ((${#native_packages[@]})); then
  log "Установка официальных пакетов: ${#native_packages[@]}"
  sudo pacman -S --needed "${native_packages[@]}"
fi

mapfile -t aur_packages < <(read_packages "$REPO_ROOT/packages-aur.txt")
if ((${#aur_packages[@]})); then
  aur_helper=""
  if command -v yay >/dev/null 2>&1; then
    aur_helper="yay"
  elif command -v paru >/dev/null 2>&1; then
    aur_helper="paru"
  else
    log "AUR-помощник не найден. Устанавливаю yay."
    sudo pacman -S --needed base-devel git
    build_dir="$(mktemp -d)"
    trap 'rm -rf -- "$build_dir"' EXIT
    git clone https://aur.archlinux.org/yay.git "$build_dir/yay"
    (cd "$build_dir/yay" && makepkg -si --noconfirm)
    aur_helper="yay"
  fi
  log "Установка AUR-пакетов: ${#aur_packages[@]}"
  "$aur_helper" -S --needed "${aur_packages[@]}"
fi

if [[ -s "$REPO_ROOT/flatpak-apps.txt" ]]; then
  if ! command -v flatpak >/dev/null 2>&1; then
    sudo pacman -S --needed flatpak
  fi
  if ! flatpak remotes --columns=name | grep -qx flathub; then
    flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  fi
  mapfile -t flatpak_apps < <(read_packages "$REPO_ROOT/flatpak-apps.txt")
  ((${#flatpak_apps[@]})) && flatpak install --noninteractive flathub "${flatpak_apps[@]}"
fi

if [[ -d "$REPO_ROOT/home" ]]; then
  backup_dir="$HOME_DIR/.migration-backup-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$backup_dir"
  log "Резервная копия существующих файлов: $backup_dir"

  # Копирование сохраняет содержимое, права, симлинки и структуру каталогов.
  # --backup предотвращает потерю локального файла при совпадении пути.
  rsync -aH --backup --backup-dir="$backup_dir" --no-owner --no-group \
    "$REPO_ROOT/home/" "$HOME_DIR/"
fi

if [[ -s "$REPO_ROOT/meta/enabled-user-services.txt" ]]; then
  systemctl --user daemon-reload || :
  while IFS= read -r unit; do
    [[ -z "$unit" ]] && continue
    systemctl --user enable "$unit" || warn "Не удалось включить user-сервис $unit"
  done < "$REPO_ROOT/meta/enabled-user-services.txt"
fi

if command -v zsh >/dev/null 2>&1; then
  current_shell="$(getent passwd "$USER" | cut -d: -f7 || true)"
  zsh_path="$(command -v zsh)"
  if [[ "$current_shell" != "$zsh_path" ]]; then
    chsh -s "$zsh_path"
    log "Оболочка пользователя переключена на zsh"
  fi
fi

log "Готово. Перезапусти графическую сессию, чтобы Hyprland и Waybar перечитали конфиги."
warn "Установщик не трогает каталоги иконок и курсоров."
