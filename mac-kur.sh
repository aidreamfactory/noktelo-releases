#!/bin/bash
# Noktelo for Mac, installed in one go: downloads the .dmg, checks it, copies the app to Applications and opens it.
# Template: scripts/publish-release.sh fills in the .dmg address, its sha256, the version and the app name, and publishes it as mac-kur.sh in
# the release repository. Users run it in Terminal:
#   curl -fsSL https://raw.githubusercontent.com/<release repo>/main/mac-kur.sh | bash
# A file curl downloads gets no quarantine flag, so macOS opens the app without the "unidentified developer" stop; the
# flag is still cleared in case the app was copied from a downloaded .dmg before. Running it again updates the app.
set -euo pipefail

APP="Noktelo"
URL="https://github.com/aidreamfactory/noktelo-releases/releases/download/mac-1.0.0/noktelo-mac-1.0.0.dmg"
SHA256="e35d2514235be725d2595af862f3901e700d9972277c7fe2f74f1c7390e2d168"
VERSION="1.0.0"

say() { printf '\n\033[1m%s\033[0m\n' "$*"; }
fail() { printf '\n\033[31m%s\033[0m\n' "$*" >&2; exit 1; }

[ "$(uname -s)" = Darwin ] || fail "Bu kurulum yalnız Mac içindir."
[ "$(uname -m)" = arm64 ] || fail "Bu sürüm Apple çipli Mac'ler (M1 ve sonrası) içindir. Intel işlemcili Mac'te henüz çalışmaz."
major=$(sw_vers -productVersion | cut -d. -f1)
[ "$major" -ge 11 ] || fail "macOS 11 (Big Sur) ya da daha yenisi gerekir. Bu Mac: $(sw_vers -productVersion)."

# Applications when it can be written (any admin account), else the user's own Applications folder.
DEST="${HEDEF:-/Applications}"
if [ -z "${HEDEF:-}" ] && [ ! -w /Applications ]; then DEST="$HOME/Applications"; fi
mkdir -p "$DEST"

work=$(mktemp -d)
mnt="$work/dmg"
cleanup() { hdiutil detach -quiet "$mnt" 2>/dev/null || true; rm -rf "$work"; }
trap cleanup EXIT

say "$APP $VERSION indiriliyor…"
curl -fL --progress-bar -o "$work/app.dmg" "$URL" || fail "İndirilemedi. İnternet bağlantını kontrol edip yeniden dene."
echo "$SHA256  $work/app.dmg" | shasum -a 256 -c --status || fail "İndirilen dosya doğrulanamadı (bozuk ya da eksik indi). Yeniden dene."

say "Kuruluyor: $DEST/$APP.app"
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$mnt" "$work/app.dmg" || fail "Kurulum dosyası açılamadı."
[ -d "$mnt/$APP.app" ] || fail "Kurulum dosyasında $APP.app yok."
# An open copy is closed first, so the new one replaces it cleanly (lists and settings stay: they are not in the app).
if pgrep -x "$APP" >/dev/null 2>&1; then
  osascript -e "tell application \"$APP\" to quit" >/dev/null 2>&1 || true
  for _ in 1 2 3 4 5 6 7 8 9 10; do pgrep -x "$APP" >/dev/null 2>&1 || break; sleep 1; done
  pkill -x "$APP" 2>/dev/null || true
fi
rm -rf "${DEST:?}/$APP.app"
ditto "$mnt/$APP.app" "$DEST/$APP.app" || fail "Kopyalanamadı: $DEST yazılabilir değil."
xattr -dr com.apple.quarantine "$DEST/$APP.app" 2>/dev/null || true

say "$APP kuruldu, açılıyor. Sonraki sürümler için bu komutu yeniden çalıştırman yeter."
[ -n "${HEDEF:-}" ] || open "$DEST/$APP.app"
