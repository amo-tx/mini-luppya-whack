extends RefCounted













const T = preload("res://scripts/tuning.gd")

const DOWN: = PI * 0.5
const GUARD: = "lupa_guard"
const STRONG: = "lupa_strong"


var stage: = 1
var need: = 0
var stuck: = 0
var cleared: = 0

var clung: Array = []

var stars: Array = []

var rot: = 0.0
var kind: = "steady"
var turn: = 1.0
var spin_t: = 0.0



var plan: Array = []
var plan_kind: = ""
var wave_t: float = T.CLING_WAVE_T
var plan_rng: = RandomNumberGenerator.new()

var warned: = false
var cued: = false

var king: = false
var candy: = false
var candy_left: = 0.0

var phase: = "play"
var phase_t: = 0.0


var hand: = ""
var pair: = ""
var queue: Array = []
var cool: = 0.0
var held: = 0.0
var want: = 0.0
var twin_wait: = 0.0

var auto: = false

var fly: Array = []

var end: = -1.0
var why: = ""
var hit: = -1

var stun: = -1.0
var revived: = 0

var revives: int = T.CLING_REVIVES
var wake: = 0.0

var played: = 0.0

var stage_t: = 0.0
var fast: = 0

var from: = 1
var start: = 0

var score: = 0
var throws: = 0
var sticks: = 0
var lates: = 0
var bonus: = 0
var kings: = 0
var rares: = 0
var stars_got: = 0
var fevers: = 0
var pushes: = 0

var fever_n: = 0
var since: = 0.0
var fever_left: = 0.0

var taken: = {}
var offer: Array = []
var glue: = 0

var plain: = false
var extras: = true
var cards_on: = true
var revive_on: = true

var spin_fix: = 0.0






var news: Array = []
var rng: = RandomNumberGenerator.new()

func _init(seed_value: int = 0) -> void :
	if seed_value != 0: rng.seed = seed_value
	else: rng.randomize()
	while queue.size() < T.CLING_QUEUE + 1: queue.append(_draw_one())
	_begin(1)
	hand = _deal()


func start_at(n: int) -> void :
	if n <= 1: return
	from = n
	_begin(n)



func start_quick(points: int) -> void :
	stage = T.CLING_QUICK_AT
	from = stage + 1
	start = maxi(0, points)
	score = start
	clung = []
	stars = []
	fly = []
	king = false
	candy = false
	if cards_on: _offer_cards()
	if offer.is_empty():
		_begin(stage + 1)
		phase = "next"
	else: phase = "card"
	phase_t = 0.0


static func need_at(n: int) -> int:
	return mini(T.CLING_NEED[0] + (maxi(n, 1) - 1) / T.CLING_NEED_EVERY, T.CLING_NEED[1])


static func sleep_at(n: int) -> int:
	if n < T.CLING_SLEEP_FROM: return 0
	return mini(1 + (n - T.CLING_SLEEP_FROM) / T.CLING_SLEEP_EVERY, T.CLING_SLEEP_MOST)


static func sleep_full() -> int:
	return T.CLING_SLEEP_FROM + (T.CLING_SLEEP_MOST - 1) * T.CLING_SLEEP_EVERY


static func kind_at(n: int) -> String:
	var id: String = T.CLING_KINDS[0].id
	for k in T.CLING_KINDS:
		if n >= int(k.from): id = k.id
	return id


static func kind_name(id: String) -> String:
	for k in T.CLING_KINDS:
		if k.id == id: return k.name
	return ""


static func king_at(n: int) -> bool:
	return n % T.CLING_KING_EVERY == 0


static func spin_base(n: int) -> float:
	var at: Array = T.CLING_SPIN_AT
	var to: Array = T.CLING_SPIN
	if n <= int(at[0]): return float(to[0])
	for i in range(1, at.size()):
		if n <= int(at[i]): return lerpf(float(to[i - 1]), float(to[i]), float(n - int(at[i - 1])) / float(int(at[i]) - int(at[i - 1])))
	return float(to[-1])


func spin_scale(t: float) -> float:
	match kind:
		"fast": return T.CLING_FAST
		"wave": return 1.0 + T.CLING_WAVE * sin(TAU * t / wave_t)
		"stall", "flip":
			var seg = _seg(t)
			var u = (t - float(seg.t)) / maxf(float(seg.end) - float(seg.t), 0.0001)
			match str(seg.s):
				"run": return 1.0
				"down": return 1.0 - smoothstep(0.0, 1.0, u)
				"stop": return 0.0
				"up": return smoothstep(0.0, 1.0, u)
				_:

					var span = float(seg.end) - float(seg.t)
					var v = t - float(seg.t)
					return (1.0 if seg.s == "fore" else -1.0) * smoothstep(0.0, 1.0, clampf(minf(v, span - v) / T.CLING_FLIP_EASE, 0.0, 1.0))
	return 1.0


