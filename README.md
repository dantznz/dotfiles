dotfiles for dwm like setup using hyprland

sudo pacman -S --needed hyprland foot fuzzel waybar mako hyprpolkitagent xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt6-wayland grim slurp wl-clipboard ttf-jetbrains-mono-nerd noto-fonts-emoji github-cli hyprland-guiutils hyprpolkitagent


# Back up any existing Hyprland/Waybar configs just in case
mv ~/.config/hypr ~/.config/hypr.bak 2>/dev/null

mv ~/.config/waybar ~/.config/waybar.bak 2>/dev/null

# Clone and apply your dotfiles
git clone https://github.com/dantznz/dotfiles

mkdir -p ~/.config

cp -r ~/dotfiles/.config/* ~/.config/

# Check your monitor names
hyprctl monitors

-- Example ~/.config/hypr/local.lua
hl.monitor({ output = "DP-1", mode = "1920x1080@144", position = "0x0", scale = 1 })

hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "1920x0", scale = 1 })
