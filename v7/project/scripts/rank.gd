extends Node







# 国内被墙,走自有 VPS 中继(v2:支持中文名别名 + 本地 whack 榜)
const SERVER = "http://20.18.11.64:8099"
const FILE = "user://rank.json"
const BOARD_FILE = "user://rank_board.json"
# whack(打地鼠)为本地中继自建榜,其余 6 个为上游原生榜
const BOARDS = ["grow", "catch", "jar", "tower", "dig", "cling", "gazua", "whack"]
const BOARD_NAMES = {"grow": "키우기", "catch": "잡아라", "jar": "합쳐라", "tower": "쌓아라", "dig": "내려가", "cling": "먹어라", "gazua": "가즈아", "whack": "때려라"}

const GROW_STEP = 1000000

const VERSION = "2026-11-30"

var outdated: = false


const ENDING_BASE = 1000000000
const ENDING_STEP = 1000000
const TOWER_STEP = 1000000

const PAGE = 100
const NAME_MIN = 2
const NAME_MAX = 10
const TIMEOUT = 8.0


const GROW_EVERY = 300.0
const GROW_GAP = 60.0


const RUN_MIN = 60.0
const RUN_QUEUE = 20
const LIFE_QUEUE = 50
const RUN_LIST = 120
const RUN_BUDGET = 20000
const RUN_TEXT = 80
const RUN_DEPTH = 5
const RUN_KEYS = 80

const ERRORS = {
	"name_length": "닉네임은 2~10자예요", 
	"name_chars": "닉네임은 한글 · 영문 · 숫자만 쓸 수 있어요", 
	"name_word": "쓸 수 없는 낱말이 들어 있어요", 
	"rename_today": "닉네임은 하루에 한 번 · 자정 뒤에 바꿀 수 있어요", 
	"name_full": "그 닉네임은 자리가 다 찼어요 · 다른 닉네임을 써 주세요", 
	"too_many": "잠시 뒤에 다시 해 주세요", 
	"no_name": "닉네임을 먼저 정해 주세요", 
	"offline": "서버에 닿지 못했어요 · 다음에 다시 보내요", 
}

const NAME_OFFLINE = "서버에 닿지 못했어요 · 잠시 뒤에 다시 해 주세요"
const REFUSED_TEXT = "올릴 수 없는 기록이에요"

const HELD_TEXT = "기록을 확인하고 있어요 · 확인이 끝나면 순위에 올라가요"

var live: = false
var server: = SERVER

var path: = ""

var fake: Callable


var data: Dictionary = {}

var board: Dictionary = {}

var me: Dictionary = {}

var grow_since: = 0.0
var grow_due: = false


var open_key: = ""

var rainbow_owned: = false

var pages: Dictionary = {}
var _paging: Dictionary = {}

var stats_day: = ""
var _busy: = false
var _runs_busy: = false
var _lives_busy: = false

func enabled() -> bool:
	return fake.is_valid() or (live and server != "")

func joined() -> bool:
	return enabled() and bool(data.get("joined", false)) and str(data.get("name", "")) != ""


func auto() -> bool:
	return bool(data.get("auto", true))


func shown() -> String:
	return str(data.get("name", ""))

func label() -> String:
	return "%s#%d" % [shown(), int(data.get("tag", 0))]




func start() -> void :
	load_file()
	load_board()
	retry()
	if joined(): fetch_me()

func load_file() -> void :
	data = {}
	if path == "": return
	for at in [path, path + ".tmp"]:
		if not FileAccess.file_exists(at): continue
		var parsed = JSON.parse_string(FileAccess.get_file_as_string(at))
		if parsed is Dictionary:
			data = _clean(parsed)

			if not data.me.is_empty(): me = {"best": data.me.duplicate(true)}
			return


