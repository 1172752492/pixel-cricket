const fs = require('fs');
const path = 'd:\\电子斗蛐蛐游戏开发2\\index.html';
const h = fs.readFileSync(path, 'utf-8');
const m = h.match(/<script>([\s\S]*?)<\/script>/);
const js = m[1];
const tmp = process.env.TEMP || 'C:\\WINDOWS\\TEMP';
const tmpFile = tmp + '\\check8.js';
fs.writeFileSync(tmpFile, js, 'utf-8');
const { execSync } = require('child_process');
try {
  execSync('node --check ' + tmpFile, { stdio: 'inherit' });
  console.log('Syntax OK');
} catch (e) {
  console.log('SYNTAX ERROR');
}
