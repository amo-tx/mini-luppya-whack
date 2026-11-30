/*
 * 迷你露帕世界 · 简体中文汉化版 — SEA 宿主
 * 单文件 exe：内嵌 index.html + Godot 引擎(wasm/js) + 汉化游戏包(pck)，
 * 本机回环 HTTP + Edge/Chrome --app 窗口，完全离线本地运行。
 */
'use strict';

// GUI 子系统 stdout 可能无效，包 try/catch
['log', 'error', 'warn'].forEach(k => {
  const orig = console[k].bind(console);
  console[k] = (...a) => { try { orig(...a); } catch (e) {} };
});

const http = require('http');
const fs = require('fs');
const path = require('path');
const os = require('os');
const { spawn } = require('child_process');

let seaGetAsset = null;
try {
  const sea = require('node:sea');
  if (sea.isSea()) seaGetAsset = k => Buffer.from(sea.getAsset(k));
} catch (e) {}

const GAME_DIR = path.join(__dirname, '..');
const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.wasm': 'application/wasm',
  '.pck': 'application/octet-stream',
  '.png': 'image/png',
  '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg',
  '.ico': 'image/x-icon',
  '.json': 'application/json; charset=utf-8',
};

function readAsset(rel) {
  try {
    const p = path.join(GAME_DIR, rel);
    if (fs.existsSync(p) && fs.statSync(p).isFile()) return fs.readFileSync(p);
  } catch (e) {}
  if (seaGetAsset) {
    try { const buf = seaGetAsset(rel); if (buf) return buf; } catch (e) {}
  }
  return null;
}

let lastPing = Date.now();
const server = http.createServer((req, res) => {
  try {
    const url = new URL(req.url, 'http://127.0.0.1');
    // 防 DNS rebinding：校验 Host
    if (!/^(127\.0\.0\.1|localhost)(:\d+)?$/.test(req.headers.host || '')) {
      res.writeHead(403); res.end(); return;
    }
    if (url.pathname === '/ping') { lastPing = Date.now(); res.writeHead(204); res.end(); return; }

    let rel = decodeURIComponent(url.pathname).replace(/^\/+/, '');
    if (rel === '' || rel.endsWith('/')) rel += 'index.html';
    const body = readAsset(rel);
    if (!body) { res.writeHead(404, { 'Content-Type': 'text/plain' }); res.end('404'); return; }

    const type = MIME[path.extname(rel).toLowerCase()] || 'application/octet-stream';
    const range = req.headers.range;
    if (range && /^bytes=\d*-\d*$/.test(range)) {
      const [a, b] = range.replace('bytes=', '').split('-').map(Number);
      const start = a || 0, end = (b && b < body.length) ? b : body.length - 1;
      res.writeHead(206, {
        'Content-Type': type,
        'Content-Range': `bytes ${start}-${end}/${body.length}`,
        'Accept-Ranges': 'bytes',
        'Content-Length': end - start + 1,
      });
      res.end(body.slice(start, end + 1));
    } else {
      res.writeHead(200, { 'Content-Type': type, 'Accept-Ranges': 'bytes', 'Content-Length': body.length });
      res.end(body);
    }
  } catch (e) {
    try { res.writeHead(500); res.end('500'); } catch (e2) {}
  }
});

function findBrowser() {
  const candidates = [
    'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
    'C:/Program Files/Microsoft/Edge/Application/msedge.exe',
    'C:/Program Files/Google/Chrome/Application/chrome.exe',
    'C:/Program Files (x86)/Google/Chrome/Application/chrome.exe',
    path.join(process.env.LOCALAPPDATA || '', 'Google/Chrome/Application/chrome.exe'),
  ];
  for (const c of candidates) { try { if (fs.existsSync(c)) return c; } catch (e) {} }
  return null;
}

const FIXED_PORT = Number(process.env.LUPPYA_PORT || 0);
server.listen(FIXED_PORT, '127.0.0.1', () => {
  const port = server.address().port;
  const url = `http://127.0.0.1:${port}/`;
  console.log('[sea] serving', url);

  if (process.env.WATCH_WINDOW === '0') { setInterval(() => {}, 1 << 30); return; }

  const exe = findBrowser();
  const profile = path.join(os.tmpdir(), 'mini-luppya-zh-profile');
  try { fs.mkdirSync(profile, { recursive: true }); } catch (e) {}
  if (exe) {
    spawn(exe, [
      `--app=${url}`,
      `--user-data-dir=${profile}`,
      '--window-size=560,960', '--window-pos=center',
      '--no-first-run', '--no-default-browser-check',
      '--disable-sync', '--disable-extensions',
      '--disable-features=Translate,msEdgeTranslate,msEdgeIdentityFeature',
    ], { detached: true, stdio: 'ignore' }).unref();
  } else {
    spawn('cmd', ['/c', 'start', url], { detached: true, stdio: 'ignore' }).unref();
  }
});

// 心跳超时退出：页面每 5s ping，30s 无响应 = 窗口已关
if (process.env.WATCH_WINDOW !== '0') {
  const watchdog = setInterval(() => {
    if (Date.now() - lastPing > 30000) {
      console.log('[sea] no ping for 30s, exiting');
      process.exit(0);
    }
  }, 5000);
  watchdog.unref();
}
lastPing = Date.now();
