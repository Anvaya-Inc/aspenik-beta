#!/usr/bin/env bash
#
# Removes Aspenik from this Mac, with everything it keeps here.
#
#   curl -fsSL https://raw.githubusercontent.com/Anvaya-Inc/aspenik-beta/main/uninstall.sh | bash
#
# It deletes:
#   - the app (/Applications/Aspenik.app, and Aspenik Dev if present);
#   - your Aspenik folder (~/Aspenik): identity, contacts, messages, files,
#     spaces and downloaded AI models on THIS Mac;
#   - Aspenik's keys in the Keychain (service com.aspenik.keys);
#   - its login item, caches, web storage and preferences.
#
# Your identity lives on in your other devices, and can be brought back
# anywhere with your 24 recovery words. Without them, what was only on this
# Mac is gone for good. It asks before deleting anything; pass --yes to skip
# the question. Read this script before you run it.

set -uo pipefail

yes=0
[ "${1:-}" = "--yes" ] && yes=1
[ "$(uname -s)" = "Darwin" ] || { echo "uninstall: macOS only." >&2; exit 1; }

cat <<'MSG'
This removes Aspenik from this Mac, including your identity, messages,
files and AI models stored here. Your other devices aren't affected.
You can recover your identity later only with your 24 recovery words.
MSG
if [ "${yes}" -ne 1 ]; then
  # Read from the terminal even when the script itself comes through a pipe.
  printf 'Type delete to continue: '
  read -r answer < /dev/tty || answer=""
  [ "${answer}" = "delete" ] || { echo "Nothing was removed."; exit 0; }
fi

say() { echo "- $*"; }

# 1. Quit the app.
for id in com.aspenik.desktop com.aspenik.desktop.dev; do
  osascript -e "tell application id \"${id}\" to quit" >/dev/null 2>&1 || true
done
for _ in $(seq 1 20); do pgrep -xq aspenik-desktop || break; sleep 0.5; done
pkill -x aspenik-desktop 2>/dev/null || true
say "Quit Aspenik"

# 2. The login item.
for plist in "${HOME}/Library/LaunchAgents/Aspenik.plist" "${HOME}/Library/LaunchAgents/Aspenik Dev.plist"; do
  if [ -f "${plist}" ]; then
    launchctl bootout "gui/$(id -u)" "${plist}" >/dev/null 2>&1 || true
    rm -f "${plist}"
    say "Removed the login item"
  fi
done

# 3. The app.
for app in /Applications/Aspenik.app "/Applications/Aspenik Dev.app" "${HOME}/Applications/Aspenik.app"; do
  [ -d "${app}" ] && rm -rf "${app}" && say "Removed ${app}"
done

# 4. Data on this Mac.
for dir in "${HOME}/Aspenik" "${HOME}/Aspenik-dev"; do
  [ -d "${dir}" ] && rm -rf "${dir}" && say "Removed ${dir}"
done
for id in com.aspenik.desktop com.aspenik.desktop.dev; do
  rm -rf \
    "${HOME}/Library/Application Support/${id}" \
    "${HOME}/Library/Caches/${id}" \
    "${HOME}/Library/WebKit/${id}" \
    "${HOME}/Library/HTTPStorages/${id}" \
    "${HOME}/Library/HTTPStorages/${id}.binarycookies" \
    "${HOME}/Library/Saved Application State/${id}.savedState" \
    "${HOME}/Library/Logs/${id}" \
    "${HOME}/Library/Preferences/${id}.plist" 2>/dev/null
done
defaults delete com.aspenik.desktop >/dev/null 2>&1 || true
defaults delete com.aspenik.desktop.dev >/dev/null 2>&1 || true
say "Removed caches, web storage and preferences"

# 5. Keys in the Keychain (macOS may ask for your login password).
n=0
while security delete-generic-password -s com.aspenik.keys >/dev/null 2>&1; do
  n=$((n + 1))
  [ "${n}" -ge 500 ] && break
done
say "Removed ${n} key(s) from the Keychain"

echo "Done. Aspenik is no longer on this Mac."
