'use strict';

/* Rebuilds build/icon.png from build/icon.b64.
 *
 * The repository carries no binary: the 512x512 application icon is stored as
 * base64 text, and electron-builder gets the PNG it needs from here. The script
 * is idempotent, so every packaging script can run it without thinking twice.
 */

const fs = require('fs');
const path = require('path');

const root = path.join(__dirname, '..');
const source = path.join(root, 'build', 'icon.b64');
const target = path.join(root, 'build', 'icon.png');

const encoded = fs.readFileSync(source, 'utf8').replace(/\s+/g, '');
const png = Buffer.from(encoded, 'base64');

if (png.length === 0 || png.readUInt32BE(0) !== 0x89504e47) {
  throw new Error('build/icon.b64 does not hold a PNG');
}

fs.writeFileSync(target, png);
console.log('build/icon.png written (' + png.length + ' bytes)');
