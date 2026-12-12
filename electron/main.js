'use strict';

/* Fight Invaders 3D — Electron shell
 *
 * The game itself is a single self-contained HTML file (index.html). This shell
 * only provides a native window, an application icon and a couple of comfort
 * features (full screen, no menu bar, external links kept out of the app).
 *
 * The same file is used by every package: the Linux AppImage and the Windows
 * portable / setup builds (see electron-builder.yml).
 */

const { app, BrowserWindow, Menu, screen, shell } = require('electron');
const path = require('path');

const GAME_HTML = path.join(__dirname, '..', 'index.html');
const APP_ICON = path.join(__dirname, '..', 'build', 'icon.png');

// Some drivers are blocklisted and would silently drop the 3D scene to software
// rendering; the game needs a real WebGL context.
app.commandLine.appendSwitch('ignore-gpu-blocklist');

// A single instance is enough: a second launch focuses the window already open
// instead of stacking two copies of the game on top of each other.
if (!app.requestSingleInstanceLock()) {
  app.quit();
}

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

  app.on('second-instance', () => {
    if (!mainWindow) return;
    if (mainWindow.isMinimized()) mainWindow.restore();
    mainWindow.focus();
  });

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on('window-all-closed', () => app.quit());
