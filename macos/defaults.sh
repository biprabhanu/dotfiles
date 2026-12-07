#!/bin/zsh
# =====================================================================
# macOS defaults — Bipra's MacBook Air (Stage 1c)
# Run with:   zsh ~/dotfiles/macos/defaults.sh
# Safe to re-run. Changes only YOUR user settings (no sudo).
# =====================================================================
set -euo pipefail   # stop at the first error instead of continuing blindly

# ---------- 0. Back up current settings (for undo) -------------------
BACKUP_DIR="$HOME/dotfiles/macos/backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"
for domain in NSGlobalDomain com.apple.finder com.apple.dock \
              com.apple.screencapture com.apple.WindowManager \
              com.apple.AppleMultitouchTrackpad com.apple.desktopservices; do
  defaults export "$domain" "$BACKUP_DIR/$domain.plist" 2>/dev/null || true
done
echo "✓ Backup saved to $BACKUP_DIR"

# ---------- 1. Finder ------------------------------------------------
defaults write NSGlobalDomain AppleShowAllExtensions -bool true      # show .pdf, .py, .app ...
defaults write com.apple.finder ShowPathbar -bool true               # path bar at bottom
defaults write com.apple.finder ShowStatusBar -bool true             # item count + free space
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"  # search current folder
defaults write com.apple.finder _FXSortFoldersFirst -bool true       # folders on top
defaults write com.apple.finder FXRemoveOldTrashItems -bool true     # empty Trash after 30 days
defaults write com.apple.finder NewWindowTarget -string "PfHm"       # new window = home folder
defaults write com.apple.finder NewWindowTargetPath -string "file://${HOME}/"
# Don't litter .DS_Store files on USB drives and network shares
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
echo "✓ Finder"

# ---------- 2. Dock & windows ----------------------------------------
defaults write com.apple.dock autohide -bool true                # auto-hide Dock
defaults write com.apple.dock autohide-delay -float 0            # appear instantly
defaults write com.apple.dock autohide-time-modifier -float 0.4  # faster slide
defaults write com.apple.dock tilesize -int 36                   # small icons
defaults write com.apple.dock magnification -bool false
defaults write com.apple.dock mineffect -string "scale"          # lighter than "genie"
defaults write com.apple.dock show-recents -bool false           # no suggested/recent apps
defaults write com.apple.dock mru-spaces -bool false             # Spaces keep fixed order
# Clicking the wallpaper no longer hides all windows
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
echo "✓ Dock & windows"

# ---------- 3. Keyboard & text (takes effect after log out) ----------
defaults write NSGlobalDomain KeyRepeat -int 2                   # fastest repeat
defaults write NSGlobalDomain InitialKeyRepeat -int 25           # second-shortest delay
# Stop macOS "fixing" what you type — breaks code and commands
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false   # no curly quotes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false    # no -- to —
echo "✓ Keyboard & text"

# ---------- 4. Trackpad: tap to click (after log out) ----------------
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
echo "✓ Trackpad"

# ---------- 5. Screenshots -------------------------------------------
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
echo "✓ Screenshots → ~/Pictures/Screenshots"

# ---------- 6. Restart affected apps so changes apply ----------------
killall Finder Dock SystemUIServer 2>/dev/null || true
echo ""
echo "Done. Log out and back in for keyboard + trackpad changes."
