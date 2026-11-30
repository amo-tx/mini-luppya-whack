extends RefCounted












const T = preload("res://scripts/tuning.gd")


var center: = 0.0
var blocks: Array = []

var hand: = {}
var phase: = 0.0
var fall: = {}
var cool: = 0.0

var held: = 0.0

var sway: = 0.0
var sway_t: = 0.0


var hearts: = 0
var end: = -1.0
var why: = ""
var drops: = 0
var best: = 0
var streak: = 0
var bonus: = 0

var perfects: = 0

var plain: = false


var offer: Array = []
var taken: = {}
var left: = {}
var props: = 0
var carded: = 0
var card_due: = 0.0
var cards_on: = true

var gone: Array = []

var peak: Array = []


var news: Array = []

var shape: Callable
var rng: = RandomNumberGenerator.new()

func _init(mid_x: float, shape_of: Callable, seed_value: int = 0) -> void :
	center = mid_x
	shape = shape_of
	if seed_value != 0: rng.seed = seed_value
	else: rng.randomize()
	hearts = T.TOWER_HEARTS
	phase = rng.randf()
	_deal()

func floors() -> int:
	return blocks.size()


func top_h() -> float:
	if blocks.is_empty(): return 0.0
	var b = blocks.back()
	return b.y + b.h


func shift_at(h: float) -> float:
	var top = top_h()
	if top <= 0.0 or sway <= 0.0: return 0.0
	return sway * sin(TAU * T.TOWER_SWAY_HZ * sway_t) * clampf(h / top, 0.0, 1.0)


func period() -> float:
	var f = float(floors())
	var base = lerpf(T.TOWER_PERIOD[0], T.TOWER_PERIOD[1], clampf(f / T.TOWER_FAST[0], 0.0, 1.0))
	if f > T.TOWER_FAST[0]:
		base = lerpf(T.TOWER_PERIOD[1], T.TOWER_PERIOD[2], clampf((f - T.TOWER_FAST[0]) / (T.TOWER_FAST[1] - T.TOWER_FAST[0]), 0.0, 1.0))
	var slow = float(T.TOWER_CARDS.slow.value) if taken.has("slow") else 1.0
	return maxf(base / float(hand.get("swing", 1.0)), T.TOWER_PERIOD_MIN) / slow


func wind() -> float:
	var w: Array = T.TOWER_WIND
	var f = floors()
	if f < w[0]: return 0.0
	return minf(float(w[3]), float(w[2]) * floorf(float(f - w[0]) / float(w[1]) + 1.0))


func hold_limit() -> float:
	var f = float(floors())
	if f <= T.TOWER_FAST[0]: return lerpf(T.TOWER_HOLD[0], T.TOWER_HOLD[1], f / T.TOWER_FAST[0])
	return lerpf(T.TOWER_HOLD[1], T.TOWER_HOLD[2], clampf((f - T.TOWER_FAST[0]) / (T.TOWER_FAST[1] - T.TOWER_FAST[0]), 0.0, 1.0))


func hold_left() -> float:
	return maxf(0.0, hold_limit() - held)


func hand_x() -> float:
	return center + T.TOWER_SWING * sin(phase * TAU)


func hand_h() -> float:
	return top_h() + T.TOWER_HAND



func make_hand(art: String, rare: bool = false, wide_min: float = 0.0, more: Array = []) -> Dictionary:
	var k: Dictionary = {} if rare else T.TOWER_KINDS.get(art, {})
	var w = T.TOWER_W * maxf(float(k.get("wide", 1.0)), wide_min)
	var most = T.TOWER_BUNDLE_TALL[mini(more.size(), T.TOWER_BUNDLE_TALL.size() - 1)]
	var h = w * clampf(float(shape.call(art)), T.TOWER_TALL[0], most)
	var out = {"art": art, "w": w, "h": h, "mass": h * float(k.get("mass", 1.0)), "swing": float(k.get("swing", 1.0)), "soft": bool(k.get("soft", false)), 
		"rare": rare}
	if not more.is_empty():
		out["more"] = []
		for m in more: out.more.append({"art": m[0], "h": w * clampf(float(shape.call(m[0])), T.TOWER_TALL[0], most), "off": float(m[1])})
	return out


static func body_h(f: Dictionary) -> float:
	var out = float(f.h)
	for m in f.get("more", []): out += float(m.h)
	return out


static func count(f: Dictionary) -> int:
	return 1 + f.get("more", []).size()


static func more_y(f: Dictionary, i: int) -> float:
	var out = float(f.h)
	for n in range(i): out += float(f.more[n].h)
	return out


func drop() -> bool:
	if end >= 0.0 or hand.is_empty() or not fall.is_empty() or not offer.is_empty(): return false
	fall = hand.duplicate()
	fall["x"] = hand_x()
	fall["y"] = hand_h()
	fall["v"] = 0.0
	hand = {}
	drops += 1
	return true