static func _clean(raw: Dictionary) -> Dictionary:
	var out = {}
	var id = str(raw.get("device", ""))
	if id.length() == 32 and id.is_valid_hex_number(): out.device = id.to_lower()
	if raw.get("name", null) is String: out.name = raw.name
	if raw.get("tag", null) is float or raw.get("tag", null) is int: out.tag = int(raw.tag)
	if raw.get("renamed", null) is String: out.renamed = raw.renamed
	if raw.get("joined", null) is bool: out.joined = raw.joined
	if raw.get("auto", null) is bool: out.auto = raw.auto
	if raw.get("gazua_day", null) is String: out.gazua_day = raw.gazua_day
	if raw.get("rainbow", null) is bool: out.rainbow = raw.rainbow
	var best = {}
	var waiting = {}
	if raw.get("best", null) is Dictionary:
		for kind in BOARDS:
			var n = raw.best.get(kind, null)
			if (n is float or n is int) and is_finite(float(n)): best[kind] = float(n)
	if raw.get("waiting", null) is Dictionary:
		for kind in BOARDS:
			var info = raw.waiting.get(kind, null)
			if not info is Dictionary or not sendable(kind, info): continue

			for key in info:
				if info[key] is float and is_finite(info[key]) and info[key] == floorf(info[key]) and absf(info[key]) < 1e+15: info[key] = int(info[key])
			waiting[kind] = info
	out.best = best
	out.waiting = waiting
	out.runs = (raw.get("runs", []) as Array).filter( func(r): return r is Dictionary) if raw.get("runs", null) is Array else []
	out.lives = (raw.lives as Array).filter( func(life): return life is Dictionary).slice( - LIFE_QUEUE) if raw.get("lives", null) is Array else []
	out.me = _clean_me(raw.get("me", null))
	return out


static func _clean_me(raw) -> Dictionary:
	var out = {}
	if not raw is Dictionary: return out
	for kind in BOARDS:
		var row = raw.get(kind, null)
		if not row is Dictionary: continue
		var score = row.get("score", null)
		var place = row.get("rank", null)
		if not (score is float or score is int) or not (place is float or place is int) or not is_finite(float(score)): continue
		out[kind] = {"score": float(score), "rank": int(place), "info": row.get("info", {}) if row.get("info", null) is Dictionary else {}}
	return out

func save_file() -> void :
	if path == "": return
	var temp = path + ".tmp"
	var file = FileAccess.open(temp, FileAccess.WRITE)
	if file == null: return
	file.store_string(JSON.stringify(data))
	file.close()
	DirAccess.rename_absolute(ProjectSettings.globalize_path(temp), ProjectSettings.globalize_path(path))


func device() -> String:
	var id = str(data.get("device", ""))
	if id.length() != 32:
		id = Crypto.new().generate_random_bytes(16).hex_encode()
		data.device = id
		save_file()
	return id




static func korean_date(unix: float = -1.0) -> String:
	var at = Time.get_unix_time_from_system() if unix < 0.0 else unix
	return Time.get_date_string_from_unix_time(int(at) + 9 * 3600)

func renamed_today() -> bool:
	return str(data.get("renamed", "")) == korean_date()


static func name_problem(nick: String) -> String:
	var n = nick.strip_edges()
	if n.length() < NAME_MIN or n.length() > NAME_MAX: return "name_length"
	# 放开中文(含 CJK 统一表意文字);其它仍走上游规则。
	# 含中文的昵称由中继生成安全别名转发,显示层仍用原名。
	var ok = RegEx.create_from_string("^[가-힣a-zA-Z0-9一-鿿]+$")
	if ok.search(n) == null: return "name_chars"
	return ""


func set_nickname(nick: String, done: Callable = Callable()) -> void :
	var problem = name_problem(nick)
	if problem != "" or not enabled():
		if done.is_valid(): done.call(400 if problem != "" else 0, {"error": problem if problem != "" else "offline"})
		return
	_send("POST", "/name", {"device": device(), "name": nick.strip_edges()}, func(status: int, body: Dictionary):
		if status == 200:
			data.name = str(body.get("name", nick.strip_edges()))
			data.tag = int(body.get("tag", 0))
			data.renamed = str(body.get("renamed", ""))
			data.joined = true
			save_file()
			retry()
		if done.is_valid(): done.call(status, body))

func error_text(status: int, body: Dictionary) -> String:

	if status == 0: return ERRORS.get(str(body.get("error", "")), ERRORS.offline)
	if bool(body.get("held", false)): return HELD_TEXT
	return ERRORS.get(str(body.get("error", "")), REFUSED_TEXT)


func leave() -> void :
	data.joined = false
	data.waiting = {}
	data.runs = []
	save_file()



