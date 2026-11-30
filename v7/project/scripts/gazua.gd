extends RefCounted










const T = preload("res://scripts/tuning.gd")
const LaunchLook = preload("res://scripts/launch_look.gd")
const Rank = preload("res://scripts/rank.gd")
const Lang = preload("res://scripts/lang.gd")



const ROUND_MS: = 35000
const HISTORY: = 60
const TOP: = 100

const EPOCH: = 59842440
const DAY: = 2880
const M32: = 4294967295
const FAKE_SEED: = "fake-local"

static func _mul(a: int, b: int) -> int:
	return ((a * (b & 65535)) + (((a * (b >> 16)) & 65535) << 16)) & M32

static func _fmix(h: int) -> int:
	h = h & M32
	h ^= h >> 16
	h = _mul(h, 2246822507)
	h ^= h >> 13
	h = _mul(h, 3266489909)
	h ^= h >> 16
	return h

static func unit(key: Array, stock: int, kind: int, i: int) -> float:
	var h = _fmix(int(key[0]) ^ _mul(stock + 1, 2654435761))
	h = _fmix(h ^ _mul(kind + 1, 2246822507) ^ int(key[1]))
	h = _fmix(h ^ (i & M32))
	h = _fmix(h ^ (floori(i / 4294967300.0) & M32) ^ int(key[0]))
	return h / 4294967300.0

static func key_of(seed: String) -> Array:
	var b = ("gazua|" + seed).sha256_buffer()
	return [(b[0] << 24) | (b[1] << 16) | (b[2] << 8) | b[3], (b[4] << 24) | (b[5] << 16) | (b[6] << 8) | b[7]]


static func roll(key: Array, s: int, r: int) -> int:
	return mini(TOP, floori(unit(key, s, 40, r) * (TOP + 1)))


static func row_at(key: Array, r: int) -> Array:
	return [r, roll(key, 0, r), roll(key, 1, r), roll(key, 2, r), roll(key, 3, r)]


static func body(key: Array, now: float, bet: int) -> Dictionary:
	var round_n = floori(now / ROUND_MS)
	var hist = []
	for r in range(round_n - HISTORY + 1, round_n + 1): hist.append(row_at(key, r))
	var out = {"round": round_n, "left": (round_n + 1) * ROUND_MS - now, "hist": hist}
	if bet >= 0 and bet <= round_n: out["bet"] = row_at(key, bet)
	return out






static var _fit: Array = []
static func _base(c: Dictionary, sc: float, t: float) -> float:
	return c.top * pow(minf(t, TOP) / TOP, c.pow) * sc

static func _prep() -> void :
	for c in T.GAZUA_CURVES:
		if not c.has("top"):
			_fit.append({})
			continue
		var sum = 0.0
		for q in range(TOP + 1): sum += _base(c, 1.0, q)
		var sc = T.GAZUA_RETURN / (sum / (TOP + 1))
		var f = {"sc": sc, "tb": 0, "q": 1.0, "bm": _base(c, sc, TOP) - 1.0}
		if c.has("floor"):
			var lose = 0.0
			var ups = []
			for q in range(1, TOP + 1):
				var b = _base(c, sc, q)
				if b < T.GAZUA_CUSHION[1]: f.tb = q
				if b >= 1.0: ups.append((b - 1.0) / f.bm)
			for q in range(1, TOP + 1):
				if _base(c, sc, q) < 1.0: lose += _cushion(c, f, q, _base(c, sc, q))
			var need = T.GAZUA_RETURN * (TOP + 1) - lose - ups.size()
			var a = 0.1
			var z = 8.0
			for n in range(60):
				var mid = (a + z) * 0.5
				var got = 0.0
				for v in ups: got += c.best * pow(v, mid)
				if got > need: a = mid
				else: z = mid
			f.q = (a + z) * 0.5
		_fit.append(f)

	for s in range(4):
		var f: Dictionary = _fit[s]
		var w0 = TOP
		for q in range(1, TOP + 1):
			if _raw(s, q) > 1.0:
				w0 = q
				break
		f.w0 = w0
		f.lose = clampi(roundi((TOP + 1) * (1.0 - T.GAZUA_WIN[s])) - 1, 2, TOP - 2)

		f.q2 = 1.0
		var flat = 0.0
		var ups = []
		for q in range(1, TOP + 1):
			var r = _raw(s, _spot(s, q))
			if q > f.lose: ups.append(r - 1.0)
			flat += minf(_shallow(s, r), 1.0)
		f.vm = ups.max()
		var best: float = T.GAZUA_BEST[s]
		var need = T.GAZUA_PAYBACK[s] * (TOP + 1) - flat
		var a = 0.1
		var z = 8.0
		for n in range(60):
			var mid = (a + z) * 0.5
			var got = 0.0
			for v in ups: got += best * pow(v / f.vm, mid)
			if got > need: a = mid
			else: z = mid
		f.q2 = (a + z) * 0.5


static func _shallow(s: int, r: float) -> float:
	return r if r >= 1.0 else 1.0 - (1.0 - r) * T.GAZUA_LOSS_KEEP[s]

static func _cushion(c: Dictionary, f: Dictionary, t: float, b: float) -> float:
	if t > f.tb: return b
	var lo: float = T.GAZUA_CUSHION[0]
	if t <= c.drop: return c.floor + (lo - c.floor) * (t - 1.0) / c.drop
	return lo + (T.GAZUA_CUSHION[1] - lo) * (t - 1.0 - c.drop) / maxf(1.0, f.tb - c.drop)


static func _raw(s: int, t: float) -> float:
	var c: Dictionary = T.GAZUA_CURVES[s]
	if c.has("low"): return 1.0 + c.low + (c.high - c.low) * (minf(t, TOP) - 1.0) / (TOP - 1)
	var f: Dictionary = _fit[s]
	var b = _base(c, f.sc, t)
	if not c.has("floor"): return b
	if b < 1.0: return _cushion(c, f, minf(t, TOP), b)
	return 1.0 + c.best * pow((b - 1.0) / f.bm, f.q)


static func _spot(s: int, t: int) -> float:
	var f: Dictionary = _fit[s]
	if t <= f.lose: return 1.0 + float(t - 1) * (f.w0 - 2) / (f.lose - 1)
	return f.w0 + float(t - f.lose - 1) * (TOP - f.w0) / (TOP - f.lose - 1)

static func mult(s: int, t: int) -> float:
	if t <= 0: return 0.0
	if _fit.is_empty(): _prep()
	var r = _raw(s, _spot(s, mini(t, TOP)))
	if r <= 1.0: return _shallow(s, r)
	return 1.0 + T.GAZUA_BEST[s] * pow((r - 1.0) / _fit[s].vm, _fit[s].q2)


func pay(s: int, t: int) -> float:
	return boosted(mult(s, t), m.seed_often("gazua"))

static func boosted(x: float, gain: float) -> float:
	return x if x <= 1.0 else 1.0 + (x - 1.0) * gain


static func pct_of(s: int, t: int) -> float:
	return mult(s, t) - 1.0


static func pick_ranks(row: Array) -> Array:
	var v = []
	for i in range(4): v.append(mult(i, row[i + 1]))
	var out = []
	for i in range(4):
		var above = 0
		var same = 0
		for j in range(4):
			if j == i: continue
			if v[j] > v[i] + 1e-12: above += 1
			elif absf(v[j] - v[i]) <= 1e-12: same += 1
		out.append([above + 1, above + same + 1])
	return out


static func pick_hits(o: Array, ranks: Array) -> Array:
	var out = []
	for k in range(4):
		var r: Array = ranks[o[k]]
		out.append(r[0] <= k + 1 and r[1] >= k + 1)
	return out


static func pick_times(o: Array, hits: Array) -> float:
	if not hits[0]: return 0.0
	var extra = 0
	for k in range(1, 4):
		if hits[k]: extra += 1
	if extra == 3: return T.GAZUA_PICK_ALL.get(pick_key(o), 0.0)
	return T.GAZUA_PICK_TWO if extra >= 1 else T.GAZUA_PICK_ONE

static func pick_key(o: Array) -> String:
	var s = ""
	for v in o: s += str(v)
	return s


static func times_text(x: float) -> String:
	return "×%d" % roundi(x) if absf(x - roundf(x)) < 0.001 else "×%.1f" % x


static func all_span_text() -> String:
	var lo = INF
	var hi = 0.0
	for v in T.GAZUA_PICK_ALL.values():
		lo = minf(lo, v)
		hi = maxf(hi, v)
	return "%s ~ %s" % [times_text(lo), times_text(hi)]



const NAMES = ["루뺘전자", "고구마소프트", "플로 게임즈", "랑쨔코인"]
const BACKS = [Color("3566cf"), Color("ffe08a"), Color("1a1e26"), Color("f3b62a")]

const UP = Color("d93a4c")
const DOWN = Color("2f6fd6")
const PINK = Color("de5a7e")
const GREY = Color(0.74, 0.72, 0.72)
const SHADOW = Color(0.0, 0.0, 0.0, 0.18)
const SOFT = Color(0.29, 0.184, 0.141, 0.07)

const CRUMB = Color("9a6a3e")
const WOOD_EDGE = Color("3a2214")
const WOOD_RIM = Color("94603a")


const LANES = [105.0, 275.0, 445.0, 615.0]
const CRAFT_W: = 84.0
const BAND: = 220.0

const PAD_UP: = 18.0
const SKY_TOP: = 176.0


const TOP_ROOM: = 274.0
const LOW_UP: = 64.0
const MID_AT: = 0.45

const MOUNDS = [[false, 1.0, 0.0], [true, 0.95, 4.0], [false, 1.04, -3.0], [true, 0.97, 2.0]]

const WIN = Vector2(672.0, 606.0)

const DIM: = 0.55
const PICK_STEP: = 0.1

const HEAD_SUB = "다음 발사에 건 고구마"
const HEAD_NOW = "이번 발사에 건 고구마"
const HEAD_NONE = "이름을 눌러 고구마를 걸어요"
const OFF_HEAD = "인터넷에 연결되면 열려요"
const OFF_SUB = "걸어 둔 고구마는 다음에 열 때 정산돼요"


const CARD_HEAD = "이번 판 결과"
const CARD_OLD = "자리 비운 사이 끝난 판"
const CARD_RP = "다시보기 · 지난 판 결과"
const CARD_BET = "걸기"
const CARD_PICK = "순위 예측"
const CARD_AWAY = "걸어 둔 것"
const CARD_LINE = "%s 걸어 %s 받음"
const CARD_LOST = "%s 걸어 다 잃음"
const CARD_WAIT = "%s 걸고 결과 기다리는 중"
const CARD_EVEN = "본전"

const RP_SUB = "다시보기 · 그 판에 건 고구마"
const RP_NONE = "다시보기 · 순위 예측한 판"
const RP_TAG = "다시보기 중"

const INTRO_HEAD = "가즈아! 루뺘! 하는 법"
const INTRO_LINES = ["%d초마다 고구마 로켓 넷이 발사돼요", "이름을 눌러 다음 발사에 고구마를 걸어요", "로켓이 오른 만큼 불어나고, 내린 만큼 줄어요", 
	"종목마다 폭이 달라요 · −100%%면 다 잃어요", "발사 %d초 전부터는 걸 수 없어요"]
const INTRO_GO = "시작!"

const NOTE_BET = "발사 %d초 전부터는 걸 수 없어요"
const NOTE_UNDO = "발사 %d초 전부터는 되돌릴 수 없어요"
const NOTE_TIME: = 1.8

const PK_HEAD = "순위 예측"
const PK_GUIDE = "아래 이름을 누르거나 순위 칸으로 끌어 놓아요"
const PK_ROWS = ["1위 예측 성공", "1위 + 한 자리 더", "1~4위 모두 예측 성공"]
const PK_NOTE = "2~4위는 1위를 예측했을 때만 더해져요"
const PK_CLEAR = "지우기"
const PK_RAND = "랜덤"
const PK_GO = "예측하기"
const PK_UNDO = "되돌리기"
const PK_DONE = "예측했어요"
const PK_LATE_GO = "발사 %d초 전부터는 예측할 수 없어요"
const PK_LATE_UNDO = "발사 %d초 전부터는 되돌릴 수 없어요"
const PK_MISS = "1위를 놓쳤어요"

const PK_WIN = Vector2(672.0, 756.0)
const PK_DRAG: = 12.0
const PK_LIFT: = 44.0
const YELLOW = Color("ffd45c")
const YELLOW_EDGE = Color("f4b62e")

const PK_LAND: = T.GAZUA_PICK_FLY_AT + T.GAZUA_PICK_FLY
const PK_POP: = 0.18
const PK_POP_BIG: = 0.22
const PK_WOBBLE: = 0.3
const PK_BAND: = 0.2
const PK_FADE: = 0.15

const PK_TILT = [-6.0, 5.0, -4.0, 6.0]

const NEWS_PAPER = Color("ded2b8")
const NEWS_NAME = "루뺘일보"
const NEWS_STAMP = "호외"
const NEWS_NO = "제 %d 호"
const NEWS_DATE = "%d년 %d월 %d일"
const NEWS_CREDIT = "사진 루뺘일보"
const NEWS_TICKER = "오늘의 시세"
const NEWS_PICK = "순위 예측 적중 %s"
const NEWS_PICK_ALL = "넷 다 적중!"
const NEWS_PICK_HIT = "적중!"
const NEWS_PICK_SUB = "순위를 맞혀 고구마 %s 받아"
const NEWS_STAKE_GAIN = "걸어서 %s"
const NEWS_BET = "%s 걸음"
const NEWS_NONE = "안 걸음"
const NEWS_FOOT = "가즈아! 루뺘!  ·  미니루뺘월드!"
const NEWS_HINT = "화면을 캡처해 보세요 · 누르면 닫혀요"
const NEWS_CAP = "발사를 마친 고구마 로켓들."
const NEWS_CAP_CRY = "꽂힌 고구마 위에서 우는 루뺘."
const NEWS_COUNT = ["하나", "둘", "셋", "넷"]

const PHOTO_K: = 0.9
const PHOTO_FOOT: = 23.0
const PHOTO_HEAD: = 6.0

const PHOTO_LABEL: = 52.0

static var _jua: Font



var m

var state: = "wait"
var key: Array = []
var hist: Array = []
var round_n: = -1
var end_tick: = 0
var opened_tick: = 0
var asking: = false
var tries: = 0
var retry_tick: = -1
var req: HTTPRequest
var closed: = false

var sel: = -1
var frac: = 0.0
var win_t: = 0.0
var win_food: = 0.0

var intro: = false
var note: = ""
var note_t: = -1.0

var lanes: Array = []
var age: = 0.0

var bare: = false

var homed_round: = -1
var launch_at: = -1.0
var done_t: = -1.0
var pop_at: = -9.0

var launch_stake: = 0.0
var launch_paid: = 0.0
var gain: = 0.0
var gain_t: = -1.0
var gain_old: = false
var gain_stake: = 0.0

var sold: = 0.0
var got_t: = -1.0


var food_shown: = -1.0
var food_keep: = 0.0
var food_wait: = 0.0
var flyers: Array = []
var crumbs: Array = []
var puffs: Array = []

var bumps: Array = []

var jack_glints: Array = []
var beat_s: = -1

var force: Array = []
var squeezed: Array = []


var pk_open: = false
var pk_pick: Array = []
var pk_t: = 0.0
var pk_food: = 0.0
var pk_note: = ""
var pk_note_t: = -1.0
var pk_full_t: = -1.0


var pk_drag: Dictionary = {}
var pk_pop: Array = [-1.0, -1.0, -1.0, -1.0]
var pk_rng: = RandomNumberGenerator.new()

var band_t: = -1.0
var band_in: = true
var band_fold: Array = []


var rk: Dictionary = {}

var drawn: Array = [Rect2(), Rect2(), Rect2(), Rect2()]

const SPARK_MOST: = 240
var sparks: Array = []
var jets: Array = [{}, {}, {}, {}]
var spark_acc: Array = [0.0, 0.0, 0.0, 0.0]
var blob_acc: Array = [0.0, 0.0, 0.0, 0.0]
var fx: = RandomNumberGenerator.new()



var photo_on: = true
var paper: Dictionary = {}

var paper_wait: = -1

var rp: Dictionary = {}
var rp_t: = 0.0



func _new_lane(i: int) -> Dictionary:
	return {"y": -1.0, "mode": "pad", "t": 0.0, "delay": 0.0, "from": 0.0, "to": 0.0, "dur": 1.0, "dx": 0.0, "ang": 0.0, "flame": 0.0, "flame_a": 0.0, 
		"kind": "", "peak": 0.0, "seed": 0.0, "stretch": 0.0, "grey": 0.0, "burst": -1.0, "emit": 0.0, "lit": true, "hit": false, 
		"judged": true, "want": false, "first": false, "tip": false, "tdrop": 0.0, 
		"pct": 0.0, "next": 0.0, "hide": false, "count": -1.0, "stake": 0.0, "paid": 0.0, "result": false, 
		"face": "", "face_t": 0.0, "cheer": -1.0, "sad": false, "rider": "none", "rto": "", "rt": 0.0, "rdelay": 0.0, "pose": "", 
		"press": -1.0, "hop": -1.0, "next_hop": 7.0 + i * 1.3, "wait_hop": -1.0, "next_wait_hop": 9.0 + i * 1.1, "spin": -1.0, "land": -1.0, 
		"lost": false, "puff": -1.0, "smoke": -1.0, "jolt": -1.0, "dizzy": -1.0, "mate": -1, "jack": -1.0, "jc": Vector2.ZERO, "foot": Vector2.INF}

func _init(main) -> void :
	m = main
	fx.seed = 7
	pk_rng.randomize()
	if _jua == null:
		var j: FontFile = m.JUA.duplicate()
		j.fallbacks = [m.BODY]
		_jua = j
	for i in range(4):
		lanes.append(_new_lane(i))
		lanes[i].y = pad_y()
	food_shown = m.food
	food_keep = m.food
	intro = not m.guide.get("gazua", false)
	if fake(): key = key_of(FAKE_SEED)
	opened_tick = Time.get_ticks_msec()
	_ask()


func fake() -> bool:
	return m.gazua_fake or not m.rank.enabled()

func now_ms() -> float:
	return m.gazua_clock if m.gazua_clock >= 0.0 else Time.get_unix_time_from_system() * 1000.0

func close() -> void :
	closed = true
	if req != null:
		req.cancel_request()
		req.queue_free()
		req = null



func _ask() -> void :
	if asking or closed: return
	asking = true
	retry_tick = -1

	var bet: int = m.gazua_bet.r if m.gazua_bet.r >= 0 else m.gazua_pick.r
	if fake():
		_got(true, body(key, now_ms(), bet))
		return
	req = HTTPRequest.new()
	req.timeout = T.GAZUA_FIRST_WAIT if state == "wait" else T.GAZUA_RETRY
	m.add_child(req)
	var mine = req
	req.request_completed.connect( func(result: int, code: int, _h: PackedStringArray, raw: PackedByteArray):
		mine.queue_free()
		if closed or req != mine: return
		req = null
		var parsed = JSON.parse_string(raw.get_string_from_utf8()) if raw.size() > 0 else null
		_got(result == HTTPRequest.RESULT_SUCCESS and code == 200 and parsed is Dictionary and _shape_ok(parsed), parsed if parsed is Dictionary else {}))
	var url = m.rank.server.trim_suffix("/") + "/market" + ("?bet=%d" % bet if bet >= 0 else "")
	if req.request(url) != OK:
		req.queue_free()
		req = null
		_got(false, {})


static func _row_ok(row) -> bool:
	if not row is Array or row.size() != 5: return false
	for k in range(5):
		var v = row[k]
		if not (v is float or v is int) or not is_finite(float(v)) or float(v) < 0.0 or float(v) != floorf(float(v)): return false
		if k > 0 and float(v) > TOP: return false
	return true

static func _shape_ok(b: Dictionary) -> bool:
	if not (b.get("round", null) is float or b.get("round", null) is int) or not b.get("hist", null) is Array: return false
	var rows: Array = b.hist
	if rows.size() < 2: return false
	for row in rows:
		if not _row_ok(row): return false
	return not b.has("bet") or _row_ok(b.bet)

static func _int_row(row: Array) -> Array:
	return row.map( func(v): return int(v))

func _got(ok: bool, b: Dictionary) -> void :
	asking = false
	if closed: return

	if not rp.is_empty(): _replay_end()
	if not ok:
		tries += 1

		if state == "wait" or tries >= 2:
			state = "off"
			sel = -1
			for lane in lanes:
				if lane.mode != "gone": _to_pad(lane)
				lane.rider = "none"

				lane.want = false
		else: retry_tick = Time.get_ticks_msec() + int(T.GAZUA_RETRY * 1000.0)
		return
	tries = 0
	var rows: Array = []
	for row in b.hist: rows.append(_int_row(row))
	var new_round = int(b.round)
	var first = state != "open" or hist.is_empty()
	var moved = not first and new_round > round_n

	if moved and homed_round != round_n: _home_all(true)
	hist = rows
	end_tick = Time.get_ticks_msec() + int(clampf(float(b.get("left", 0.0)), 0.0, ROUND_MS))
	if state != "open": opened_tick = Time.get_ticks_msec()
	state = "open"
	round_n = new_round
	launch_stake = 0.0
	launch_paid = 0.0
	for lane in lanes:
		lane.stake = 0.0
		lane.paid = 0.0

	var bet: Dictionary = m.gazua_bet
	var old = 0.0
	var old_stake = 0.0
	if bet.r >= 0 and bet.r <= round_n:
		var hit: Array = []
		for row in hist:
			if row[0] == bet.r: hit = row
		if hit.is_empty() and b.has("bet") and int(b.bet[0]) == bet.r: hit = _int_row(b.bet)
		if not hit.is_empty():
			var now_bet = bet.r == round_n
			for i in range(4):
				var a: float = bet.a[i]
				if a <= 0.0: continue
				var got = a * pay(i, hit[i + 1])
				if now_bet:
					lanes[i].stake = a
					lanes[i].paid = got
					launch_stake += a
					launch_paid += got
				else:
					old += got
					old_stake += a
			_settle(bet, hit)
	elif bet.r > round_n + 1:

		m.food = minf(m.food + m.gazua_staked(), m.FOOD_MOST)
		m.gazua_bet = m.gazua_none()
		m._save_progress()

	var pk: Dictionary = m.gazua_pick
	if pk.r >= 0 and pk.r <= round_n:
		var prow: Array = []
		for row in hist:
			if row[0] == pk.r: prow = row
		if prow.is_empty() and b.has("bet") and int(b.bet[0]) == pk.r: prow = _int_row(b.bet)
		if not prow.is_empty():
			var pk_got = _settle_pick(pk, prow)
			if pk.r == round_n: rk = _rank_of(pk, prow, first)
			elif first:
				old += pk_got
				old_stake += pk.a
	elif pk.r > round_n + 1:
		m.food = minf(m.food + pk.a, m.FOOD_MOST)
		m.gazua_pick = m.gazua_pick_none()
		m._save_progress()
	if first:
		_open_show()
		if old_stake > 0.0:

			food_shown = maxf(0.0, m.food - old)
			food_keep = food_shown
			gain = old - old_stake
			gain_stake = old_stake
			gain_old = true
	elif moved: _round_show()