func quit() -> bool:
	if end >= 0.0: return false
	offer = []
	why = "quit"
	end = 0.0
	return true

func step(dt: float) -> void :
	for b in blocks:
		b.pop = maxf(0.0, b.pop - dt / 0.3)

		if b.get("vis", 0.0) != 0.0:
			b.vis *= exp( - dt / 0.12)
			if absf(b.vis) < 0.5: b.vis = 0.0
	_step_gone(dt)

	if not offer.is_empty(): return
	sway_t += dt
	sway *= exp( - dt / T.TOWER_SWAY_TIME)
	if sway < 0.5: sway = 0.0
	sway = maxf(sway, wind())
	if end >= 0.0:
		end += dt
		return
	if not hand.is_empty():
		phase = fposmod(phase + dt / period(), 1.0)

		var was = hold_left()
		held += dt
		var left_now = hold_left()
		var x = hand_x()
		if left_now <= 0.0:
			if drop(): news.append({"kind": "late", "x": x, "h": fall.y})
		elif left_now < T.TOWER_HOLD_WARN and ceilf(left_now) < ceilf(was):
			news.append({"kind": "tick", "x": x, "h": hand_h(), "n": int(ceilf(left_now))})
	if not fall.is_empty():
		fall.v += T.TOWER_GRAVITY * dt
		fall.y -= fall.v * dt
		if fall.y <= top_h(): _land()
	elif card_due > 0.0:

		card_due -= dt
		if card_due <= 0.0:
			card_due = 0.0
			_offer_cards()
	elif hand.is_empty():
		cool -= dt
		if cool <= 0.0: _deal()


func king_floor(n: int) -> bool:
	return n == T.TOWER_GOAL or (n > T.TOWER_GOAL and (n - T.TOWER_GOAL) % T.TOWER_EXTRA_EVERY == 0)


func card_floor(n: int) -> bool:
	return n >= T.TOWER_GOAL and (n - T.TOWER_GOAL) % T.TOWER_CARD_EVERY == 0


func bundle_ok(n: int) -> bool:
	var f = floors()
	for k in range(1, n + 1):
		if king_floor(f + k) or (k < n and card_floor(f + k)): return false
	return true

func double_ok() -> bool:
	return bundle_ok(2)


static func bundle_share(n: int, f: int) -> float:
	var b: Array = T.TOWER_BUNDLE_2 if n == 2 else T.TOWER_BUNDLE_3
	if f < b[0]: return 0.0
	return lerpf(b[2], b[3], clampf(float(f - b[0]) / float(b[1] - b[0]), 0.0, 1.0))



func _deal() -> void :
	hand = _pick_hand()
	held = 0.0
	if int(left.get("wide", 0)) > 0:
		left.wide -= 1
		var more = []
		for m in hand.get("more", []): more.append([m.art, m.off])
		hand = make_hand(hand.art, hand.rare, float(T.TOWER_CARDS.wide.value), more)
	if int(left.get("magnet", 0)) > 0:
		left.magnet -= 1
		hand["magnet"] = true
	if int(left.get("soft", 0)) > 0:
		left.soft -= 1
		hand.soft = true

func _pick_hand() -> Dictionary:
	var f = floors()
	if king_floor(f + 1): return make_hand(T.TOWER_KING)
	if not plain and f >= T.TOWER_KIND_FROM:
		var roll = rng.randf()
		if roll < T.TOWER_RARE:
			var look: String = T.RARE_LOOKS[rng.randi() % T.RARE_LOOKS.size()]
			if rng.randf() < T.TOWER_DOUBLE and double_ok():
				var other = T.RARE_LOOKS.filter( func(id): return id != look)
				return make_hand(look, true, 0.0, [[other[rng.randi() % other.size()], 0.0]])
			return make_hand(look, true)

		for n in [3, 2]:
			if rng.randf() < bundle_share(n, f) and bundle_ok(n): return _bundle(n)
		if roll < T.TOWER_RARE + T.TOWER_KIND_EVERY:
			var kinds = T.TOWER_KINDS.keys().filter( func(id): return id != T.TOWER_KING)
			return make_hand(kinds[rng.randi() % kinds.size()])
	return make_hand(T.TOWER_LUPS[rng.randi() % T.TOWER_LUPS.size()])


func _bundle(n: int) -> Dictionary:
	var arts = T.TOWER_LUPS.duplicate()
	var bottom: String = arts.pop_at(rng.randi() % arts.size())
	var side = 1.0 if rng.randf() < 0.5 else -1.0
	var off = 0.0
	var more = []
	for i in range(n - 1):
		off += side * rng.randf_range(T.TOWER_BUNDLE_OFF[0], T.TOWER_BUNDLE_OFF[1])
		side = - side
		more.append([arts.pop_at(rng.randi() % arts.size()), off])
	return make_hand(bottom, false, 0.0, more)


