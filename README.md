# Установка
**Пакеты**

`sudo pacman -S niri waybar rofi kitty dunst wlogout swaybg swaylock swayidle grim slurp wl-clipboard cliphist brightnessctl playerctl polkit-gnome xdg-desktop-portal xdg-desktop-portal-gnome fish bat lsd zoxide`

**AUR (yay):** `pokemon-colorscripts` для приветствия в fish. Установка yay:
`sudo pacman -S --needed git base-devel && git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si`
Затем: `yay -S pokemon-colorscripts`

`cd ~/dotfiles && ./install.sh
mkdir -p ~/Pictures/wallpapers ~/Pictures/Screenshots`



# Мониторы (два экрана)
В config.kdl закомментирован пример под AU Optronics + Philips. Узнайте имена:

`niri msg outputs`

и раскомментируйте/поправьте блок output.
