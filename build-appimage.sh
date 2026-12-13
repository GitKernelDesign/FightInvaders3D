#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Construit FightInvaders3D-<version>-x86_64.AppImage — application Electron.
#
# Le jeu (index.html, fichier HTML autonome) est encapsulé dans Electron, qui
# fournit la fenêtre native, l'icône applicative et le rendu WebGL. Electron et
# ses bibliothèques sont embarqués : l'AppImage est autonome (~111 Mo).
#
#   ./build-appimage.sh              # construit l'AppImage
#   ./build-appimage.sh --clean      # purge le cache de build puis construit
#
# Variables : ELECTRON_VERSION (défaut 45.5.0), TMPDIR (cache de build).
# Dépendances : curl ou wget, unzip, python3, appimagetool (téléchargé au
# besoin) et firefox (ou rsvg-convert / inkscape) pour préparer les icônes.
# ---------------------------------------------------------------------------
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

ELECTRON_VERSION="${ELECTRON_VERSION:-45.5.0}"
WORK="${TMPDIR:-/tmp}/fightinvaders3d-electron-build"
APPDIR="$WORK/FightInvaders3D.AppDir"
TOOL="$WORK/appimagetool-x86_64.AppImage"
TOOL_URL="https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
EL_ZIP="$WORK/electron-v$ELECTRON_VERSION-linux-x64.zip"
EL_URL="https://github.com/electron/electron/releases/download/v$ELECTRON_VERSION/electron-v$ELECTRON_VERSION-linux-x64.zip"

if [ "${1:-}" = "--clean" ]; then
  echo "== purge de $WORK"
  rm -rf "$WORK"
fi
mkdir -p "$WORK"

[ -f index.html ] || { echo "index.html introuvable dans $ROOT" >&2; exit 1; }

VERSION="$(sed -n 's/.*<meta name="version" content="\([0-9][0-9.]*\)".*/\1/p' index.html | head -n1)"
[ -n "$VERSION" ] || { echo "version introuvable dans index.html" >&2; exit 1; }
OUT="$ROOT/FightInvaders3D-$VERSION-x86_64.AppImage"
echo "== Fight Invaders 3D v$VERSION — Electron $ELECTRON_VERSION"

fetch() { # url fichier
  [ -s "$2" ] && { echo "   (cache) $(basename "$2")"; return; }
  if command -v curl >/dev/null 2>&1; then curl -fsSL -o "$2" "$1"; else wget -qO "$2" "$1"; fi
}

# ---- icône ---------------------------------------------------------------
# Priorité à l'image fournie (fightInvaders3D.png) ; à défaut, on réutilise le
# favicon SVG déjà embarqué dans index.html (data:URI).
ICON_DIR="$WORK/icons"
mkdir -p "$ICON_DIR"
ICON512="$ICON_DIR/icon512.png"
ICON256="$ICON_DIR/icon256.png"

render_png() { # renderer source taille sortie
  case "$1" in
    firefox)
      cat > "$ICON_DIR/icon.html" <<EOF
<!doctype html><meta charset="utf-8"><style>
html,body{margin:0;padding:0;width:$3px;height:$3px;overflow:hidden;background:#0d0e22}
img{display:block;width:$3px;height:$3px}
</style><img src="$(basename "$2")">
EOF
      if [ "$2" != "$ICON_DIR/$(basename "$2")" ]; then cp "$2" "$ICON_DIR/$(basename "$2")"; fi
      mkdir -p "$ICON_DIR/profile"
      cat > "$ICON_DIR/profile/user.js" <<'PREFS'
user_pref("gfx.webrender.software", true);
user_pref("gfx.canvas.accelerated", false);
user_pref("layers.acceleration.disabled", true);
user_pref("browser.shell.checkDefaultBrowser", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);
PREFS
      ( cd "$ICON_DIR" && firefox --headless --no-remote --profile "$ICON_DIR/profile" \
          --window-size "$3,$3" --screenshot "$4" "file://$ICON_DIR/icon.html" >/dev/null 2>&1 )
      ;;
    rsvg-convert) rsvg-convert -w "$3" -h "$3" -o "$4" "$2" ;;
    inkscape)     inkscape "$2" -w "$3" -h "$3" -o "$4" >/dev/null 2>&1 ;;
  esac
  [ -s "$4" ]
}