func perfect_reach() -> float:
	if taken.has("perfect"): return float(T.TOWER_CARDS.perfect.value)
	var k = clampf((float(floors()) - T.TOWER_FAST[0]) / (T.TOWER_FAST[1] - T.TOWER_FAST[0]), 0.0, 1.0)
	return lerpf(T.TOWER_PERFECT[0], T.TOWER_PERFECT[1], k)

func sway_most() -> float:
	return float(T.TOWER_CARDS.calm.value) if taken.has("calm") else T.TOWER_SWAY_MOST


func _land() -> void :
	var under_x = center
	var under_w = T.TOWER_BASE_W
	if not blocks.is_empty():
		under_x = blocks.back().x
		under_w = blocks.back().w
	var h = top_h()
	var dx = fall.x - (under_x + shift_at(h))
	var f = fall
	fall = {}
	cool = T.TOWER_GAP

	var vis = 0.0
	if f.get("magnet", false):
		vis = dx * (1.0 - float(T.TOWER_CARDS.magnet.value))
		dx -= vis

	if absf(dx) > under_w * 0.5:
		var side = signf(dx)
		gone.append({"art": f.art, "w": f.w, "h": f.h, "x": f.x, "y": h, "vx": side * 160.0, "v": 0.0, "ang": 0.0, "spin": side * 3.0})

		for i in range(f.get("more", []).size()):
			var m = f.more[i]
			gone.append({"art": m.art, "w": f.w, "h": m.h, "x": f.x + m.off, "y": h + more_y(f, i), "vx": side * (200.0 + 40.0 * i), "v": -40.0 * (i + 1), 
				"ang": 0.0, "spin": side * (3.6 + 0.6 * i)})
		hearts -= 1
		streak = 0
		news.append({"kind": "miss", "x": f.x, "h": h})
		if hearts <= 0:
			end = 0.0
			why = "out"
		return
	var kind = "land"
	if absf(dx) <= perfect_reach():
		vis += dx
		dx = 0.0
		kind = "rare" if f.rare else "perfect"
		streak += 1
		sway *= T.TOWER_CALM
		if f.rare: bonus += T.TOWER_RARE_UNITS
	else:
		streak = 0


		var gain = T.TOWER_SWAY_GAIN * (1.0 + T.TOWER_BUNDLE_SWAY * (count(f) - 1))
		if f.soft: sway = sway * T.TOWER_CALM + absf(dx) * gain * T.TOWER_CALM
		else: sway = minf(sway + absf(dx) * gain, sway_most())
	blocks.append({"art": f.art, "x": under_x + dx, "w": f.w, "h": f.h, "y": h, "mass": f.mass, "rare": f.rare, "pop": 1.0, "vis": vis})

	for i in range(f.get("more", []).size()):
		var m = f.more[i]
		blocks.append({"art": m.art, "x": under_x + dx + m.off, "w": f.w, "h": m.h, "y": h + more_y(f, i), "mass": m.h, "rare": f.rare, "pop": 1.0, "vis": vis})
	var weak = weak_floor()
	if weak >= 0:
		if props > 0:

			props -= 1
			for n in range(count(f)):
				var b = blocks.pop_back()
				var side = signf(b.x - under_x)
				if side == 0.0: side = 1.0
				gone.append({"art": b.art, "w": b.w, "h": b.h, "x": b.x, "y": b.y, "vx": side * 160.0, "v": 0.0, "ang": 0.0, "spin": side * 3.0})
			hearts -= 1
			streak = 0
			news.append({"kind": "prop", "x": under_x, "h": h})
			if hearts <= 0:
				end = 0.0
				why = "out"
			return
		_topple(weak)
		end = 0.0
		why = "fall"
		news.append({"kind": "fall", "x": f.x, "h": h})
		return
	best = maxi(best, floors())
	if kind != "land": perfects += 1
	var top = blocks.back().x
	var up = h + body_h(f)
	news.append({"kind": kind, "x": top, "h": up})
	if count(f) > 1: news.append({"kind": "double", "x": top, "h": up, "n": count(f)})

	for i in range(blocks.size() - count(f), blocks.size()):
		var run = same_run(i)
		if run >= T.TOWER_SAME:
			bonus += T.TOWER_SAME_UNITS
			news.append({"kind": "same", "x": top, "h": up, "n": run})
	if floors() == T.TOWER_GOAL: news.append({"kind": "goal", "x": top, "h": up})
	elif king_floor(floors()): news.append({"kind": "king", "x": top, "h": up})

	if kind != "land" and taken.has("streak") and streak % int(T.TOWER_CARDS.streak.value) == 0 and hearts < T.TOWER_HEARTS:
		hearts += 1
		news.append({"kind": "heart", "x": top, "h": up})
	if cards_on and floors() > carded:
		for n in range(carded + 1, floors() + 1):
			if not card_floor(n): continue
			carded = floors()
			card_due = T.TOWER_CARD_WAIT
			break