func _seg(t: float) -> Dictionary:
	_plan_until(t)
	var lo = 0
	var hi = plan.size() - 1
	while lo < hi:
		var m = (lo + hi + 1) / 2
		if float(plan[m].t) <= t: lo = m
		else: hi = m - 1
	return plan[lo]


func _plan_until(t: float) -> void :
	if plan_kind != kind:
		plan = []
		plan_kind = kind
	while plan.is_empty() or float(plan[-1].end) <= t:
		var at = 0.0 if plan.is_empty() else float(plan[-1].end)
		var parts = []
		if kind == "flip":
			parts = [["fore", plan_rng.randf_range(T.CLING_FLIP_FORE[0], T.CLING_FLIP_FORE[1])], ["back", plan_rng.randf_range(T.CLING_FLIP_BACK[0], T.CLING_FLIP_BACK[1])]]
		else:
			parts = [["run", plan_rng.randf_range(T.CLING_STALL_RUN[0], T.CLING_STALL_RUN[1])], ["down", T.CLING_STALL_EASE], 
				["stop", plan_rng.randf_range(T.CLING_STALL_STOP[0], T.CLING_STALL_STOP[1])], ["up", T.CLING_STALL_EASE]]
		for p in parts:
			plan.append({"s": p[0], "t": at, "end": at + float(p[1])})
			at += float(p[1])



func stop_warn() -> float:
	if kind != "stall" and kind != "flip": return 0.0
	var seg = _seg(spin_t)
	if seg.s == "down": return 1.0 - clampf((spin_t - float(seg.t)) / maxf(float(seg.end) - float(seg.t), 0.0001), 0.0, 1.0)
	if seg.s != "run" and seg.s != "fore": return 0.0

	var stop_at = float(seg.end) - (T.CLING_FLIP_EASE if seg.s == "fore" else 0.0)
	var left = stop_at - spin_t
	if left > T.CLING_STOP_WARN: return 0.0
	return clampf(1.0 - left / T.CLING_STOP_WARN, 0.0, 1.0) if left > 0.0 else 1.0


func go_cue() -> float:
	if kind != "stall" and kind != "flip": return -1.0
	var seg = _seg(spin_t)
	if seg.s != "stop" and seg.s != "back": return -1.0
	var left = float(seg.end) - spin_t
	if left > T.CLING_GO_CUE or left < 0.0: return -1.0
	return 1.0 - left / T.CLING_GO_CUE


static func hold_at(n: int) -> float:
	return lerpf(T.CLING_HOLD[0], T.CLING_HOLD[1], clampf(float(n - 1) / float(T.CLING_HOLD_AT - 1), 0.0, 1.0))


static func king_r(a: float) -> float:
	var big: float = T.CLING_KING_AXES[0]
	var small: float = T.CLING_KING_AXES[1]
	return big * small / sqrt(pow(small * cos(a), 2.0) + pow(big * sin(a), 2.0))


static func rare_looks() -> Array:
	return T.RARE_LOOKS.filter( func(id): return not T.CLING_PALS.has(id) and not T.CLING_NOT_RARE.has(id))


static func is_rare(id: String) -> bool:
	return id != "" and not T.CLING_PALS.has(id) and not T.CLING_NOT_RARE.has(id) and T.RARE_LOOKS.has(id)

static func is_pal(id: String) -> bool:
	return T.CLING_PALS.has(id)


static func speed_of(id: String) -> float:
	return T.CLING_SPEED * float(T.CLING_PALS.get(id, {}).get("speed", 1.0))


func omega_at(t: float) -> float:
	return turn * (spin_fix if spin_fix > 0.0 else spin_base(stage)) * spin_scale(t) * (float(T.CLING_CARDS.slow.value) if taken.has("slow") else 1.0)

func omega() -> float:
	return omega_at(spin_t)

func hold_limit() -> float:
	return hold_at(stage)


func hold_left() -> float:
	return maxf(0.0, hold_limit() - held)


func surf(a: float) -> float:
	return king_r(a) if king else T.CLING_R


