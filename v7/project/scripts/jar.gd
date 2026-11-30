extends RefCounted











const T = preload("res://scripts/tuning.gd")
const FIX: = 1.0 / 120.0
const SUB: = 3


const BOMB: = 90
const FISH: = 91
const POTATO: = 92
const HELP: = 93
const RORO: = 94

const SPECIALS: = {"bomb": BOMB, "fish": FISH, "potato": POTATO, "help": HELP, "roro": RORO}


var box: = Rect2()

var lups: Array = []

var hand: = 0
var next: = 0
var cool: = 0.0
var hand_x: = 0.0


var over: = 0.0
var end: = -1.0
var why: = ""
var kings: = 0
var baskets: = 0
var pops: = 0
var best: = 0
var drops: = 0
var score: = 0

var steps: = 0
var bonus: = 0

var rain: Array = []


var offer: Array = []
var taken: = {}
var left: = {}
var owed: = 0
var card_due: = 0.0

var cards_on: = true
var plain: = false

var help_pick = null
var help_at = null
var help_drag: = false

var made: Array = []


var news: Array = []


var lifts: Array = []
var rng: = RandomNumberGenerator.new()

var acc: = 0.0


func _init(area: Rect2, first: int, seed_value: int = 0) -> void :
	box = area
	if seed_value != 0: rng.seed = seed_value
	else: rng.randomize()
	hand = first
	best = first
	next = deal()
	hand_x = area.get_center().x

static func special(tier: int) -> bool:
	return tier >= BOMB

static func radius(tier: int) -> float:
	return T.JAR_SPECIAL_R if tier >= BOMB else T.JAR_RADIUS[tier]


static func top() -> int:
	return T.JAR_LADDER.size() - 1

static func king() -> int:
	return T.JAR_LADDER.size() - 2


static func step_score(k: int) -> int:
	var n = T.JAR_STEPS.size()
	if k < n: return T.JAR_STEPS[k]
	return T.JAR_STEPS[n - 1] + (k - n + 1) * T.JAR_STEP_LATE

static func step_units(k: int) -> int:
	return T.JAR_STEP_UNITS[mini(k, T.JAR_STEP_UNITS.size() - 1)]


func units() -> int:
	return score / T.JAR_UNIT_POINTS + kings * T.JAR_KING_UNITS + baskets * T.JAR_BASKET_UNITS + bonus


func place(area: Rect2) -> void :
	var shift = area.position - box.position
	box = area
	if shift == Vector2.ZERO: return
	for b in lups:
		b.p += shift
		b.o += shift
	hand_x += shift.x


static func every(id: String) -> float:
	return {"bomb": T.JAR_BOMB_EVERY, "fish": T.JAR_FISH_EVERY, "potato": T.JAR_POTATO_EVERY, "help": T.JAR_HELP_EVERY, "roro": T.JAR_RORO_EVERY}[id]



func deal() -> int:
	if not special(next):
		for id in SPECIALS:
			if int(left.get(id, 0)) > 0:
				left[id] -= 1
				return SPECIALS[id]
		if not plain and drops >= T.JAR_SPECIAL_FROM:
			var luck = rng.randf()
			for id in SPECIALS:
				luck -= every(id)
				if luck < 0.0: return SPECIALS[id]
	var tilt = pow(float(T.JAR_CARDS.big.value), int(taken.get("big", 0)))
	var ws: = []
	var total: = 0.0
	for i in range(T.JAR_DEAL.size()):
		ws.append(T.JAR_DEAL[i] * pow(tilt, i))
		total += ws[i]
	var roll = rng.randf() * total
	for i in range(ws.size()):
		roll -= ws[i]
		if roll < 0.0: return i
	return ws.size() - 1


func hand_kind() -> String:
	for id in SPECIALS:
		if hand == SPECIALS[id]: return id
	return ""


func hand_y() -> float:
	return box.position.y - T.JAR_HAND


