extends RefCounted

## 迷你露帕世界 · 第 7 个小游戏「打地鼠 / 때려라」
##
## 纯逻辑脚本：所有状态与时间推进在这里，绘制与输入由 main.gd 负责。
## 遵守 mini game 存档契约：end < 0 表示仍在进行中。
##
## 动画（核心，不能退化成静态图）：
##   素材来自原「打地鼠 · Monyami Edition」的 5 段 VP9 透明视频（自带 alpha，无需抠图），
##   用 Chrome 的 requestVideoFrameCallback 逐帧抓取真实解码帧，四组序列原样接入：
##     peek  35 帧 —— 帧 0 只露头皮 → 帧 6~8 完整升起 → 帧 8~24 眨眼张望 → 帧 27~34 缩回
##     happy  8 帧 —— 金色露帕的闪光开心表情
##     hurt  14 帧 —— 被敲中时歪头咬牙的受击反应
##     bomb   4 帧 —— 黑影：带两只发光眼睛的紫色剪影
##
##   每个洞用四阶段状态机（rise / hold / hurt / down）选帧，
##   升起与缩回本身就是动画的一部分，不再靠图片位移伪造动图。

const T = preload("res://scripts/tuning.gd")

# 难度：0=简单 1=普通 2=困难
const DIFFS = [
	{"gap": 0.88, "life": 1.60, "gold": 0.15, "bad": 0.07, "time": 50.0},
	{"gap": 0.64, "life": 1.20, "gold": 0.13, "bad": 0.11, "time": 45.0},
	{"gap": 0.44, "life": 0.90, "gold": 0.11, "bad": 0.16, "time": 40.0},
]

const HOLE_N := 9
const MAX_UP := 2
const UNIT_POINTS := 180

const PEEK_N := 35
const HAPPY_N := 8
const HURT_N := 14
const BOMB_N := 4

# 各阶段时长
const RISE := 0.32
const FALL := 0.24
const HIT_FEED := 0.40
const HOLD_FPS := 11.0

# 帧段划分（peek）：升起 0→8，停留 8→24 往复，缩回 24→34
const PEEK_RISE_END := 8
const PEEK_HOLD_END := 24

var end: float = -1.0
var score: int = 0
var best: int = 0
var hits: int = 0
var misses: int = 0
var gold_hits: int = 0
var bad_hits: int = 0
var combo: int = 0
var max_combo: int = 0
var time_left: float = 45.0
var difficulty: int = 1
var rng: = RandomNumberGenerator.new()
var holes: Array = []
var flash: Array = []
var played: float = 0.0
var spawn_left: float = 0.45
var why: String = ""
var last_hit: int = -1
var stun: float = -1.0
var combo_age: float = 0.0


func _init(seed_value: int = 0, diff: int = 1) -> void:
	difficulty = clampi(diff, 0, DIFFS.size() - 1)
	rng.seed = seed_value if seed_value != 0 else int(Time.get_ticks_usec())
	time_left = float(DIFFS[difficulty].time)
	holes = []
	for i in range(HOLE_N):
		holes.append(_blank_hole())
	flash = []
	played = 0.0
	spawn_left = 0.45
	end = -1.0
	score = 0
	hits = 0
	misses = 0
	gold_hits = 0
	bad_hits = 0
	combo = 0
	max_combo = 0
	why = ""
	last_hit = -1
	stun = -1.0
	combo_age = 0.0


func _blank_hole() -> Dictionary:
	return {
		"kind": 0, "phase": "", "at": 0.0, "life": 0.0, "hit": false,
		"anim": "peek", "hit_anim": "hurt", "hit_t": -1.0,
	}


func cfg() -> Dictionary:
	return DIFFS[difficulty]


func up_count() -> int:
	var n: = 0
	for h in holes:
		if str(h.phase) != "" and str(h.phase) != "down": n += 1
	return n


func step(dt: float) -> void:
	if end >= 0.0:
		return
	played += dt
	time_left -= dt
	spawn_left -= dt
	if stun >= 0.0:
		stun += dt
		if stun > 0.6: stun = -1.0
	combo_age += dt
	if combo > 0 and combo_age > 3.0:
		combo = 0

	for h in holes:
		h.at = float(h.at) + dt
		if float(h.hit_t) >= 0.0:
			h.hit_t = float(h.hit_t) + dt
			if float(h.hit_t) > HIT_FEED:
				h.hit_t = -1.0
		match str(h.phase):
			"rise":
				if float(h.at) >= RISE:
					h.phase = "hold"
					h.at = 0.0
			"hold":
				h.life = maxf(0.0, float(h.life) - dt)
				if float(h.life) <= 0.0:
					h.phase = "down"
					h.at = 0.0
			"hurt":
				if float(h.at) >= HIT_FEED:
					h.phase = "down"
					h.at = 0.0
			"down":
				if float(h.at) >= FALL:
					h.phase = ""
					h.at = 0.0
					h.hit = false
					h.hit_t = -1.0

	for i in range(flash.size() - 1, -1, -1):
		flash[i]["age"] = float(flash[i]["age"]) + dt
		if float(flash[i]["age"]) > 0.85:
			flash.remove_at(i)

	if spawn_left <= 0.0 and up_count() < MAX_UP and time_left > 1.0:
		spawn_left = float(cfg().gap)
		var free: Array = []
		for i in range(HOLE_N):
			if str(holes[i].phase) == "": free.append(i)
		if not free.is_empty():
			var i: int = int(free[rng.randi_range(0, free.size() - 1)])
			var roll: float = rng.randf()
			var c: Dictionary = cfg()
			var h: Dictionary = holes[i]
			if roll < float(c.bad):
				h.kind = 2
				h.anim = "bomb"
			elif roll < float(c.bad) + float(c.gold):
				h.kind = 1
				h.anim = "happy"
			else:
				h.kind = 0
				h.anim = "peek"
			h.phase = "rise"
			h.at = 0.0
			h.life = float(c.life)
			h.hit = false
			h.hit_t = -1.0

	if time_left <= 0.0:
		time_left = 0.0
		end = 0.0
		why = "time"