static func arc_of(cl: Dictionary) -> float:
	return T.CLING_GUARD_ARC if cl.art == GUARD and not cl.sleep else T.CLING_ARC


func left() -> int:
	return need - stuck - fly.size()


func paused() -> bool:
	return stun >= 0.0 or not offer.is_empty()


func ready() -> bool:
	return end < 0.0 and not paused() and phase == "play" and hand != "" and left() > 0 and twin_wait <= 0.0 and wake <= 0.0 and not (candy and candy_left <= 0.0)



func throw() -> bool:
	if end >= 0.0 or paused() or phase != "play" or left() <= 0 or twin_wait > 0.0 or wake > 0.0 or (candy and candy_left <= 0.0): return false
	if hand == "":
		if not auto: want = T.CLING_BUFFER
		return false
	_launch(hand, false)
	if pair != "":
		hand = pair
		pair = ""
		twin_wait = _twin_delay()
	else:
		hand = ""
		cool = T.CLING_GAP
	held = 0.0
	want = 0.0
	return true


func _launch(art: String, twin: bool) -> void :
	var v = speed_of(art)
	var t = _fly_time(v, spin_t, rot)
	var land = surf(DOWN - _rot_after(t)) if king else T.CLING_R
	fly.append({"art": art, "v": v, "t": t, "land": land, "r": T.CLING_FROM})
	news.append({"kind": "throw", "art": art, "twin": twin})
	throws += 1


func _fly_time(v: float, t0: float, at: float) -> float:
	if not king: return (T.CLING_FROM - T.CLING_R) / v
	var t: = 0.0
	var st: = t0
	var gap = T.CLING_FROM - surf(DOWN - at)
	while t < 4.0:
		var d = 1.0 / 240.0
		st += d
		at += omega_at(st) * d
		t += d
		var now = T.CLING_FROM - v * t - surf(DOWN - at)
		if now <= 0.0: return t - d + d * gap / (gap - now)
		gap = now
	return t


func _rot_after(ahead: float) -> float:
	var at = rot
	var t = spin_t
	var rest = ahead
	while rest > 0.0:
		var d = minf(1.0 / 240.0, rest)
		t += d
		at += omega_at(t) * d
		rest -= d
	return at


func _twin_delay() -> float:
	return maxf(T.CLING_TWIN_GAP, T.CLING_ARC * T.CLING_TWIN_SPAN / maxf(absf(omega()), 0.01))

func step(dt: float) -> void :
	if end >= 0.0:
		end += dt
		return
	if stun >= 0.0:
		stun += dt
		return
	if not offer.is_empty(): return
	played += dt
	for c in clung: c.pop = maxf(0.0, c.pop - dt / 0.25)
	wake = maxf(0.0, wake - dt)
	if hand == "":
		cool -= dt
		if cool <= 0.0:
			hand = _deal()
			held = 0.0
			auto = false
			if phase == "play": _pair_roll()
	if phase == "eat":
		phase_t += dt
		if phase_t >= T.CLING_EAT: _next_stage()
	elif phase == "next":
		phase_t += dt
		if phase_t >= T.CLING_NEXT:
			phase = "play"
			phase_t = 0.0
			held = 0.0
			_pair_roll()
	elif phase == "play":
		phase_t += dt
		if not candy: stage_t += dt
		if fever_left > 0.0:
			fever_left = maxf(0.0, fever_left - dt)
		since += dt
		if candy:
			candy_left = maxf(0.0, candy_left - dt)

			if candy_left <= 0.0 and fly.is_empty() and twin_wait <= 0.0: _clear()
		if want > 0.0:
			want = maxf(0.0, want - dt)
			if hand != "" and left() > 0: throw()
		elif ready() and not candy:

			var was = hold_left()
			held += dt
			var left_now = hold_left()
			if left_now <= 0.0:
				if throw():
					auto = true
					lates += 1
					news.append({"kind": "late"})
			elif left_now < T.CLING_HOLD_WARN and ceilf(left_now) < ceilf(was):
				news.append({"kind": "tick", "n": int(ceilf(left_now))})
	_turn(dt)

	var w = phase == "play" and end < 0.0 and stop_warn() > 0.0
	if w and not warned: news.append({"kind": "warn"})
	warned = w
	var g = phase == "play" and end < 0.0 and go_cue() >= 0.0
	if g and not cued: news.append({"kind": "go"})
	cued = g