func _earn(r: int, gained: float) -> void :
	m.gazua_profit += gained

	if gained > 0.0: m.gazua_won = minf(m.gazua_won + gained, m.FOOD_MOST)
	elif gained < 0.0: m.gazua_lost = minf(m.gazua_lost - gained, m.FOOD_MOST)
	var day = Rank.korean_date(floorf(float(r) * ROUND_MS / 1000.0))
	if day != m.gazua_day:
		m.gazua_day = day
		m.gazua_today = 0.0
	m.gazua_today += gained
	m.rank.offer("gazua", {"profit": floorf(m.gazua_today), "day": day})


func _settle(bet: Dictionary, hit: Array) -> void :
	var staked = 0.0
	var got = 0.0
	for i in range(4):
		var a: float = bet.a[i]
		if a <= 0.0: continue
		staked += a
		got += a * pay(i, hit[i + 1])
	m.food = minf(m.food + got, m.FOOD_MOST)
	_earn(int(hit[0]), got - staked)

	m.gazua_replay = {"r": int(hit[0]), "a": bet.a.duplicate(), "row": hit.duplicate(), "po": [], "pa": 0.0}
	m.gazua_bet = m.gazua_none()
	m._save_progress()


func _settle_pick(pk: Dictionary, row: Array) -> float:
	var got = floorf(pk.a * pick_times(pk.o, pick_hits(pk.o, pick_ranks(row))))
	m.food = minf(m.food + got, m.FOOD_MOST)
	_earn(int(row[0]), got - pk.a)
	if m.gazua_replay.r != int(row[0]): m.gazua_replay = {"r": int(row[0]), "a": [0.0, 0.0, 0.0, 0.0], "row": row.duplicate(), "po": [], "pa": 0.0}
	m.gazua_replay.po = pk.o.duplicate()
	m.gazua_replay.pa = pk.a
	m.gazua_pick = m.gazua_pick_none()
	m._save_progress()
	return got


func _rank_of(pk: Dictionary, row: Array, quiet: bool) -> Dictionary:
	var ranks = pick_ranks(row)
	var hits = pick_hits(pk.o, ranks)
	var x = pick_times(pk.o, hits)
	var lead = []
	for i in range(4):
		if ranks[i][0] == 1: lead.append(i)
	return {"o": pk.o.duplicate(), "a": pk.a, "x": x, "got": floorf(pk.a * x), "rank": ranks.map( func(r): return r[0]), "hit": hits, "lead": lead, 
		"t": -1.0, "fade": -1.0, "fly": false, "sat": false, "quiet": quiet}



func _open_show() -> void :
	launch_at = age + T.GAZUA_OPEN_DELAY
	done_t = -1.0
	food_keep = m.food
	food_shown = m.food
	gain_old = false
	for i in range(4):
		var lane = lanes[i]
		lane.next = change(i) * 100.0
		lane.hide = true
		lane.count = -1.0
		lane.judged = false
		lane.sad = false
		lane.result = false
		lane.lost = false
		lane.rider = "in"
		lane.rt = 0.0
		lane.rdelay = i * T.GAZUA_RIDER_GAP
		lane.rto = "seat" if bet_next(i) > 0.0 else "wait"
		if gone(i):
			_lie(lane)
			lane.want = false
			lane.rto = "wait"
			lane.pct = lane.next
			lane.hide = false
			lane.judged = true
			continue
		if lane.mode != "pad": _to_pad(lane)
		lane.want = true
		lane.first = true
		lane.kind = "open"
		lane.to = foot_of_pct(change(i))


func _round_show() -> void :
	launch_at = age
	done_t = -1.0
	gain_old = false
	var chgs = []
	for i in range(4): chgs.append(change(i))
	var kinds = kinds_for(round_n, chgs)
	for i in range(4):
		var lane = lanes[i]
		var chg = chgs[i]
		var kind = kinds[i]
		if i < force.size() and force[i] is Array:
			kind = force[i][0]
			chg = force[i][1]
		lane.next = chg * 100.0
		lane.first = false
		lane.lost = false
		if lane.mode == "gone":

			_to_pad(lane)
			lane.rider = "seat" if lane.stake > 0.0 else "wait"
			lane.first = true
		lane.want = true
		lane.judged = false
		lane.kind = kind
		lane.to = foot_of_pct(chg)
		chgs[i] = chg
		kinds[i] = kind

	for i in range(4):
		if kinds[i] != "crash": continue
		lanes[i].mate = crash_mate(i, chgs, kinds)
		if lanes[i].mate < 0: lanes[i].kind = "fake"
	force = []


func _roll(i: int, salt: int) -> float:
	return roll_at(round_n, i, salt)

static func roll_at(r: int, i: int, salt: int) -> float:
	return _fmix((r * 4 + i) ^ _mul(salt + 1, 2654435761)) / 4294967300.0




static func kind_for(r: int, i: int, chg: float) -> String:
	if chg <= -1.0: return "bust"
	if chg <= T.GAZUA_CRASH_DOWN and roll_at(r, i, 8) < T.GAZUA_CRASH_ODDS: return "crash"
	if chg <= T.GAZUA_FAKE_DOWN and roll_at(r, i, 0) < T.GAZUA_FAKE_ODDS: return "fake"
	if chg > T.GAZUA_FAKE_DOWN and chg <= T.GAZUA_SLIDE_DOWN and roll_at(r, i, 9) < T.GAZUA_SLIDE_ODDS: return "slide"
	if chg >= T.GAZUA_COMEBACK_UP and roll_at(r, i, 1) < T.GAZUA_COMEBACK_ODDS: return "comeback"
	if chg >= T.GAZUA_BOOST_UP and roll_at(r, i, 2) < T.GAZUA_BOOST_ODDS: return "boost"
	return "straight"


static func kinds_for(r: int, chgs: Array) -> Array:
	var out = []
	for i in range(4): out.append(kind_for(r, i, chgs[i]))
	for i in range(4):
		if out[i] == "crash" and crash_mate(i, chgs, out) < 0: out[i] = "fake"
	return out


static func crash_mate(i: int, chgs: Array, kinds: Array) -> int:
	var best = -1
	for j in [i - 1, i + 1]:
		if j < 0 or j > 3 or chgs[j] < T.GAZUA_CRASH_MATE or kinds[j] == "crash" or kinds[j] == "comeback": continue
		if best < 0 or chgs[j] > chgs[best]: best = j
	return best


const LIE_DX: = -3.0
const LIE_UP: = 26.0

const FALL_JUDGE: = 0.27

const BUST_TILT: = 18.0
const CLING_MID: = 82.0

const SLIDE_OVER: = [28.0, 60.0]

const CRASH_LEAN: = 22.0
const CRASH_BACK: = 30.0
const JOLT_TIME: = 0.55
const DIZZY_TIME: = 2.6
const BUMP_TIME: = 0.9
const BUMP_WORD = "퉁!"
func _lie(lane: Dictionary) -> void :
	lane.mode = "gone"
	lane.kind = "bust"
	lane.y = lie_y()
	lane.dx = LIE_DX
	lane.ang = - PI * 0.5
	lane.grey = 1.0
	lane.flame = 0.0
	lane.stretch = 0.0

func _to_pad(lane: Dictionary) -> void :
	lane.mode = "pad"
	lane.y = pad_y()
	lane.t = 0.0
	lane.dx = 0.0
	lane.ang = 0.0
	lane.grey = 0.0
	lane.stretch = 0.0
	lane.pose = ""




func _home_all(quick: bool) -> void :
	_finish_show()
	homed_round = round_n
	sel = -1

	pk_open = false
	if not rk.is_empty() and rk.fade < 0.0: rk.fade = 0.0
	gain_t = -1.0
	for i in range(4):
		var lane = lanes[i]
		lane.result = false
		lane.hide = true
		lane.face_t = 0.0
		lane.cheer = -1.0
		lane.sad = false
		lane.spin = -1.0
		if lane.rider == "seat" and bet_next(i) <= 0.0 and lane.mode != "gone": _hop(lane, "off")
		if lane.mode == "gone" or lane.mode == "pad": continue
		lane.mode = "home"
		lane.from = lane.y
		lane.t = 0.0
		lane.delay = i * (0.04 if quick else T.GAZUA_HOME_GAP)
		lane.dur = 0.3 if quick else T.GAZUA_HOME
		lane.lit = true


func _finish_show() -> void :
	for i in range(4):
		var lane = lanes[i]
		if lane.rider == "in" or lane.rider == "on" or lane.rider == "off":
			lane.rider = lane.rto
		if lane.want or lane.mode == "show":
			if not lane.judged: _judge(lane, i, false)
			if lane.kind == "bust":
				_lie(lane)
				if lane.lost: lane.rider = "sad"
			else: _rest(lane)
			lane.want = false
		lane.count = -1.0
	if launch_at >= 0.0 and done_t < 0.0: _all_done(false)

	if not rk.is_empty() and rk.t >= 0.0 and not rk.sat: _rank_end()


func show_live() -> bool:
	for lane in lanes:
		if lane.want or lane.mode == "show": return true
	return false



func row_now() -> Array:
	return hist[hist.size() - 1] if not hist.is_empty() else []


func change(i: int, row: Array = []) -> float:
	if row.is_empty(): row = row_now()
	if row.is_empty(): return 0.0
	return pct_of(i, row[i + 1])


func gone(i: int) -> bool:
	return not hist.is_empty() and change(i) <= -1.0


func bet_next(i: int) -> float:
	var b: Dictionary = m.gazua_bet
	return b.a[i] if b.r >= 0 and b.r == round_n + 1 and rp.is_empty() else 0.0

func bet_next_sum() -> float:
	var sum = 0.0
	for i in range(4): sum += bet_next(i)
	return sum

func left_s() -> float:
	return maxf(0.0, (end_tick - Time.get_ticks_msec()) / 1000.0)


func trade_ok() -> bool:
	if state != "open" or hist.is_empty() or homed_round == round_n: return false
	var b: Dictionary = m.gazua_bet
	if b.r >= 0 and b.r != round_n + 1: return false
	var left = left_s()
	return left > T.GAZUA_LOCK_BEFORE and left < ROUND_MS / 1000.0 - T.GAZUA_EDGE


func can_open() -> bool:
	return state == "open" and homed_round != round_n


func put_amount() -> float:
	return floorf(minf(win_food, m.food) * frac) if sel >= 0 else 0.0

func undo_amount() -> float:
	return bet_next(sel) if sel >= 0 else 0.0

func can_put() -> bool:
	return sel >= 0 and trade_ok() and put_amount() >= 1.0

func can_undo() -> bool:
	return sel >= 0 and trade_ok() and undo_amount() > 0.0


func pick_pending() -> bool:
	return m.gazua_pick.r >= 0 and m.gazua_pick.r == round_n + 1 and rp.is_empty()


func pick_ok() -> bool:
	if state != "open" or hist.is_empty() or homed_round == round_n: return false
	var p: Dictionary = m.gazua_pick
	if p.r >= 0 and p.r != round_n + 1: return false
	var left = left_s()
	return left > T.GAZUA_LOCK_BEFORE and left < ROUND_MS / 1000.0 - T.GAZUA_EDGE


func pick_can_open() -> bool:
	return can_open() and (pick_pending() or pick_ok())


func pick_cost() -> float:
	return floorf(pk_food * T.GAZUA_PICK_COST)

func can_pick_go() -> bool:
	return pk_open and not pick_pending() and pk_full() and pick_ok() and pick_cost() >= 1.0 and m.food >= pick_cost()


func pk_count() -> int:
	return pk_pick.filter( func(v): return v >= 0).size()

func pk_full() -> bool:
	return pk_pick.size() == 4 and pk_count() == 4

func can_pick_undo() -> bool:
	return pk_open and pick_pending() and pick_ok()


func trophy_lit() -> bool:
	return pick_pending() or ( not rk.is_empty() and rk.fade < 0.0 and not rk.sat)


func band_order() -> Array:
	if pick_pending(): return m.gazua_pick.o
	if not rk.is_empty(): return rk.o
	return []



func step(delta: float) -> void :
	age += delta
	if closed: return
	_replay_step(delta)
	var now = Time.get_ticks_msec()
	if state == "wait" and not asking and now - opened_tick > T.GAZUA_FIRST_WAIT * 1000.0:
		state = "off"
		for lane in lanes:
			lane.rider = "none"
			lane.want = false
	if state == "open" and not asking:
		if retry_tick >= 0 and now >= retry_tick: _ask()
		elif retry_tick < 0 and now >= end_tick + int(T.GAZUA_ASK_AFTER * 1000.0): _ask()
	var left = left_s()
	if state == "open" and homed_round != round_n and left <= T.GAZUA_HOME_LEFT and launch_at >= 0.0 and age > launch_at + 1.5:
		_home_all(false)

	if state == "open" and homed_round != round_n and left <= T.GAZUA_BEAT_LEFT and left > 0.0:
		var s = ceili(left)
		if s != beat_s:
			beat_s = s
			m.sound.play("ui", 1.4, -16.0)
	if sel >= 0: win_t += delta
	if note_t >= 0.0:
		note_t += delta
		if note_t > NOTE_TIME or sel < 0: note_t = -1.0
	if pk_open: pk_t += delta
	if pk_note_t >= 0.0:
		pk_note_t += delta
		if pk_note_t > NOTE_TIME or not pk_open: pk_note_t = -1.0
	if pk_full_t >= 0.0: pk_full_t = minf(pk_full_t + delta, 9.0)
	for k in range(4):

		if pk_pop[k] > -0.9:
			pk_pop[k] += delta
			if pk_pop[k] > PK_POP: pk_pop[k] = -1.0
	if not pk_open or pick_pending(): pk_drag = {}
	if band_t >= 0.0:
		band_t += delta
		if band_t > PK_BAND: band_t = -1.0
	if paper_wait > 0:
		paper_wait -= 1
		if paper_wait == 0:
			paper_wait = -1
			if paper.is_empty() and photo_ok(): _paper_open()
	_paper_step(delta)
	_rank_step(delta)
	if got_t >= 0.0:
		got_t += delta
		if got_t > T.GAZUA_COIN_FLY + T.GAZUA_GOT_TIME: got_t = -1.0
	if food_wait > 0.0: food_wait -= delta
	else: food_shown = _count(food_shown, food_keep, delta, T.GAZUA_COUNT_RATE)

	if gain_t >= 0.0: gain_t += delta
	if done_t >= 0.0: done_t += delta
	for i in range(4): _lane_step(lanes[i], i, delta)
	var all_done = launch_at >= 0.0 and done_t < 0.0
	for lane in lanes:
		if lane.want or lane.mode == "show" or lane.mode == "home" or not lane.judged: all_done = false
	if all_done: _all_done(true)
	for f in flyers: f.t += delta
	flyers = flyers.filter( func(f): return f.t < f.delay + T.GAZUA_COIN_FLY)
	for c in crumbs:
		c.t += delta
		c.v.y += 900.0 * delta
		c.p += c.v * delta
	crumbs = crumbs.filter( func(c): return c.t < 0.6)
	for p in puffs:
		p.t += delta
		p.p += p.v * delta
		p.v *= maxf(0.0, 1.0 - 2.2 * delta)
	puffs = puffs.filter( func(p): return p.t < p.life)
	_sparks_step(delta)
	for b in bumps: b.t += delta
	bumps = bumps.filter( func(b): return b.t < BUMP_TIME)
	for g in jack_glints:
		g.t += delta
		g.v.y += 620.0 * delta
		g.v *= maxf(0.0, 1.0 - 1.4 * delta)
		g.p += g.v * delta
	jack_glints = jack_glints.filter( func(g): return g.t < g.life)

static func _count(shown: float, to: float, delta: float, rate: float) -> float:
	if absf(to - shown) <= maxf(absf(to) * 0.002, 0.5): return to
	return shown + (to - shown) * minf(1.0, delta * rate)

func _lane_step(lane: Dictionary, i: int, delta: float) -> void :
	for k in ["cheer", "puff", "smoke", "press", "hop", "wait_hop", "spin", "land", "burst", "count", "jolt", "dizzy", "jack"]:
		if lane[k] >= 0.0: lane[k] += delta
	if lane.jack > T.GAZUA_JACK_TIME or lane.mode != "rest": lane.jack = -1.0
	if lane.jolt > JOLT_TIME: lane.jolt = -1.0
	if lane.dizzy > DIZZY_TIME or lane.mode == "home" or lane.mode == "pad": lane.dizzy = -1.0
	if lane.cheer > T.GAZUA_CHEER_TIME: lane.cheer = -1.0
	if lane.puff > T.GAZUA_PUFF_TIME: lane.puff = -1.0
	if lane.smoke > 0.6: lane.smoke = -1.0
	if lane.press > 0.25: lane.press = -1.0
	if lane.hop > 0.4: lane.hop = -1.0
	if lane.wait_hop > 0.4: lane.wait_hop = -1.0
	if lane.spin > 0.5: lane.spin = -1.0
	if lane.land > 0.15: lane.land = -1.0
	if lane.burst > 0.3: lane.burst = -1.0
	if lane.count > T.GAZUA_PCT_COUNT + 0.5: lane.count = -1.0
	if lane.face_t > 0.0: lane.face_t -= delta

	var drop = maxf(0.0, lane.flame * 0.75 - 16.0) + (30.0 if lane.burst >= 0.0 else 0.0)
	lane.tdrop = lerpf(lane.tdrop, drop, minf(1.0, delta * 10.0))

	if lane.mode == "rest":
		lane.next_hop -= delta
		if lane.next_hop <= 0.0:
			lane.next_hop = 7.0 + fmod(i * 1.7 + round_n * 0.9, 4.0)
			if lane.rider == "seat": lane.hop = 0.0
	lane.next_wait_hop -= delta
	if lane.next_wait_hop <= 0.0:
		lane.next_wait_hop = 9.0 + fmod(i * 1.3 + round_n * 0.7, 4.0)
		if lane.rider == "wait": lane.wait_hop = 0.0

	if lane.rider == "in" or lane.rider == "on" or lane.rider == "off":
		lane.rt += delta
		var dur = T.GAZUA_RIDER_IN if lane.rider == "in" else T.GAZUA_HOP
		if lane.rt - lane.rdelay >= dur:
			if lane.rider == "on" or (lane.rider == "in" and lane.rto == "seat"): lane.press = 0.0
			lane.rider = lane.rto
	match lane.mode:
		"home":

			lane.t += delta
			if lane.lit and lane.t >= lane.delay:
				lane.lit = false
				lane.smoke = 0.0
			var u = clampf((lane.t - lane.delay) / lane.dur, 0.0, 1.0)
			lane.y = lerpf(lane.from, pad_y(), u * u)
			lane.ang = deg_to_rad(5.0) * sin(u * PI) * (1.0 if i % 2 == 0 else -1.0)
			lane.flame = 30.0 if u > 1.0 - 0.15 / lane.dur and u < 1.0 else (16.0 if lane.t < lane.delay else 0.0)
			lane.flame_a = 1.0
			lane.stretch = 0.0
			if u >= 1.0:
				_to_pad(lane)
				lane.land = 0.0
				_crumbs(lane_x(i), 4)
				_dust(lane_x(i), 3)
				m.sound.play("hit0", 0.7 + i * 0.05, -16.0)
		"pad":

			lane.flame = 0.0
			if state == "open" and (lane.want or homed_round == round_n):
				var n = sin(age * 23.0 + i * 1.7) + sin(age * 37.0 + i * 0.6)
				lane.flame = 24.0 if n > 0.5 else (10.0 if n > -0.7 else 0.0)
				lane.flame_a = 0.9
			if lane.want and lane.rider != "in" and age >= launch_at: _launch(lane, i)
		"show": _show_step(lane, i, delta)
		"rest":
			lane.flame = 14.0 + 6.0 * (0.5 + 0.5 * sin(age * 9.0 + i * 2.1))
			lane.flame_a = 0.85
			lane.stretch = 0.0
		"gone":
			lane.flame = 0.0


func _launch(lane: Dictionary, i: int) -> void :
	lane.want = false
	lane.mode = "show"
	lane.t = 0.0
	lane.from = pad_y()
	lane.y = lane.from
	lane.lit = true
	lane.hit = false
	lane.grey = 0.0
	lane.pose = "hold"
	lane.emit = 0.0
	lane.puff = 0.0
	lane.seed = _roll(i, 7)
	_crumbs(lane_x(i), 6)
	if age - pop_at > 0.2:
		pop_at = age
		m.sound.play("sy_pop", 0.9, -8.0)
	match lane.kind:
		"open": lane.dur = T.GAZUA_OPEN_FLY
		"straight": lane.dur = T.GAZUA_SHOW * lerpf(0.9, 1.08, _roll(i, 3))
		"bust":
			lane.dur = T.GAZUA_SHOW_LONG + 0.2
			lane.peak = top_foot() - 30.0
		"fake":
			lane.dur = T.GAZUA_SHOW_LONG
			lane.peak = lerpf(mid_foot(), top_foot(), lerpf(0.62, 0.95, _roll(i, 4)))
		"slide":
			lane.dur = T.GAZUA_SHOW_LONG
			lane.peak = mid_foot() - lerpf(SLIDE_OVER[0], SLIDE_OVER[1], _roll(i, 4))
		"crash": lane.dur = T.GAZUA_SHOW_LONG + 0.2
		_: lane.dur = T.GAZUA_SHOW_LONG


static func _rise(u: float, a: float, b: float) -> float:
	return 1.0 - pow(1.0 - pow(clampf(u, 0.0, 1.0), a), b)