# Redimensionnement d'un PNG en conservant la transparence. Indispensable :
# une capture d'écran (Firefox) compose sur un fond opaque et transforme les
# coins arrondis de l'icône en un carré plein.
downscale_png() { # source destination taille
  python3 - "$1" "$2" "$3" <<'PY'
import sys, zlib, struct

def decode(path):
    d = open(path, "rb").read()
    if d[:8] != b"\x89PNG\r\n\x1a\n":
        sys.exit("ce n'est pas un PNG")
    i, idat, w, h, ct, bd = 8, b"", 0, 0, None, None
    while i < len(d):
        ln = struct.unpack(">I", d[i:i+4])[0]
        typ, data = d[i+4:i+8], d[i+8:i+8+ln]
        if typ == b"IHDR":
            w, h, bd, ct, _, _, il = struct.unpack(">IIBBBBB", data)
            if bd != 8 or il != 0 or ct not in (2, 6):
                sys.exit("PNG non supporté (8 bits, RGB/RGBA, non entrelacé attendu)")
        elif typ == b"IDAT":
            idat += data
        elif typ == b"IEND":
            break
        i += 12 + ln
    bpp = 4 if ct == 6 else 3
    stride = w * bpp
    raw = zlib.decompress(idat)
    out, prev, p = bytearray(), bytearray(stride), 0
    for _ in range(h):
        f = raw[p]; p += 1
        line = bytearray(raw[p:p+stride]); p += stride
        for x in range(stride):
            a = line[x-bpp] if x >= bpp else 0
            b = prev[x]
            c = prev[x-bpp] if x >= bpp else 0
            if f == 1:   line[x] = (line[x] + a) & 255
            elif f == 2: line[x] = (line[x] + b) & 255
            elif f == 3: line[x] = (line[x] + (a + b) // 2) & 255
            elif f == 4:
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
            elif f != 0:
                sys.exit("filtre PNG inconnu")
        out += line; prev = line
    return w, h, bpp, bytes(out)

def encode(w, h, px):
    raw = bytearray()
    for y in range(h):
        raw.append(0)
        raw += px[y*w*4:(y+1)*w*4]
    def chunk(t, data):
        return struct.pack(">I", len(data)) + t + data + struct.pack(">I", zlib.crc32(t + data) & 0xffffffff)
    return (b"\x89PNG\r\n\x1a\n"
            + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0))
            + chunk(b"IDAT", zlib.compress(bytes(raw), 9))
            + chunk(b"IEND", b""))

src, dst, size = sys.argv[1], sys.argv[2], int(sys.argv[3])
w, h, bpp, px = decode(src)
if w % size or h % size:
    sys.exit("taille source non multiple de la cible")
f = w // size
n = f * f
out = bytearray(size * size * 4)
for y in range(size):
    for x in range(size):
        r = g = b = a = 0
        for dy in range(f):
            base = ((y * f + dy) * w + x * f) * bpp
            for dx in range(f):
                o = base + dx * bpp
                A = px[o+3] if bpp == 4 else 255
                r += px[o] * A; g += px[o+1] * A; b += px[o+2] * A; a += A
        o = (y * size + x) * 4
        if a:                                  # alpha prémultiplié : pas de liseré
            out[o] = round(r / a); out[o+1] = round(g / a); out[o+2] = round(b / a)
            out[o+3] = round(a / n)
open(dst, "wb").write(encode(size, size, bytes(out)))
print(f"   icône {size}x{size} dérivée (coins transparents conservés)")
PY
}

# rsvg-convert et inkscape préservent l'alpha ; Firefox ne l'est que par
# accident, il ne sert donc qu'en dernier recours.
RENDERER=""
for r in rsvg-convert inkscape firefox; do
  if command -v "$r" >/dev/null 2>&1; then RENDERER="$r"; break; fi