func _turn(dt: float) -> void :
	if phase == "card": return
	var left_dt = dt
	while left_dt > 0.0:
		var d = minf(1.0 / 240.0, left_dt)
		for f in fly: d = minf(d, maxf(f.t, 0.0))
		if twin_wait > 0.0: d = minf(d, twin_wait)
		spin_t += d
		rot = wrapf(rot + omega() * d, 0.0, TAU)
		left_dt -= d

		var flying = fly.duplicate()
		if twin_wait > 0.0:
			twin_wait -= d
			if twin_wait <= 1e-06:
				twin_wait = 0.0

				if phase == "play" and left() > 0:
					_launch(hand, true)
					hand = ""
					cool = T.CLING_GAP
		for f in flying:
			f.t -= d
			f.r = float(f.land) + maxf(f.t, 0.0) * float(f.v)
			if f.t > 1e-06: continue
			fly.erase(f)
			if not _land(f): return



func _land(f: Dictionary) -> bool:
	var who = _blocked_all()
	if who.is_empty():
		_stick(f, false)
		return true
	if candy:
		news.append({"kind": "bounce", "who": who[0], "art": f.art, "r": f.r, "ask": false, "soft": true})
		return true
	if f.art == STRONG:

		who.sort()
		who.reverse()
		for i in who:
			var cl: Dictionary = clung[i]
			clung.remove_at(i)
			if not cl.sleep: stuck -= 1
			pushes += 1
			news.append({"kind": "push", "a": cl.a, "art": cl.art, "sleep": cl.sleep})
		_stick(f, false)
		return true
	if glue > 0:
		glue -= 1
		news.append({"kind": "glue", "left": glue})
		_stick(f, true)
		return true
	_bump(f, who[0])
	return false


func _blocked(margin: float = 1.0, at: float = INF) -> int:
	var now = rot if at == INF else at
	for i in range(clung.size()):
		if absf(wrapf(clung[i].a + now - DOWN, - PI, PI)) < arc_of(clung[i]) * margin: return i
	return -1


func _blocked_all() -> Array:
	var out = []
	for i in range(clung.size()):
		if absf(wrapf(clung[i].a + rot - DOWN, - PI, PI)) < arc_of(clung[i]): out.append(i)
	return out


func mult() -> int:
	return 2 if fever_left > 0.0 else 1


func fever_time() -> float:
	return T.CLING_FEVER_TIME + (float(T.CLING_CARDS.fever.value) if taken.has("fever") else 0.0)


func _stick(f: Dictionary, glued: bool) -> void :
	var a = wrapf(DOWN - rot, 0.0, TAU)
	var rare = is_rare(f.art)
	clung.append({"a": a, "art": f.art, "sleep": false, "rare": rare, "pop": 1.0})
	stuck += 1
	sticks += 1
	var k = mult()
	var points = (T.CLING_BONUS_POINTS if candy else T.CLING_STICK_POINTS) * k
	if rare:
		rares += 1
		bonus += T.CLING_RARE_UNITS
		points += T.CLING_RARE_POINTS * k
		news.append({"kind": "rare", "art": f.art})
	var star = false
	for s in stars.duplicate():
		if absf(wrapf(float(s) - a, - PI, PI)) >= T.CLING_STAR_ARC: continue
		stars.erase(s)
		star = true
		stars_got += 1
		points += T.CLING_STAR_POINTS * k
		news.append({"kind": "star", "a": s})
	score += points
	news.append({"kind": "stick", "a": a, "n": stuck, "points": points, "art": f.art, "rare": rare, "star": star, "glued": glued})
	if not candy:
		_gauge(1 + (T.CLING_FEVER_STAR if star else 0))
		if stuck >= need: _clear()


func _gauge(n: int) -> void :
	if since > T.CLING_FEVER_LINK: fever_n = 0
	since = 0.0
	if fever_left > 0.0: return
	fever_n += n
	if fever_n < T.CLING_FEVER_NEED: return
	fever_n = 0
	fever_left = fever_time()
	fevers += 1
	news.append({"kind": "fever"})


func _clear() -> void :
	var points = 0
	if candy: news.append({"kind": "candy_end"})
	else:
		points = T.CLING_STAGE_POINTS * mini(stage, T.CLING_STAGE_MOST) * (T.CLING_KING_POINTS if king else 1)
		var quick = fast_points()
		score += points + quick
		fast += quick
		cleared += 1
		if king:
			kings += 1
			bonus += T.CLING_KING_UNITS
		news.append({"kind": "clear", "stage": stage, "points": points, "king": king, "fast": quick, "t": stage_t})
	phase = "eat"
	phase_t = 0.0
	want = 0.0
	held = 0.0
	pair = ""