func same_run(i: int) -> int:
	var n = 1
	while i - n >= 0 and blocks[i - n].art == blocks[i].art: n += 1
	return n


func _offer_cards() -> void :
	var pool = card_pool()
	offer = []
	while offer.size() < T.TOWER_CARD_SHOW and not pool.is_empty():
		offer.append(pool.pop_at(rng.randi() % pool.size()))
	if not offer.is_empty(): news.append({"kind": "offer", "x": 0.0, "h": top_h()})

func card_pool() -> Array:
	return T.TOWER_CARDS.keys().filter(card_open)

func card_open(id: String) -> bool:
	if T.TOWER_CARDS[id].get("once", false) and taken.has(id): return false
	return id != "heart" or hearts < T.TOWER_HEARTS


func choose(i: int) -> String:
	if i < 0 or i >= offer.size(): return ""
	var id: String = offer[i]
	offer = []
	var c: Dictionary = T.TOWER_CARDS[id]
	taken[id] = int(taken.get(id, 0)) + 1
	if c.has("count"): left[id] = int(left.get(id, 0)) + int(c.count)
	if id == "heart": hearts = mini(hearts + 1, T.TOWER_HEARTS)
	elif id == "calm": sway = minf(sway, sway_most())
	elif id == "straight": _straighten(float(c.value))
	elif id == "prop": props += 1
	news.append({"kind": "card", "id": id, "x": blocks.back().x if not blocks.is_empty() else center, "h": top_h()})
	return id


func _straighten(keep: float) -> void :
	for b in blocks:
		var nx = center + (b.x - center) * keep
		b["vis"] = float(b.get("vis", 0.0)) + b.x - nx
		b.x = nx


func badges() -> Array:
	var out = []
	for id in T.TOWER_CARDS:
		var c: Dictionary = T.TOWER_CARDS[id]
		if c.get("once", false) and taken.has(id): out.append([id, 0])
		elif c.has("count") and int(left.get(id, 0)) > 0: out.append([id, int(left[id])])
		elif id == "prop" and props > 0: out.append([id, props])
	return out



func peak_blocks() -> Array:
	return (peak if why == "fall" else blocks).slice(0, best)



func weak_floor() -> int:
	var mass = 0.0
	var moment = 0.0
	var lowest = -1
	for i in range(blocks.size() - 1, -1, -1):
		var b = blocks[i]
		mass += b.mass
		moment += b.mass * b.x
		var com = moment / mass
		var sx = center if i == 0 else blocks[i - 1].x
		var sw = T.TOWER_BASE_W if i == 0 else blocks[i - 1].w
		if absf(com - sx) > sw * 0.5: lowest = i
	return lowest



func lean() -> Dictionary:
	var mass = 0.0
	var moment = 0.0
	var out = {"k": 0.0, "i": -1}
	for i in range(blocks.size() - 1, -1, -1):
		var b = blocks[i]
		mass += b.mass
		moment += b.mass * b.x
		var sx = center if i == 0 else blocks[i - 1].x
		var sw = T.TOWER_BASE_W if i == 0 else blocks[i - 1].w
		var k = (moment / mass - sx) / (sw * 0.5)
		if absf(k) > absf(out.k): out = {"k": k, "i": i}
	return out


func _topple(from: int) -> void :
	var mass = 0.0
	var moment = 0.0
	for i in range(from, blocks.size()):
		mass += blocks[i].mass
		moment += blocks[i].mass * blocks[i].x
	var sx = center if from == 0 else blocks[from - 1].x
	var side = signf(moment / mass - sx)
	if side == 0.0: side = 1.0
	peak = blocks.duplicate()
	for i in range(from, blocks.size()):
		var b = blocks[i]
		var k = float(i - from + 1)
		gone.append({"art": b.art, "w": b.w, "h": b.h, "x": b.x, "y": b.y, "vx": side * (90.0 + 50.0 * k), "v": -60.0 * k, "ang": 0.0, 
			"spin": side * (1.2 + 0.5 * k)})
	blocks.resize(from)
	sway = 0.0

func _step_gone(dt: float) -> void :
	var keep = []
	for g in gone:
		g.v += T.TOWER_GRAVITY * dt
		g.y -= g.v * dt
		g.x += g.vx * dt
		g.ang += g.spin * dt
		if g.y > - T.TOWER_GONE_DEPTH: keep.append(g)
	gone = keep
