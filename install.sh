#!/usr/bin/env bash
#
# Installs or updates the Aspenik beta on a Mac.
#
#   curl -fsSL https://raw.githubusercontent.com/Anvaya-Inc/aspenik-beta/main/install.sh | bash
#
# What it does, in order:
#   1. Downloads the latest release (Aspenik.app, compressed) and its SHA-256
#      from this repository's GitHub Releases, over HTTPS.
#   2. Checks the checksum and stops if it doesn't match.
#   3. Quits Aspenik if it's running.
#   4. Replaces /Applications/Aspenik.app and opens it.
#
# Your identity, contacts and messages (~/Aspenik and the Keychain) are never
# touched. The beta isn't notarised by Apple; apps installed this way open
# without the "unidentified developer" prompt because curl doesn't mark files
# as downloaded from the internet. Read this script before you run it.

set -euo pipefail

repo="Anvaya-Inc/aspenik-beta"
asset="aspenik-macos-arm64.tar.gz"
base="https://github.com/${repo}/releases/latest/download"
dest="${ASPENIK_INSTALL_DIR:-/Applications}"
die() { echo "install: $*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || die "Aspenik's beta runs on macOS only."
[ "$(uname -m)" = "arm64" ] || die "The beta needs a Mac with Apple silicon (M1 or later)."
major="$(sw_vers -productVersion | cut -d. -f1)"
[ "${major}" -ge 14 ] || die "The beta needs macOS 14 Sonoma or later."

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT

echo "Downloading the latest Aspenik beta..."
curl -fSL --progress-bar "${base}/${asset}" -o "${tmp}/${asset}" || die "couldn't download the release"
curl -fsSL "${base}/${asset}.sha256" -o "${tmp}/sum" || die "couldn't download the checksum"
want="$(cut -d' ' -f1 < "${tmp}/sum")"
got="$(shasum -a 256 "${tmp}/${asset}" | cut -d' ' -f1)"
[ -n "${want}" ] && [ "${got}" = "${want}" ] || die "checksum mismatch (expected ${want}, got ${got}); nothing was installed"

mkdir "${tmp}/app"
tar -xzf "${tmp}/${asset}" -C "${tmp}/app"
[ -d "${tmp}/app/Aspenik.app" ] || die "the release has no Aspenik.app"

if pgrep -xq aspenik-desktop; then
  echo "Quitting the running Aspenik..."
  osascript -e 'tell application id "com.aspenik.desktop" to quit' >/dev/null 2>&1 || true
  for _ in $(seq 1 20); do pgrep -xq aspenik-desktop || break; sleep 0.5; done
  pgrep -xq aspenik-desktop && die "Aspenik is still running; quit it (⌘Q) and run this again"
fi

# Replace the app's contents in place, keeping its folder: deleting and
# copying a new one makes macOS list Aspenik twice in the Dock's recent apps.
mkdir -p "${dest}/Aspenik.app"
rsync -a --delete "${tmp}/app/Aspenik.app/" "${dest}/Aspenik.app/"
xattr -dr com.apple.quarantine "${dest}/Aspenik.app" 2>/dev/null || true

version="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "${dest}/Aspenik.app/Contents/Info.plist")"
echo "Installed Aspenik ${version} in ${dest}. Opening it..."
open "${dest}/Aspenik.app"