func par_time() -> float:
	return need * T.CLING_PAR_EACH


func fast_points() -> int:
	if candy: return 0
	return int(roundf(maxf(0.0, par_time() - stage_t) * T.CLING_FAST_POINTS * mini(stage, T.CLING_STAGE_MOST)))



func _next_stage() -> void :
	news.append({"kind": "eaten", "stage": stage, "clung": clung, "rot": rot, "king": king, "candy": candy})
	if king and extras:
		_begin_candy()
		phase = "next"
		phase_t = 0.0
		return
	if stage >= T.CLING_LAST:
		clung = []
		stars = []
		candy = false
		_end("clear")
		news.append({"kind": "done", "stage": stage})
		return
	if candy and cards_on:
		_offer_cards()
		if not offer.is_empty():
			clung = []
			stars = []
			candy = false
			phase = "card"
			phase_t = 0.0
			return
	_begin(stage + 1)
	phase = "next"
	phase_t = 0.0


func _begin(n: int) -> void :
	stage = n
	stage_t = 0.0
	stuck = 0
	fly = []
	clung = []
	stars = []
	spin_t = 0.0
	rot = 0.0
	held = 0.0
	candy = false
	candy_left = 0.0
	king = extras and king_at(n)
	kind = kind_at(n) if n < T.CLING_MIX_FROM else str(T.CLING_KINDS[rng.randi() % T.CLING_KINDS.size()].id)
	turn = 1.0 if n == 1 or rng.randf() < 0.5 else -1.0
	_new_plan(n)
	var asleep = 0 if plain else _sleepers(n)
	need = mini(need_at(n) + (T.CLING_KING_NEED if king else 0), T.CLING_ROOM - asleep)
	var from = rng.randf() * TAU
	for i in range(asleep):
		var slot = TAU / asleep
		clung.append({"a": wrapf(from + (i + rng.randf_range(-0.2, 0.2)) * slot, 0.0, TAU), "art": T.CLING_SLEEPER, "sleep": true, "rare": false, "pop": 0.0})
	if extras and n >= T.CLING_STAR_FROM:

		for i in range(T.CLING_STARS[1] if n >= T.CLING_STAR_MORE else T.CLING_STARS[0]):
			for k in range(40):
				var a = rng.randf() * TAU
				if clung.any( func(c): return absf(wrapf(c.a - a, - PI, PI)) < T.CLING_ARC * 2.0) or stars.any( func(s): return absf(wrapf(s - a, - PI, PI)) < T.CLING_ARC * 2.0): continue
				stars.append(a)
				break
	if n > 1: news.append({"kind": "stage", "n": n, "kind_id": kind, "need": need, "sleep": asleep, "king": king, "stars": stars.size()})


func _begin_candy() -> void :
	stuck = 0
	fly = []
	clung = []
	stars = []
	spin_t = 0.0
	rot = 0.0
	held = 0.0
	king = false
	candy = true
	candy_left = T.CLING_BONUS_TIME
	kind = "steady"
	turn = 1.0 if rng.randf() < 0.5 else -1.0
	_new_plan(stage * 1000 + 1)
	need = 999
	news.append({"kind": "candy"})


func _new_plan(n: int) -> void :
	plan = []
	plan_kind = ""
	plan_rng.seed = hash([rng.seed, n])
	wave_t = T.CLING_WAVE_T * plan_rng.randf_range(1.0 - T.CLING_WAVE_SPREAD, 1.0 + T.CLING_WAVE_SPREAD)


func _sleepers(n: int) -> int:
	if n <= sleep_full(): return sleep_at(n)
	return rng.randi_range(T.CLING_SLEEP_MIX[0], T.CLING_SLEEP_MIX[1])


func _draw_one() -> String:
	if extras:
		if stage >= T.CLING_RARE_FROM and rng.randf() < T.CLING_RARE:
			var looks = rare_looks()
			return looks[rng.randi() % looks.size()]
		if stage >= T.CLING_PAL_FROM and rng.randf() < T.CLING_PAL: return T.CLING_PALS.keys()[rng.randi() % T.CLING_PALS.size()]
	return T.CLING_LUPS[rng.randi() % T.CLING_LUPS.size()]