func adopt(row) -> bool:
	if not row is Dictionary: return false
	var id = str(row.get("device", ""))
	if id.length() != 32 or not id.is_valid_hex_number() or not row.get("name", null) is String: return false
	data = {"device": id.to_lower(), "name": row.name, "tag": int(row.get("tag", 0)), "renamed": str(row.get("renamed", "")), "joined": true, "auto": true, 
		"best": {}, "waiting": {}, "runs": [], "me": {}}
	me = {}
	save_file()
	fetch_me()
	send_rainbow()
	return true

func set_auto(on: bool) -> void :
	data.auto = on
	save_file()
	if on: retry()




static func score_of(kind: String, info: Dictionary) -> float:
	match kind:
		"grow":
			if info.has("food"): return ending_score(float(info.food))
			return float(info.get("rebirths", 0)) * GROW_STEP + float(info.get("level", 0))
		"catch": return float(info.get("time", 0.0))
		"jar": return float(info.get("score", 0))
		"tower": return float(info.get("floor", 0)) * TOWER_STEP + float(info.get("perfect", 0))
		"dig": return float(info.get("score", 0))
		"cling": return float(info.get("score", 0))
		"whack": return float(info.get("score", 0))

		"gazua": return floorf(float(info.get("profit", 0.0)))
	return 0.0

static func ending_score(food: float) -> float:
	return ENDING_BASE + floorf(log(maxf(food, 1.0)) / log(10.0) * ENDING_STEP)


static func ending_food(score: float) -> float:
	return pow(10.0, (score - ENDING_BASE) / ENDING_STEP)


static func sendable(kind: String, info: Dictionary) -> bool:
	if kind == "gazua": return (info.get("profit", null) is float or info.get("profit", null) is int) and is_finite(float(info.profit))
	return score_of(kind, info) > 0.0


static func over(kind: String, score: float, was: float) -> bool:
	if kind == "gazua" and was <= 0.0: return score != was
	return score > was

func best_sent(kind: String) -> float:
	return float(data.get("best", {}).get(kind, 0.0))

func waiting() -> Dictionary:
	var w = data.get("waiting", {})
	return w if w is Dictionary else {}


func offer(kind: String, info: Dictionary) -> void :
	if not joined() or not kind in BOARDS: return
	if kind == "gazua": _gazua_new_day(str(info.get("day", "")))
	if not sendable(kind, info): return
	var score = score_of(kind, info)
	var best = data.get("best", {})
	var sent: bool = best is Dictionary and best.has(kind)
	var w = waiting()
	if not w.has(kind) and sent and not over(kind, score, float(best[kind])): return
	if sent and float(best[kind]) > 0.0 and score <= float(best[kind]): return
	if w.has(kind) and not over(kind, score, score_of(kind, w[kind])): return
	w[kind] = info.duplicate(true)
	data.waiting = w
	save_file()

	if kind == "gazua" and score <= 0.0 and sent: return
	if auto(): send_waiting()


func _gazua_new_day(day: String) -> void :
	if str(data.get("gazua_day", "")) == day: return
	data.gazua_day = day
	for part in [data.get("best", null), data.get("waiting", null), data.get("me", null), me.get("best", null)]:
		if part is Dictionary: part.erase("gazua")



func send_waiting(done: Callable = Callable()) -> void :
	if not joined():
		if done.is_valid(): done.call(0, {"error": "no_name"})
		return
	if _busy:
		if done.is_valid(): done.call(0, {"error": "too_many"})
		return
	_send_next({}, done)

func _send_next(refused: Dictionary, done: Callable) -> void :
	var w = waiting()
	var kind = ""
	for k in BOARDS:
		if w.has(k):
			kind = k
			break
	if kind == "" or not joined():
		if done.is_valid(): done.call(200 if refused.is_empty() else int(refused.status), refused.get("body", {}))
		return
	var sending: Dictionary = w[kind].duplicate(true)
	_busy = true
	_send("POST", "/submit", {"device": device(), "board": kind, "info": sending}, func(status: int, body: Dictionary):
		_busy = false
		if not status in [200, 400, 403, 413]:
			if done.is_valid(): done.call(status, body)
			return

		var now = waiting()
		if now.get(kind, {}) == sending: now.erase(kind)
		data.waiting = now
		if status == 200:
			var best = data.get("best", {})
			var server_best = body.get("best", null)
			var top = maxf(score_of(kind, sending), float(server_best.get("score", 0.0)) if server_best is Dictionary else 0.0)

			if kind == "gazua": best[kind] = float(server_best.get("score", 0.0)) if server_best is Dictionary else score_of(kind, sending)
			else: best[kind] = maxf(float(best.get(kind, 0.0)), top)
			data.best = best

			if server_best is Dictionary: _keep_me(kind, server_best)
		save_file()
		_send_next(refused if status == 200 or not refused.is_empty() else {"status": status, "body": body}, done))


