/*
 * 打地鼠 · Monyami Edition — SEA 宿主
 * 单文件 exe：内嵌 index.html + assets/*，本机回环 HTTP + Edge/Chrome --app 窗口。
 * 开发模式（node server.js 直接跑）从磁盘读文件；SEA 模式优先磁盘、回退内嵌。
 */
'use strict';

/* GUI 子系统没有控制台，stdout 句柄可能无效 —— 全部包 try/catch */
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

const GAME_DIR = path.join(__dirname, '..', '');   // 开发模式下 index.html 所在目录
const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.webm': 'video/webm',
  '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg',
  '.png': 'image/png', '.gif': 'image/gif',
  '.js': 'text/javascript; charset=utf-8', '.css': 'text/css; charset=utf-8',
  '.ico': 'image/x-icon',
};

function readAsset(rel) {
  // 优先磁盘（开发期改了立刻生效），找不到回退内嵌
  try {
    const p = path.join(GAME_DIR, rel);
    if (fs.existsSync(p) && fs.statSync(p).isFile()) return fs.readFileSync(p);
  } catch (e) {}
  if (seaGetAsset) {
    try {
      const buf = seaGetAsset(rel);
      if (buf) return buf;
    } catch (e) {}   // 缺失键抛异常 → 回退 404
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

/* ---- find a browser exe ---- */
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

server.listen(0, '127.0.0.1', () => {
  const port = server.address().port;
  const url = `http://127.0.0.1:${port}/`;
  console.log('[sea] serving', url);

  // watchWindow:false 模式（调试）—— 只起服务不开窗口
  if (process.env.WATCH_WINDOW === '0') { setInterval(() => {}, 1 << 30); return; }

  const exe = findBrowser();
  const profile = path.join(os.tmpdir(), 'monyami-whackamole-profile');
  try { fs.mkdirSync(profile, { recursive: true }); } catch (e) {}
  if (exe) {
    spawn(exe, [
      `--app=${url}`,
      `--user-data-dir=${profile}`,
      '--window-size=620,900', '--window-pos=center',
      '--no-first-run', '--no-default-browser-check',
      '--disable-sync', '--disable-extensions',
      '--disable-features=Translate,msEdgeTranslate,msEdgeIdentityFeature',
    ], { detached: true, stdio: 'ignore' }).unref();
  } else {
    spawn('cmd', ['/c', 'start', url], { detached: true, stdio: 'ignore' }).unref();
  }
});

/* 心跳超时退出（页面每 5s ping 一次，25s 没动静 = 窗口已关）
 * 调试模式（WATCH_WINDOW=0，无窗口无 ping）不启用，避免自己跑掉 */
if (process.env.WATCH_WINDOW !== '0') {
  const watchdog = setInterval(() => {
    if (Date.now() - lastPing > 25000) {
      console.log('[sea] no ping for 25s, exiting');
      process.exit(0);
    }
  }, 5000);
  watchdog.unref();
}
/* 保底：从未收到过 ping 的前 5 分钟内不给 watchdog 误杀窗口加载慢的情况 */
lastPing = Date.now();