func _show_step(lane: Dictionary, i: int, delta: float) -> void :
	lane.t += delta
	var u = clampf(lane.t / lane.dur, 0.0, 1.0)
	var from: float = lane.from
	var to: float = lane.to
	var before: float = lane.y
	var side = 1.0 if i % 2 == 0 else -1.0
	var y = before
	var fire = 1.0
	var flick = -1.0
	var sway = 1.0 - u
	lane.ang = 0.0
	lane.dx = 0.0
	lane.pose = "hold"
	match lane.kind:
		"open", "straight":

			y = lerpf(from, to, _rise(u, lerpf(1.15, 1.6, lane.seed), lerpf(2.2, 3.0, fmod(lane.seed * 7.3, 1.0))))
			if u >= 0.7 and not lane.judged: _judge(lane, i, true)
		"boost":

			var mid = lerpf(from, to, 0.5)
			if u < 0.38:
				y = lerpf(from, mid, _rise(u / 0.38, 1.3, 2.2))
				if u > 0.27: flick = 26.0 if fmod(age * 11.0, 1.0) < 0.5 else 4.0
			elif u < 0.54:
				var w = (u - 0.38) / 0.16
				y = mid + 20.0 * w * w
				fire = 0.0
				lane.ang = side * deg_to_rad(11.0) * sin(w * PI * 0.5)
				lane.pose = "worry"
				sway = 0.0
				if lane.lit:
					lane.lit = false
					lane.smoke = 0.0
			else:
				var w = (u - 0.54) / 0.46
				if not lane.lit: _relight(lane, i)
				y = lerpf(mid + 20.0, to, _rise(w, 1.1, 2.6))
				fire = 1.5
				lane.ang = side * deg_to_rad(11.0) * (1.0 - smoothstep(0.0, 0.2, w))
				sway = 1.0 - w
				if w >= 0.55 and not lane.judged: _judge(lane, i, true)
		"comeback":

			var low = lerpf(from, to, 0.2)
			if u < 0.56:
				var w = u / 0.56
				y = lerpf(from, low, w)
				flick = 24.0 if sin(age * 21.0 + i) + sin(age * 33.0) > -0.2 else 6.0
				lane.ang = deg_to_rad(4.0) * sin(age * 9.0 + i)
				lane.dx = 4.0 * sin(age * 7.0 + i * 2.0)
				lane.pose = "worry"
				sway = 0.0
				lane.lit = false
				lane.emit -= delta
				if lane.emit <= 0.0:
					lane.emit = 0.16
					_puff_at(Vector2(lane_x(i) + lane.dx, y + 18.0), 7.0, 15.0, 0.6, Color(0.6, 0.58, 0.57, 0.45), Vector2(side * 14.0, 26.0))
			else:
				var w = (u - 0.56) / 0.44
				if not lane.lit: _relight(lane, i)
				y = lerpf(low, to, _rise(w, 1.5, 2.4))
				fire = 1.6
				sway = 1.0 - w
				if w >= 0.62 and not lane.judged: _judge(lane, i, true)
		"fake":

			var peak: float = lane.peak
			if u < 0.5:
				y = lerpf(from, peak, _rise(u / 0.5, 1.2, 2.3))
			elif u < 0.62:
				var w = (u - 0.5) / 0.12
				y = peak - 5.0 * sin(w * PI)
				lane.ang = sin(w * TAU * 2.5) * deg_to_rad(6.0 + (BUST_TILT - 6.0) * w)
				lane.dx = sin(w * TAU * 2.5 + 0.8) * (3.0 + 5.0 * w)
				flick = 30.0 if fmod(age * 13.0, 1.0) < 0.6 - 0.35 * w else 0.0
				lane.pose = "worry"
				sway = 0.0
			elif u < 0.9:
				var w = (u - 0.62) / 0.28
				if lane.lit:
					lane.lit = false
					lane.smoke = 0.0
					m.sound.play("hit", 0.6, -10.0)
				if w >= FALL_JUDGE and not lane.judged: _judge(lane, i, true)
				y = lerpf(peak, to + 24.0, w * w)

				lane.ang = side * deg_to_rad(BUST_TILT - 4.0 + 4.0 * sin(w * TAU * 1.5)) * smoothstep(0.0, 0.25, w)
				lane.dx = side * 6.0 * sin(w * PI)
				fire = 0.0
				lane.pose = "cling"
				sway = 0.0
			else:
				var w = (u - 0.9) / 0.1
				if not lane.lit: _relight(lane, i)
				y = lerpf(to + 24.0, to, smoothstep(0.0, 1.0, w))
				lane.ang = side * deg_to_rad(BUST_TILT - 4.0) * (1.0 - smoothstep(0.0, 0.7, w))
				flick = lerpf(60.0, 18.0, w)
				lane.pose = "worry"
				sway = 0.0
		"slide":

			var over: float = lane.peak
			if u < 0.42:
				y = lerpf(from, over, _rise(u / 0.42, 1.2, 2.3))
			else:
				var w = (u - 0.42) / 0.58
				y = lerpf(over, to, smoothstep(0.0, 1.0, w))
				flick = lerpf(28.0, 12.0, smoothstep(0.0, 0.35, w)) * (0.88 + 0.12 * sin(age * 30.0 + i))
				lane.ang = side * deg_to_rad(5.0) * sin(w * PI)
				if w > 0.2: lane.pose = "worry"
				sway = (1.0 - u) * (1.0 - smoothstep(0.0, 0.2, w))
				if w >= 0.35 and not lane.judged: _judge(lane, i, true)
		"crash":


			var j: int = lane.mate
			var dir = signf(LANES[j] - LANES[i])
			var reach = absf(LANES[1] - LANES[0]) - CRAFT_W
			if u < 0.42:
				var w = u / 0.42
				var k = smoothstep(0.3, 1.0, w)
				y = lerpf(from, lanes[j].y, _rise(w, 1.2, 2.3))
				lane.dx = dir * reach * k
				lane.ang = dir * deg_to_rad(CRASH_LEAN) * k
				sway = (1.0 - u) * (1.0 - k)
			else:
				if not lane.hit:
					lane.hit = true
					lane.peak = before
					lane.lit = false
					lane.smoke = 0.0
					lanes[j].jolt = 0.0
					lane.dizzy = 0.0
					_bump(Vector2(lane_x(i) + dir * (reach + CRAFT_W * 0.5), before - craft_h() * 0.6))
				var peak: float = lane.peak
				fire = 0.0
				sway = 0.0
				lane.pose = "cling"
				if u < 0.52:
					var w = (u - 0.42) / 0.1
					var e = 1.0 - (1.0 - w) * (1.0 - w)
					lane.dx = dir * lerpf(reach, -12.0, e)
					y = peak - 12.0 * sin(w * PI)
					lane.ang = dir * deg_to_rad(lerpf(CRASH_LEAN, - CRASH_BACK, e))
				elif u < 0.88:
					var w = (u - 0.52) / 0.36
					if w >= FALL_JUDGE and not lane.judged: _judge(lane, i, true)
					y = lerpf(peak, to + 24.0, w * w)
					lane.dx = dir * -12.0 * (1.0 - w)
					lane.ang = dir * deg_to_rad( - CRASH_BACK) * (1.0 - w) + deg_to_rad(10.0) * sin(w * TAU * 1.5) * w
				else:
					var w = (u - 0.88) / 0.12
					if not lane.lit: _relight(lane, i)
					y = lerpf(to + 24.0, to, smoothstep(0.0, 1.0, w))
					lane.ang = deg_to_rad(10.0) * sin(TAU * 1.5) * (1.0 - smoothstep(0.0, 0.7, w))
					flick = lerpf(60.0, 18.0, w)
					fire = 1.0
					lane.pose = "worry"
		"bust":


			var peak: float = lane.peak
			var aboard = lane.rider == "seat"
			var floor_y = pad_y() if aboard else lie_y()
			if u < 0.45:
				y = lerpf(from, peak, _rise(u / 0.45, 1.2, 2.3))
			elif u < 0.6:
				var w = (u - 0.45) / 0.15
				y = peak - 5.0 * sin(w * PI)
				lane.ang = sin(w * TAU * 3.0) * deg_to_rad(8.0 + (BUST_TILT - 8.0) * w)
				lane.dx = sin(w * TAU * 3.0 + 0.8) * (3.0 + 5.0 * w)
				flick = 30.0 if fmod(age * 13.0, 1.0) < 0.6 - 0.45 * w else 0.0
				lane.pose = "worry"
				sway = 0.0
			elif u < 0.9:
				var w = (u - 0.6) / 0.3
				if lane.lit:
					lane.lit = false
					lane.smoke = 0.0
					m.sound.play("hit", 0.6, -10.0)
				if w >= FALL_JUDGE and not lane.judged: _judge(lane, i, true)
				y = lerpf(peak, floor_y, w * w)
				if aboard:
					lane.ang = deg_to_rad(BUST_TILT) * sin(w * TAU * 1.5) * (0.5 + 0.5 * w)
					lane.pose = "cling"
				else:
					lane.ang = lerpf(0.0, - PI * 0.5 - TAU, w)
					lane.pose = "fall"
				lane.dx = 0.0 if aboard else lerpf(0.0, LIE_DX, w)
				lane.grey = smoothstep(0.0, 0.7, w)
				fire = 0.0
				sway = 0.0
			else:
				var w = (u - 0.9) / 0.1
				if not lane.hit:
					lane.hit = true
					lane.tip = aboard
					_crumbs(lane_x(i), 8)
					_dust(lane_x(i), 5)
					m.sound.play("hit0", 0.5, -6.0)
					if lane.lost: lane.rider = "sad"
				if lane.tip:

					var k = smoothstep(0.0, 1.0, w)
					y = lerpf(pad_y(), lie_y(), k)
					lane.ang = - PI * 0.5 * k
					lane.dx = lerpf(0.0, LIE_DX, k)
				else:
					y = floor_y - 14.0 * sin(w * PI)
					lane.ang = - PI * 0.5 + deg_to_rad(8.0) * sin(w * PI) * (1.0 - w)
					lane.dx = LIE_DX
				lane.grey = 1.0
				fire = 0.0
				sway = 0.0
	lane.y = y

	if sway > 0.0:
		lane.dx += sin(u * TAU * 1.3 + i * 1.3) * 8.0 * sway
		lane.ang += deg_to_rad(4.0) * cos(u * TAU * 1.3 + i * 1.3) * sway
	var speed = clampf((before - y) / maxf(delta, 0.0001) / 620.0, 0.0, 1.0)
	lane.stretch = lerpf(lane.stretch, speed if fire > 0.0 else 0.0, minf(1.0, delta * 14.0))
	lane.flame_a = 1.0
	if flick >= 0.0: lane.flame = flick
	elif fire <= 0.0: lane.flame = 0.0
	else: lane.flame = (16.0 + 80.0 * lane.stretch) * fire if fire <= 1.0 else maxf(60.0, (16.0 + 80.0 * lane.stretch) * fire)

	if lane.flame > 34.0 and flick < 0.0:
		lane.emit -= delta
		if lane.emit <= 0.0:
			lane.emit = 0.035
			var jit = fmod(absf(sin(age * 91.7 + i * 12.9)) * 43758.5, 1.0)
			_puff_at(Vector2(lane_x(i) + lane.dx + (jit - 0.5) * 14.0, y + lane.flame * 0.55), 8.0, 22.0, 0.6 + 0.3 * jit, Color(1.0, 1.0, 1.0, 0.62), Vector2((jit - 0.5) * 50.0, 70.0))
	if u >= 1.0:
		if not lane.judged: _judge(lane, i, lane.kind != "open")
		if lane.kind == "bust": _lie(lane)
		else:
			_rest(lane)
			if lane.kind != "open" and lane.stake > 0.0 and lane.next >= T.GAZUA_JACK_UP * 100.0 - 0.0001: _jack(lane, i)


const JACK_GOLD = Color("ffd23a")
func _jack(lane: Dictionary, i: int) -> void :
	lane.jack = 0.0
	m.sound.play("crit", 1.1, -8.0)
	m.sound.play("buy", 1.2, -10.0)
	var c = Vector2(lane_x(i), lane.y - craft_h() * 0.55)
	for j in range(14):
		var h = fmod(absf(sin(j * 12.9898 + i * 78.233)) * 43758.5, 1.0)
		var a = - PI * 0.5 + (j / 13.0 - 0.5) * PI * 1.7 + (h - 0.5) * 0.3
		var col = [JACK_GOLD, PINK, Color("fff4c2")][j % 3]
		jack_glints.append({"p": c, "v": Vector2(cos(a), sin(a)) * lerpf(240.0, 430.0, h), "t": 0.0, "life": lerpf(0.9, 1.3, h), "r": lerpf(7.0, 12.0, fmod(h * 7.1, 1.0)), "col": col})


func _jack_rays(c: Vector2, s: float) -> void :
	var grow = 1.0 - pow(1.0 - clampf(s / 0.25, 0.0, 1.0), 3.0)
	var a = 1.0 - smoothstep(T.GAZUA_JACK_TIME * 0.55, T.GAZUA_JACK_TIME, s)
	m.draw_circle(c, 70.0 * grow, Color(Color("fff4c2"), 0.55 * a), true, -1.0, true)
	for j in range(12):
		var ang = j * TAU / 12.0 + s * 0.7
		var r = 132.0 * grow * (1.0 if j % 2 == 0 else 0.7)
		for layer in [[0.11, 0.22], [0.05, 0.4]]:
			var d1 = Vector2(cos(ang - layer[0]), sin(ang - layer[0])) * r
			var d2 = Vector2(cos(ang + layer[0]), sin(ang + layer[0])) * r
			m.draw_colored_polygon(PackedVector2Array([c, c + d1, c + d2]), Color(JACK_GOLD, layer[1] * a))


const JACK_HOP: = 0.45
func _jack_lift(lane: Dictionary) -> float:
	if lane.jack < 0.0 or lane.jack >= JACK_HOP: return 0.0
	return 24.0 * sin(PI * lane.jack / JACK_HOP)


func _jack_ring(c: Vector2, s: float) -> void :
	var k = s / 0.55
	if k >= 1.0: return
	var e = 1.0 - pow(1.0 - k, 3.0)
	m.draw_arc(c, lerpf(36.0, 160.0, e), 0.0, TAU, 56, Color(JACK_GOLD, 1.0 - k), lerpf(12.0, 2.0, k), true)


func _relight(lane: Dictionary, i: int) -> void :
	lane.lit = true
	lane.burst = 0.0
	m.sound.play("sy_pop", 1.2, -8.0)
	for j in range(5):
		var a = PI * (0.15 + 0.7 * j / 4.0)
		_puff_at(Vector2(lane_x(i) + lane.dx, lane.y + 12.0), 9.0, 24.0, 0.6, Color(1.0, 1.0, 1.0, 0.6), Vector2(cos(a) * 150.0, sin(a) * 110.0))

func _rest(lane: Dictionary) -> void :
	lane.mode = "rest"
	lane.y = lane.to
	lane.dx = 0.0
	lane.ang = 0.0
	lane.grey = 0.0
	lane.stretch = 0.0
	lane.pose = ""



func _judge(lane: Dictionary, i: int, loud: bool) -> void :
	lane.judged = true
	lane.pct = lane.next
	lane.hide = false
	lane.count = 0.0 if loud and absf(lane.pct) >= 0.05 else -1.0
	var chg = lane.next / 100.0
	var staked = lane.stake > 0.0
	if staked:
		lane.result = true

		if lane.paid >= 1.0 and rp.is_empty():
			for j in range(3): flyers.append({"from": Vector2(lane_x(i) + lane.dx, lane.y - craft_h() * 0.5), "t": 0.0, "delay": j * 0.06})
			food_wait = T.GAZUA_COIN_FLY + 0.12

			sold = (sold if got_t >= 0.0 else 0.0) + lane.paid
			got_t = 0.0
	if lane.kind == "bust":
		lane.lost = staked
		return

	var noisy = loud and lane.kind != "open"
	if staked:
		if chg > T.GAZUA_CHEER_UP:
			lane.cheer = 0.0 if noisy else -1.0
			lane.face = "lupa_extra5"
			lane.face_t = 99.0
			if noisy: m.sound.play("jackpot", 1.2, -8.0)
		elif chg > 0.0005:
			lane.face = "lupa_extra5"
			lane.face_t = 2.5
			if noisy:
				lane.hop = 0.0
				m.sound.play("pick1", 1.25, -12.0)
		elif chg < T.GAZUA_SAD_DOWN: lane.sad = true
		elif chg < -0.0005:
			lane.face = "lupa_extra1"
			lane.face_t = 2.5
	elif chg > 0.0005 and noisy:
		if lane.rider == "wait": lane.wait_hop = 0.0
		m.sound.play("pick1", 1.25, -16.0)


func _all_done(loud: bool) -> void :
	done_t = 0.0
	food_keep = m.food
	if not gain_old: gain = launch_paid - launch_stake

	if launch_stake > 0.0 or gain_old or ( not rk.is_empty() and rk.fade < 0.0): gain_t = 0.0
	var best = -1
	for i in range(4):
		var lane = lanes[i]
		if lane.mode == "rest" and lane.pct >= 0.05 and not lane.first and (best < 0 or lane.pct > lanes[best].pct): best = i
		lane.first = false
	if loud and best >= 0: lanes[best].spin = 0.0

	if not rk.is_empty() and rk.t < 0.0 and rk.fade < 0.0:
		if loud and not rk.quiet:
			rk.t = 0.0
			if rk.got >= 1.0 and rp.is_empty(): food_keep = maxf(0.0, m.food - rk.got)
		else: _rank_end()


func _rank_step(delta: float) -> void :
	if rk.is_empty(): return
	if rk.fade >= 0.0:
		rk.fade += delta
		if rk.fade > PK_FADE: rk = {}
		return
	if rk.t < 0.0: return
	rk.t += delta
	if not rk.fly and rk.t >= T.GAZUA_PICK_FLY_AT:
		rk.fly = true
		if rk.lead.size() == 1:
			m.pressed_id = "gz_trophy"
			m.pressed_left = 0.1
			m.press_age["gz_trophy"] = 0.0
	if not rk.sat and rk.t >= PK_LAND: _rank_land(true)


func _rank_land(loud: bool) -> void :
	rk.fly = true
	rk.sat = true
	rk.t = maxf(rk.t, PK_LAND)
	if not loud:
		food_keep = m.food
		return
	if rk.lead.size() == 1:
		var lane = lanes[rk.lead[0]]
		if lane.mode == "rest":
			lane.land = 0.0
			if lane.rider == "seat": lane.hop = 0.0
	m.sound.play("sy_pop", 0.7, -14.0)
	if rk.got >= 1.0 and rp.is_empty():
		var from = band_rect().get_center()
		for j in range(3): flyers.append({"from": from, "t": 0.0, "delay": j * 0.06})
		food_wait = T.GAZUA_COIN_FLY + 0.12
		sold = (sold if got_t >= 0.0 else 0.0) + rk.got
		got_t = 0.0
		food_keep = m.food


func _rank_end() -> void :
	_rank_land(false)

func _crumbs(x: float, n: int) -> void :
	var gy = grass_y()
	for j in range(n):
		var side = -1.0 if j % 2 == 0 else 1.0
		var spread = 0.4 + 0.6 * fmod(j * 0.37 + age * 3.1, 1.0)
		crumbs.append({"p": Vector2(x + side * (8.0 + 18.0 * spread), gy - 22.0), "v": Vector2(side * (60.0 + 90.0 * spread), -200.0 - 120.0 * fmod(j * 0.61, 1.0)), "t": 0.0, 
			"r": 3.5 + 2.5 * fmod(j * 0.43, 1.0)})


func _puff_at(p: Vector2, r0: float, r1: float, life: float, col: Color, v: Vector2) -> void :
	if puffs.size() >= 160: return
	puffs.append({"p": p, "v": v, "t": 0.0, "life": life, "r0": r0, "r1": r1, "col": col})


func _bump(at: Vector2) -> void :
	bumps.append({"p": at, "t": 0.0})
	m.sound.play("hit0", 1.15, -6.0)


func _dust(x: float, n: int) -> void :
	var gy = grass_y()
	for j in range(n * 2):
		var side = -1.0 if j % 2 == 0 else 1.0
		var far = 0.4 + 0.6 * fmod(j * 0.29 + 0.13, 1.0)
		_puff_at(Vector2(x + side * 14.0, gy - 26.0), 8.0, 20.0, 0.5, Color(0.85, 0.74, 0.58, 0.55), Vector2(side * 190.0 * far, -30.0 * far))



func top() -> float:
	return T.HUD_TOP + 4.0


func grass_y() -> float:
	return m.view().y - BAND


func ground() -> float:
	return grass_y() + 48.0

func pad_y() -> float:
	return grass_y() - PAD_UP

func craft_h() -> float:
	return CRAFT_W * 384.0 / 293.0


func top_foot() -> float:
	return SKY_TOP + TOP_ROOM

func low_foot() -> float:
	return pad_y() - LOW_UP

func mid_foot() -> float:
	return lerpf(low_foot(), top_foot(), MID_AT)


func foot_of_pct(chg: float) -> float:
	var u = tanh(chg * 100.0 / T.GAZUA_HEIGHT_PCT)
	return lerpf(mid_foot(), top_foot(), u) if u >= 0.0 else lerpf(mid_foot(), low_foot(), - u)


func lie_y() -> float:
	return grass_y() - LIE_UP + craft_h() * 0.5

func lane_x(i: int) -> float:
	return m.col_x() + LANES[i]


func row_rect(i: int) -> Rect2:
	return Rect2(lane_x(i) - 78.0, grass_y() + 44.0, 156.0, 56.0)


func sky_rect(i: int) -> Rect2:
	return Rect2(lane_x(i) - 84.0, SKY_TOP, 168.0, grass_y() + 44.0 - SKY_TOP)


func seat_at(i: int) -> Vector2:
	var lane = lanes[i]
	return Vector2(lane_x(i) + lane.dx, lane.y - craft_h() + 6.0)

func wait_at(i: int) -> Vector2:
	return Vector2(lane_x(i) + 46.0, grass_y() + 26.0)


func close_rect() -> Rect2:
	return m.game_back_rect()


func win() -> Rect2:
	return Rect2(m.col_x() + (T.COLUMN_W - WIN.x) * 0.5, grass_y() - 2.0 - WIN.y, WIN.x, WIN.y)

func _w(x: float, y: float, w: float, h: float) -> Rect2:
	var r = win()
	return Rect2(r.position.x + x, r.position.y + y, w, h)

func chip_rect(k: int) -> Rect2:
	return _w(34.0 + k * 206.0, 314.0, 192.0, 76.0)

func take_rect() -> Rect2:
	return _w(34.0, 446.0, 296.0, 126.0)

func put_rect() -> Rect2:
	return _w(342.0, 446.0, 296.0, 126.0)


func win_xf() -> Transform2D:
	var k = clampf(win_t / T.GAZUA_WIN_GROW, 0.0, 1.0)
	var s = 0.2 + 0.8 * (1.0 + 2.2 * pow(k - 1.0, 3.0) + 1.2 * pow(k - 1.0, 2.0))
	var at = Vector2(lane_x(maxi(sel, 0)), win().end.y + 20.0)
	return Transform2D(0.0, Vector2(s, s), 0.0, at - at * s)


func trophy_rect() -> Rect2:
	var c = close_rect()
	return Rect2(c.position + Vector2(0.0, 76.0), c.size)

func band_rect() -> Rect2:
	return Rect2(m.col_x() + 452.0, T.HUD_TOP + 92.0, 160.0, 48.0)