func aim(x: float) -> void :
	var r = radius(hand if hand >= 0 else next)
	hand_x = clampf(x, box.position.x + r, box.end.x - r)




func release() -> void :
	if end >= 0.0 or not offer.is_empty() or hand < 0 or hand == HELP: return
	var at = Vector2(hand_x, hand_y())
	lups.append({"tier": hand, "p": at, "o": at, "r": radius(hand), "ang": 0.0, "age": 0.0, "pop": 0.0, "hit": false})
	drops += 1
	hand = -1
	cool = T.JAR_GAP


static func pickable(b: Dictionary) -> bool:
	return not special(b.tier)


func body_at(p: Vector2):
	var found = null
	var deepest = T.JAR_HELP_SLACK
	for b in lups:
		if not pickable(b): continue
		var gap = b.p.distance_to(p) - b.r
		if gap <= deepest:
			deepest = gap
			found = b
	return found


func help_point(p: Vector2) -> void :
	if hand != HELP or end >= 0.0 or not offer.is_empty(): return
	help_drag = true
	help_at = p
	help_pick = body_at(p)


func help_lift() -> void :
	help_drag = false
	if help_pick == null: help_at = null


func help_take() -> bool:
	if hand != HELP or help_pick == null or help_drag or end >= 0.0 or not offer.is_empty(): return false
	var b: Dictionary = help_pick
	_take(lups, b)
	hand = b.tier
	aim(b.p.x)
	help_pick = null
	help_at = null
	news.append({"kind": "help", "at": b.p, "tier": b.tier})
	return true



func _help_follow() -> void :
	if not lups.any( func(b): return pickable(b)):
		hand = next
		next = deal()
		aim(hand_x)
		help_pick = null
		help_at = null
		help_drag = false
		news.append({"kind": "skip"})
		return
	if help_drag:
		help_pick = body_at(help_at)
		return
	if help_pick != null and not lups.any( func(b): return is_same(b, help_pick)):
		help_pick = body_at(help_at)
	if help_pick == null: help_at = null
	else: help_at = help_pick.p


func over_most() -> float:
	return float(T.JAR_CARDS.slow.value) if taken.has("slow") else T.JAR_OVER

func step(dt: float) -> void :

	if not offer.is_empty(): return
	acc = minf(acc + dt, 0.1)
	while acc >= FIX:
		acc -= FIX
		_physics(FIX)
	_step_lifts(dt)
	if end >= 0.0:
		end += dt
		return
	_check_steps()
	_step_rain(dt)
	if card_due > 0.0:

		card_due -= dt
		if card_due <= 0.0:
			card_due = 0.0
			_offer_cards()
			if not offer.is_empty(): return
	if hand < 0:
		cool -= dt
		if cool <= 0.0:
			hand = next
			next = deal()
			aim(hand_x)
	if hand == HELP: _help_follow()

	var spill = false
	for b in lups:
		if b.age > T.JAR_GRACE and b.p.y - b.r < box.position.y and b.tier != POTATO: spill = true
	over = over + dt if spill else maxf(0.0, over - dt)
	if over >= over_most(): end = 0.0


func quit() -> bool:
	if end >= 0.0: return false
	offer = []
	why = "quit"
	end = 0.0
	return true


func _check_steps() -> void :
	while score >= step_score(steps):
		bonus += step_units(steps)
		news.append({"kind": "step", "score": step_score(steps), "units": step_units(steps)})
		steps += 1
		for i in range(T.JAR_RAIN_COUNT): rain.append({"t": T.JAR_RAIN_WAIT + i * T.JAR_RAIN_GAP})

func _step_rain(dt: float) -> void :
	if rain.is_empty(): return
	for r in rain: r.t -= dt
	while not rain.is_empty() and rain[0].t <= 0.0:
		rain.pop_front()
		_rain_one()



