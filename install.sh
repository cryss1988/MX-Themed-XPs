#!/usr/bin/env bash
# Windows XP Royale look for MX Linux KDE (Plasma 6)
#
#   bash install.sh            run every step in order
#   bash install.sh icons      run one step (or several: bash install.sh icons apply)
#
# Steps: packages  icons  windows  gtk  colours  pack  apply  undo
# Everything goes into your own home folder. Only "packages" uses sudo.
# Take an MX Snapshot before running.

set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
SHARE="$HOME/.local/share"

say()  { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m!!  %s\033[0m\n' "$*"; }

# 1. Kvantum (XP-style buttons and menus) and unzip
step_packages() {
  say "Installing Kvantum"
  sudo apt update && sudo apt install -y qt6-style-kvantum unzip
}

# 2. Windows XP icons (B00merang)
step_icons() {
  say "Installing the Windows XP icons"
  mkdir -p "$SHARE/icons"
  rm -rf "$SHARE/icons/Windows-XP"
  cp -r "$HERE/icons/Windows-XP" "$SHARE/icons/"
}

# 3. XP window borders, panel style and Kvantum style (WinXPconcept)
step_windows() {
  say "Installing the XP window borders and styles"
  mkdir -p "$SHARE/aurorae/themes" "$SHARE/plasma/desktoptheme" "$HOME/.config/Kvantum"
  cp -r "$HERE/themes/aurorae/"*  "$SHARE/aurorae/themes/"
  cp -r "$HERE/themes/plasma/"*   "$SHARE/plasma/desktoptheme/"
  cp -r "$HERE/themes/kvantum/"*  "$HOME/.config/Kvantum/"
}

# 4. GTK themes, so Brave, Firefox and other GTK apps match (Royale and friends)
step_gtk() {
  say "Installing the XP Royale GTK themes"
  mkdir -p "$HOME/.themes"
  cp -r "$HERE/themes/gtk/"* "$HOME/.themes/"
}

# 5. Royale colour scheme
step_colours() {
  say "Installing the XP Royale colours"
  mkdir -p "$SHARE/color-schemes"
  cp "$HERE/color-schemes/"*.colors "$SHARE/color-schemes/"
}

# 6. Optional: XP sounds and wallpapers from Matias Saibene's pack.
#    Download "Windows XP global theme transformation pack" from
#    https://store.kde.org/p/1885548 into Downloads first.
step_pack() {
  say "Looking for the WinXP pack in Downloads (for sounds and wallpapers)"
  local zip; zip=$(ls -t "$HOME"/Downloads/*[Xx][Pp]*.{zip,tar.gz,tar.xz} 2>/dev/null | head -1)
  if [ -z "$zip" ]; then
    warn "Not found. This step is optional. To get XP sounds and wallpapers, download the pack"
    warn "from store.kde.org/p/1885548 into Downloads and run: bash install.sh pack"
    return
  fi
  local dir; dir=$(mktemp -d)
  case "$zip" in *.zip) unzip -q "$zip" -d "$dir";; *) tar -xf "$zip" -C "$dir";; esac
  for part in wallpapers sounds; do
    find "$dir" -type d -name "$part" -exec sh -c 'mkdir -p "$2"; cp -r "$1"/* "$2"/' _ {} "$SHARE/$part" \;
  done
  rm -rf "$dir"
  say "Sounds and wallpapers added. Pick the XP sounds in System Settings > Notifications."
}

# 7. Switch it all on
step_apply() {
  say "Applying the XP Royale look"
  plasma-apply-colorscheme XPRoyale || warn "Pick 'XP Royale' in System Settings > Colours"
  plasma-apply-desktoptheme WinXPconcept || warn "Pick 'WinXPconcept' in System Settings > Plasma Style"
  kwriteconfig6 --file kdeglobals --group Icons --key Theme Windows-XP
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme __aurorae__svg__WinXPconcept
  if command -v kvantummanager >/dev/null; then
    kvantummanager --set WinXPconcept
    kwriteconfig6 --file kdeglobals --group KDE --key widgetStyle kvantum
  else
    warn "Kvantum isn't installed, run: bash install.sh packages"
  fi
  for v in gtk-3.0 gtk-4.0; do
    mkdir -p "$HOME/.config/$v"
    kwriteconfig6 --file "$HOME/.config/$v/settings.ini" --group Settings --key gtk-theme-name "Windows XP Royale"
    kwriteconfig6 --file "$HOME/.config/$v/settings.ini" --group Settings --key gtk-icon-theme-name Windows-XP
  done
  qdbus6 org.kde.KWin /KWin reconfigure 2>/dev/null || true
  local wp; wp=$(find "$SHARE/wallpapers" -iname '*bliss*' \( -iname '*.jpg' -o -iname '*.png' \) 2>/dev/null | head -1)
  [ -n "$wp" ] && plasma-apply-wallpaperimage "$wp"
  say "Done. Log out and back in to see everything."
}

# Back to the normal MX KDE look
step_undo() {
  say "Going back to the normal MX KDE look"
  plasma-apply-colorscheme BreezeLight
  plasma-apply-desktoptheme default
  kwriteconfig6 --file kdeglobals --group Icons --key Theme breeze
  kwriteconfig6 --file kdeglobals --group KDE --key widgetStyle Breeze
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.breeze
  kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Breeze
  for v in gtk-3.0 gtk-4.0; do
    [ -f "$HOME/.config/$v/settings.ini" ] && \
      kwriteconfig6 --file "$HOME/.config/$v/settings.ini" --group Settings --key gtk-theme-name Breeze
  done
  qdbus6 org.kde.KWin /KWin reconfigure 2>/dev/null || true
  say "Done. Log out and back in."
}

ALL="packages icons windows gtk colours pack apply"
for s in ${@:-$ALL}; do
  if declare -F "step_$s" >/dev/null; then "step_$s"; else warn "Unknown step: $s (steps: $ALL undo)"; fi
done