func _deal() -> String:
	var art: String = queue.pop_front()
	queue.append(_draw_one())
	if art == GUARD and phase == "play" and clung.filter( func(c): return c.art == GUARD and not c.sleep).size() >= T.CLING_GUARD_MOST:
		art = T.CLING_LUPS[rng.randi() % T.CLING_LUPS.size()]
	return art


func _pair_roll() -> void :
	pair = ""
	if not extras or hand == "" or king or candy or stage < T.CLING_TWIN_FROM or not (kind in ["steady", "fast"]) or left() < 2 or not T.CLING_LUPS.has(hand): return
	if rng.randf() < T.CLING_TWIN: pair = T.CLING_LUPS[rng.randi() % T.CLING_LUPS.size()]


func _bump(f: Dictionary, who: int) -> void :
	fly.erase(f)
	hit = who
	twin_wait = 0.0
	var ask = revive_on and revived < revives
	news.append({"kind": "bounce", "who": who, "art": f.art, "r": f.r, "ask": ask, "soft": false})
	why = "bump"
	want = 0.0
	if ask: stun = 0.0
	else: _end("bump")

func _end(cause: String) -> void :
	why = cause
	end = 0.0
	want = 0.0


func down() -> bool:
	return end < 0.0 and stun >= 0.0


func revive() -> bool:
	if not down(): return false
	stun = -1.0
	revived += 1
	wake = T.CLING_WAKE
	held = 0.0
	want = 0.0
	hit = -1
	news.append({"kind": "revive"})
	return true


func quit() -> bool:
	if end >= 0.0: return false
	stun = -1.0
	offer = []
	_end("quit")
	return true


func give_up() -> bool:
	if not down(): return false
	stun = -1.0
	_end("bump")
	news.append({"kind": "over"})
	return true


func _offer_cards() -> void :
	var pool = T.CLING_CARDS.keys().filter(card_open)
	offer = []
	while offer.size() < T.CLING_CARD_SHOW and not pool.is_empty():
		offer.append(pool.pop_at(rng.randi() % pool.size()))
	if not offer.is_empty(): news.append({"kind": "offer"})

func card_open(id: String) -> bool:
	return not (T.CLING_CARDS[id].get("once", false) and taken.has(id))




func choose(i: int) -> String:
	if i < 0 or i >= offer.size(): return ""
	var id: String = offer[i]
	offer = []
	taken[id] = int(taken.get(id, 0)) + 1
	if id == "glue": glue += 1
	elif id == "strong":
		var n = int(T.CLING_CARDS.strong.count)
		pair = ""
		if hand != "" and not is_rare(hand):
			hand = STRONG
			n -= 1
		for k in range(queue.size()):
			if n <= 0: break
			if is_rare(queue[k]): continue
			queue[k] = STRONG
			n -= 1
	elif id == "rare":
		var n = int(T.CLING_CARDS.rare.count)
		var looks = rare_looks()
		pair = ""
		if hand != "" and not is_rare(hand):
			hand = looks[rng.randi() % looks.size()]
			n -= 1
		for k in range(queue.size()):
			if n <= 0: break
			if is_rare(queue[k]): continue
			queue[k] = looks[rng.randi() % looks.size()]
			n -= 1
	_begin(stage + 1)
	phase = "next"
	phase_t = 0.0

	news.append({"kind": "card", "id": id})
	return id


func badges() -> Array:
	return T.CLING_CARDS.keys().filter( func(id): return T.CLING_CARDS[id].get("once", false) and taken.has(id))



func shot_block(margin: float = 1.0) -> int:
	if hand == "": return -1
	var t1 = _fly_time(speed_of(hand), spin_t, rot)
	var r1 = _rot_after(t1)
	var who = _blocked(margin, r1)
	if who >= 0 or pair == "": return who
	var d = _twin_delay()
	var t2 = _fly_time(speed_of(pair), spin_t + d, _rot_after(d))
	var r2 = _rot_after(d + t2)
	who = _blocked(margin, r2)
	if who >= 0: return who
	if absf(wrapf(wrapf(DOWN - r1, 0.0, TAU) + r2 - DOWN, - PI, PI)) < T.CLING_ARC * margin: return clung.size()
	return -1


func clear_shot(margin: float = 1.0) -> bool:
	if not ready() or not fly.is_empty(): return false
	return candy or shot_block(margin) < 0


func units() -> int:
	return mini(score / T.CLING_UNIT_POINTS + bonus, unit_most())


func unit_most() -> int:
	return T.CLING_UNIT_FREE + int(played / 60.0 * T.CLING_UNIT_RATE)