done

if [ -s "$ROOT/fightInvaders3D.png" ]; then
  cp "$ROOT/fightInvaders3D.png" "$ICON512"
  SRC="$ICON512"
  echo "   icône : fightInvaders3D.png (image fournie)"
else
  SRC="$ICON_DIR/icon.svg"
  python3 - "$SRC" <<'PY'
import base64, re, sys
html = open("index.html", encoding="utf-8").read()
m = re.search(r'rel="icon"[^>]*href="data:image/svg\+xml;base64,([A-Za-z0-9+/=]+)"', html)
if not m:
    sys.exit("favicon SVG introuvable dans index.html")
open(sys.argv[1], "wb").write(base64.b64decode(m.group(1)))
print("   icône SVG extraite de index.html")
PY
  if [ -n "$RENDERER" ]; then
    render_png "$RENDERER" "$SRC" 512 "$ICON512" && echo "   icône 512 rendue depuis le SVG"
  fi
fi

# Dérivé 256x256 pour l'icône de fenêtre, à partir du 512 : redimensionnement
# qui conserve le canal alpha, pour que les coins arrondis restent transparents.
if [ -s "$ICON512" ] && [ ! -s "$ICON256" ]; then
  downscale_png "$ICON512" "$ICON256" 256
fi

# ---- Electron ------------------------------------------------------------
fetch "$EL_URL" "$EL_ZIP"
rm -rf "$WORK/electron"
mkdir -p "$WORK/electron"
unzip -q -o "$EL_ZIP" -d "$WORK/electron"
echo "   Electron extrait"

# ---- application ---------------------------------------------------------
APP="$WORK/electron/resources/app"
rm -rf "$APP" "$WORK/electron/resources/default_app.asar"
mkdir -p "$APP"
cp index.html "$APP/index.html"
if [ -s "$ICON256" ]; then cp "$ICON256" "$APP/icon.png"
elif [ -s "$ICON512" ]; then cp "$ICON512" "$APP/icon.png"; fi

cat > "$APP/package.json" <<EOF
{
  "name": "fight-invaders-3d",
  "productName": "Fight Invaders 3D",
  "version": "$VERSION",
  "description": "Vintage neon arcade shooter in procedural 3D — single-file HTML5 game wrapped in Electron",
  "main": "main.js",
  "author": "GitKernelDesign",
  "license": "GPL-3.0",
  "homepage": "https://github.com/GitKernelDesign/FightInvaders3D"
}
EOF

cat > "$APP/main.js" <<'MAINJS'
'use strict';

/* Fight Invaders 3D — Electron shell
 *
 * The game itself is a single self-contained HTML file (index.html). This shell
 * only provides a native window, an application icon and a couple of comfort
 * features (full screen, no menu bar, external links kept out of the app).
 */

const { app, BrowserWindow, Menu, screen, shell } = require('electron');
const path = require('path');

const GAME_HTML = path.join(__dirname, 'index.html');
const APP_ICON = path.join(__dirname, 'icon.png');

// Some drivers are blocklisted and would silently drop the 3D scene to software
// rendering; the game needs a real WebGL context.
app.commandLine.appendSwitch('ignore-gpu-blocklist');

let mainWindow = null;

