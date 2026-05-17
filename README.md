# Установка
**пакеты**

`sudo pacman -S niri waybar rofi kitty dunst wlogout swaybg swaylock swayidle grim slurp wl-clipboard cliphist brightnessctl playerctl polkit-gnome xdg-desktop-portal xdg-desktop-portal-gnome`

`cd ~/dotfiles && ./install.sh
mkdir -p ~/Pictures/wallpapers ~/Pictures/Screenshots`



# Мониторы (два экрана)
В config.kdl закомментирован пример под AU Optronics + Philips. Узнайте имена:

`niri msg outputs`

и раскомментируйте/поправьте блок output.