## 点击第 i 个洞。返回得分变化（0 = 空点，正 = 命中，负 = 踩到黑影）。
func hit(i: int) -> int:
	if end >= 0.0 or i < 0 or i >= HOLE_N:
		return 0
	var h: Dictionary = holes[i]
	var ph := str(h.phase)
	if ph == "" or ph == "down" or ph == "hurt" or bool(h.hit):
		misses += 1
		return 0

	h.hit = true
	h.hit_t = 0.0
	combo_age = 0.0
	var gain: = 0
	match int(h.kind):
		0:
			gain = 10 + mini(10, combo * 2)
			hits += 1
			combo += 1
			max_combo = maxi(max_combo, combo)
		1:
			gain = 50 + mini(20, combo * 2)
			gold_hits += 1
			hits += 1
			combo += 1
			max_combo = maxi(max_combo, combo)
		_:
			gain = -30
			bad_hits += 1
			combo = 0
			stun = 0.0
	# 三种目标被敲中都播原版「歪头咬牙」的受击反应
	h.hit_anim = "hurt"
	h.phase = "hurt"
	h.at = 0.0
	h.life = 0.0
	score = maxi(0, score + gain)
	last_hit = i
	flash.append({"i": i, "v": gain, "age": 0.0})
	return gain


func finish() -> void:
	if end < 0.0:
		end = 0.0
		why = "quit"


func score_units() -> int:
	return maxi(0, int(score / UNIT_POINTS))


# ---------------- 绘制查询接口 ----------------

## 当前该洞应该播哪组动画
func anim_of(i: int) -> String:
	var h: Dictionary = holes[i]
	if float(h.hit_t) >= 0.0: return str(h.hit_anim)
	return str(h.anim)


## 每组动画的帧数
func frames_in(a: String) -> int:
	match a:
		"peek": return PEEK_N
		"happy": return HAPPY_N
		"hurt": return HURT_N
		"bomb": return BOMB_N
	return PEEK_N


## 帧索引，由状态机的阶段决定
func frame_of(i: int) -> int:
	var h: Dictionary = holes[i]
	var ph := str(h.phase)
	var at: float = float(h.at)
	var a := anim_of(i)
	if a == "peek":
		match ph:
			"rise":
				return clampi(int(round(clampf(at / RISE, 0.0, 1.0) * float(PEEK_RISE_END))), 0, PEEK_RISE_END)
			"hold":
				# 帧 8~24 之间往复（乒乓），形成呼吸式的眨眼张望
				var span: int = PEEK_HOLD_END - PEEK_RISE_END
				if span <= 0: return PEEK_RISE_END
				var f: int = int(fmod(at * HOLD_FPS, float(span) * 2.0))
				if f > span: f = span * 2 - f
				return PEEK_RISE_END + clampi(f, 0, span)
			"hurt":
				return PEEK_HOLD_END
			"down":
				var k: float = clampf(at / FALL, 0.0, 1.0)
				return clampi(int(round(lerpf(float(PEEK_HOLD_END), float(PEEK_N - 1), k))), PEEK_HOLD_END, PEEK_N - 1)
		return PEEK_RISE_END
	# happy / hurt / bomb：分别是金色、受击、黑影，整段循环播放
	var n: int = frames_in(a)
	if n <= 1: return 0
	match ph:
		"rise":
			var k2: float = clampf(at / RISE, 0.0, 1.0)
			return clampi(int(round(k2 * float(n - 1) * 0.6)), 0, n - 1)
		"hold":
			return int(fmod(at * HOLD_FPS, float(n)))
		"hurt":
			var k3: float = clampf(float(h.hit_t) / HIT_FEED, 0.0, 1.0)
			return clampi(int(round(k3 * float(n - 1))), 0, n - 1)
		"down":
			var k4: float = clampf(at / FALL, 0.0, 1.0)
			return clampi(int(round(lerpf(float(n - 1), 0.0, k4))), 0, n - 1)
	return 0


## 是否已经完全露出（用于发光 / 描边强度）
func fully_up(i: int) -> float:
	var ph := str(holes[i].phase)
	if ph == "hold": return 1.0
	if ph == "rise": return clampf(float(holes[i].at) / RISE, 0.0, 1.0)
	if ph == "hurt": return 1.0
	if ph == "down": return 1.0 - clampf(float(holes[i].at) / FALL, 0.0, 1.0)
	return 0.0


## 被敲中的挤压系数（1 = 正常，>1 = 横向压扁）
func squash_of(i: int) -> float:
	var h: Dictionary = holes[i]
	if float(h.hit_t) < 0.0: return 1.0
	var k: float = clampf(float(h.hit_t) / HIT_FEED, 0.0, 1.0)
	return 1.0 + 0.12 * sin(k * PI)


## 受击瞬间的闪白强度
func flash_white(i: int) -> float:
	var h: Dictionary = holes[i]
	if float(h.hit_t) < 0.0: return 0.0
	return clampf(1.0 - float(h.hit_t) / (HIT_FEED * 0.6), 0.0, 1.0)