function createWindow() {
  const { width, height } = screen.getPrimaryDisplay().workAreaSize;

  mainWindow = new BrowserWindow({
    width: Math.min(1280, width),
    height: Math.min(860, height),
    minWidth: 400,
    minHeight: 520,
    backgroundColor: '#05010f',
    title: 'Fight Invaders 3D',
    icon: APP_ICON,
    show: false,
    autoHideMenuBar: true,
    webPreferences: {
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
      backgroundThrottling: false,
      spellcheck: false
    }
  });

  mainWindow.setMenuBarVisibility(false);
  mainWindow.once('ready-to-show', () => mainWindow.show());
  mainWindow.loadFile(GAME_HTML);

  // The game is self-contained: nothing should ever replace it in the window,
  // and any external link belongs to the user's browser, not to the app.
  mainWindow.webContents.setWindowOpenHandler(({ url }) => {
    if (/^https?:/i.test(url)) shell.openExternal(url);
    return { action: 'deny' };
  });
  mainWindow.webContents.on('will-navigate', (event, url) => {
    if (url !== mainWindow.webContents.getURL()) {
      event.preventDefault();
      if (/^https?:/i.test(url)) shell.openExternal(url);
    }
  });

  // F11 toggles full screen, Escape leaves it. The pause menu keeps Escape
  // everywhere else, so the game's own shortcut is not stolen.
  mainWindow.webContents.on('before-input-event', (event, input) => {
    if (input.type !== 'keyDown') return;
    if (input.key === 'F11') {
      mainWindow.setFullScreen(!mainWindow.isFullScreen());
      event.preventDefault();
    } else if (input.key === 'Escape' && mainWindow.isFullScreen()) {
      mainWindow.setFullScreen(false);
      event.preventDefault();
    }
  });

  mainWindow.on('closed', () => { mainWindow = null; });
}

app.whenReady().then(() => {
  Menu.setApplicationMenu(null);
  createWindow();
  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on('window-all-closed', () => app.quit());
MAINJS
chmod 644 "$APP"/*

# ---- AppDir --------------------------------------------------------------
rm -rf "$APPDIR"
cp -a "$WORK/electron" "$APPDIR"
mkdir -p "$APPDIR/usr/share/applications" \
         "$APPDIR/usr/share/icons/hicolor/256x256/apps" \
         "$APPDIR/usr/share/icons/hicolor/512x512/apps"

if [ -s "$ICON512" ]; then
  cp "$ICON512" "$APPDIR/fightinvaders3d.png"
  cp "$ICON512" "$APPDIR/usr/share/icons/hicolor/512x512/apps/fightinvaders3d.png"
  [ -s "$ICON256" ] && cp "$ICON256" "$APPDIR/usr/share/icons/hicolor/256x256/apps/fightinvaders3d.png"
  ln -sf fightinvaders3d.png "$APPDIR/.DirIcon"
else
  cp "$SRC" "$APPDIR/fightinvaders3d.svg"
  ln -sf fightinvaders3d.svg "$APPDIR/.DirIcon"
fi

cat > "$APPDIR/fightinvaders3d.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Fight Invaders 3D
GenericName=Arcade Game
Comment=Vintage neon arcade shooter in procedural 3D
Exec=AppRun
Icon=fightinvaders3d
Terminal=false
Categories=Game;ArcadeGame;
Keywords=arcade;invaders;shooter;retro;neon;3d;
X-AppImage-Version=$VERSION
EOF
cp "$APPDIR/fightinvaders3d.desktop" "$APPDIR/usr/share/applications/"

cat > "$APPDIR/AppRun" <<'EOF'
#!/bin/bash
# Fight Invaders 3D — Electron AppImage
set -u
HERE="$(dirname "$(readlink -f "$0")")"
export APPDIR="$HERE"
# The SUID sandbox helper cannot keep its setuid bit on a read-only squashfs
# mount, so the setuid path is disabled; the namespace sandbox stays available.
exec "$HERE/electron" --disable-setuid-sandbox "$@"
EOF
chmod +x "$APPDIR/AppRun"

# ---- fabrication ---------------------------------------------------------
fetch "$TOOL_URL" "$TOOL"
chmod +x "$TOOL"

echo "== construction de $(basename "$OUT")"
rm -f "$OUT"
ARCH=x86_64 "$TOOL" --no-appstream "$APPDIR" "$OUT" >/dev/null
chmod +x "$OUT"

echo
echo "   $(basename "$OUT")  ($(du -h "$OUT" | cut -f1))"
echo "   Lancer : ./$(basename "$OUT")"
echo "   Sans FUSE : APPIMAGE_EXTRACT_AND_RUN=1 ./$(basename "$OUT")"