func pk_win() -> Rect2:
	var y = maxf((m.view().y - PK_WIN.y) * 0.5, trophy_rect().end.y + 16.0)
	return Rect2(m.col_x() + (T.COLUMN_W - PK_WIN.x) * 0.5, y, PK_WIN.x, PK_WIN.y)

func _pw(x: float, y: float, w: float, h: float) -> Rect2:
	var r = pk_win()
	return Rect2(r.position.x + x, r.position.y + y, w, h)


func pk_slot(k: int) -> Rect2:
	return _pw(34.0 + k * 153.0, 136.0, 145.0, 164.0)


func pk_tile(i: int) -> Rect2:
	return _pw(34.0 + i * 153.0, 316.0, 145.0, 112.0)


func pk_left_rect() -> Rect2:
	return _pw(34.0, 624.0, 308.0 if pick_pending() else 150.0, 94.0)

func pk_rand_rect() -> Rect2:
	return _pw(192.0, 624.0, 150.0, 94.0)

func pk_right_rect() -> Rect2:
	return _pw(354.0, 624.0, 284.0, 94.0)


func pk_xf() -> Transform2D:
	var k = clampf(pk_t / T.GAZUA_WIN_GROW, 0.0, 1.0)
	var s = 0.2 + 0.8 * (1.0 + 2.2 * pow(k - 1.0, 3.0) + 1.2 * pow(k - 1.0, 2.0))
	var at = pk_win().get_center()
	return Transform2D(0.0, Vector2(s, s), 0.0, at - at * s)


func cover_top() -> float:
	if sel >= 0: return win().position.y
	if pk_open: return pk_win().position.y
	return INF


func photo_rect() -> Rect2:
	return Rect2(m.col_x() + 24.0, T.HUD_TOP + 114.0, 64.0, 64.0)

func paper_photo_rect() -> Rect2:
	return Rect2(m.col_x() + 36.0, 350.0, 648.0, m.view().y - 302.0 - 350.0)


func off_rect() -> Rect2:
	return m.mini_pause_rect()

func retry_rect() -> Rect2:
	var p = off_rect()
	return Rect2(p.get_center().x - 150.0, p.end.y - 128.0, 300.0, 88.0)


func intro_rect() -> Rect2:
	var size = Vector2(640.0, 640.0)
	return Rect2(Vector2(m.col_x() + (T.COLUMN_W - size.x) * 0.5, (m.view().y - size.y) * 0.5), size)

func intro_go_rect() -> Rect2:
	var p = intro_rect()
	return Rect2(p.get_center().x - 150.0, p.end.y - 124.0, 300.0, 88.0)





func buttons() -> Array:
	var out = _buttons()
	if not paper.is_empty(): out.push_front({"id": "gz_paper", "rect": Rect2(Vector2.ZERO, m.view()), "frame": ""})
	return out

func _buttons() -> Array:
	var out = []
	if not bare: out.append({"id": "gz_close", "rect": close_rect(), "frame": "button"})
	if intro:
		out.append({"id": "gz_intro", "rect": intro_go_rect(), "frame": "button_primary"})
		return out

	if not rp.is_empty():
		out.append({"id": "gz_trophy", "rect": trophy_rect(), "frame": "button_primary" if trophy_lit() else "button", "alpha": 0.5})
		if photo_shown():
			var rpb = {"id": "gz_photo", "rect": photo_rect(), "frame": "button"}
			if not photo_ok(): rpb["alpha"] = 0.5
			out.append(rpb)
		out.append({"id": "gz_replay", "rect": replay_rect(), "frame": "button_primary"})
		for i in range(4): out.append({"id": "gz_row_%d" % i, "rect": row_rect(i), "frame": "button"})
		out.append({"id": "gz_rp_tap", "rect": Rect2(Vector2.ZERO, m.view()), "frame": ""})
		return out

	if state == "open" and not bare:
		var tb = {"id": "gz_trophy", "rect": trophy_rect(), "frame": "button_primary" if trophy_lit() else "button"}
		if not pk_open and not pick_can_open(): tb["alpha"] = 0.5
		out.append(tb)

		if photo_shown() and sel < 0 and not pk_open:
			var pb = {"id": "gz_photo", "rect": photo_rect(), "frame": "button"}
			if not photo_ok(): pb["alpha"] = 0.5
			out.append(pb)

		if replay_shown() and sel < 0 and not pk_open:
			var rb = {"id": "gz_replay", "rect": replay_rect(), "frame": "button"}
			if not replay_ok(): rb["alpha"] = 0.5
			out.append(rb)
	if pk_open:
		out.append({"id": "gz_pk_left", "rect": pk_left_rect(), "frame": ""})
		if not pick_pending(): out.append({"id": "gz_pk_rand", "rect": pk_rand_rect(), "frame": ""})
		out.append({"id": "gz_pk_right", "rect": pk_right_rect(), "frame": ""})
		for i in range(4):
			out.append({"id": "gz_tile_%d" % i, "rect": pk_tile(i), "frame": ""})
			out.append({"id": "gz_slot_%d" % i, "rect": pk_slot(i), "frame": ""})
			out.append({"id": "gz_row_%d" % i, "rect": row_rect(i), "frame": ""})
		var pr = pk_win()
		var pv: Vector2 = m.view()
		var pq = 0
		for q in [Rect2(0.0, 0.0, pv.x, pr.position.y), Rect2(0.0, pr.end.y, pv.x, pv.y - pr.end.y), Rect2(0.0, pr.position.y, pr.position.x, pr.size.y), Rect2(pr.end.x, pr.position.y, pv.x - pr.end.x, pr.size.y)]:
			out.append({"id": "gz_shut_%d" % pq, "rect": q, "frame": ""})
			pq += 1
		return out
	if sel >= 0:
		for k in range(3): out.append({"id": "gz_chip_%d" % k, "rect": chip_rect(k), "frame": ""})
		out.append({"id": "gz_undo", "rect": take_rect(), "frame": ""})
		out.append({"id": "gz_bet", "rect": put_rect(), "frame": ""})
		out.append({"id": "gz_row_%d" % sel, "rect": row_rect(sel), "frame": ""})

		var r = win()
		var v: Vector2 = m.view()
		var k = 0
		for q in [Rect2(0.0, 0.0, v.x, r.position.y), Rect2(0.0, r.end.y, v.x, v.y - r.end.y), Rect2(0.0, r.position.y, r.position.x, r.size.y), Rect2(r.end.x, r.position.y, v.x - r.end.x, r.size.y)]:
			out.append({"id": "gz_shut_%d" % k, "rect": q, "frame": ""})
			k += 1
		return out
	if state == "off":
		out.append({"id": "gz_retry", "rect": retry_rect(), "frame": "button_primary"})
		return out
	if state != "open": return out
	for i in range(4):
		out.append({"id": "gz_row_%d" % i, "rect": row_rect(i), "frame": "button"})
		out.append({"id": "gz_sky_%d" % i, "rect": sky_rect(i), "frame": ""})
	return out

func press(id: String) -> void :
	if id == "gz_paper":

		m.press_age.erase(id)
		_paper_shut()
	elif not rp.is_empty() and id != "gz_photo":

		if id == "gz_rp_tap": m.press_age.erase(id)

		if id == "gz_replay" or id == "gz_close" or not show_live(): _replay_end()
	elif id == "gz_replay":
		if not replay_ok():
			m.sound.play("hit", 1.8, -10.0)
			return
		_replay_start()
	elif id == "gz_photo":
		if not paper.is_empty() or paper_wait >= 0: return
		if not photo_ok():
			m.sound.play("hit", 1.8, -10.0)
			return
		paper_wait = 2
	elif id == "gz_close":
		if pk_open: pk_open = false
		elif sel >= 0: sel = -1
		else: m._gazua_close()
	elif id == "gz_intro": _intro_done()
	elif id == "gz_retry":
		state = "wait"
		tries = 0
		opened_tick = Time.get_ticks_msec()
		_ask()
	elif id.begins_with("gz_shut"):
		sel = -1
		pk_open = false
	elif id == "gz_trophy":
		if pk_open:
			pk_open = false
			return
		sel = -1
		if show_live():
			m.sound.play("hit", 1.8, -10.0)
			return
		if not pick_can_open():
			m.sound.play("hit", 1.8, -10.0)
			return
		_finish_show()
		open_pick()
	elif id == "gz_pk_left":
		if pick_pending(): _pick_undo()
		else: _pick_clear()
	elif id == "gz_pk_right": _pick_go()
	elif id == "gz_pk_rand": _pick_rand()
	elif id.begins_with("gz_tile_"): _pick_row(int(id.substr(8)))
	elif id.begins_with("gz_slot_"): _pick_slot_out(int(id.substr(8)))
	elif pk_open and id.begins_with("gz_row_"): _pick_row(int(id.substr(7)))
	elif id.begins_with("gz_row_") or id.begins_with("gz_sky_"):
		if sel >= 0:
			sel = -1
			return

		if show_live():
			m.sound.play("hit", 1.8, -10.0)
			return
		if not can_open():
			m.sound.play("hit", 1.8, -10.0)
			return
		_finish_show()
		open_window(int(id.substr(7)))
	elif id.begins_with("gz_chip_"):

		match int(id.substr(8)):
			0: frac = minf(1.0, roundf((frac + PICK_STEP) * 10.0) / 10.0)
			1: frac = 0.5
			2: frac = 1.0
	elif id == "gz_undo": _go(true)
	elif id == "gz_bet": _go(false)

func open_window(i: int) -> void :
	sel = i
	frac = 0.0
	win_t = 0.0
	win_food = minf(food_keep, m.food)


func back() -> void :

	if not paper.is_empty(): _paper_shut()
	elif not rp.is_empty(): _replay_end()
	elif intro: _intro_done()
	elif pk_open: pk_open = false
	elif sel >= 0: sel = -1
	else: m._gazua_close()


func _intro_done() -> void :
	intro = false
	m.guide["gazua"] = true
	m._save_progress()



func _go(undo: bool) -> void :
	if not (can_undo() if undo else can_put()):
		m.sound.play("hit", 1.8, -6.0)

		var late = state == "open" and (left_s() <= T.GAZUA_LOCK_BEFORE or homed_round == round_n)
		if late and (undo_amount() > 0.0 if undo else true):
			note = (NOTE_UNDO if undo else NOTE_BET) % int(T.GAZUA_LOCK_BEFORE)
			note_t = 0.0
		return
	var i = sel
	var lane = lanes[i]
	var was = bet_next(i) > 0.0
	var b: Dictionary = m.gazua_bet.duplicate(true)
	if undo:
		var back: float = b.a[i]
		b.a[i] = 0.0
		m.food = minf(m.food + back, m.FOOD_MOST)
		for j in range(3): flyers.append({"from": Vector2(lane_x(i) + lane.dx, lane.y - craft_h() * 0.5), "t": 0.0, "delay": j * 0.06})
		food_wait = T.GAZUA_COIN_FLY + 0.12
		sold = (sold if got_t >= 0.0 else 0.0) + back
		got_t = 0.0
		if lane.rider == "seat": _hop(lane, "off")
		var rest = 0.0
		for v in b.a: rest += v
		if rest <= 0.0: b = m.gazua_none()
	else:
		var put = put_amount()

		m.gazua_replay = m.gazua_replay_none()
		b.r = round_n + 1
		b.a[i] += put
		m.food = maxf(0.0, m.food - put)
		food_shown = m.food
		lane.result = false

		if not was and lane.rider == "wait" and lane.mode != "gone": _hop(lane, "on")
		else:
			lane.hop = 0.0
			lane.press = 0.0
	m.gazua_bet = b
	food_keep = m.food
	m._save_progress()
	m.sound.play("buy")
	sel = -1


func open_pick() -> void :
	sel = -1
	pk_open = true
	pk_t = 0.0
	pk_food = minf(food_keep, m.food)
	pk_pick = m.gazua_pick.o.duplicate() if pick_pending() else [-1, -1, -1, -1]
	pk_note_t = -1.0
	pk_full_t = 9.0 if pk_full() else -1.0
	pk_drag = {}
	pk_pop = [-1.0, -1.0, -1.0, -1.0]


func _pick_row(i: int) -> void :
	if pick_pending(): return
	var at = pk_pick.find(i)
	if at >= 0: _pick_slot_out(at)
	else: _pick_put(pk_pick.find(-1), i)


func _pick_slot_out(k: int) -> void :
	if pick_pending() or pk_pick[k] < 0: return
	pk_pick[k] = -1
	pk_full_t = -1.0


func _pick_put(k: int, i: int) -> void :
	if k < 0: return
	var was = pk_full()
	pk_pick[k] = i
	pk_pop[k] = 0.0
	if pk_full() and not was: pk_full_t = 0.0
	elif not pk_full(): pk_full_t = -1.0

func _pick_clear() -> void :
	pk_pick = [-1, -1, -1, -1]
	pk_full_t = -1.0


func _pick_rand() -> void :
	if pick_pending(): return
	var left: Array = []
	for i in range(4):
		if not i in pk_pick: left.append(i)
	var holes: Array = []
	if left.is_empty():
		left = pk_pick.duplicate()
		var was = left.duplicate()
		while left == was: _shuffle(left)
		holes = [0, 1, 2, 3]
		pk_full_t = -1.0
	else:
		_shuffle(left)
		for k in range(4):
			if pk_pick[k] < 0: holes.append(k)
	for j in range(holes.size()):
		pk_pick[holes[j]] = left[j]
		pk_pop[holes[j]] = -0.05 * j
	pk_full_t = 0.0
	m.sound.play("sy_pop", 1.3, -8.0)

func _shuffle(a: Array) -> void :
	for j in range(a.size() - 1, 0, -1):
		var r = pk_rng.randi_range(0, j)
		var v = a[j]
		a[j] = a[r]
		a[r] = v



func pk_grab(p: Vector2, who: int) -> bool:
	if not pk_open or pick_pending() or not paper.is_empty() or not rp.is_empty(): return false
	if not pk_drag.is_empty() and pk_drag.who != who: return false
	for i in range(4):
		var hit = ""
		if pk_tile(i).has_point(p): hit = "gz_tile_%d" % i
		elif row_rect(i).has_point(p): hit = "gz_row_%d" % i
		if hit != "":
			pk_drag = {"who": who, "i": i, "from": pk_pick.find(i), "id": hit, "p0": p, "p": p, "on": false}
			return true
	for k in range(4):
		if pk_slot(k).has_point(p) and pk_pick[k] >= 0:
			pk_drag = {"who": who, "i": pk_pick[k], "from": k, "id": "gz_slot_%d" % k, "p0": p, "p": p, "on": false}
			return true
	return false

func pk_move(p: Vector2, who: int) -> void :
	if pk_drag.is_empty() or pk_drag.who != who: return
	pk_drag.p = p
	if not pk_drag.on and p.distance_to(pk_drag.p0) > PK_DRAG:
		pk_drag.on = true
		m.sound.play("ui", 1.3, -10.0)


func pk_lift(who: int) -> void :
	if pk_drag.is_empty() or pk_drag.who != who: return
	var d = pk_drag
	pk_drag = {}
	if not d.on:
		m._press(d.id)
		return
	var k = pk_target(d.p)
	if k < 0 or k == d.from:
		m.sound.play("hit", 1.8, -12.0)
		return
	if d.from >= 0:
		var there = pk_pick[k]
		pk_pick[d.from] = there
		if there >= 0: pk_pop[d.from] = 0.0
	_pick_put(k, d.i)
	if not pk_full(): pk_full_t = -1.0
	m.sound.play("sy_pop", 1.2, -6.0)


func pk_target(p: Vector2) -> int:
	var c = p + Vector2(0.0, - PK_LIFT)
	for k in range(4):
		if pk_slot(k).grow(10.0).has_point(c): return k
	return -1


func pk_let_go() -> void :
	pk_drag = {}


func _pick_late(word: String) -> void :
	m.sound.play("hit", 1.8, -6.0)
	if state == "open" and (left_s() <= T.GAZUA_LOCK_BEFORE or homed_round == round_n):
		pk_note = word % int(T.GAZUA_LOCK_BEFORE)
		pk_note_t = 0.0


func _pick_go() -> void :
	if pick_pending(): return
	if not can_pick_go():
		if pk_full(): _pick_late(PK_LATE_GO)
		else: m.sound.play("hit", 1.8, -6.0)
		return
	var cost = pick_cost()
	m.food = maxf(0.0, m.food - cost)
	m.gazua_pick = {"r": round_n + 1, "o": pk_pick.duplicate(), "a": cost}
	m.gazua_replay = m.gazua_replay_none()
	food_shown = m.food
	food_keep = m.food
	m._save_progress()
	m.sound.play("buy")
	pk_open = false
	band_t = 0.0
	band_in = true


func _pick_undo() -> void :
	if not can_pick_undo():
		_pick_late(PK_LATE_UNDO)
		return
	var back: float = m.gazua_pick.a
	band_fold = m.gazua_pick.o.duplicate()
	m.food = minf(m.food + back, m.FOOD_MOST)
	m.gazua_pick = m.gazua_pick_none()
	var from = band_rect().get_center()
	for j in range(3): flyers.append({"from": from, "t": 0.0, "delay": j * 0.06})
	food_wait = T.GAZUA_COIN_FLY + 0.12
	sold = (sold if got_t >= 0.0 else 0.0) + back
	got_t = 0.0
	food_keep = m.food
	m._save_progress()
	m.sound.play("buy")
	pk_open = false
	band_t = 0.0
	band_in = false

func _hop(lane: Dictionary, way: String) -> void :
	lane.rider = way
	lane.rto = "seat" if way == "on" else "wait"
	lane.rt = 0.0
	lane.rdelay = 0.0




func photo_shown() -> bool:
	return photo_on and state == "open" and not bare and not intro


func photo_ok() -> bool:
	if state != "open" or done_t < 0.0 or homed_round == round_n or show_live(): return false

	if not rk.is_empty() and rk.fade < 0.0 and ( not rk.sat or rk.t < PK_LAND + PK_WOBBLE): return false
	for lane in lanes:
		if lane.mode != "rest" and lane.mode != "gone": return false
	return true



func _paper_open() -> void :
	var p = _paper_words()
	var ph = paper_photo_rect()
	var band_h = ph.size.y / PHOTO_K
	var top_y = grass_y() + PHOTO_FOOT - band_h

	var keep = [p.hero]
	if p.pick > 0.0: keep.append_array(rk.lead)
	var need_bottom = 0.0
	for i in keep:
		var head: Rect2 = drawn[i]
		if head.has_area() and head.position.y - PHOTO_HEAD < top_y: top_y = maxf(0.0, head.position.y - PHOTO_HEAD)

	var high = top_y
	for i in range(4):
		var r: Rect2 = drawn[i]
		if not r.has_area(): continue
		high = minf(high, r.position.y - PHOTO_HEAD)
		if i in keep or lanes[i].stake > 0.0: need_bottom = maxf(need_bottom, r.end.y + PHOTO_LABEL)
	if high < top_y: top_y = maxf(0.0, minf(top_y, maxf(high, need_bottom - band_h)))
	var band = Rect2(m.col_x(), top_y, T.COLUMN_W, band_h)
	p["band"] = band
	p["tex"] = null
	var img: Image = m.get_viewport().get_texture().get_image()
	if img != null and not img.is_empty():

		var k = img.get_width() / m.get_viewport_rect().size.x
		var at = (band.position + Vector2(0.0, m.notch)) * k
		var cut = Rect2i(Vector2i(roundi(at.x), roundi(at.y)), Vector2i(roundi(band.size.x * k), roundi(band.size.y * k))).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
		if cut.has_area(): p["tex"] = ImageTexture.create_from_image(img.get_region(cut))
	var d = Time.get_date_dict_from_system()
	p["date"] = NEWS_DATE % [d.year, d.month, d.day]
	p["no"] = round_n
	p["t"] = 0.0
	p["out"] = -1.0
	p["landed"] = false
	paper = p
	sel = -1
	pk_open = false


func _paper_words() -> Dictionary:
	var nick = str(m.rank.data.get("name", "")).strip_edges() if m.rank != null else ""
	var pcts = []
	var stakes = []
	var staked = []
	for i in range(4):
		pcts.append(float(lanes[i].pct))
		stakes.append(float(lanes[i].stake))
		if lanes[i].stake > 0.0: staked.append(i)
	var ink: Color = m.INK
	var p = {"stamp": Color(0, 0, 0, 0), "head": [], "sub": "", "hero": 0, "pct": pcts, "stake": stakes, "cap": NEWS_CAP, "pick": 0.0}
	var gain = launch_paid - launch_stake
	if staked.is_empty():
		var h = _pick_of([0, 1, 2, 3], pcts, true)
		p.hero = h
		if pcts[h] >= 100.0: p.head = [[Lang.L(NAMES[h]) + " ", ink], [head_pct(pcts[h]), UP], [" 폭등!", ink]]
		elif pcts[h] > 0.0: p.head = [[Lang.L(NAMES[h]) + " ", ink], [head_pct(pcts[h]), UP], [" 올라", ink]]
		else: p.head = [["네 종목 모두 내려", ink]]
		p.sub = (Lang.L("%s 님은 이번 발사를 구경만 해") % nick) if nick != "" else Lang.L("이번 발사는 구경만 해")
	elif staked.all( func(i): return pcts[i] <= -100.0 + 1e-06):
		p.hero = staked[0]
		p.stamp = DOWN
		p.head = [["고구마 ", ink], [m.big_text(launch_stake), DOWN], [" 증발", ink]]

		if staked.size() == 1: p.sub = (Lang.L("%s 님이 건 %s, 100%% 내려") % [nick, Lang.L(NAMES[staked[0]])]) if nick != "" else Lang.L("건 종목 %s, 100%% 내려") % Lang.L(NAMES[staked[0]])
		else: p.sub = (Lang.L("%s 님이 건 종목 %s, 모두 100%% 내려") % [nick, Lang.L(NEWS_COUNT[staked.size() - 1])]) if nick != "" else Lang.L("건 종목 %s, 모두 100%% 내려") % Lang.L(NEWS_COUNT[staked.size() - 1])
	else:
		var hi = _pick_of(staked, pcts, true)
		var lo = _pick_of(staked, pcts, false)
		var who = (Lang.L("%s 님, ") % nick) if nick != "" else ""
		if gain >= 1.0 and pcts[hi] >= 100.0:
			p.hero = hi
			p.stamp = UP
			p.head = [[Lang.L(NAMES[hi]) + " ", ink], [head_pct(pcts[hi]), UP], [" 폭등!", ink]]
			p.sub = who + Lang.L("한 판에 고구마 %s 벌어") % m.big_text(gain)
		elif gain >= 1.0:
			p.hero = hi
			p.head = [[Lang.L(NAMES[hi]) + " ", ink], [head_pct(pcts[hi]), UP], [" 올라", ink]]
			p.sub = who + Lang.L("이번 판에 고구마 %s 벌어") % m.big_text(gain)
		elif gain <= -1.0:
			p.hero = lo
			p.head = [[Lang.L(NAMES[lo]) + " ", ink], [head_pct(pcts[lo]), DOWN], [" 내려", ink]]
			p.sub = who + Lang.L("이번 판에 고구마 %s 잃어") % m.big_text( - gain)
		else:
			p.hero = hi
			p.head = [[Lang.L(NAMES[hi]) + Lang.L(" 제자리"), ink]]
			p.sub = who + Lang.L("이번 판은 본전")

	if not rk.is_empty() and rk.fade < 0.0 and rk.x > 0.0 and p.stamp.a == 0.0 and not rk.lead.is_empty() and float(rk.got) >= maxf(gain, 1.0):
		p.hero = rk.lead[0]
		p.head = [["순위 예측 ", ink], [NEWS_PICK_ALL if rk.hit.all( func(h): return h) else NEWS_PICK_HIT, UP]]
		p.sub = ((Lang.L("%s 님, ") % nick) if nick != "" else "") + Lang.L(NEWS_PICK_SUB) % m.big_text(float(rk.got))

		p["pick_head"] = true
		p["gain"] = gain if not staked.is_empty() else 0.0
	if staked.any( func(i): return pcts[i] <= -100.0 + 1e-06): p.cap = NEWS_CAP_CRY

	if not rk.is_empty() and rk.fade < 0.0 and rk.x > 0.0:
		p.pick = rk.x
		p["pick_got"] = float(rk.got)

	if p.sub != "" and nick == "": p.sub = p.sub.left(1).to_upper() + p.sub.substr(1)
	return p


