#!/usr/bin/env bash
set -e

HOST="https://raw.githubusercontent.com"
REPO_RAW="https://${HOST}/Me-xd-lol/crimson-glass-theme/main"

if [[ "$OSTYPE" == "darwin"* ]]; then
  FF_DIR="$HOME/Library/Application Support/Firefox"
else
  FF_DIR="$HOME/.mozilla/firefox"
fi

if [ ! -f "$FF_DIR/profiles.ini" ]; then
  echo "Firefox profile folder not found at $FF_DIR"
  exit 1
fi

PROFILE_PATH=$(awk -F= '/^\[Install/ {in_install=1; next} /^\[/ {in_install=0} in_install && /^Default=/ {print $2; exit}' "$FF_DIR/profiles.ini")

if [ -z "$PROFILE_PATH" ]; then
  PROFILE_PATH=$(awk -F= '/^Path=/ {p=$2} /^Default=1/ {print p; exit}' "$FF_DIR/profiles.ini")
fi

TARGET="$FF_DIR/$PROFILE_PATH"
echo "Installing theme into: $TARGET"

mkdir -p "$TARGET/chrome"
curl -fsSL "$REPO_RAW/chrome/userChrome.css" -o "$TARGET/chrome/userChrome.css"
curl -fsSL "$REPO_RAW/chrome/userContent.css" -o "$TARGET/chrome/userContent.css"
curl -fsSL "$REPO_RAW/user.js" -o "$TARGET/user.js"

echo "Done! Restart Firefox to apply the theme."