func retry() -> void :
	send_lives()
	if not joined(): return
	if auto(): send_waiting()
	send_runs()
	send_rainbow()


func send_rainbow() -> void :
	if not rainbow_owned or not joined() or bool(data.get("rainbow", false)) or _paging.has("rainbow"): return
	_paging["rainbow"] = true
	_send("POST", "/rainbow", {"device": device()}, func(status: int, _body: Dictionary):
		_paging.erase("rainbow")
		if status != 200: return
		data.rainbow = true
		save_file())


func send_stats(counts: Dictionary) -> void :
	if not enabled() or _paging.has("stats"): return
	_paging["stats"] = true
	var body = {"device": device()}
	for key in ["taps", "games", "won", "lost"]: body[key] = maxf(0.0, floorf(float(counts.get(key, 0.0))))
	_send("POST", "/stats", body, func(status: int, _body: Dictionary):
		_paging.erase("stats")

		if status != 0: stats_day = korean_date())


func stats_due() -> bool:
	return enabled() and stats_day != korean_date()


func grow_time(delta: float) -> bool:
	if not joined(): return false
	grow_since += delta
	if grow_since < GROW_EVERY and not (grow_due and grow_since >= GROW_GAP): return false
	grow_since = 0.0
	grow_due = false
	return true





func submit_run(run: Dictionary, hold: = false) -> void :
	if not joined() or float(run.get("time", 0.0)) < RUN_MIN: return
	var key = str(run.get("key", ""))
	if key.length() != 16 or not key.is_valid_hex_number(): return
	var kept = {"key": str(run.get("key", "")), "game": str(run.get("game", "")), "time": snappedf(float(run.get("time", 0.0)), 0.1), "log": fit(run.get("log", {}))}
	var queue = _run_queue().filter( func(r): return str(r.get("key", "")) != kept.key)
	queue.append(kept)
	while queue.size() > RUN_QUEUE: queue.pop_front()
	data.runs = queue
	save_file()
	if hold: open_key = kept.key
	else:
		if open_key == kept.key: open_key = ""
		send_runs()


func release_run() -> void :
	open_key = ""
	send_runs()


static func new_key() -> String:
	return Crypto.new().generate_random_bytes(8).hex_encode()


func send_runs() -> void :
	if _runs_busy or not joined(): return
	var sending = {}
	for run in _run_queue():
		if str(run.get("key", "")) != open_key:
			sending = run
			break
	if sending.is_empty(): return
	_runs_busy = true
	var key = str(sending.get("key", ""))
	_send("POST", "/run", {"device": device(), "run": sending}, func(status: int, _body: Dictionary):
		_runs_busy = false

		if not status in [200, 400, 403, 413]: return
		data.runs = _run_queue().filter( func(r): return str(r.get("key", "")) != key)
		save_file()
		send_runs())

func _run_queue() -> Array:
	var queue = data.get("runs", [])
	return queue.duplicate() if queue is Array else []


func submit_life(info: Dictionary) -> void :
	var queue = _life_queue()
	queue.append(info.duplicate(true))
	while queue.size() > LIFE_QUEUE: queue.pop_front()
	data.lives = queue
	save_file()
	send_lives()

func send_lives() -> void :
	if _lives_busy or not enabled(): return
	var queue = _life_queue()
	if queue.is_empty(): return
	var sending: Dictionary = queue[0]
	_lives_busy = true
	_send("POST", "/life", {"device": device(), "life": sending}, func(status: int, _body: Dictionary):
		_lives_busy = false
		if not status in [200, 400, 403, 413]: return
		var pending = _life_queue()

		if not pending.is_empty() and is_same(pending[0], sending):
			pending.pop_front()
			data.lives = pending
			save_file()
		send_lives())