func _rain_one() -> void :
	var open = lups.filter( func(b): return not special(b.tier) and b.tier <= T.JAR_RAIN_TIER and exposed(b))
	var tier = 0
	var x = rng.randf_range(box.position.x + radius(0), box.end.x - radius(0))
	if not open.is_empty():
		var b = open[rng.randi() % open.size()]
		tier = b.tier
		x = clampf(b.p.x, box.position.x + radius(tier), box.end.x - radius(tier))
	var at = Vector2(x, hand_y())
	lups.append({"tier": tier, "p": at, "o": at, "r": radius(tier), "ang": 0.0, "age": T.JAR_GRACE - T.JAR_RAIN_GRACE, "pop": 0.0, "hit": false})
	news.append({"kind": "rain", "at": at})


func exposed(b: Dictionary) -> bool:
	for o in lups:
		if is_same(o, b): continue
		if o.p.y < b.p.y and absf(o.p.x - b.p.x) < (o.r + b.r) * 0.7: return false
	return true

func _physics(dt: float) -> void :
	var n = lups.size()
	if n == 0: return
	var h = dt / SUB
	var fall = Vector2(0.0, T.JAR_GRAVITY * h * h)
	var most = T.JAR_SPEED * h
	var rise = T.JAR_RISE * h
	var kick = T.JAR_KICK * h
	var top_tier = top()

	var P = PackedVector2Array()
	var O = PackedVector2Array()
	var R = PackedFloat32Array()
	var K = PackedInt32Array()
	var gone = PackedByteArray()
	var touch = PackedByteArray()


	var L = PackedByteArray()

	var V = PackedFloat32Array()
	V.resize(n)
	P.resize(n)
	O.resize(n)
	R.resize(n)
	K.resize(n)
	gone.resize(n)
	touch.resize(n)
	L.resize(n)
	for i in range(n):
		var b = lups[i]
		var to = radius(b.tier)
		b.r = move_toward(b.r, to, (to - radius(maxi(0, b.tier - 1)) if b.tier < BOMB else to) * dt / T.JAR_GROW)
		P[i] = b.p
		O[i] = b.o
		R[i] = b.r
		K[i] = b.tier
		gone[i] = 0
		touch[i] = 0
		L[i] = 1 if b.get("hit", true) else 0
	var merges = []

	var bombs = []
	var fizz = []
	var grown = []
	var grabs = []
	var left_x = box.position.x
	var right_x = box.end.x
	var floor_y = box.end.y
	for s in range(SUB):
		for i in range(n):
			if gone[i] == 1: continue
			var v = (P[i] - O[i]) * T.JAR_DAMP
			if v.length_squared() > most * most: v = v.normalized() * most
			O[i] = P[i]
			P[i] = P[i] + v + fall
			V[i] = (v + fall).length()
		for i in range(n):
			if gone[i] == 1: continue
			for j in range(i + 1, n):
				if gone[j] == 1: continue
				var d = P[j] - P[i]
				var reach = R[i] + R[j]

				var same = K[i] == K[j] and K[i] < BOMB and (L[i] == 1 or L[j] == 1)
				var near = reach * (1.0 + T.JAR_MERGE_SLACK) if same else reach
				if d.x >= near or d.x <= - near or d.y >= near or d.y <= - near: continue
				var l2 = d.length_squared()
				if l2 >= near * near: continue

				if K[i] == POTATO or K[j] == POTATO:
					var o = j if K[i] == POTATO else i
					if K[o] <= T.JAR_POTATO_TIER:
						K[o] = T.JAR_POTATO_TO
						grown.append(o)
				if same:
					gone[i] = 1
					gone[j] = 1
					merges.append([i, j])
					break


				if K[i] >= BOMB or K[j] >= BOMB:
					for pair in [[i, j], [j, i]]:
						var a: int = pair[0]
						var o: int = pair[1]
						if gone[a] == 1: continue
						if K[a] == BOMB:
							gone[a] = 1
							bombs.append(a)
						elif K[a] == RORO:
							gone[a] = 1
							grabs.append(a)
						elif K[a] == FISH and K[o] < BOMB and gone[o] == 0:
							gone[a] = 1
							var first = _first_touch(a, o, P, R, K, gone)


							if K[first] > T.JAR_FISH_TOP: fizz.append(a)
							else:
								gone[first] = 1
								merges.append([first, a])
					if gone[i] == 1: break
					if gone[j] == 1: continue
				var l = sqrt(l2)
				var dir = d / l if l > 0.001 else Vector2(0.0, 1.0)
				var wi = R[j] * R[j] / (R[i] * R[i] + R[j] * R[j])
				var push = reach - l
				P[i] = P[i] - dir * push * wi
				P[j] = P[j] + dir * push * (1.0 - wi)
				touch[i] = 1
				touch[j] = 1
				if L[i] == 1 or L[j] == 1:
					L[i] = 1
					L[j] = 1
		for i in range(n):
			if gone[i] == 1: continue

			var p = P[i]
			var o = O[i]
			var r = R[i]
			var grounded = false
			if p.x < left_x + r:
				p.x = left_x + r
				o.x = p.x
				L[i] = 1
			elif p.x > right_x - r:
				p.x = right_x - r
				o.x = p.x
				L[i] = 1
			if p.y > floor_y - r:
				p.y = floor_y - r
				o.x = p.x - (p.x - o.x) * (1.0 - T.JAR_FRICTION)
				touch[i] = 1
				L[i] = 1
				grounded = true


			var vel = p - o
			var most_now = maxf(V[i], kick)
			if vel.length_squared() > most_now * most_now: o = p - vel.normalized() * most_now

			if p.y - o.y < - rise: o.y = p.y + rise
			P[i] = p
			O[i] = o

			if grounded and K[i] == BOMB:
				gone[i] = 1
				bombs.append(i)

			if grounded and K[i] == RORO:
				gone[i] = 1
				grabs.append(i)
	for i in grown:
		best = maxi(best, T.JAR_POTATO_TO)
		news.append({"kind": "grow", "at": P[i]})
	var keep = []
	for i in range(n):
		if gone[i] == 1: continue
		var b = lups[i]

		if touch[i] == 1: b.ang += (P[i].x - O[i].x) * SUB / R[i] * T.JAR_ROLL
		b.p = P[i]
		b.o = O[i]
		b.hit = L[i] == 1
		b.age += dt
		b.pop = maxf(0.0, b.pop - dt / 0.3)

		if b.tier != K[i]:
			b.tier = K[i]
			b.pop = 1.0

		if b.tier == POTATO and b.age >= T.JAR_POTATO_LIFE:
			news.append({"kind": "potato_end", "at": b.p})
			continue
		keep.append(b)
	for pair in merges:
		var a = lups[pair[0]]
		var b = lups[pair[1]]

		var tier = K[pair[0]] + 1

		var by_fish = K[pair[1]] == FISH
		var size = a.r if by_fish else maxf(a.r, b.r)

		var at = (P[pair[0]] + P[pair[1]]) * 0.5
		at = Vector2(clampf(at.x, left_x + size, right_x - size), minf(at.y, floor_y - size))

		if K[pair[0]] >= top_tier:
			made.append({"tier": top_tier, "at": at, "gone": true})
			if end < 0.0:
				score += T.JAR_BASKET_POP
				pops += 1
			continue
		var v = ((P[pair[0]] - O[pair[0]]) + (P[pair[1]] - O[pair[1]])) * 0.5
		var ang = a.ang if by_fish else (a.ang + b.ang) * 0.5
		keep.append({"tier": tier, "p": at, "o": at - v, "r": size, "ang": ang, "age": a.age if by_fish else maxf(a.age, b.age), "pop": 1.0, "hit": true})
		made.append({"tier": tier, "at": at, "by": "fish"} if by_fish else {"tier": tier, "at": at})
		_grew(tier)
	for i in fizz: news.append({"kind": "fizz", "at": P[i]})
	for i in bombs: _blast(keep, P[i])
	for i in grabs: _grab(keep, P[i])
	lups = keep