static func _pick_of(list: Array, v: Array, high: bool) -> int:
	var at: int = list[0]
	for i in list:
		if (v[i] > v[at]) if high else (v[i] < v[at]): at = i
	return at


static func head_pct(v: float) -> String:
	var a = absf(v)
	if a < 9.95: return "%.1f%%" % a
	var n = roundi(a)
	if v < 0.0 and v > -100.0 and n >= 100: n = 99
	return "%d%%" % n


func _paper_shut() -> void :
	if paper.is_empty() or paper.out >= 0.0 or paper.t < T.GAZUA_PAPER_SHUT: return
	paper.out = 0.0

func _paper_step(delta: float) -> void :
	if paper.is_empty(): return
	paper.t += delta
	if not paper.landed and paper.t >= T.GAZUA_PAPER_DROP * PAPER_FALL:
		paper.landed = true
		m.sound.play("hit0", 1.3, -20.0)
	if paper.out >= 0.0:
		paper.out += delta
		if paper.out >= T.GAZUA_PAPER_OUT: paper = {}


const PAPER_FALL: = 0.72




const RP_KEYS = ["lanes", "round_n", "hist", "rk", "launch_at", "done_t", "launch_stake", "launch_paid", "gain", "gain_t", "gain_old", "gain_stake", 
	"food_keep", "food_shown", "food_wait", "flyers", "sold", "got_t", "homed_round", "beat_s", "band_t", "force"]

const RP_LEAD: = 0.6
const RP_HOLD: = 4.5
const RP_ROOM: = 6.0


func replay_shown() -> bool:
	return state == "open" and not bare and not intro and ( not rp.is_empty() or m.gazua_replay.r >= 0)


func replay_ok() -> bool:
	return rp.is_empty() and state == "open" and m.gazua_replay.r >= 0 and not show_live() and homed_round != round_n and done_t >= 0.0\
	and left_s() > T.GAZUA_HOME_LEFT + RP_ROOM and paper.is_empty()

func replay_rect() -> Rect2:
	var p = photo_rect()
	return Rect2(p.position + Vector2(p.size.x + 14.0, 0.0), p.size)


func _replay_start() -> void :
	var g: Dictionary = m.gazua_replay
	rp = {}
	for k in RP_KEYS:
		var v = get(k)
		rp[k] = v.duplicate(true) if v is Array or v is Dictionary else v
	rp_t = 0.0
	sel = -1
	pk_open = false
	round_n = int(g.r)
	hist = [g.row.duplicate()]
	homed_round = -1
	beat_s = -1
	band_t = -1.0
	force = []
	flyers = []
	got_t = -1.0
	food_wait = 0.0
	gain_t = -1.0
	gain_old = false
	gain_stake = 0.0
	launch_stake = 0.0
	launch_paid = 0.0
	lanes = []
	for i in range(4):
		var lane = _new_lane(i)
		lane.y = pad_y()
		lane.hide = true
		var a: float = g.a[i]
		if a > 0.0:
			lane.stake = a
			lane.paid = a * pay(i, g.row[i + 1])
			launch_stake += a
			launch_paid += lane.paid
		lane.rider = "seat" if a > 0.0 else "wait"
		lanes.append(lane)
	rk = {} if g.po.size() != 4 else _rank_of({"o": g.po, "a": g.pa}, g.row, false)
	_round_show()
	launch_at = age + RP_LEAD
	m.sound.play("ui", 1.1, -10.0)


func _replay_end() -> void :
	if rp.is_empty(): return
	for k in RP_KEYS: set(k, rp[k])
	rp = {}
	sel = -1
	pk_open = false


func _replay_step(delta: float) -> void :
	if rp.is_empty(): return
	rp_t += delta
	if left_s() <= T.GAZUA_HOME_LEFT + 0.5 or state != "open":
		_replay_end()
		return
	if not paper.is_empty() or paper_wait >= 0 or done_t < RP_HOLD: return
	if not rk.is_empty() and rk.t >= 0.0 and ( not rk.sat or rk.t < PK_LAND + PK_WOBBLE + 1.0): return
	_replay_end()




func t(s: String, x: float, y: float, px: int, col: Color, f: Font = null, align: int = 0, edge: int = 0, edge_col: Color = Color.WHITE) -> float:
	if f == null: f = _jua
	s = Lang.shown(s)
	var w = f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	var p = Vector2(x - (w * 0.5 if align == 1 else (w if align == 2 else 0.0)), y + f.get_ascent(px))
	if edge > 0: m.draw_string_outline(f, p, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, edge, edge_col)
	m.draw_string(f, p, s, HORIZONTAL_ALIGNMENT_LEFT, -1, px, col)
	Lang.draw_potatoes(m, f, p, s, px, col.a)
	return w

func tw(s: String, px: int, f: Font = null) -> float:
	if f == null: f = _jua
	s = Lang.shown(s)
	return f.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x


func fit_px(s: String, px: int, wide: float, f: Font = null) -> int:
	var w = tw(s, px, f)
	if w <= wide: return px
	var out = maxi(12, int(px * wide / w))
	if out < px * 0.75: squeezed.append(s)
	return out

func flat(r: Rect2, fill: Color, radius: int) -> void :
	var b = StyleBoxFlat.new()
	b.bg_color = fill
	b.set_corner_radius_all(radius)
	b.anti_aliasing = true
	m.draw_style_box(b, r)

func pic(path: String, wide: float) -> Texture2D:
	return LaunchLook.art(path, wide)

func fit(path: String, r: Rect2, mod: Color = Color.WHITE) -> void :
	var x = pic(path, maxf(r.size.x, r.size.y))
	if x == null: return
	var k = minf(r.size.x / x.get_width(), r.size.y / x.get_height())
	var s = Vector2(x.get_width(), x.get_height()) * k
	m.draw_texture_rect(x, Rect2(r.get_center() - s * 0.5, s), false, mod)


func stand(path: String, foot: Vector2, wide: float, flip: bool = false, sy: float = 1.0, ang: float = 0.0, a: float = 1.0) -> void :
	var x = pic(path, wide)
	if x == null: return
	var h = wide * x.get_height() / x.get_width()
	m.draw_set_transform_matrix(m.draw_base * Transform2D(ang, Vector2(-1.0 if flip else 1.0, sy), 0.0, foot))
	m.draw_texture_rect(x, Rect2( - wide * 0.5, - h, wide, h), false, Color(1, 1, 1, a))
	m.draw_set_transform_matrix(m.draw_base)

func pic_h(path: String, wide: float) -> float:
	var x = pic(path, wide)
	return wide * x.get_height() / x.get_width() if x != null else wide


static func num(v: float, digits: int) -> String:
	var a = absf(v)
	var top = 100.0 - pow(10.0, - digits)
	if v > -100.0 and v < 0.0 and a > top: a = top
	return ("%." + str(digits) + "f%%") % a


func tri(c: Vector2, s: float, up: bool, col: Color) -> void :
	var d = -1.0 if up else 1.0
	m.draw_colored_polygon(PackedVector2Array([c + Vector2(0, d * s * 0.62), c + Vector2( - s * 0.6, - d * s * 0.42), c + Vector2(s * 0.6, - d * s * 0.42)]), col)



func pct(v: float, right: float, y: float, px: int, f: Font = null) -> void :
	var s = num(v, 1)
	if absf(v) < 0.05:
		t("0.0%", right, y, px, Color(m.INK, 0.6), f, 2)
		return
	var col = UP if v >= 0.0 else DOWN
	var w = tw(s, px, f) + px * 0.8
	t(s, right, y, px, col, f, 2)
	tri(Vector2(right - w + px * 0.38, y + px * 0.56), px * 0.5, v >= 0.0, col)


func arrow(v: float, x: float, y: float, px: int, digits: int = 1, align: int = 1, edge: int = 6) -> float:
	var s = num(v, digits)
	var col = UP if v >= 0.0 else DOWN
	var tri_w = px * 0.8
	var w = tri_w + tw(s, px)
	var left = x - (w * 0.5 if align == 1 else (w if align == 2 else 0.0))
	var c = Vector2(left + px * 0.34, y + px * 0.56)
	if edge > 0:
		var d = -1.0 if v >= 0.0 else 1.0
		var e = px * 0.5 + edge * 0.9
		m.draw_colored_polygon(PackedVector2Array([c + Vector2(0, d * e * 0.62), c + Vector2( - e * 0.6, - d * e * 0.42), c + Vector2(e * 0.6, - d * e * 0.42)]), m.PAPER)
	tri(c, px * 0.5, v >= 0.0, col)
	t(s, left + tri_w, y, px, col, _jua, 0, edge, m.PAPER)
	return w

func arrow_w(v: float, px: int, digits: int = 1) -> float:
	return px * 0.8 + tw(num(v, digits), px)


func tone(v: float) -> Color:
	if absf(v) < 0.5: return Color(m.INK, 0.6)
	return UP if v >= 0.0 else DOWN


func food(s: String, x: float, y: float, px: int, col: Color, edge: int = 0, edge_col: Color = Color.WHITE) -> float:
	var w = px * 293.0 / 384.0
	m.draw_texture_rect(pic("sprites/potato", w), Rect2(x, y + px * 0.08, w, px), false, Color(1, 1, 1, col.a))
	return w + px * 0.2 + t(s, x + w + px * 0.2, y, px, col, _jua, 0, edge, edge_col)

func food_w(s: String, px: int) -> float:
	return px * 293.0 / 384.0 + px * 0.2 + tw(s, px)

func stock_name(i: int) -> String:
	return Lang.L(NAMES[i])


func icon(i: int, r: Rect2, is_round: bool = false, grey: bool = false) -> void :
	draw_icon(m, i, r, is_round, grey)