func _life_queue() -> Array:
	var queue = data.get("lives", [])
	return queue.duplicate() if queue is Array else []



static func fit(raw, budget: = RUN_BUDGET) -> Dictionary:
	var out = _fit(raw, 0, RUN_LIST)
	if not out is Dictionary: return {}
	for i in range(12):
		if JSON.stringify(out).length() <= budget: break
		var longest = _longest(out)
		if longest == null or longest.size() < 3: break
		var thin = _thin(longest, longest.size() / 2)
		longest.clear()
		longest.append_array(thin)
	return out if JSON.stringify(out).length() <= budget else {}

static func _fit(value, depth: int, most: int):
	if value == null or value is bool or value is int: return value
	if value is float: return value if is_finite(value) else 0
	if value is String or value is StringName: return _text(str(value))
	if depth >= RUN_DEPTH: return null
	if value is Array:
		var list = []
		for item in _thin(value, most):
			var v = _fit(item, depth + 1, most)
			if v != null or item == null: list.append(v)
		return list
	if value is Dictionary:
		var dict = {}
		for key in value.keys():
			if dict.size() >= RUN_KEYS: break
			var v = _fit(value[key], depth + 1, most)
			if v != null or value[key] == null: dict[_text(str(key))] = v
		return dict
	return _text(str(value))

static func _text(s: String) -> String:
	var out = ""
	for c in s:
		if c == "<" or c == ">" or c.unicode_at(0) < 32: continue
		out += c
	return out.left(RUN_TEXT)


static func _thin(list: Array, most: int) -> Array:
	if list.size() <= most or most < 2: return list.duplicate()
	var out = []
	for i in range(most): out.append(list[roundi(float(i) * (list.size() - 1) / (most - 1))])
	return out

static func _longest(value):
	var best = null
	if value is Array:
		best = value
		for item in value:
			var inner = _longest(item)
			if inner != null and inner.size() > best.size(): best = inner
	elif value is Dictionary:
		for key in value:
			var inner = _longest(value[key])
			if inner != null and (best == null or inner.size() > best.size()): best = inner
	return best



func fetch_board(done: Callable = Callable()) -> void :
	if not enabled():
		if done.is_valid(): done.call(false)
		return
	_send("GET", "/board", {}, func(status: int, body: Dictionary):
		var ok = status == 200 and body.get("boards", null) is Dictionary
		if ok:
			board = body
			pages = {}
			if path != "":
				var file = FileAccess.open(BOARD_FILE, FileAccess.WRITE)
				if file: file.store_string(JSON.stringify(body))
		if done.is_valid(): done.call(ok))

func load_board() -> void :
	if path == "" or not FileAccess.file_exists(BOARD_FILE): return
	var parsed = JSON.parse_string(FileAccess.get_file_as_string(BOARD_FILE))
	if parsed is Dictionary and parsed.get("boards", null) is Dictionary: board = parsed


func fetch_me(done: Callable = Callable()) -> void :
	if not joined():
		if done.is_valid(): done.call(false)
		return
	_send("GET", "/me?device=" + device(), {}, func(status: int, body: Dictionary):
		var ok = status == 200 and body.get("best", null) is Dictionary
		if ok:
			me = body
			var best = {}
			for kind in BOARDS:
				var row = body.best.get(kind, null)
				if row is Dictionary: best[kind] = float(row.get("score", 0.0))
			data.best = best
			data["me"] = _clean_me(body.best)
			if body.get("rainbow", false) == true: data.rainbow = true
			save_file()
			send_rainbow()
		if done.is_valid(): done.call(ok))


func top(kind: String, n: int = 100) -> Array:
	var rows = _board_of(kind).get("top", [])
	if not rows is Array: rows = []
	return rows.slice(0, n)

func players(kind: String) -> int:
	return int(_board_of(kind).get("count", 0))

func my_best(kind: String) -> Dictionary:
	var best = me.get("best", {})
	var row = best.get(kind, {}) if best is Dictionary else {}
	return row if row is Dictionary else {}


