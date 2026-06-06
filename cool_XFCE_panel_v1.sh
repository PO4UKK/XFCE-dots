#!/bin/sh

set -e

echo "=== cool XFCE panel by po4uk ==="
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 1

echo -e "${YELLOW}[1/6] Creating gtk-3.0 directory...${NC}"
mkdir -p ~/.config/gtk-3.0

# 2 

echo -e "${YELLOW}[2/6] Writing gtk.css configuration...${NC}"
cat > ~/.config/gtk-3.0/gtk.css << 'EOF'
/* Global panel settings - TRANSPARENT BACKGROUND */
.xfce4-panel {
    background: rgba(1, 1, 1, 0.7);
    border-radius: 4px;
    font-family: 'Sans Bold';
    font-size: 12px;
}

/* --- Whisker Menu styles --- */
#whiskermenu-button {
    margin: 4px;
}
#whiskermenu-button:hover {
    background: #c5c8c6;
    opacity: 0.9;
    color: #282828;
    border-color: #c5c8c6;
    border-radius: 4px;
    margin: 4px;
}
#whiskermenu-button image {
    -gtk-icon-theme: 'Tela-circle';
    -gtk-icon-transform: scale(0.8);
    padding: 4px 6px;
}

/* --- Workspace pager styles --- */
#pager-32 #xfce-panel-toggle-button {
    color: #f9f9f9;
    margin: 4px;
    padding: 4px 8px;
}
#pager-32 #xfce-panel-toggle-button:checked {
    background: #c5c8c6;
    opacity: 0.5;
    color: #282828;
    border-color: #c5c8c6;
    border-radius: 4px;
    margin-top: 8px;
    margin-bottom: 8px;
    padding: 4px 8px;
}
#pager-32 #xfce-panel-toggle-button:hover {
    background: #c5c8c6;
    opacity: 0.9;
    color: #282828;
    border-color: #c5c8c6;
    border-radius: 4px;
    margin-top: 5px;
    margin-bottom: 10px;
    padding: 4px 8px;
}

/* --- Tasklist buttons styles - PERFECT CENTERING --- */
.xfce4-panel .tasklist .toggle {
    background: #c5c8c6;
    opacity: 0.9;
    border-color: #c5c8c6;
    border-radius: 4px;
    margin: 5px;
    
    display: flex;
    align-items: center;
    justify-content: center;
    
    padding: 0;
    min-width: 0;
    min-height: 0;
}

.xfce4-panel .tasklist .toggle:checked {
    margin: 2px;
}

.xfce4-panel .tasklist .toggle:hover {
    margin: 4px;
}

.tasklist .toggle image {
    margin: 0;
    padding: 0;
    
    -gtk-icon-transform: scale(0.7);
    
    min-width: 24px;
    min-height: 24px;
}

.xfce4-panel .tasklist .toggle:checked image {
    -gtk-icon-transform: scale(1.0);
    min-width: 28px;
    min-height: 28px;
}

.xfce4-panel .tasklist .toggle:hover image {
    -gtk-icon-transform: scale(0.85);
    min-width: 26px;
    min-height: 26px;
}

.xfce4-panel .tasklist .toggle:not(:checked):not(:hover) image {
    opacity: 0.6;
}

/* --- Tray icons styles --- */
#xfce4-notification-plugin,
#pulseaudio-button,
#xfce4-power-manager-plugin {
    margin: 4px;
    
    display: flex;
    align-items: center;
    justify-content: center;
    
    padding: 0;
}

#xfce4-notification-plugin:hover,
#pulseaudio-button:hover,
#xfce4-power-manager-plugin:hover {
    background: #c5c8c6;
    opacity: 0.9;
    color: #282828;
    border-color: #c5c8c6;
    border-radius: 4px;
    margin: 4px;
}

#xfce4-notification-plugin image,
#pulseaudio-button image,
#xfce4-power-manager-plugin image {
    -gtk-icon-theme: 'Tela-circle';
    -gtk-icon-transform: scale(0.5);
    margin: 0;
    padding: 6px 8px;
    min-width: 16px;
    min-height: 16px;
}

#xfce4-power-manager-plugin image {
    -gtk-icon-transform: scale(0.5) rotate(90deg);
}

/* --- Clock styles --- */
#clock-button {
    color: #f9f9f9;
    margin: 4px;
    padding: 6px 12px;
}
#clock-button:hover {
    background: #c5c8c6;
    opacity: 0.9;
    color: #282828;
    border-color: #c5c8c6;
    border-radius: 4px;
    margin: 4px;
    padding: 6px 12px;
}
EOF

echo -e "${GREEN}✓ gtk.css created${NC}"

# 3 (optinal)

echo -e "${YELLOW}[5/6] Installing xcape for Super key support...${NC}"
if command -v xbps-install > /dev/null; then
    sudo xbps-install -y xcape 2>/dev/null || echo -e "${YELLOW}⚠ xcape installation skipped (manual install later)${NC}"
elif command -v apt > /dev/null; then
    sudo apt install -y xcape 2>/dev/null || echo -e "${YELLOW}⚠ xcape installation skipped${NC}"
elif command -v dnf > /dev/null; then
    sudo dnf install -y xcape 2>/dev/null || echo -e "${YELLOW}⚠ xcape installation skipped${NC}"
elif command -v pacman > /dev/null; then
    sudo pacman -S --noconfirm xcape 2>/dev/null || echo -e "${YELLOW}⚠ xcape installation skipped${NC}"
else
    echo -e "${YELLOW}⚠ Package manager not recognized, install xcape manually${NC}"
fi

# 4 final

echo -e "${YELLOW}[6/6] Restarting XFCE panel...${NC}"
xfce4-panel -r

echo ""
echo -e "${GREEN}=== Installation complete! Thanks for installing laziest rice by po4uk! ===${NC}"
echo ""
echo "Next steps:"
echo "1. Add plugins to panel (right click > Panel > Add New Items):"
echo "   - Whiscker menu "
echo "   - Separator (expand) "
echo "   - Window Buttons (icons only!) "
echo "   - Separator (expand) "
echo "   - Workspace Switcher (Do only 1 workspace if u don't need more) "
echo "   - Status Tray Plugin (optional) "
echo "   - Separator (expand) "
echo "   - Clock (set time only) "
echo "   - separator (optional, for good clock placement) "

echo ""
echo "2. Panel settings (settings > panel) "
echo "   Display "
echo "   - Mode > Horizontal "
echo "   - Row size > 34-36 pixels "
echo "   - Number of rows > 1 "
echo "   Appearance "
echo "   - Icons > Adjust size automatically > turn on "

echo ""
echo "3. To bind Whisker Menu to Super key:"
echo "   - Go to Settings > Keyboard > Application Shortcuts"
echo "   - Add command: xfce4-popup-whiskermenu"
echo "   - Press Super key"
echo ""
echo "4. Logout and login to apply all changes"
