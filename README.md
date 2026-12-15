dotfiles for dwm like setup using hyprland

sudo pacman -S --needed hyprland foot fuzzel waybar mako hyprpolkitagent xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt6-wayland grim slurp wl-clipboard ttf-jetbrains-mono-nerd noto-fonts-emoji github-cli hyprland-guiutils 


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

-- Primary monitor at max refresh rate

hl.monitor({
    output   = "DP-1",               -- Replace with your main monitor name
    mode     = "2560x1440@240",      -- Replace with your resolution@maxHz
    position = "0x0",
    scale    = 1,
})

-- Secondary monitor in portrait mode

hl.monitor({
    output    = "DP-3",          -- Replace with your 2nd monitor name
    mode      = "2560x1440@100",      -- Replace with your 2nd monitor's mode
    position  = "2560x0",            -- Set X offset to your primary monitor's width (e.g. "2560x0" or "1920x0")
scale     = 1,
transform = 1,                   -- Use 1 for 90° portrait, or 3 if upside-down
})