func _keep_me(kind: String, row: Dictionary) -> void :
	var best = me.get("best", {})
	if not best is Dictionary: best = {}
	best[kind] = row.duplicate(true)
	me["best"] = best
	data["me"] = best.duplicate(true)


func my_rank(kind: String) -> int:
	if not joined(): return 0
	return maxi(0, int(my_best(kind).get("rank", 0)))

func _board_of(kind: String) -> Dictionary:
	var boards = board.get("boards", {})
	var one = boards.get(kind, {}) if boards is Dictionary else {}
	return one if one is Dictionary else {}


func estimate(kind: String, score: float) -> int:
	var ladder = _board_of(kind).get("ladder", [])
	if not ladder is Array or ladder.is_empty(): return 1
	for step in ladder:
		if step is Array and step.size() >= 2 and float(step[1]) <= score: return int(step[0])
	return players(kind) + 1


func week_stats(last: = false) -> Dictionary:
	var one = board.get("last_week" if last else "week", null)
	return one if one is Dictionary else {}


func row_at(kind: String, at: int):
	var rows = top(kind, PAGE)
	if at < rows.size(): return rows[at]
	var one = pages.get(kind, {}).get(at / PAGE, null)
	if not one is Dictionary: return null
	if one.has("failed"): return "failed"
	var list = one.get("top", [])
	return list[at % PAGE] if list is Array and at % PAGE < list.size() else null


func want_page(kind: String, p: int, done: Callable = Callable()) -> void :
	if not enabled() or p < 0 or not kind in BOARDS: return
	var key = "%s:%d" % [kind, p]
	if _paging.has(key) or pages.get(kind, {}).has(p): return
	_paging[key] = true
	_send("GET", "/page?board=%s&page=%d" % [kind, p], {}, func(status: int, body: Dictionary):
		_paging.erase(key)
		var got = {"failed": true}
		if status == 200 and body.get("top", null) is Array:
			got = {"top": (body.top as Array).filter( func(r): return r is Array and r.size() >= 3), "more": bool(body.get("more", false))}
		if not pages.has(kind): pages[kind] = {}
		pages[kind][p] = got
		if done.is_valid(): done.call( not got.has("failed")))


func is_me(row: Array) -> bool:
	return joined() and row.size() >= 2 and str(row[0]) == shown() and int(row[1]) == int(data.get("tag", 0))




static func platform() -> String:
	if OS.has_feature("web"):
		if OS.has_feature("web_android"): return "web_android"
		if OS.has_feature("web_ios"): return "web_ios"
		return "web_pc"
	if OS.has_feature("android"): return "apk"
	return "pc"



func check_version() -> void :
	if not fake.is_valid() and platform().begins_with("web"): return
	_send("GET", "/version", {}, func(status: int, body: Dictionary):
		var latest = str(body.get("latest", ""))
		outdated = status == 200 and latest.length() == VERSION.length() and latest > VERSION)


static func tagged(body: Dictionary) -> Dictionary:
	var out = body.duplicate()
	out["plat"] = platform()
	out["ver"] = VERSION
	return out

func _send(method: String, route: String, body: Dictionary, done: Callable) -> void :
	if route in ["/submit", "/run", "/life"]: body = tagged(body)
	if fake.is_valid():
		var answer: Array = fake.call(method, route, body)
		done.call(int(answer[0]), answer[1] if answer[1] is Dictionary else {})
		return
	if not enabled() or not is_inside_tree():
		done.call(0, {})
		return
	var request = HTTPRequest.new()
	request.timeout = TIMEOUT
	add_child(request)
	request.request_completed.connect( func(result: int, code: int, _headers: PackedStringArray, raw: PackedByteArray):
		request.queue_free()
		var parsed = JSON.parse_string(raw.get_string_from_utf8()) if raw.size() > 0 else null
		done.call(code if result == HTTPRequest.RESULT_SUCCESS else 0, parsed if parsed is Dictionary else {}))
	var headers = PackedStringArray(["Content-Type: application/json"])
	var error = request.request(server.trim_suffix("/") + route, headers, HTTPClient.METHOD_POST if method == "POST" else HTTPClient.METHOD_GET, JSON.stringify(body) if method == "POST" else "")
	if error != OK:
		request.queue_free()
		done.call(0, {})