func _grew(tier: int) -> void :
	best = maxi(best, tier)
	if end >= 0.0: return
	score += T.JAR_POINTS[tier]
	if tier < king(): return
	if tier == king(): kings += 1
	else: baskets += 1
	if cards_on:
		owed += 1
		if card_due <= 0.0 and offer.is_empty(): card_due = T.JAR_CARD_WAIT


func _first_touch(a: int, o: int, P: PackedVector2Array, R: PackedFloat32Array, K: PackedInt32Array, gone: PackedByteArray) -> int:
	var found = o
	var deepest = P[a].distance_to(P[o]) - R[a] - R[o]
	for k in range(P.size()):
		if k == a or k == o or gone[k] == 1 or K[k] >= BOMB: continue
		var gap = P[a].distance_to(P[k]) - R[a] - R[k]
		if gap < deepest:
			deepest = gap
			found = k
	return found


func _mate(bodies: Array, a: Dictionary):
	var found = null
	var near = INF
	for b in bodies:
		if is_same(b, a) or b.tier != a.tier: continue
		var d = b.p.distance_squared_to(a.p)
		if d < near:
			near = d
			found = b
	return found



func _upgrade(bodies: Array, a: Dictionary, mate, from: Vector2, by: String) -> void :
	if mate != null:
		from = mate.p
		_take(bodies, mate)
	if a.tier >= top():
		_take(bodies, a)
		made.append({"tier": top(), "at": a.p, "gone": true, "from": from, "by": by})
		if end < 0.0:
			score += T.JAR_BASKET_POP
			pops += 1
		return
	a.tier += 1
	a.pop = 1.0
	made.append({"tier": a.tier, "at": a.p, "from": from, "by": by})
	_grew(a.tier)


