#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""迷你露帕排行榜中继 v2 (MiniLuppya rank relay).

在 v1 纯转发的基础上新增两个能力:
  1. 中文名支持 —— 上游只接受 [가-힣a-zA-Z0-9]{2,10}。
     含中文(或其它上游不允许字符)的昵称在本地生成安全别名转发,
     并在所有响应里把别名替换回中文原名, 对客户端完全透明。
  2. 打地鼠(whack)榜单 —— 上游只认 7 个固定 board, 本地自建 whack 榜:
     /submit(board=whack) 存本地; /board、/me 合并注入; /page?board=whack 本地分页。

v1 特性保留: 只放行白名单路由, 256KB 体积上限, 12s 上游超时, CORS *。

用法:
    python rank_relay.py --port 8099

环境变量:
    UPSTREAM   上游地址, 默认被墙的 Cloudflare Worker
    RELAY_TOKEN 可选共享令牌; 设置后要求请求头 X-Relay-Token 匹配
"""

import argparse
import json
import os
import re
import ssl
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
import uuid
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

UPSTREAM = os.environ.get(
    "UPSTREAM", "https://mini-luppya-rank.febrero0713.workers.dev"
).rstrip("/")
# 伴侣小游戏《快逃！红薯！》排行榜上游（同样被 SNI 阻断），走 /goguma/* 前缀
GOGUMA_UPSTREAM = os.environ.get(
    "GOGUMA_UPSTREAM", "https://goguma-rank.febrero0713.workers.dev"
).rstrip("/")
GOGUMA_PREFIX = "/goguma"
GOGUMA_ALLOWED_PATHS = {"/board", "/me", "/name", "/submit", "/run"}
TOKEN = os.environ.get("RELAY_TOKEN", "").strip()

# 只放行游戏真正用到的路由, 避免成为开放代理
ALLOWED_PATHS = {
    "/board", "/page", "/me", "/version", "/name", "/submit", "/run",
    "/life", "/stats", "/rainbow", "/backup", "/restore", "/market",
    "/time", "/gifts", "/claim", "/boss", "/boss_tap", "/boss_give",
    "/boss_claim", "/boss_claim_all", "/boss_week", "/fix", "/fix_done",
    "/icon", "/bar",
}
MAX_BODY = 256 * 1024
TIMEOUT = 12

# ---------- 本地持久化 ----------
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
NAMES_FILE = os.path.join(BASE_DIR, "relay_names.json")
WHACK_FILE = os.path.join(BASE_DIR, "relay_whack.json")

# 上游昵称规则: 2~10 个字符, 仅韩文/英文/数字
NAME_OK = re.compile(r"^[가-힣a-zA-Z0-9]{2,10}$")
PAGE_SIZE = 100

_lock = threading.Lock()
_names = {}   # device -> {"display": str, "alias": str}
_alias2display = {}  # alias -> display (display != alias 时才有)
_whack = {}   # device -> {"device","name","tag","score","info","ts"}


def _load_json(path, default):
    try:
        with open(path, "r", encoding="utf-8") as f:
            return json.load(f)
    except Exception:
        return default


def _save_json(path, obj):
    tmp = path + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(obj, f, ensure_ascii=False)
    os.replace(tmp, path)


def names_load():
    global _names, _alias2display
    _names = _load_json(NAMES_FILE, {})
    _alias2display = {}
    for v in _names.values():
        if isinstance(v, dict) and v.get("alias") and v["alias"] != v.get("display"):
            _alias2display[v["alias"]] = v["display"]


def names_save():
    _save_json(NAMES_FILE, _names)


def whack_load():
    global _whack
    _whack = _load_json(WHACK_FILE, {})


def whack_save():
    _save_json(WHACK_FILE, _whack)


def whack_rows():
    rows = []
    for dev, e in _whack.items():
        if not isinstance(e, dict):
            continue
        rows.append([e.get("name", "?"), int(e.get("tag", 0) or 0),
                     float(e.get("score", 0) or 0),
                     e.get("info") or {}, 0])
    rows.sort(key=lambda r: -r[2])
    return rows


def whack_rank_of(device):
    entries = sorted(_whack.values(),
                     key=lambda e: -(float(e.get("score", 0) or 0)))
    for i, e in enumerate(entries):
        if isinstance(e, dict) and e.get("device") == device:
            return i + 1
    return 0


def rewrite_aliases(obj):
    """递归把 JSON 里所有别名字符串替换回中文原名。"""
    if isinstance(obj, str):
        return _alias2display.get(obj, obj)
    if isinstance(obj, list):
        return [rewrite_aliases(x) for x in obj]
    if isinstance(obj, dict):
        return {k: rewrite_aliases(v) for k, v in obj.items()}
    return obj


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    server_version = "LuppyaRelay/2.0"

    # ---------- 工具 ----------
    def _json(self, code, obj):
        data = json.dumps(obj, ensure_ascii=False).encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(data)

    def _route_ok(self):
        path = self.path.split("?", 1)[0]
        if path == GOGUMA_PREFIX or path.startswith(GOGUMA_PREFIX + "/"):
            return path[len(GOGUMA_PREFIX):] in GOGUMA_ALLOWED_PATHS
        return path.rstrip("/") in ALLOWED_PATHS or path in ALLOWED_PATHS

    def _authorized(self):
        if not TOKEN:
            return True
        return self.headers.get("X-Relay-Token", "") == TOKEN

    def _read_body(self):
        try:
            length = int(self.headers.get("Content-Length") or 0)
        except ValueError:
            return None
        if length > MAX_BODY or length < 0:
            return None
        return self.rfile.read(length) if length > 0 else b""

    # ---------- 本地处理: whack ----------
    def _handle_whack_submit(self, body):
        device = str(body.get("device", ""))
        info = body.get("info")
        try:
            score = float((info or {}).get("score", 0))
        except Exception:
            score = 0.0
        if not device or not isinstance(info, dict) or score <= 0:
            return self._json(400, {"error": "bad_request"})

        ent = _names.get(device) or {}
        name = ent.get("display") or ""
        if not name:
            # 未经过本中继 /name 的设备: 问一次上游要名字
            up = self._upstream_json("GET", "/me?device=" + device, None)
            if isinstance(up, dict) and up.get("name"):
                name = str(up["name"])
                _names[device] = {"display": name, "alias": name}
                names_save()
        if not name:
            return self._json(400, {"error": "no_name"})

        with _lock:
            old = _whack.get(device)
            if not isinstance(old, dict) or score > float(old.get("score", 0) or 0):
                _whack[device] = {
                    "device": device, "name": name,
                    "tag": int(ent.get("tag", 0) or 0),
                    "score": score, "info": info,
                    "ts": int(time.time() * 1000),
                }
                whack_save()
        rank = whack_rank_of(device)
        best = float(_whack.get(device, {}).get("score", 0) or 0)
        return self._json(200, {"best": {"score": best, "rank": rank}})

    def _handle_whack_page(self, qs):
        try:
            page = int((qs.get("page", ["0"]))[0])
        except Exception:
            page = 0
        page = max(0, page)
        rows = whack_rows()
        part = rows[page * PAGE_SIZE:(page + 1) * PAGE_SIZE]
        return self._json(200, {
            "board": "whack", "page": page,
            "from": page * PAGE_SIZE + 1, "at": len(rows),
            "top": part, "more": (page + 1) * PAGE_SIZE < len(rows),
        })

    def _handle_name(self, body):
        """设置昵称: 上游不允许的字符 -> 本地别名。"""
        nick = str(body.get("name", "")).strip()
        device = str(body.get("device", ""))
        if not device:
            return self._json(400, {"error": "bad_device"})
        if NAME_OK.match(nick):
            body["name"] = nick  # 上游可直接接受, 不需要别名
        else:
            body["name"] = "zp" + uuid.uuid4().hex[:8]  # 10 字符安全别名
        payload = json.dumps(body, ensure_ascii=False).encode("utf-8")
        code, ctype, data = self._upstream("POST", "/name", payload)
        if code == 200:
            try:
                resp = json.loads(data.decode("utf-8"))
            except Exception:
                resp = {}
            with _lock:
                _names[device] = {"display": nick, "alias": body["name"],
                                  "tag": int(resp.get("tag", 0) or 0)}
                if body["name"] != nick:
                    _alias2display[body["name"]] = nick
                names_save()
            resp["name"] = nick
            return self._json(200, resp)
        try:
            err = json.loads(data.decode("utf-8"))
        except Exception:
            err = {"error": "name_failed"}
        return self._json(code, err)

    # ---------- 上游 ----------
    def _upstream(self, method, path_with_query, payload):
        req = urllib.request.Request(UPSTREAM + path_with_query,
                                     data=payload, method=method)
        req.add_header("Content-Type", "application/json")
        req.add_header("User-Agent", "LuppyaRelay/2.0")
        try:
            with urllib.request.urlopen(req, timeout=TIMEOUT) as resp:
                return resp.status, resp.headers.get(
                    "Content-Type", "application/json"), resp.read()
        except urllib.error.HTTPError as e:
            return e.code, e.headers.get(
                "Content-Type", "application/json"), e.read()
        except Exception as e:
            sys.stderr.write("upstream error: %r\n" % (e,))
            return 502, "application/json", b'{"error":"offline"}'

    def _upstream_json(self, method, path_with_query, payload):
        code, _, data = self._upstream(method, path_with_query, payload)
        if code != 200:
            return None
        try:
            return json.loads(data.decode("utf-8"))
        except Exception:
            return None

    # ---------- 核心转发 ----------
    def _forward(self, method):
        if not self._route_ok():
            return self._json(404, {"error": "bad_route"})
        if not self._authorized():
            return self._json(403, {"error": "forbidden"})

        body = self._read_body()
        if body is None and method == "POST":
            return self._json(400, {"error": "bad_length"})

        parsed = {}
        try:
            if body:
                parsed = json.loads(body.decode("utf-8"))
                if not isinstance(parsed, dict):
                    parsed = {}
        except Exception:
            parsed = {}

        path_only = self.path.split("?", 1)[0]
        qs = urllib.parse.parse_qs(self.path.split("?", 1)[1]) if "?" in self.path else {}

        # --- 本地特例: whack ---
        if path_only == "/submit" and str(parsed.get("board", "")) == "whack":
            return self._handle_whack_submit(parsed)
        if path_only == "/page" and qs.get("board", [""])[0] == "whack":
            return self._handle_whack_page(qs)

        # --- 本地特例: 昵称 ---
        if path_only == "/name" and method == "POST":
            return self._handle_name(parsed)

        if path_only.startswith(GOGUMA_PREFIX + "/"):
            url = GOGUMA_UPSTREAM + self.path[len(GOGUMA_PREFIX):]
        else:
            url = UPSTREAM + self.path
        req = urllib.request.Request(url, data=body if body else None,
                                     method=method)
        req.add_header("Content-Type",
                       self.headers.get("Content-Type") or "application/json")
        req.add_header("User-Agent",
                       self.headers.get("User-Agent") or "LuppyaRelay/2.0")

        try:
            with urllib.request.urlopen(req, timeout=TIMEOUT) as resp:
                payload = resp.read()
                code = resp.status
                ctype = resp.headers.get("Content-Type", "application/json")
        except urllib.error.HTTPError as e:
            payload = e.read()
            code = e.code
            ctype = e.headers.get("Content-Type", "application/json")
        except Exception as e:
            sys.stderr.write("upstream error: %r\n" % (e,))
            return self._json(502, {"error": "offline"})

        # --- 响应改写 ---
        if "json" in ctype:
            try:
                data = json.loads(payload.decode("utf-8"))
            except Exception:
                data = None
            if data is not None:
                if path_only == "/board" and isinstance(data.get("boards"), dict):
                    rows = whack_rows()
                    data["boards"]["whack"] = {
                        "count": len(rows), "top": rows[:PAGE_SIZE],
                        "ladder": [],
                    }
                elif path_only == "/me":
                    dev = qs.get("device", [""])[0]
                    if isinstance(data.get("best"), dict):
                        e = _whack.get(dev)
                        if isinstance(e, dict):
                            data["best"]["whack"] = {
                                "score": float(e.get("score", 0) or 0),
                                "rank": whack_rank_of(dev),
                            }
                data = rewrite_aliases(data)
                payload = json.dumps(data, ensure_ascii=False).encode("utf-8")

        self._reply(code, ctype, payload)

    def _reply(self, code, ctype, payload):
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(payload)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(payload)

    # ---------- HTTP 方法 ----------
    def do_GET(self):
        self._forward("GET")

    def do_POST(self):
        self._forward("POST")

    def do_OPTIONS(self):
        self.send_response(204)
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
        self.send_header("Access-Control-Allow-Headers",
                         "Content-Type, X-Relay-Token")
        self.send_header("Content-Length", "0")
        self.end_headers()

    def do_HEAD(self):
        self.send_response(200)
        self.send_header("Content-Length", "0")
        self.end_headers()

    def log_message(self, fmt, *args):
        sys.stderr.write("%s - %s\n" % (self.address_string(), fmt % args))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="0.0.0.0")
    ap.add_argument("--port", type=int, default=18080)
    ap.add_argument("--cert", help="TLS 证书链 (fullchain.pem), 给了就走 HTTPS")
    ap.add_argument("--key", help="TLS 私钥 (privkey.pem)")
    args = ap.parse_args()

    names_load()
    whack_load()

    srv = ThreadingHTTPServer((args.host, args.port), Handler)

    if args.cert and args.key:
        ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        ctx.load_cert_chain(args.cert, args.key)
        ctx.minimum_version = ssl.TLSVersion.TLSv1_2
        srv.socket = ctx.wrap_socket(srv.socket, server_side=True)
        scheme = "https"
    else:
        scheme = "http"

    sys.stderr.write("relay v2 up: %s://%s:%d -> %s\n"
                     % (scheme, args.host, args.port, UPSTREAM))
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
