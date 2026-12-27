# Перенос Arch Linux + Hyprland

Набор переносит пользовательские конфиги, списки пакетов и пользовательские systemd-сервисы.
Файлы конфигурации копируются без преобразований.

## На старом компе

Сначала создай или клонируй этот репозиторий, затем запусти сборщик из его каталога.

```bash
chmod +x collect.sh install.sh
./collect.sh
git add .
git commit -m "Save Arch desktop configuration"
git push
```

Перед `git push` проверь содержимое репозитория. Сборщик намеренно не копирует SSH-ключи,
токены, профили браузеров, историю команд, каталоги иконок и курсоров.

## На новом ноутбуке

```bash
git clone <URL_ТВОЕГО_РЕПОЗИТОРИЯ> ~/arch-dotfiles
cd ~/arch-dotfiles
chmod +x install.sh
./install.sh
```

Установщик автоматически использует `yay`, `paru` или собирает `yay`, если в списке есть AUR-пакеты.
Перед заменой совпадающих файлов он сохраняет прежнюю версию в
`~/.migration-backup-ГГГГММДД-ЧЧММСС`.

После установки перезапусти графическую сессию.

## Что собирается

- `~/.config/hypr`, `waybar`, `kitty`, `rofi`, `wofi`, `dunst`, `mako`, `swaync`
- `~/.config/nvim`, `helix`, `tmux`, `fastfetch`, `gtk-3.0`, `gtk-4.0`, `qt5ct`, `qt6ct`
- пользовательские systemd unit-файлы
- `~/.local/bin`, шрифты и `.desktop`-файлы
- `.zshrc`, `.zprofile`, `.zshenv`, `.zlogin`, `.bashrc`, `.bash_profile`, `.profile`
- `.gitconfig`, `.tmux.conf`, `.Xresources`, `.gtkrc-2.0`
- официальные пакеты, AUR-пакеты и Flatpak-приложения

Каталоги `~/.icons`, `~/.local/share/icons`, `~/.themes` и `~/.local/share/themes` не включаются.
Системные файлы из `/etc` тоже не копируются, поскольку они зависят от конкретного ноутбука.