static func draw_icon(mm, i: int, r: Rect2, is_round: bool = false, grey: bool = false) -> void :
	var back = BACKS[i]
	var mod = Color.WHITE
	if grey:
		back = Color("a8a4a0")
		mod = Color(0.8, 0.8, 0.8, 0.8)
	var b = StyleBoxFlat.new()
	b.bg_color = back
	b.set_corner_radius_all(int(r.size.x * (0.5 if is_round else 0.2)))
	b.anti_aliasing = true
	mm.draw_style_box(b, r)
	var inner: Rect2
	var path = ""
	match i:
		0:
			inner = r.grow( - r.size.x * 0.04)
			path = "sprites/look_suit"
		1:
			inner = r.grow( - r.size.x * 0.1)
			path = "icons/aug/harvest"
		2:
			inner = r.grow( - r.size.x * 0.17)
			path = "sprites/phro_mark"
	if path != "":
		var x = LaunchLook.art(path, inner.size.x)
		if x != null:
			var k = minf(inner.size.x / x.get_width(), inner.size.y / x.get_height())
			var s = Vector2(x.get_width(), x.get_height()) * k
			mm.draw_texture_rect(x, Rect2(inner.get_center() - s * 0.5, s), false, mod)
		return
	var c = r.get_center()
	var k2 = r.size.x * 0.5
	mm.draw_arc(c, k2 * 0.68, 0.0, TAU, 40, Color("c8811a") if not grey else Color("7d7a76"), k2 * 0.09, true)
	var f: Font = mm.JUA
	var px = int(k2 * 0.9)
	var g = Lang.shown("랑")
	var w = f.get_string_size(g, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	mm.draw_string(f, Vector2(c.x - w * 0.5, c.y - k2 * 0.5 + f.get_ascent(px)), g, HORIZONTAL_ALIGNMENT_LEFT, -1, px, Color("8a4e0c") if not grey else Color("5c5a57"))




func craft(foot: Vector2, i: int, o: Dictionary = {}) -> void :
	var w = CRAFT_W
	var h = craft_h()
	var grey: float = o.get("grey", 0.0)
	var spin: float = o.get("spin", 0.0)
	var turn: float = o.get("ang", 0.0) + spin * TAU
	var pivot = Vector2(0.0, o.get("pivot", - h * 0.5))
	var origin = foot + pivot - pivot.rotated(turn) if spin > 0.0 or o.get("mid", false) or o.has("pivot") else foot
	var local = Transform2D(turn, Vector2(o.get("sx", 1.0), o.get("sy", 1.0)), 0.0, origin)
	var base = m.draw_base * local
	m.draw_set_transform_matrix(base)
	drawn[i] = _span(local, Rect2( - w * 0.5, - h, w, h))
	var burst: float = o.get("burst", -1.0)
	if burst >= 0.0:
		m.draw_circle(Vector2(0.0, 8.0), 22.0 + 58.0 * burst, Color(1.0, 0.93, 0.62, 0.75 * (1.0 - burst) * (1.0 - burst)), true, -1.0, true)
	var fl = _flame(o.get("flame", 0.0), o.get("flame_a", 1.0), i * 1.9)
	jets[i] = {"xf": local, "l": fl, "a": o.get("flame_a", 1.0), "at": age} if fl > 0.0 else {}
	m.draw_texture_rect(pic("sprites/potato", w), Rect2( - w * 0.5, - h, w, h), false, Color.WHITE.lerp(GREY, grey))
	var c = Vector2(0, - h * 0.47)
	icon(i, Rect2(c - Vector2(w * 0.33, w * 0.33), Vector2(w * 0.66, w * 0.66)), true, grey > 0.5)
	var rider: String = o.get("rider", "")
	if rider != "":
		var rw = w * 1.34
		var x = pic("sprites/" + rider, rw)
		var rh = rw * x.get_height() / x.get_width()
		var seat = Transform2D(o.get("rang", 0.0), Vector2(1.0, o.get("rsy", 1.0)), 0.0, Vector2(0.0, - h + 6.0 + o.get("rdy", 0.0)))
		m.draw_set_transform_matrix(base * seat)
		m.draw_texture_rect(x, Rect2( - rw * 0.5, - rh * 0.72 - 6.0, rw, rh), false)
		drawn[i] = drawn[i].merge(_span(local * seat, Rect2( - rw * 0.5, - rh * 0.72 - 6.0, rw, rh)))
	m.draw_set_transform_matrix(m.draw_base)


static func _span(xf: Transform2D, r: Rect2) -> Rect2:
	var out = Rect2(xf * r.position, Vector2.ZERO)
	for p in [Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]: out = out.expand(xf * p)
	return out



func _flame(reach: float, a: float, phase: float) -> float:
	if reach < 2.0 or a <= 0.0: return 0.0
	var l = reach * (1.0 + 0.1 * sin(age * 41.0 + phase) + 0.05 * sin(age * 67.0 + phase * 2.3))
	var k = clampf(reach / 70.0, 0.0, 1.0)
	for g in range(3):
		m.draw_circle(Vector2(0.0, l * 0.35), (16.0 + l * 0.38) * (1.0 - g * 0.22), Color(Color("ffcf6b"), (0.04 + 0.03 * k) * a), true, -1.0, true)
	var outer = _blaze(17.0, l, phase)
	m.draw_colored_polygon(outer, Color(Color("f2643c"), 0.95 * a))
	var ring = outer.duplicate()
	ring.append(outer[0])
	m.draw_polyline(ring, Color(Color("b83a24"), 0.85 * a), 2.2, true)
	m.draw_colored_polygon(_blaze(12.5, l * 0.8, phase + 1.7), Color(Color("ff9a3c"), a))
	m.draw_colored_polygon(_blaze(8.0, l * 0.58, phase + 3.1), Color(Color("ffe27a"), a))
	if l > 30.0: m.draw_colored_polygon(_blaze(4.2, l * 0.34, phase + 4.4), Color(Color("fffbe0"), a))
	return l



func _blaze(w: float, l: float, ph: float) -> PackedVector2Array:
	var top = -10.0
	var amp = minf(7.0, 1.0 + l * 0.08)
	w *= clampf(0.6 + l / 120.0, 0.6, 1.3)
	var right = PackedVector2Array()
	var left = PackedVector2Array()
	var steps = 10
	for s in range(steps):
		var t = float(s) / steps
		var c = amp * pow(t, 1.3) * sin(t * 6.5 - age * 15.0 + ph)
		var prof = lerpf(0.5, 1.0, sin(t / 0.27 * PI * 0.5)) if t < 0.27 else pow((1.0 - t) / 0.73, 0.8)
		var hw = w * prof * (1.0 + 0.12 * t * sin(t * 12.0 - age * 24.0 + ph))
		var y = lerpf(top, l, t)
		right.append(Vector2(c + hw, y))
		left.append(Vector2(c - hw, y))
	var out = right
	out.append(Vector2(amp * sin(6.5 - age * 15.0 + ph), l))
	for s in range(steps - 1, -1, -1): out.append(left[s])
	return out


func _sparks_step(delta: float) -> void :
	for s in sparks:
		s.t += delta
		s.v.y += s.g * delta
		s.v *= maxf(0.0, 1.0 - 1.6 * delta)
		s.p += s.v * delta
	sparks = sparks.filter( func(s): return s.t < s.life)
	for i in range(4):
		var j: Dictionary = jets[i]
		if j.is_empty() or age - j.at > 0.1 or state == "off" or lanes[i].flame < 6.0:
			spark_acc[i] = 0.0
			blob_acc[i] = 0.0
			continue
		var k = clampf((j.l - 14.0) / 66.0, 0.0, 1.0)
		var xf: Transform2D = j.xf
		var d = xf.basis_xform(Vector2(0.0, 1.0)).normalized()
		var n = Vector2( - d.y, d.x)
		spark_acc[i] += delta * (4.0 + 42.0 * k)
		blob_acc[i] += delta * (0.0 if j.l < 30.0 else 3.0 + 9.0 * k)
		while spark_acc[i] >= 1.0 and sparks.size() < SPARK_MOST:
			spark_acc[i] -= 1.0
			sparks.append({"p": xf * Vector2(fx.randf_range(-7.0, 7.0), j.l * fx.randf_range(0.45, 0.95)), "t": 0.0, "life": fx.randf_range(0.35, 0.75), 
				"v": d * fx.randf_range(80.0, 220.0) * (0.6 + 0.4 * k) + n * fx.randf_range(-90.0, 90.0), "g": 520.0, "r": fx.randf_range(2.2, 4.2), 
				"big": false, "a": j.a, "tw": fx.randf() * TAU})
		while blob_acc[i] >= 1.0 and sparks.size() < SPARK_MOST:
			blob_acc[i] -= 1.0
			sparks.append({"p": xf * Vector2(fx.randf_range(-4.0, 4.0), j.l * 0.85), "t": 0.0, "life": fx.randf_range(0.22, 0.38), 
				"v": d * fx.randf_range(60.0, 150.0) + n * fx.randf_range(-40.0, 40.0), "g": 300.0, "r": fx.randf_range(4.5, 8.0) * (0.6 + 0.4 * k), 
				"big": true, "a": j.a, "tw": 0.0})
		spark_acc[i] = minf(spark_acc[i], 1.0)
		blob_acc[i] = minf(blob_acc[i], 1.0)


func _sparks_draw() -> void :
	for s in sparks:
		var k: float = s.t / s.life
		var p: Vector2 = s.p
		if s.big:
			var r = s.r * (1.0 - k * k)
			if r < 0.6: continue
			var fade = s.a * (1.0 - k)
			m.draw_circle(p, r, Color(Color("ff9a3c").lerp(Color("e8503a"), k), fade), true, -1.0, true)
			m.draw_circle(p - s.v.normalized() * r * 0.25, r * 0.5, Color(Color("ffe27a"), fade * (1.0 - k)), true, -1.0, true)
			continue
		var col = Color("fffbe0").lerp(Color("ffe27a"), k / 0.3) if k < 0.3 else (Color("ffe27a").lerp(Color("ff9a3c"), (k - 0.3) / 0.3) if k < 0.6 else Color("ff9a3c").lerp(Color("e8503a"), (k - 0.6) / 0.4))
		col.a = s.a * (1.0 - smoothstep(0.55, 1.0, k))
		var r = s.r * (1.0 - 0.55 * k) * (0.8 + 0.2 * sin(age * 40.0 + s.tw))
		var trail: Vector2 = s.v * 0.022
		if trail.length() > r: m.draw_line(p, p - trail, col, r * 1.6, true)
		m.draw_circle(p, r, col, true, -1.0, true)


func _frame(id: String, r: Rect2, primary: bool = false, a: float = 1.0) -> void :
	var name = ("button_primary" if primary else "button") + ("_pressed" if m.pressed_id == id and m.pressed_left > 0.0 else "")
	var box: StyleBoxTexture = m.boxes[name]
	m._press_base(r.get_center())
	box.modulate_color = Color(1.0, 1.0, 1.0, a)
	m.draw_style_box(box, r)
	box.modulate_color = Color.WHITE

func _button_word(id: String, word: String, px: int, col: Color = Color.WHITE) -> void :
	var r: Rect2 = m.button_rect(id)
	if not r.has_area(): return
	m._press_base(r.get_center())
	t(word, r.get_center().x, r.get_center().y - px * 0.56 - 3.0, px, m.INK if col == Color.WHITE else col, _jua, 1)



func draw_back() -> void :
	squeezed.clear()
	m._base(Transform2D.IDENTITY)
	_sky()
	_pad_row()
	if not rp.is_empty(): _film()
	if not bare: _top()

	if photo_shown() and (sel >= 0 or pk_open):
		var box: StyleBoxTexture = m.boxes.button
		var pa = 1.0 if photo_ok() else 0.5
		box.modulate_color = Color(1.0, 1.0, 1.0, pa)
		m.draw_style_box(box, photo_rect())
		box.modulate_color = Color.WHITE
		_camera(photo_rect().get_center() + Vector2(0.0, -2.0), pa)
	if state == "off" and not intro: _offline()
	if sel >= 0: _window()
	if pk_open: _pick_window()
	if intro: _intro()
	m._base(m.win_base)


func _intro() -> void :
	m.draw_rect(Rect2(Vector2.ZERO, m.view()), Color(m.INK, DIM))
	var p = intro_rect()
	m.draw_style_box(m.boxes.popup, p)
	var cx = p.get_center().x
	t(INTRO_HEAD, cx, p.position.y + 36.0, fit_px(INTRO_HEAD, 40, p.size.x - 60.0), m.INK, _jua, 1)
	var x = p.position.x + 40.0
	var wide = p.size.x - 80.0 - 58.0
	for i in range(INTRO_LINES.size()):
		var s: String = Lang.L(INTRO_LINES[i])
		if i == 0: s = s % (ROUND_MS / 1000)
		elif "%d" in s: s = s % int(T.GAZUA_LOCK_BEFORE)
		else: s = s.replace("%%", "%")
		var y = p.position.y + 118.0 + i * 76.0
		var dot = Vector2(x + 20.0, y + 20.0)
		m.draw_circle(dot, 21.0, Color("f4b62e"))
		m.draw_circle(dot, 18.0, Color("ffd45c"))
		t(str(i + 1), dot.x, dot.y - 24 * 0.62, 24, m.INK, _jua, 1)
		var px = fit_px(s, 26, wide, m.BODY)
		t(s, x + 58.0, dot.y - px * 0.62, px, m.INK, m.BODY)


func rider_pic(i: int) -> String:
	var lane = lanes[i]
	if lane.cheer >= 0.0: return "jar_help"
	if lane.mode == "pad" or lane.mode == "home": return "lupa_guard" if state == "open" else "lupa_sleep"
	if lane.mode == "show":
		if lane.pose == "worry" or lane.pose == "fall" or lane.pose == "cling": return "lupa_extra1"
		if not lane.judged: return "lupa_guard"
	if lane.sad: return "lupa_waterer"
	if lane.face_t > 0.0 and lane.face != "": return lane.face
	if lane.mode == "show": return "lupa_guard"
	if state == "open" and homed_round != round_n and left_s() <= T.GAZUA_BEAT_LEFT and lane.mode == "rest": return "lupa_extra1"
	return "lupa_basic"


func _sky() -> void :
	var gy = grass_y()
	var h = craft_h()
	for p in puffs:
		var k = p.t / p.life
		m.draw_circle(p.p, lerpf(p.r0, p.r1, 1.0 - (1.0 - k) * (1.0 - k)), Color(p.col, p.col.a * (1.0 - k) * (1.0 - k)), true, -1.0, true)
	_sparks_draw()
	var left = left_s()

	for i in range(4):
		var lane = lanes[i]
		lane.jc = Vector2.INF
		if lane.jack < 0.0: continue
		var jy: float = lane.y + sin(age * TAU / T.GAZUA_BOB_TIME + i * 1.7) * T.GAZUA_BOB - _jack_lift(lane)
		if jy > cover_top(): continue
		lane.jc = Vector2(lane_x(i) + lane.dx, jy - h * 0.55)
		_jack_rays(lane.jc, lane.jack)
	for i in range(4):
		var lane = lanes[i]
		var x = lane_x(i)
		var side = 1.0 if i % 2 == 0 else -1.0
		var lying = lane.kind == "bust" and (lane.mode == "gone" or lane.mode == "show")
		var y: float = lane.y
		if lane.mode == "rest": y += sin(age * TAU / T.GAZUA_BOB_TIME + i * 1.7) * T.GAZUA_BOB
		if lane.press >= 0.0: y += 10.0 * sin(PI * lane.press / 0.25)
		y -= _jack_lift(lane)

		lane.foot = Vector2.INF
		if y > cover_top(): continue

		lane.foot = Vector2(x + lane.dx, y)
		var sx = 1.0
		var sy = 1.0
		var shake = 0.0
		var hot = lane.mode == "pad" and (state == "wait" or (state == "open" and (lane.want or homed_round == round_n)))
		if lane.mode == "rest" and state == "open" and homed_round != round_n and left < T.GAZUA_CROUCH_LEFT: sy = T.GAZUA_CROUCH
		if hot:

			sy = 0.9
			sx = 1.05
			shake = sin(age * 95.0 + i) * (2.0 + lane.flame * 0.09)
		if lane.land >= 0.0:
			sy = lerpf(0.8, 1.0, lane.land / 0.15)
			sx = lerpf(1.14, 1.0, lane.land / 0.15)
		if lane.mode == "show":
			sy = 1.0 + 0.16 * lane.stretch
			sx = 1.0 - 0.09 * lane.stretch

		if lane.jack >= 0.0 and lane.jack < JACK_HOP:
			var w = lane.jack / JACK_HOP
			var s = 0.14 * sin(w * TAU) * (1.0 - w * 0.5)
			sy *= 1.0 + s
			sx *= 1.0 - s * 0.6

		var jolt_ang = 0.0
		if lane.jolt >= 0.0:
			var f = 1.0 - lane.jolt / JOLT_TIME
			shake += sin(lane.jolt * 55.0) * 8.0 * f
			jolt_ang = deg_to_rad(7.0) * sin(lane.jolt * 40.0) * f
		var fx = x + lane.dx + shake

		if lane.mode != "gone":
			var high = clampf((gy - y) / (gy - top_foot()), 0.0, 1.0)
			m.draw_set_transform_matrix(m.draw_base * Transform2D(0.0, Vector2(1.0, 0.28), 0.0, Vector2(x, gy - 30.0)))
			m.draw_circle(Vector2.ZERO, 26.0 * lerpf(1.0, 0.55, high), SHADOW)
			m.draw_set_transform_matrix(m.draw_base)
		if lane.puff >= 0.0: _puff(x, gy, lane.puff / T.GAZUA_PUFF_TIME, i)
		if lane.smoke >= 0.0: _smoke(Vector2(fx, y - (h * 0.5 if lying else 0.0)), lane.smoke / 0.6)
		var o = {"ang": lane.ang + jolt_ang, "grey": 1.0 if state == "off" else lane.grey, "sx": sx, "sy": sy, "mid": lying, "flame": lane.flame, "flame_a": lane.flame_a, 
			"burst": lane.burst / 0.3 if lane.burst >= 0.0 else -1.0, "spin": lane.spin / 0.5 if lane.spin >= 0.0 else 0.0}

		if lane.mode == "show" and (((lane.kind == "fake" or lane.kind == "bust") and (lane.pose == "worry" or lane.pose == "cling")) or lane.kind == "crash"): o["pivot"] = - CLING_MID
		if lane.rider == "seat":

			var rdy = -14.0 * sin(PI * lane.hop / 0.4) if lane.hop >= 0.0 else 0.0
			var rang = 0.0
			var rsy = 1.0
			match lane.pose:
				"hold":
					rdy += 5.0 * lane.stretch
					rsy = 1.0 - 0.08 * lane.stretch
					rang = - side * 0.1 * lane.stretch
				"worry": rang = 0.07 * sin(age * 31.0 + i)
				"fall":
					rdy -= 16.0 + 5.0 * sin(age * 19.0 + i)
					rang = 0.32 * sin(age * 15.0 + i)
				"cling":

					rdy += 6.0
					rsy = 0.94
					rang = 0.06 * sin(age * 31.0 + i)
				_:
					if hot: rang = 0.04 * sin(age * 43.0 + i)
					elif lane.mode == "rest": rang = deg_to_rad(2.5) * sin(age * TAU / T.GAZUA_BOB_TIME + i * 1.7 - PI * 0.5)
			o["rider"] = rider_pic(i)
			o["rdy"] = rdy
			o["rang"] = rang
			o["rsy"] = rsy
		craft(Vector2(fx, y), i, o)
		if lane.dizzy >= 0.0: _dizzy(drawn[i], lane.dizzy)
		if lane.cheer >= 0.0 and lane.rider == "seat": t("가즈아!", x, y - h - 118.0, 30, PINK, _jua, 1, 6, m.PAPER)


		var down = lane.mode == "gone" or (lying and lane.hit)
		if state == "open" and not lane.hide and lane.mode != "pad" and lane.mode != "home" and not (down and lane.rider == "sad"):
			var v: float = lane.pct
			var px = 24
			var tx = x if lane.mode == "show" and (lane.kind == "fake" or lane.kind == "bust" or lane.kind == "crash") else x + lane.dx

			var ty = gy - 118.0 if down else minf(y + 26.0 + lane.tdrop, gy - 44.0)
			if absf(v) < 0.05: t("0.0%", tx, ty, px, m.INK, _jua, 1, 6, m.PAPER)
			else:
				if lane.count >= 0.0:
					var k = clampf(lane.count / T.GAZUA_PCT_COUNT, 0.0, 1.0)
					v *= maxf(0.001, 1.0 - pow(1.0 - k, 3.0))
					px = int(lerpf(34.0, 24.0, smoothstep(0.0, 1.0, (lane.count - T.GAZUA_PCT_COUNT) / 0.5)))

				if lane.jack >= 0.0: px = maxi(px, int(24.0 + 16.0 * sin(PI * clampf(lane.jack / 0.7, 0.0, 1.0))))
				arrow(v, tx, ty, px)
	_rank_tags()
	for b in bumps: _bump_draw(b.p, b.t / BUMP_TIME)
	for i in range(4):
		if lanes[i].jack >= 0.0 and lanes[i].jc != Vector2.INF: _jack_ring(lanes[i].jc, lanes[i].jack)
	for g in jack_glints:
		var k = g.t / g.life
		if g.p.y > cover_top(): continue
		m._draw_round_star(g.p, g.r * (1.0 - 0.4 * k), Color(g.col, 1.0 - k * k))


func _bump_draw(at: Vector2, k: float) -> void :
	var a = 1.0 - k * k
	var spread = 1.0 - pow(1.0 - k, 3.0)
	for j in range(7):
		var ang = TAU * j / 7.0 + 0.3
		var p = at + Vector2(cos(ang), sin(ang) * 0.8) * (16.0 + 110.0 * spread) + Vector2(0.0, 40.0 * k * k)
		m._draw_round_star(p, (12.0 - 5.0 * k) * (0.8 + 0.2 * (j % 3)), Color(Color("ffd23a"), a))
	var px = int(lerpf(60.0, 46.0, smoothstep(0.0, 0.15, k)))
	t(BUMP_WORD, at.x, at.y - 96.0 - 24.0 * k, px, Color(m.INK, a), _jua, 1, 7, Color(m.PAPER, a))


func _dizzy(r: Rect2, s: float) -> void :
	var a = 1.0 - smoothstep(DIZZY_TIME - 0.5, DIZZY_TIME, s)
	var c = Vector2(r.get_center().x, r.position.y + 10.0)
	for j in range(3):
		var ang = s * 6.0 + j * TAU / 3.0
		m._draw_round_star(c + Vector2(cos(ang) * 34.0, sin(ang) * 10.0), 9.0, Color(Color("ffd23a"), a))


func _puff(x: float, gy: float, k: float, i: int) -> void :
	var a = 0.7 * (1.0 - k) * (1.0 - k)
	if a <= 0.0: return
	var spread = 1.0 - pow(1.0 - k, 2.0)
	for j in range(6):
		var side = -1.0 if j < 3 else 1.0
		var far = [1.0, 0.62, 0.3][j % 3]
		var r = (12.0 + 18.0 * spread) * (1.3 - far * 0.4)
		var c = Vector2(x + side * far * (16.0 + 44.0 * spread), gy - 30.0 - (6.0 + 20.0 * spread) * (1.0 - far * 0.5) - (i % 2) * 3.0)
		m.draw_circle(c, r, Color(1, 1, 1, a), true, -1.0, true)


func _smoke(at: Vector2, k: float) -> void :
	var a = 0.5 * (1.0 - k)
	if a <= 0.0: return
	for j in range(3):
		var c = at + Vector2((j - 1) * 10.0 * (1.0 + k), 8.0 - 26.0 * k - j % 2 * 6.0)
		m.draw_circle(c, 9.0 + 10.0 * k, Color(0.55, 0.53, 0.52, a), true, -1.0, true)


func _pad_row() -> void :
	var gy = grass_y()
	for i in range(4):
		var md = MOUNDS[i]
		var x = lane_x(i)
		var w = 136.0 * md[1]
		var tex = pic("launch/mound", w)
		var hh = w * 135.0 / 300.0
		var r = Rect2( - w * 0.5, - hh, w, hh)
		m.draw_set_transform_matrix(m.draw_base * Transform2D(0.0, Vector2(-1.0 if md[0] else 1.0, 1.0), 0.0, Vector2(x, gy + 23.0 + md[2])))
		m.draw_texture_rect(tex, r, false)
		m.draw_set_transform_matrix(m.draw_base)
	for i in range(4): _rider_draw(i)

	for i in range(4):
		var grey = state != "open"
		if grey or sel >= 0: _plate(i, grey)
	for i in range(4): _held_words(i)
	for c in crumbs:
		m.draw_circle(c.p, c.r, Color(CRUMB, 1.0 - c.t / 0.6))

	var to = Vector2(m.col_x() + 40.0, top() + 40.0)
	for f in flyers:
		var u = clampf((f.t - f.delay) / T.GAZUA_COIN_FLY, 0.0, 1.0)
		if f.t < f.delay: continue
		var p = f.from.lerp(to, u * u * (3.0 - 2.0 * u)) + Vector2(0.0, -80.0 * sin(PI * u))
		m.draw_texture_rect(pic("sprites/potato", 26.0), Rect2(p - Vector2(13.0, 17.0), Vector2(26.0, 34.0)), false)


func _held_words(i: int) -> void :
	if state != "open": return
	var lane = lanes[i]
	var x = lane_x(i)
	var r = row_rect(i)
	var amount = bet_next(i)
	var after = amount <= 0.0 and lane.result
	if after: amount = lane.paid
	elif amount <= 0.0: return
	var s = m.big_text(amount)
	var px = 26
	while px > 18 and food_w(s, px) > 160.0: px -= 1
	food(s, x - food_w(s, px) * 0.5, r.end.y + 8.0, px, m.PAPER, 6, Color(m.INK, 0.85))

	if after and absf(lane.pct) < 0.5: t("0%", x, r.end.y + 42.0, 22, m.PAPER, _jua, 1, 6, Color(m.INK, 0.85))
	elif after: arrow(lane.pct, x, r.end.y + 42.0, 22, 0, 1, 6)
	else: t(BET_WORD, x, r.end.y + 44.0, 20, m.PAPER, m.BODY, 1, 6, Color(m.INK, 0.85))

const BET_WORD = "걸었어요"


func _rider_draw(i: int) -> void :
	var lane = lanes[i]
	var gy = grass_y()
	match lane.rider:
		"wait":

			if sel >= 0 or pk_open: return
			var sy = 1.0 + 0.04 * (0.5 + 0.5 * sin(age * TAU / 1.8 + i))
			var dy = -10.0 * sin(PI * lane.wait_hop / 0.4) if lane.wait_hop >= 0.0 else 0.0
			stand("sprites/lupa_burrower", wait_at(i) + Vector2(0.0, dy), 60.0, i >= 2, sy)
		"sad":

			stand("sprites/lupa_sad", Vector2(lane_x(i) + 4.0, gy - 52.0), 116.0)
			t("내 고구마…", lane_x(i), gy - 136.0, 26, m.INK, _jua, 1, 6, m.PAPER)
		"in":
			var u = clampf((lane.rt - lane.rdelay) / T.GAZUA_RIDER_IN, 0.0, 1.0)
			if lane.rt < lane.rdelay: return
			var right = i >= 2
			var from = Vector2(m.col_x() + (T.COLUMN_W + 90.0 if right else -90.0), gy - 560.0 + i * 50.0)
			var to = seat_at(i) if lane.rto == "seat" else wait_at(i)
			var p = from.lerp(to, u) + Vector2(0.0, -150.0 * sin(PI * u))

			var land_w = CRAFT_W * 1.34 if lane.rto == "seat" else 60.0
			stand("sprites/lupa_skirmisher", p, lerpf(72.0, land_w, smoothstep(0.5, 1.0, u)), right, 1.0, (0.25 if right else -0.25) * (1.0 - u))
		"on", "off":
			var u = clampf(lane.rt / T.GAZUA_HOP, 0.0, 1.0)
			var a = wait_at(i) if lane.rider == "on" else seat_at(i)
			var b = seat_at(i) if lane.rider == "on" else wait_at(i)
			var peak = minf(a.y, b.y) - 60.0
			var p = a.lerp(b, u)
			p.y = lerpf(a.y, b.y, u) - (lerpf(a.y, b.y, 0.5) - peak) * 4.0 * u * (1.0 - u)
			var wide = lerpf(60.0, CRAFT_W * 1.34, u) if lane.rider == "on" else lerpf(CRAFT_W * 1.34, 60.0, u)
			stand("sprites/lupa_basic", p, wide, i >= 2)


func _plate(i: int, grey: bool, id: String = "") -> void :
	var r = row_rect(i)
	if id != "": m._press_base(r.get_center())
	m.draw_style_box(m.boxes.button_pressed if id != "" and m.pressed_id == id and m.pressed_left > 0.0 else m.boxes.button, r)
	if grey: flat(r.grow(-3.0), Color(0.62, 0.6, 0.58, 0.55), 12)
	_plate_word(i, grey)


func _plate_word(i: int, grey: bool = false) -> void :
	var r = row_rect(i)
	icon(i, Rect2(lane_x(i) - 20.0, r.position.y - 20.0, 40.0, 40.0), true, grey)
	var name = stock_name(i)
	var px = 24
	while px > 18 and tw(name, px) > 140.0: px -= 1
	t(name, lane_x(i), r.position.y + 21.0, px, Color(m.INK, 0.5) if grey else m.INK, _jua, 1)


func _top() -> void :
	var cx = m.col_x()
	t("가진 고구마", cx + 26.0, top() - 2.0, 20, Color(m.INK, 0.8), m.BODY, 0, 6, m.PAPER)
	var fs = m.big_text(food_shown)
	var fpx = 30
	while fpx > 20 and food_w(fs, fpx) > 150.0: fpx -= 1
	var fw0 = food(fs, cx + 26.0, top() + 24.0, fpx, m.INK, 6, m.PAPER)

	var gk = got_t - T.GAZUA_COIN_FLY
	if gk >= 0.0:
		var gu = gk / T.GAZUA_GOT_TIME
		var ga = 1.0 - smoothstep(0.6, 1.0, gu)
		var jump = 10.0 * sin(PI * minf(1.0, gk / 0.25))
		var gs = "+" + m.big_text(sold)
		t(gs, cx + 26.0 + fw0 * 0.5, top() + 64.0 - jump - 10.0 * gu, fit_px(gs, 28, 200.0), Color(m.GOLD.darkened(0.2), ga), _jua, 1, 6, Color(m.PAPER, ga))
	if state != "open": return
	var mid = cx + T.COLUMN_W * 0.5
	var y0 = T.HUD_TOP - 4.0
	var amount = bet_next_sum()
	var sub = HEAD_SUB
	if amount <= 0.0 and launch_stake > 0.0 and (done_t < 0.0 or gain_t >= 0.0 or not rp.is_empty()):
		amount = launch_stake
		sub = HEAD_NOW if rp.is_empty() else RP_SUB
	if amount > 0.0:
		var s = m.big_text(amount)
		food(s, mid - food_w(s, 44) * 0.5, y0 + 4.0, 44, m.INK, 8, m.PAPER)
		t(sub, mid, T.HUD_TOP + 58.0, 26, Color(m.INK, 0.8), m.BODY, 1, 7, m.PAPER)
	else:

		var none = HEAD_NONE if rp.is_empty() else RP_NONE
		t(none, mid, T.HUD_TOP + 22.0, fit_px(none, 28, 420.0, m.BODY), m.INK, m.BODY, 1, 7, m.PAPER)

	var left = left_s()
	var word = "다음 발사 %d초" % ceili(left)
	var late = (Time.get_ticks_msec() - end_tick) / 1000.0
	if homed_round == round_n and left <= 0.0: word = "신호 기다리는 중" if late > 1.0 else "발사!"
	var k = 1.0
	if homed_round != round_n and left <= T.GAZUA_BEAT_LEFT and left > 0.0:
		var f = 1.0 - fmod(left, 1.0)
		k = 1.0 + 0.12 * maxf(0.0, 1.0 - f / 0.25)
	var ty = T.HUD_TOP + 96.0

	var half = 92.0
	if not band_order().is_empty() or band_t >= 0.0: half = minf(half, band_rect().position.x - mid - 10.0)
	if not rp.is_empty():

		var tpx = fit_px(RP_TAG, 26, half * 2.0 - 70.0)
		var tw0 = 34.0 + tw(RP_TAG, tpx)
		var pill = Rect2(mid - tw0 * 0.5 - 16.0, ty - 4.0, tw0 + 32.0, 46.0)
		flat(pill, Color(m.INK, 0.88), 23)
		_rewind_small(Vector2(pill.position.x + 30.0, pill.get_center().y), Color(m.PAPER, 1.0))
		t(RP_TAG, pill.position.x + 50.0, pill.get_center().y - tpx * 0.62, tpx, m.PAPER, _jua, 0)
	else:
		m.draw_set_transform_matrix(m.draw_base * Transform2D(0.0, Vector2(k, k), 0.0, Vector2(mid, ty + 14.0)))
		t(word, 0.0, -14.0, fit_px(word, 26, half * 2.0 / k - 4.0), m.INK, _jua, 1, 6, m.PAPER)
		m.draw_set_transform_matrix(m.draw_base)
		var bar = Rect2(mid - half, ty + 38.0, half * 2.0, 8.0)
		flat(bar.grow(2.0), Color(m.PAPER, 0.9), 6)
		flat(bar, Color(m.INK, 0.15), 4)
		var fill = clampf(left / (ROUND_MS / 1000.0), 0.0, 1.0)
		if fill > 0.0: flat(Rect2(bar.position, Vector2(maxf(8.0, bar.size.x * fill), bar.size.y)), m.GOLD.darkened(0.1), 4)
	if not intro:
		_band()
		_rank_word()
		_card()



func _band() -> void :
	var o: Array = band_order()
	var k = 1.0
	if band_t >= 0.0:
		var e = 1.0 - pow(1.0 - clampf(band_t / PK_BAND, 0.0, 1.0), 3.0)
		if band_in: k = e
		elif rk.is_empty():
			o = band_fold
			k = 1.0 - e
	if o.size() != 4 or k <= 0.02: return
	var mine = pick_pending() or (band_t >= 0.0 and not band_in and rk.is_empty())
	var verdict = not mine and not rk.is_empty() and rk.sat
	var a = 1.0
	if not mine and not rk.is_empty() and rk.fade >= 0.0: a = 1.0 - clampf(rk.fade / PK_FADE, 0.0, 1.0)
	var r = band_rect()
	var right = r.end.x
	m.draw_set_transform_matrix(m.draw_base * Transform2D(0.0, Vector2(k, 1.0), 0.0, Vector2(right * (1.0 - k), 0.0)))
	_box(r, Color(m.PAPER, 0.94 * a), 24, 3, Color(m.INK, a))
	if a > 0.5:
		var xs = [461.0, 502.0, 537.0, 572.0]
		var won = verdict and rk.hit[0]
		for j in range(4):
			var w = 36.0 if j == 0 else 30.0
			var c = Vector2(m.col_x() + xs[j] + w * 0.5, r.position.y + 24.0)
			if j == 0 and won:
				var hu = (rk.t - PK_LAND) / 0.25
				if hu >= 0.0 and hu < 1.0: c.y -= 10.0 * sin(PI * hu)
			var ok = won and rk.hit[j]
			var off = verdict and not ok
			icon(o[j], Rect2(c - Vector2(w, w) * 0.5, Vector2(w, w)), true, off)
			if off: m.draw_circle(c, w * 0.5 + 0.5, Color(m.PAPER, 0.45), true, -1.0, true)
			if ok: m.draw_arc(c, w * 0.5 + 1.5, 0.0, TAU, 36, UP, 3.0, true)
			elif j == 0 and not verdict: m.draw_arc(c, w * 0.5 + 1.5, 0.0, TAU, 36, YELLOW_EDGE, 3.0, true)
	m.draw_set_transform_matrix(m.draw_base)


func _rank_word() -> void :
	if rk.is_empty() or not rk.sat: return
	var s: float = rk.t - PK_LAND
	var life = T.GAZUA_GAIN_TIME + 0.3
	if s > life: return
	var a = 1.0 - smoothstep(T.GAZUA_GAIN_TIME, life, s)
	if rk.fade >= 0.0: a *= 1.0 - clampf(rk.fade / PK_FADE, 0.0, 1.0)
	var pop = 1.0 + 0.2 * maxf(0.0, 1.0 - s / 0.2)
	var right = m.col_x() + 686.0
	var top = T.HUD_TOP + 156.0
	m.draw_set_transform_matrix(m.draw_base * Transform2D(0.0, Vector2(pop, pop), 0.0, Vector2(right, top + 17.0) * (1.0 - pop)))
	if rk.x > 0.0:
		var col = Color(UP, a)
		var w = t("+" + m.big_text(rk.got), right, top, 34, col, _jua, 2, 7, Color(m.PAPER, a))
		var pw = 30.0 * 293.0 / 384.0
		var px0 = right - w - 6.0 - pw
		m.draw_texture_rect(pic("sprites/potato", pw), Rect2(px0, top + 4.0, pw, 30.0), false, Color(1, 1, 1, a))
		t(times_text(rk.x), px0 - 8.0, top, 34, col, _jua, 2, 7, Color(m.PAPER, a))
	else: t(PK_MISS, right, top + 2.0, 26, Color(m.INK, a), _jua, 2, 7, Color(m.PAPER, a))
	m.draw_set_transform_matrix(m.draw_base)




const CARD_W: = 460.0
func _card() -> void :
	if gain_t < 0.0 or paper_wait >= 0 or not paper.is_empty(): return
	var lines: Array = []
	var net = gain
	var pop_t = gain_t
	if gain_old:
		lines.append([CARD_AWAY, _card_line(gain_stake, gain_stake + gain)])
	else:
		net = launch_paid - launch_stake
		if launch_stake > 0.0: lines.append([CARD_BET, _card_line(launch_stake, launch_paid)])
		if not rk.is_empty() and rk.fade < 0.0:
			if rk.sat:
				net += rk.got - rk.a
				pop_t = minf(pop_t, rk.t - PK_LAND)
				lines.append([CARD_PICK, _card_line(rk.a, rk.got)])
			else: lines.append([CARD_PICK, CARD_WAIT % m.big_text(rk.a)])
	if lines.is_empty(): return
	var head = CARD_RP if not rp.is_empty() else (CARD_OLD if gain_old else CARD_HEAD)
	var h = 150.0 + 36.0 * lines.size()
	var c = Vector2(m.col_x() + T.COLUMN_W * 0.5, (T.HUD_TOP + 200.0 + grass_y()) * 0.5)

	var k = 1.0
	if gain_t < 0.24:
		var u = gain_t / 0.24
		k = lerpf(1.35, 0.94, minf(1.0, u * 2.0)) if u < 0.5 else lerpf(0.94, 1.0, (u - 0.5) * 2.0)
	elif pop_t >= 0.0 and pop_t < 0.2: k = 1.0 + 0.15 * (1.0 - pop_t / 0.2)

	var since = pop_t if pop_t >= 0.0 else gain_t
	if not rk.is_empty() and rk.fade < 0.0 and not rk.sat: since = 0.0
	var gone_at = T.GAZUA_CARD_TIME
	if since > gone_at + 0.6: return
	var a = clampf(gain_t / 0.08, 0.0, 1.0) * (1.0 - smoothstep(gone_at, gone_at + 0.6, since))
	m.draw_set_transform_matrix(m.draw_base * Transform2D(0.0, Vector2(k, k), 0.0, c))
	var r = Rect2( - CARD_W * 0.5, - h * 0.5, CARD_W, h)
	flat(Rect2(r.position + Vector2(0.0, 6.0), r.size), Color(m.INK, 0.18 * a), 26)
	_box(r, Color(m.PAPER, 0.97 * a), 26, 4, Color(m.INK, a))
	var ink = Color(m.INK, a)
	var y = r.position.y + 18.0
	t(head, 0.0, y, fit_px(head, 24, CARD_W - 48.0, m.BODY), Color(m.INK, 0.75 * a), m.BODY, 1)
	y += 38.0
	var col = Color(m.INK, a) if absf(net) < 1.0 else Color(UP if net >= 0.0 else DOWN, a)
	if absf(net) < 1.0: t(CARD_EVEN, 0.0, y, 62, col, _jua, 1)
	else:
		var s = ("+" if net >= 0.0 else "-") + m.big_text(absf(net))
		var px = 62
		while px > 36 and food_w(s, px) > CARD_W - 48.0: px -= 2
		food(s, - food_w(s, px) * 0.5, y + (62 - px) * 0.5, px, col)
	y += 82.0
	m.draw_line(Vector2(r.position.x + 28.0, y - 8.0), Vector2(r.end.x - 28.0, y - 8.0), Color(m.INK, 0.15 * a), 2.0)

	var nw = 0.0
	for ln in lines: nw = maxf(nw, tw(ln[0], 22, m.BODY) + 22.0)
	var bpx = 24
	for ln in lines: bpx = mini(bpx, fit_px(ln[1], 24, CARD_W - 56.0 - nw - 10.0, m.BODY))
	var bw = 0.0
	for ln in lines: bw = maxf(bw, tw(ln[1], bpx, m.BODY))
	var x0 = - (nw + 10.0 + bw) * 0.5
	for ln in lines:
		flat(Rect2(x0, y + 1.0, nw, 30.0), Color(m.INK, 0.1 * a), 15)
		t(ln[0], x0 + nw * 0.5, y + 4.0, 22, Color(m.INK, 0.8 * a), m.BODY, 1)
		t(ln[1], x0 + nw + 10.0, y + 2.0 + (24 - bpx) * 0.5, bpx, ink, m.BODY, 0)
		y += 36.0
	m.draw_set_transform_matrix(m.draw_base)


func _card_line(stake: float, got: float) -> String:
	if got < 1.0: return CARD_LOST % m.big_text(stake)
	return CARD_LINE % [m.big_text(stake), m.big_text(got)]


const FILM_W: = 22.0
func _film() -> void :
	var v: Vector2 = m.view()
	var x0 = m.col_x()
	m.draw_rect(Rect2(x0, 0.0, T.COLUMN_W, v.y), Color(0.62, 0.45, 0.22, 0.1))
	var gap = 34.0
	var off = fmod(rp_t * 40.0, gap)
	for x in [x0, x0 + T.COLUMN_W - FILM_W]:
		m.draw_rect(Rect2(x, 0.0, FILM_W, v.y), Color(m.INK, 0.85))
		var y = - gap + off
		while y < v.y:
			flat(Rect2(x + 6.0, y, FILM_W - 12.0, 16.0), Color(m.PAPER, 0.9), 3)
			y += gap


func _rewind_small(c: Vector2, col: Color) -> void :
	var r = 10.0
	m.draw_arc(c, r, deg_to_rad(-60.0), deg_to_rad(230.0), 20, col, 3.5, true)
	var th = deg_to_rad(-60.0)
	var nrm = Vector2(cos(th), sin(th))
	var tan = Vector2(sin(th), - cos(th))
	var e = c + nrm * r
	m.draw_colored_polygon(PackedVector2Array([e + tan * 6.0, e + nrm * 6.0 - tan * 2.0, e - nrm * 6.0 - tan * 2.0]), col)


func _rank_tags() -> void :
	if rk.is_empty() or rk.t < 0.0: return
	var a = 1.0 - clampf(rk.fade / PK_FADE, 0.0, 1.0) if rk.fade >= 0.0 else 1.0
	var solo = rk.lead.size() == 1
	for i in range(4):
		if lanes[i].foot == Vector2.INF and lanes[i].mode != "gone": continue
		if cover_top() < INF and lanes[i].mode == "gone": continue
		var rank: int = rk.rank[i]
		var at = PK_LAND if rank == 1 else (4 - rank) * T.GAZUA_PICK_GAP
		var u: float = rk.t - at
		if u < 0.0: continue
		var c = tag_at(i)
		_tag(c, rank, _pop(u, PK_POP_BIG if rank == 1 else PK_POP, 1.3 if rank == 1 else 1.25), a, false)
		if rank == 1 and solo:
			var w = clampf(u / PK_WOBBLE, 0.0, 1.0)
			_trophy(c + Vector2(-11.0, -41.0), 44.0, deg_to_rad(-8.0 + 6.0 * sin(w * TAU) * (1.0 - w)), a)


func tag_at(i: int) -> Vector2:
	var lane = lanes[i]
	if lane.mode == "gone" or (lane.kind == "bust" and lane.mode == "show"):
		var room = 92.0 if lane.rider == "sad" else arrow_w(lane.pct, 24) * 0.5 + 30.0
		return Vector2(lane_x(i) - room, grass_y() - 105.0)
	var big = rk.rank[i] == 1
	var f: Vector2 = lane.foot
	return Vector2(f.x - (56.0 if big else 50.0), f.y - (32.0 if big else 30.0))


static func _pop(u: float, dur: float, over: float) -> float:
	if u >= dur: return 1.0
	var k = u / dur
	if k < 0.6: return over * (1.0 - pow(1.0 - k / 0.6, 2.0))
	return lerpf(over, 1.0, smoothstep(0.0, 1.0, (k - 0.6) / 0.4))


func _tag(c: Vector2, rank: int, s: float, a: float, small: bool) -> void :
	if s <= 0.01: return
	var big = rank == 1 and not small
	var side = 50.0 if big else 38.0
	var rad = 13 if big else 10
	m.draw_set_transform_matrix(m.draw_base * Transform2D(deg_to_rad(PK_TILT[clampi(rank, 1, 4) - 1]), Vector2(s, s), 0.0, c))
	var r = Rect2( - side * 0.5, - side * 0.5, side, side)
	flat(Rect2(r.position + Vector2(0.0, 3.0), r.size), Color(0.0, 0.0, 0.0, 0.18 * a), rad)
	if rank == 1:
		flat(r, Color(WOOD_EDGE, a), rad)
		flat(r.grow(-3.0), Color(YELLOW_EDGE, a), rad - 3)
		flat(r.grow(-6.0), Color(YELLOW, a), rad - 6)
	else:
		flat(r, Color(WOOD_EDGE, a), rad)
		flat(r.grow(-3.0), Color(m.PAPER, a), rad - 3)
	var px = 32 if big else 24
	t(str(rank), 0.0, - px * 0.6, px, Color(m.INK, a), _jua, 1)
	m.draw_set_transform_matrix(m.draw_base)


func _trophy(c: Vector2, size: float, ang: float, a: float) -> void :
	var x = pic("icons/trophy", size)
	if x == null: return
	var h = size * x.get_height() / x.get_width()
	m.draw_set_transform_matrix(m.draw_base * Transform2D(ang, Vector2.ONE, 0.0, c))
	m.draw_texture_rect(x, Rect2( - size * 0.5, - h * 0.5, size, h), false, Color(1, 1, 1, a))
	m.draw_set_transform_matrix(m.draw_base)


func _box(r: Rect2, fill: Color, radius: int, border: int, edge: Color) -> void :
	var b = StyleBoxFlat.new()
	b.bg_color = fill
	b.set_corner_radius_all(radius)
	b.set_border_width_all(border)
	b.border_color = edge
	b.anti_aliasing = true
	m.draw_style_box(b, r)


func _offline() -> void :
	m.draw_rect(Rect2(Vector2.ZERO, m.view()), Color(m.INK, DIM))
	var p = off_rect()
	m.draw_style_box(m.boxes.popup, p)
	fit("sprites/lupa_sleep", Rect2(p.get_center().x - 100.0, p.position.y + 50.0, 200.0, 200.0))
	t(OFF_HEAD, p.get_center().x, p.position.y + 268.0, fit_px(OFF_HEAD, 36, p.size.x - 60.0), m.INK, _jua, 1)
	t(OFF_SUB, p.get_center().x, p.position.y + 324.0, fit_px(OFF_SUB, 23, p.size.x - 60.0, m.BODY), Color(m.INK, 0.8), m.BODY, 1)



func _window() -> void :
	var i = sel
	m.draw_rect(Rect2(Vector2.ZERO, m.view()), Color(m.INK, DIM * clampf(win_t / 0.12, 0.0, 1.0)))
	_plate(i, false, "gz_row_%d" % i)
	m._base(Transform2D.IDENTITY)
	_held_words(i)
	var base_before: Transform2D = m.win_base
	m.win_base = win_xf()
	m._base(m.win_base)
	var r = win()
	m.draw_style_box(m.boxes.popup, r)

	var ax = clampf(lane_x(i), r.position.x + 70.0, r.end.x - 70.0)
	var by = r.end.y - 4.0
	m.draw_colored_polygon(PackedVector2Array([Vector2(ax - 26.0, by), Vector2(ax + 26.0, by), Vector2(ax, by + 28.0)]), WOOD_EDGE)
	m.draw_colored_polygon(PackedVector2Array([Vector2(ax - 19.0, by - 3.0), Vector2(ax + 19.0, by - 3.0), Vector2(ax, by + 19.0)]), WOOD_RIM)
	var right = r.end.x - 36.0
	icon(i, _w(34.0, 30.0, 60.0, 60.0), true)
	var name = stock_name(i)
	var name_px = fit_px(name, 36, 330.0)
	t(name, r.position.x + 108.0, r.position.y + 40.0 + (36 - name_px) * 0.5, name_px, m.INK)
	pct(lanes[i].pct, right, r.position.y + 30.0, 30)
	t("이번 판", right, r.position.y + 68.0, 19, Color(m.INK, 0.7), m.BODY, 2)
	var box = _w(34.0, 106.0, 604.0, 150.0)
	flat(box, SOFT, 16)
	_chart(i, box)

	var y = r.position.y + 268.0
	var x = r.position.x + 38.0
	var on = bet_next(i)
	if on > 0.0:
		var w = t("건 것", x, y + 3.0, 23, Color(m.INK, 0.8), m.BODY)
		food(m.big_text(on), x + w + 10.0, y, 28, m.INK)
	else: t("아직 안 걸었어요", x, y + 3.0, 23, Color(m.INK, 0.8), m.BODY)
	var span_word = range_text(i)
	t(span_word, right, y + 5.0, fit_px(span_word, 21, 280.0, m.BODY), Color(m.INK, 0.7), m.BODY, 2)

	var words = ["+10%", "절반", "전부"]
	for k in range(3):
		var c = chip_rect(k)
		_frame("gz_chip_%d" % k, c)
		t(words[k], c.get_center().x, c.get_center().y - 30 * 0.56 - 3.0, 30, m.INK, _jua, 1)
		m._base(m.win_base)
	var steps = int(roundf(frac * 10.0))
	if note_t >= 0.0:

		var na = 1.0 - smoothstep(NOTE_TIME - 0.3, NOTE_TIME, note_t)
		var nk = 1.0 + 0.12 * maxf(0.0, 1.0 - note_t / 0.15)
		var npx = fit_px(note, 26, r.size.x - 76.0, m.BODY)
		m._base(m.win_base * Transform2D(0.0, Vector2(nk, nk), 0.0, Vector2(r.get_center().x, r.position.y + 414.0) * (1.0 - nk)))
		t(note, r.get_center().x, r.position.y + 414.0 - npx * 0.62, npx, Color(m.WARN, na), m.BODY, 1)
		m._base(m.win_base)
	else:
		var pick_word = "고른 몫 %d%%" % (steps * 10)
		t(pick_word, x, r.position.y + 402.0, fit_px(pick_word, 23, 160.0, m.BODY), Color(m.INK, 0.8), m.BODY)
		for k in range(10):
			var pip = _w(206.0 + k * 43.78, 408.0, 38.0, 16.0)
			flat(pip, Color("f4b62e") if k < steps else Color(m.INK, 0.12), 8)
			if k < steps: flat(pip.grow(-2.0), Color("ffd45c"), 6)

	var tr = take_rect()
	var undo_on = can_undo()
	_frame("gz_undo", tr, false, 1.0 if undo_on else 0.5)
	var ink = Color(m.INK, 1.0 if undo_on else 0.45)
	var tc = tr.get_center().x
	if undo_amount() > 0.0:
		t("되돌리기", tc, tr.position.y + 14.0, 28, ink, _jua, 1)
		var ts = m.big_text(undo_amount())
		var tpx = 40
		while tpx > 24 and food_w(ts, tpx) > tr.size.x - 44.0: tpx -= 1
		food(ts, tc - food_w(ts, tpx) * 0.5, tr.position.y + 48.0, tpx, ink)
	else: t("되돌리기", tc, tr.get_center().y - 34 * 0.56 - 4.0, 34, ink, _jua, 1)
	m._base(m.win_base)
	var pr = put_rect()
	var put_on = can_put()
	_frame("gz_bet", pr, true, 1.0 if put_on else 0.5)
	ink = Color(m.INK, 1.0 if put_on else 0.45)
	var pc = pr.get_center().x
	if frac > 0.0:
		t("걸기", pc, pr.position.y + 14.0, 28, ink, _jua, 1)
		var ps = m.big_text(put_amount())
		var ppx = 40
		while ppx > 24 and food_w(ps, ppx) > pr.size.x - 44.0: ppx -= 1
		food(ps, pc - food_w(ps, ppx) * 0.5, pr.position.y + 48.0, ppx, ink)
	else: t("걸기", pc, pr.get_center().y - 34 * 0.56 - 4.0, 34, ink, _jua, 1)
	m.win_base = base_before
	m._base(Transform2D.IDENTITY)



func _pick_window() -> void :
	m.draw_rect(Rect2(Vector2.ZERO, m.view()), Color(m.INK, DIM * clampf(pk_t / 0.12, 0.0, 1.0)))
	var done = pick_pending()
	for i in range(4):
		_plate(i, false, "gz_row_%d" % i)
		var k = pk_pick.find(i)
		if k >= 0:
			var rr = row_rect(i)
			flat(rr.grow(-3.0), Color(0.62, 0.6, 0.58, 0.6), 12)
			icon(i, Rect2(lane_x(i) - 20.0, rr.position.y - 20.0, 40.0, 40.0), true)
			_tag(Vector2(lane_x(i) + 62.0, rr.position.y + 2.0), k + 1, 1.0, 1.0, true)
		m._base(Transform2D.IDENTITY)
	var base_before: Transform2D = m.win_base
	m.win_base = pk_xf()
	m._base(m.win_base)
	var r = pk_win()
	var x0 = r.position.x
	var y0 = r.position.y
	m.draw_style_box(m.boxes.popup, r)
	_trophy(Vector2(x0 + 65.0, y0 + 55.0), 62.0, 0.0, 1.0)
	t(PK_HEAD, x0 + 108.0, y0 + 38.0, 36, m.INK)
	if pk_note_t >= 0.0:
		var na = 1.0 - smoothstep(NOTE_TIME - 0.3, NOTE_TIME, pk_note_t)
		var nk = 1.0 + 0.12 * maxf(0.0, 1.0 - pk_note_t / 0.15)
		var npx = fit_px(pk_note, 23, r.size.x - 76.0, m.BODY)
		var at = Vector2(x0 + 38.0, y0 + 110.0)
		m._base(m.win_base * Transform2D(0.0, Vector2(nk, nk), 0.0, at * (1.0 - nk)))
		t(pk_note, x0 + 38.0, y0 + 98.0, npx, Color(m.WARN, na), m.BODY)
		m._base(m.win_base)
	else: t(PK_GUIDE, x0 + 38.0, y0 + 98.0, fit_px(PK_GUIDE, 23, r.size.x - 76.0, m.BODY), Color(m.INK, 0.8), m.BODY)

	var dragging = not pk_drag.is_empty() and pk_drag.on
	var aim = pk_target(pk_drag.p) if dragging else -1
	var first_hole = pk_pick.find(-1)
	for k in range(4):
		var s = pk_slot(k)
		var next = not done and not dragging and k == first_hole
		if k == aim: _box(s, Color(1.0, 0.97, 0.85, 0.95), 16, 4, YELLOW_EDGE)
		elif next: _box(s, Color(1.0, 1.0, 1.0, 0.7), 16, 3, m.INK)
		else: flat(s, SOFT, 16)
		var sc = s.get_center().x
		if k == 0: _box(Rect2(s.position.x + 40.0, s.position.y + 9.0, 65.0, 36.0), YELLOW, 18, 2, YELLOW_EDGE)
		t("%d위" % (k + 1), sc, s.position.y + 11.0, 28, m.INK, _jua, 1)
		var ic = Rect2(s.position.x + 36.5, s.position.y + 50.0, 72.0, 72.0)
		var waiting = pk_pop[k] < 0.0 and pk_pop[k] > -0.9
		if pk_pick[k] >= 0 and not waiting:
			var fa = 0.3 if dragging and pk_drag.from == k else 1.0
			var u = clampf(pk_pop[k] / PK_POP, 0.0, 1.0) if pk_pop[k] >= 0.0 else 1.0
			var pop = 1.0 + 0.18 * sin(PI * u) if pk_pop[k] >= 0.0 else 1.0
			var at = s.get_center()
			m._base(m.win_base * Transform2D(0.0, Vector2(pop, pop), 0.0, at * (1.0 - pop)))
			icon(pk_pick[k], ic, true, fa < 1.0)
			var nm = stock_name(pk_pick[k])
			t(nm, sc, s.position.y + 130.0, fit_px(nm, 20, s.size.x - 10.0), Color(m.INK, fa), _jua, 1)
			m._base(m.win_base)
		else: _ring(ic.get_center(), 34.0, Color(m.INK, 0.75 if next else 0.3), next)

	for i in range(4):
		var tr = pk_tile(i)
		var tid = "gz_tile_%d" % i
		m._base(m.win_base)
		m._press_base(tr.get_center())
		m.draw_style_box(m.boxes.button_pressed if m.pressed_id == tid and m.pressed_left > 0.0 else m.boxes.button, tr)
		var tk = pk_pick.find(i)
		var lifted = dragging and pk_drag.i == i
		icon(i, Rect2(tr.get_center().x - 30.0, tr.position.y + 12.0, 60.0, 60.0), true, done or lifted)
		var tn = stock_name(i)
		t(tn, tr.get_center().x, tr.position.y + 74.0, fit_px(tn, 24, tr.size.x - 14.0), Color(m.INK, 0.5 if lifted else 1.0), _jua, 1)
		if tk >= 0 and not lifted:
			flat(tr.grow(-3.0), Color(0.62, 0.6, 0.58, 0.55), 12)
			_tag(Vector2(tr.end.x - 14.0, tr.position.y + 12.0), tk + 1, 1.0, 1.0, true)
	m._base(m.win_base)

	flat(_pw(34.0, 442.0, 604.0, 168.0), SOFT, 16)
	var full = pk_full()
	for j in range(3):
		var top = y0 + 450.0 + j * 42.0
		if j > 0: m.draw_line(Vector2(x0 + 50.0, top), Vector2(x0 + 622.0, top), Color(m.INK, 0.1), 2.0)
		t(PK_ROWS[j], x0 + 56.0, top + 8.0, 24, m.INK, m.BODY)
		if j < 2: t(times_text(T.GAZUA_PICK_ONE if j == 0 else T.GAZUA_PICK_TWO), x0 + 620.0, top + 5.0, 30, m.INK, _jua, 2)
		elif full:
			var pk = 1.0 + 0.25 * sin(PI * clampf(pk_full_t / 0.2, 0.0, 1.0)) if pk_full_t >= 0.0 else 1.0
			var anchor = Vector2(x0 + 620.0, top + 20.0)
			m._base(m.win_base * Transform2D(0.0, Vector2(pk, pk), 0.0, anchor * (1.0 - pk)))
			t(times_text(T.GAZUA_PICK_ALL.get(pick_key(pk_pick), 0.0)), x0 + 620.0, top - 1.0, 38, UP, _jua, 2)
			m._base(m.win_base)
		else: t(all_span_text(), x0 + 620.0, top + 6.0, 28, m.INK, _jua, 2)
	t(PK_NOTE, x0 + 56.0, y0 + 580.0, fit_px(PK_NOTE, 20, 570.0, m.BODY), Color(m.INK, 0.8), m.BODY)

	var lr = pk_left_rect()
	var lc = lr.get_center().x
	if done:
		var on = can_pick_undo()
		_frame("gz_pk_left", lr, false, 1.0 if on else 0.5)
		var ink = Color(m.INK, 1.0 if on else 0.45)
		t(PK_UNDO, lc, lr.position.y + 12.0, 28, ink, _jua, 1)
		var vs = m.big_text(m.gazua_pick.a)
		var vpx = 30
		while vpx > 20 and food_w(vs, vpx) > lr.size.x - 30.0: vpx -= 1
		food(vs, lc - food_w(vs, vpx) * 0.5, lr.position.y + 48.0, vpx, ink)
	else:
		var on = pk_count() > 0
		_frame("gz_pk_left", lr, false, 1.0 if on else 0.5)
		t(PK_CLEAR, lc, lr.get_center().y - 32 * 0.56 - 3.0, 32, Color(m.INK, 1.0 if on else 0.45), _jua, 1)
		m._base(m.win_base)
		var ar = pk_rand_rect()
		_frame("gz_pk_rand", ar, false)
		_dice(Vector2(ar.position.x + 38.0, ar.get_center().y - 2.0), 34.0)

		var rx = ar.get_center().x + 18.0
		var rpx = fit_px(PK_RAND, 32, 2.0 * minf(rx - (ar.position.x + 59.0), ar.end.x - 10.0 - rx), _jua)
		t(PK_RAND, rx, ar.get_center().y - rpx * 0.56 - 3.0, rpx, m.INK, _jua, 1)
	m._base(m.win_base)
	var rr2 = pk_right_rect()
	var rc = rr2.get_center()
	if done:
		_frame("gz_pk_right", rr2, true, 0.5)
		t(PK_DONE, rc.x, rc.y - 32 * 0.56 - 3.0, 32, Color(m.INK, 0.45), _jua, 1)
	else:
		var on = full and pick_ok() and pick_cost() >= 1.0 and m.food >= pick_cost()
		_frame("gz_pk_right", rr2, true, 1.0 if on else 0.5)
		var ink = Color(m.INK, 1.0 if on else 0.45)
		var cs = m.big_text(pick_cost())
		var px = 32
		while px > 22 and tw(PK_GO, px) + 12.0 + food_w(cs, px) > rr2.size.x - 36.0: px -= 1
		var wide = tw(PK_GO, px) + 12.0 + food_w(cs, px)
		var gx = rc.x - wide * 0.5
		var gy = rc.y - px * 0.56 - 3.0
		t(PK_GO, gx, gy, px, ink, _jua)
		food(cs, gx + tw(PK_GO, px) + 12.0, gy, px, ink)
	m.win_base = base_before
	m._base(Transform2D.IDENTITY)
	if dragging: _pk_ghost()


func _pk_ghost() -> void :
	var c: Vector2 = pk_drag.p + Vector2(0.0, - PK_LIFT)
	var i: int = pk_drag.i
	m.draw_set_transform_matrix(Transform2D(deg_to_rad(-4.0), Vector2(1.08, 1.08), 0.0, c))
	var r = Rect2(-66.0, -62.0, 132.0, 124.0)
	flat(Rect2(r.position + Vector2(4.0, 8.0), r.size), Color(0.0, 0.0, 0.0, 0.22), 16)
	_box(r, Color(m.PAPER, 0.96), 16, 3, YELLOW_EDGE)
	icon(i, Rect2(-34.0, -52.0, 68.0, 68.0), true)
	var nm = stock_name(i)
	t(nm, 0.0, 22.0, fit_px(nm, 22, r.size.x - 12.0), m.INK, _jua, 1)
	m._base(Transform2D.IDENTITY)


func _dice(c: Vector2, side: float) -> void :
	m.draw_set_transform_matrix(m.draw_base * Transform2D(deg_to_rad(-10.0), Vector2.ONE, 0.0, c))
	var r = Rect2( - side * 0.5, - side * 0.5, side, side)
	_box(r, Color.WHITE, 8, 3, m.INK)
	var q = side * 0.25
	for d in [Vector2( - q, - q), Vector2(q, - q), Vector2.ZERO, Vector2( - q, q), Vector2(q, q)]:
		m.draw_circle(d, side * 0.085, m.INK)
	m.draw_set_transform_matrix(m.draw_base)


func _ring(c: Vector2, r: float, col: Color, solid: bool) -> void :
	if solid:
		m.draw_arc(c, r, 0.0, TAU, 48, col, 3.0, true)
		return
	for j in range(16):
		var a0 = j * TAU / 16.0
		m.draw_arc(c, r, a0, a0 + TAU / 16.0 * 0.55, 6, col, 3.0, true)


func range_text(i: int) -> String:
	return "한 판 −%d%% ~ +%d%%" % [roundi( - pct_of(i, 0) * 100.0), roundi(pct_of(i, TOP) * 100.0)]



func _chart(i: int, box: Rect2) -> void :
	var area = Rect2(box.position.x + 18.0, box.position.y + 14.0, box.size.x - 36.0, box.size.y - 50.0)
	var mid_y = area.position.y + area.size.y * 0.5
	var half = area.size.y * 0.5
	m.draw_line(Vector2(area.position.x, mid_y), Vector2(area.end.x, mid_y), Color(m.INK, 0.25), 2.0)
	var n = hist.size()
	if n == 0: return
	var gap = 2.0
	var last_w = 18.0
	var w = (area.size.x - last_w - gap * n) / maxf(1.0, float(n - 1))
	var x = area.position.x
	for k in range(n):
		var v = change(i, hist[k])
		var last = k == n - 1
		var bw = last_w if last else w
		var u = tanh(v * 100.0 / T.GAZUA_HEIGHT_PCT)
		var h = maxf(2.0, absf(u) * half)
		var col = Color(UP if v >= 0.0 else DOWN, 1.0 if last else 0.55)
		if absf(v) < 0.0005: col = Color(m.INK, 0.35)
		var bar = Rect2(x, mid_y - h, bw, h) if v >= 0.0 else Rect2(x, mid_y, bw, h)
		m.draw_rect(bar, col)
		x += bw + gap
	t("60판 전", box.position.x + 14.0, box.end.y - 28.0, 18, Color(m.INK, 0.6), m.BODY)
	t("지금", box.end.x - 14.0, box.end.y - 28.0, 18, Color(m.INK, 0.6), m.BODY, 2)



func draw_front() -> void :
	var r = m.button_rect("gz_close")
	if r.has_area():
		m._press_base(r.get_center())
		m._draw_close_x(r.get_center() + Vector2(0.0, -2.0), 12.0, m.INK)
	m._base(Transform2D.IDENTITY)
	if sel < 0 and not pk_open and state == "open" and not intro:
		for i in range(4):
			m._press_base(row_rect(i).get_center())
			_plate_word(i)
			m._base(Transform2D.IDENTITY)

	var tr = m.button_rect("gz_trophy")
	if tr.has_area():
		m._press_base(tr.get_center())
		_trophy(tr.get_center() + Vector2(0.0, -2.0), 50.0, 0.0, 1.0 if pk_open or pick_can_open() else 0.5)
		m._base(Transform2D.IDENTITY)
		if not rk.is_empty() and rk.fly and not rk.sat and rk.lead.size() == 1 and rk.fade < 0.0:
			var u = clampf((rk.t - T.GAZUA_PICK_FLY_AT) / T.GAZUA_PICK_FLY, 0.0, 1.0)
			var i0: int = rk.lead[0]
			if lanes[i0].foot != Vector2.INF or lanes[i0].mode == "gone":
				var p0 = tr.get_center() + Vector2(0.0, -2.0)
				var p1 = tag_at(i0) + Vector2(-11.0, -41.0)
				var peak = minf(p0.y, p1.y) - 80.0
				var p = p0.lerp(p1, u)
				p.y = lerpf(p0.y, p1.y, u) - (lerpf(p0.y, p1.y, 0.5) - peak) * 4.0 * u * (1.0 - u)
				_trophy(p, lerpf(50.0, 44.0, u), deg_to_rad(lerpf(-24.0, -8.0, u)), 1.0)

	var cr = m.button_rect("gz_photo")
	if cr.has_area():
		m._press_base(cr.get_center())
		_camera(cr.get_center() + Vector2(0.0, -2.0), 1.0 if photo_ok() else 0.5)
		m._base(Transform2D.IDENTITY)

	var rr = m.button_rect("gz_replay")
	if rr.has_area():
		m._press_base(rr.get_center())
		_rewind(rr.get_center() + Vector2(0.0, -2.0), 1.0 if replay_ok() or not rp.is_empty() else 0.5)
		m._base(Transform2D.IDENTITY)
	_button_word("gz_retry", "다시 연결", 34)
	_button_word("gz_intro", INTRO_GO, 36)
	m._base(Transform2D.IDENTITY)
	if not paper.is_empty(): _paper_draw()
	m._base(m.win_base)

func _camera(c: Vector2, a: float) -> void :
	fit("icons/camera", Rect2(c - Vector2(25.0, 25.0), Vector2(50.0, 50.0)), Color(1.0, 1.0, 1.0, a))


func _rewind(c: Vector2, a: float) -> void :

	var ink: Color = m.INK if a >= 1.0 else m.INK.lerp(Color("cbc3b4"), 1.0 - a)
	var r = 17.0
	m.draw_arc(c, r, deg_to_rad(-60.0), deg_to_rad(230.0), 28, ink, 5.0, true)
	var th = deg_to_rad(-60.0)
	var nrm = Vector2(cos(th), sin(th))
	var tan = Vector2(sin(th), - cos(th))
	var e = c + nrm * r
	m.draw_colored_polygon(PackedVector2Array([e + tan * 9.0, e + nrm * 9.0 - tan * 3.0, e - nrm * 9.0 - tan * 3.0]), ink)
	m.draw_colored_polygon(PackedVector2Array([c + Vector2(-5.0, -8.0), c + Vector2(-5.0, 8.0), c + Vector2(8.0, 0.0)]), ink)



func _paper_draw() -> void :
	var p = paper
	var v: Vector2 = m.view()
	var cx = m.col_x()
	var ink: Color = m.INK
	var off = 0.0
	var ang = 0.0
	var sy = 1.0
	var fall = T.GAZUA_PAPER_DROP * PAPER_FALL
	if p.t < fall:
		var u = p.t / fall
		off = - v.y * (1.0 - u * u)
		ang = deg_to_rad(-3.0) * (1.0 - u)
	elif p.t < T.GAZUA_PAPER_DROP:
		sy = 1.0 - 0.03 * sin(PI * (p.t - fall) / (T.GAZUA_PAPER_DROP - fall))
	if p.out >= 0.0:
		var k = clampf(p.out / T.GAZUA_PAPER_OUT, 0.0, 1.0)
		off = v.y * k * k

	if v.x > T.COLUMN_W + 1.0:
		var da = 0.45 * clampf(p.t / fall, 0.0, 1.0) * (1.0 - clampf(p.out / T.GAZUA_PAPER_OUT, 0.0, 1.0) if p.out >= 0.0 else 1.0)
		m.draw_rect(Rect2(0.0, 0.0, cx, v.y), Color(0, 0, 0, da))
		m.draw_rect(Rect2(cx + T.COLUMN_W, 0.0, v.x - cx - T.COLUMN_W, v.y), Color(0, 0, 0, da))
	var pivot = Vector2(cx + T.COLUMN_W * 0.5, v.y)
	m._base(Transform2D(ang, Vector2(1.0, sy), 0.0, pivot + Vector2(0.0, off)) * Transform2D(0.0, - pivot))

	var sheet = Rect2(cx, 0.0, T.COLUMN_W, v.y)
	m.draw_rect(sheet, NEWS_PAPER)
	_fade_edges(sheet, 140.0, 0.2)
	var left = cx + 36.0
	var right = cx + 684.0
	var mid = cx + T.COLUMN_W * 0.5

	t(p.date, left, 34.0, 22, ink, m.BODY)
	t(NEWS_NO % p.no, right, 34.0, 22, ink, m.BODY, 2)
	_spaced(NEWS_NAME, mid, 58.0, 92, 10.0, ink)
	if p.stamp.a > 0.0:
		m.draw_set_transform_matrix(m.draw_base * Transform2D(deg_to_rad(-6.0), Vector2(cx + 92.0, 111.0)))
		flat(Rect2(-52.0, -29.0, 104.0, 58.0), p.stamp, 8)
		t(NEWS_STAMP, 0.0, -40 * 0.6, 40, m.PAPER, _jua, 1)
		m.draw_set_transform_matrix(m.draw_base)
	m.draw_rect(Rect2(left, 166.0, 648.0, 5.0), ink)
	m.draw_rect(Rect2(left, 175.0, 648.0, 2.0), ink)

	var whole = ""

	for q in p.head: whole += Lang.shown(q[0])

	var hpx = 96
	if tw(whole, hpx) > 648.0: hpx = int(96.0 * 648.0 / tw(whole, 96))
	if hpx < 48: hpx = fit_px(whole, 96, 648.0)
	var hx = mid - tw(whole, hpx) * 0.5
	for q in p.head: hx += t(q[0], hx, 190.0 + (96 - hpx) * 0.5, hpx, q[1])
	t(p.sub, mid, 300.0, fit_px(p.sub, 30, 648.0, m.BODY), ink, m.BODY, 1)

	var ph = paper_photo_rect()
	if p.tex != null: m.draw_texture_rect(p.tex, ph, false)
	else: m.draw_rect(ph, Color(ink, 0.12))
	m.draw_rect(ph.grow(-1.5), ink, false, 3.0)

	var cy = v.y - 292.0
	tri(Vector2(left + 8.0, cy + 21 * 0.58), 10.0, true, ink)
	t(p.cap, left + 22.0, cy, 21, ink, m.BODY)
	t(NEWS_CREDIT, right, cy, 21, ink, m.BODY, 2)

	m.draw_rect(Rect2(left, v.y - 250.0, 648.0, 3.0), ink)
	t(NEWS_TICKER, left, v.y - 238.0, 26, ink)
	if p.get("pick_head", false):

		var gv = float(p.get("gain", 0.0))
		if absf(gv) >= 1.0:
			var gs2 = NEWS_STAKE_GAIN % (("+" if gv > 0.0 else "−") + m.big_text(absf(gv)))
			var gpx2 = fit_px(gs2, 26, 648.0 - tw(NEWS_TICKER, 26) - 64.0, _jua)
			var gw2 = t(gs2, right, v.y - 244.0 + (26 - gpx2) * 0.5, gpx2, UP if gv > 0.0 else DOWN, _jua, 2)
			var pw3 = 28.0 * 293.0 / 384.0
			m.draw_texture_rect(pic("sprites/potato", pw3), Rect2(right - gw2 - 6.0 - pw3, v.y - 244.0, pw3, 28.0), false)
	elif p.pick > 0.0:

		var got = float(p.get("pick_got", 0.0))
		var ps = NEWS_PICK % ("+" + m.big_text(got)) if got >= 1.0 else NEWS_PICK % times_text(p.pick)
		var ppx = fit_px(ps, 26, 648.0 - tw(NEWS_TICKER, 26) - 64.0, _jua)
		var pw = t(ps, right, v.y - 244.0 + (26 - ppx) * 0.5, ppx, ink, _jua, 2)
		_trophy(Vector2(right - pw - 6.0 - 18.0, v.y - 244.0 + 15.0), 36.0, 0.0, 1.0)

	for i in range(4):
		var x0 = left + i * 162.0
		var c = x0 + 81.0
		if i > 0: m.draw_rect(Rect2(x0 - 1.0, v.y - 198.0, 2.0, 128.0), Color(ink, 0.35))
		var name = stock_name(i)
		var npx = 22
		while npx > 16 and 40.0 + tw(name, npx) > 154.0: npx -= 1
		var nx = c - (40.0 + tw(name, npx)) * 0.5
		icon(i, Rect2(nx, v.y - 196.0 + npx * 0.6 - 17.0, 34.0, 34.0), true)
		t(name, nx + 40.0, v.y - 196.0, npx, ink)
		var pv: float = p.pct[i]
		var apx = 36
		while apx > 20 and arrow_w(pv, apx) > 154.0: apx -= 1
		if absf(pv) < 0.05: t("0.0%", c, v.y - 154.0, apx, ink, _jua, 1)
		else: arrow(pv, c, v.y - 154.0, apx, 1, 1, 0)
		var st: float = p.stake[i]
		if st > 0.0:
			var bs = NEWS_BET % m.big_text(st)
			var bpx = 22
			while bpx > 16 and 24.0 + tw(bs, bpx) > 154.0: bpx -= 1
			var bx = c - (24.0 + tw(bs, bpx)) * 0.5
			var pw2 = 26.0 * 293.0 / 384.0
			m.draw_texture_rect(pic("sprites/potato", pw2), Rect2(bx, v.y - 106.0 + bpx * 0.6 - 13.0, pw2, 26.0), false)
			t(bs, bx + 24.0, v.y - 106.0, bpx, ink)
		else: t(NEWS_NONE, c, v.y - 106.0, 22, Color(ink, 0.8), _jua, 1)

	m.draw_rect(Rect2(left, v.y - 62.0, 648.0, 2.0), ink)
	t(NEWS_FOOT, mid, v.y - 50.0, 28, ink, _jua, 1)

	var ha = 1.0 - smoothstep(T.GAZUA_PAPER_HINT, T.GAZUA_PAPER_HINT + T.GAZUA_PAPER_HINT_FADE, p.t)
	if ha > 0.0 and p.out < 0.0:
		var hr = Rect2(cx + 140.0, v.y - 58.0, 440.0, 52.0)
		_box(hr, Color(m.PAPER, ha), 30, 3, Color(WOOD_EDGE, ha))
		var hpx2 = fit_px(NEWS_HINT, 26, hr.size.x - 40.0)
		t(NEWS_HINT, hr.get_center().x, hr.get_center().y - hpx2 * 0.62, hpx2, Color(ink, ha), _jua, 1)
	m._base(Transform2D.IDENTITY)


func _fade_edges(r: Rect2, w: float, a: float) -> void :
	var c0 = Color(m.INK, a)
	var c1 = Color(m.INK, 0.0)
	var cols = PackedColorArray([c0, c0, c1, c1])
	var x0 = r.position.x
	var y0 = r.position.y
	var x1 = r.end.x
	var y1 = r.end.y
	m.draw_polygon(PackedVector2Array([Vector2(x0, y0), Vector2(x1, y0), Vector2(x1, y0 + w), Vector2(x0, y0 + w)]), cols)
	m.draw_polygon(PackedVector2Array([Vector2(x0, y1), Vector2(x1, y1), Vector2(x1, y1 - w), Vector2(x0, y1 - w)]), cols)
	m.draw_polygon(PackedVector2Array([Vector2(x0, y0), Vector2(x0, y1), Vector2(x0 + w, y1), Vector2(x0 + w, y0)]), cols)
	m.draw_polygon(PackedVector2Array([Vector2(x1, y0), Vector2(x1, y1), Vector2(x1 - w, y1), Vector2(x1 - w, y0)]), cols)


func _spaced(s: String, mid: float, y: float, px: int, gap: float, col: Color) -> void :

	if Lang.now != "ko":
		s = Lang.shown(s)
		gap = 2.0
		while px > 40 and tw(s, px) + gap * (s.length() - 1) > 640.0: px -= 2
	var w = gap * (s.length() - 1)
	for ch in s: w += tw(ch, px)
	var x = mid - w * 0.5
	for ch in s: x += t(ch, x, y, px, col) + gap
