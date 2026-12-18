dotfiles for dwm like setup using hyprland, provides a basic setup and leaves the rest up to the user

sudo pacman -S --needed hyprland foot thunar fuzzel waybar mako hyprpolkitagent xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt6-wayland grim slurp wl-clipboard ttf-jetbrains-mono-nerd noto-fonts-emoji github-cli hyprland-guiutils

Recommended for window behaviour in wine if not used remove hl.exec_cmd("xembedsniproxy") from hyprland.lua

paru -S xembedsniproxy


# Back up any existing Hyprland/Waybar configs just in case
mv ~/.config/hypr ~/.config/hypr.bak

mv ~/.config/waybar ~/.config/waybar.bak

# Clone and apply your dotfiles
git clone https://github.com/dantznz/dotfiles

cp -r ~/dotfiles/.config/* ~/.config/

or this can be done manually rest is up to you

# Check your monitor names
hyprctl monitors

-- Example ~/.config/hypr/local.lua

-- Primary monitor at max refresh rate landscape 

hl.monitor({
    output   = "DP-1",               
    mode     = "2560x1440@240",      
    position = "0x0",
    scale    = 1,
})

-- Secondary monitor in portrait mode

hl.monitor({
    output    = "DP-3",          
    mode      = "2560x1440@100",     
    position  = "2560x0",          
scale     = 1,
transform = 1,
})

### HOTKEYS

SUPER + d = Menu

SUPER + return = terminal

SUPER + e = file manager

SUPER + j = cycle window next

SUPER + k = cycle window prev

SUPER + h = resize window +

SUPER + l = resize window -

SUPER + space = toggle window float

SUPER + f = toggle window full screen

SUPER + q = kill window

SUPER + shift + q = logout

SUPER + Shift + Return = switch layout

SUPER + V orientation next