func _take(bodies: Array, b: Dictionary) -> void :
	for i in range(bodies.size()):
		if is_same(bodies[i], b):
			bodies.remove_at(i)
			return



func _blast(bodies: Array, at: Vector2) -> void :
	var hit = bodies.filter( func(b): return not special(b.tier) and b.tier <= T.JAR_BOMB_TIER and b.p.distance_to(at) <= T.JAR_BOMB_REACH + b.r * 0.5)
	var points: = 0
	for b in hit:
		_take(bodies, b)
		points += T.JAR_POINTS[b.tier + 1]
	if end >= 0.0: points = 0
	score += points
	news.append({"kind": "bomb", "at": at, "count": hit.size(), "spots": hit.map( func(b): return b.p), "points": points})



func _grab(bodies: Array, at: Vector2) -> void :
	var hit = bodies.filter( func(b): return not special(b.tier) and b.p.distance_to(at) <= T.JAR_RORO_REACH + b.r * 0.5)
	news.append({"kind": "roro", "at": at, "count": hit.size()})
	if hit.is_empty():
		news.append({"kind": "roro_off", "at": at})
		return
	hit.sort_custom( func(a, b): return a.r > b.r)
	var rows = [[]]
	var width = 0.0
	for b in hit:
		if width + b.r * 2.0 + RORO_GAP > box.size.x and not rows[-1].is_empty():
			rows.append([])
			width = 0.0
		rows[-1].append(b)
		width += b.r * 2.0 + RORO_GAP
	var floor_y = at.y - T.JAR_RORO_UP
	var carried = []
	var hold = at
	for row in rows:
		var w = 0.0
		var tall = 0.0
		for b in row:
			w += b.r * 2.0 + RORO_GAP
			tall = maxf(tall, b.r * 2.0)
		var x = clampf(at.x - w * 0.5, box.position.x, maxf(box.position.x, box.end.x - w))
		for b in row:
			carried.append({"b": b, "from": b.p, "slot": Vector2(x + b.r, floor_y - tall * 0.5)})
			x += b.r * 2.0 + RORO_GAP
			_take(bodies, b)
		hold = Vector2(clampf(at.x - w * 0.5, box.position.x, maxf(box.position.x, box.end.x - w)) + w * 0.5, floor_y - tall)
		floor_y -= tall
	lifts.append({"at": at, "hold": hold, "t": 0.0, "bodies": carried})


const RORO_GAP: = 6.0


func _step_lifts(dt: float) -> void :
	var keep = []
	for l in lifts:
		l.t += dt
		if l.t < T.JAR_RORO_HOLD:
			keep.append(l)
			continue
		for c in l.bodies:
			var b: Dictionary = c.b
			b.p = c.slot

			b.o = c.slot + Vector2((c.slot.x - l.at.x) * T.JAR_RORO_SQUEEZE + rng.randf_range(-0.4, 0.4), 0.0)
			b.age = minf(b.age, T.JAR_GRACE - T.JAR_RAIN_GRACE)
			lups.append(b)
		news.append({"kind": "roro_off", "at": l.hold})
	lifts = keep


static func lift_at(l: Dictionary, c: Dictionary) -> Vector2:
	var k = smoothstep(0.0, 1.0, clampf(l.t / T.JAR_RORO_PULL, 0.0, 1.0))
	return c.from.lerp(c.slot, k) + Vector2(0.0, sin(l.t * 9.0) * 3.0 * k)

static func lift_roro(l: Dictionary) -> Vector2:
	var k = smoothstep(0.0, 1.0, clampf(l.t / T.JAR_RORO_PULL, 0.0, 1.0))
	return l.at.lerp(l.hold - Vector2(0.0, T.JAR_SPECIAL_R * 0.6), k) + Vector2(0.0, sin(l.t * 9.0) * 3.0 * k)


func best_pair() -> Array:
	for tier in range(top(), -1, -1):
		var same = lups.filter( func(b): return b.tier == tier)
		if same.size() < 2: continue
		var upper = same[0]
		for b in same:
			if b.p.y < upper.p.y: upper = b
		return [upper, _mate(same, upper)]
	return []


func _offer_cards() -> void :
	owed -= 1
	var pool = card_pool()
	offer = []
	while offer.size() < T.JAR_CARD_SHOW and not pool.is_empty():
		offer.append(pool.pop_at(rng.randi() % pool.size()))
	if offer.is_empty(): owed = 0
	else: news.append({"kind": "offer"})

func card_pool() -> Array:
	return T.JAR_CARDS.keys().filter(card_open)

func card_open(id: String) -> bool:
	var c: Dictionary = T.JAR_CARDS[id]
	if c.get("once", false) and taken.has(id): return false
	if c.has("most") and int(taken.get(id, 0)) >= int(c.most): return false
	if id == "auto": return not best_pair().is_empty()
	if id == "sweep": return lups.filter( func(b): return b.tier <= int(c.value)).size() >= 3
	return true



func choose(i: int) -> String:
	if i < 0 or i >= offer.size(): return ""
	var id: String = offer[i]
	offer = []
	var c: Dictionary = T.JAR_CARDS[id]
	taken[id] = int(taken.get(id, 0)) + 1
	if c.has("count"): left[id] = int(left.get(id, 0)) + int(c.count)
	if id == "auto":
		for k in range(int(c.value)):
			var pair = best_pair()
			if pair.is_empty(): break
			_upgrade(lups, pair[0], pair[1], pair[1].p, "auto")
	elif id == "sweep":
		var hit = lups.filter( func(b): return b.tier <= int(c.value))
		for b in hit: _take(lups, b)
		news.append({"kind": "sweep", "count": hit.size(), "spots": hit.map( func(b): return b.p)})
	news.append({"kind": "card", "id": id})
	if owed > 0: card_due = T.JAR_CARD_WAIT
	return id


func badges() -> Array:
	var out = []
	for id in T.JAR_CARDS:
		var c: Dictionary = T.JAR_CARDS[id]
		if c.get("once", false) and taken.has(id): out.append([id, 0])
		elif c.has("most") and taken.has(id): out.append([id, int(taken[id])])
		elif c.has("count") and int(left.get(id, 0)) > 0: out.append([id, int(left[id])])
	return out
