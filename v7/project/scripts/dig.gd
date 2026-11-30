extends RefCounted












const T = preload("res://scripts/tuning.gd")

const SOIL: = 0
const ROCK: = 1
const GEM: = 2
const HOLE: = 3
const PAL: = 4

const CHUNK: = 10
const KEEP: = 9

const CLUMPS: = [[[0, 0], [1, 0], [0, 1], [1, 1]], [[0, 0], [1, 0]], [[0, 0], [1, 0], [2, 0]], [[0, 0], [0, 1]], [[0, 0], [1, 0], [1, 1]], [[0, 0], [0, 1], [1, 1]]]


var rows: Array = []
var first: = 0
var made: = 0


var gems: = {}
var looks: = {}
var pals: = {}

var path: Array = []
var path_dir: = 1
var path_run: = 0

var roros: Array = []
var next_roro: = 0

var x: = 0.0
var y: = 0.0
var dir: = 1

var end: = -1.0
var why: = ""
var bonk: = Vector2i.ZERO

var stun: = -1.0
var revived: = 0

var revives: int = T.DIG_REVIVES
var wake: = 0.0

var depth: = 0
var score: = 0
var row_points: = 0
var got: Array = []
var gem_points: = 0
var flips: = 0

var played: = 0.0

var bonus: = 0
var rooms: = 0
var saved: = 0
var rares: = 0
var broke: = 0
var fevers: = 0



var guard: = false
var shield: = 0
var smash: = 0.0
var sleepy: = 0.0
var quick: = 0.0
var safe: = 0.0

var fever_n: = 0
var link: = 0.0
var fever_left: = 0.0



var climb: = 0.0
var star: = 0.0
var chain: = 0
var rock_points: = 0
var count: = 0.0

var taken: = {}
var offer: Array = []

var room: = {}
var room_next: = 0

var trail: Array = []

var plain: = false
var cards_on: = true
var revive_on: = true




var news: Array = []
var rng: = RandomNumberGenerator.new()

func _init(seed_value: int = 0) -> void :
	if seed_value != 0: rng.seed = seed_value
	else: rng.randomize()
	for g in T.DIG_GEMS: got.append(0)
	room_next = room_tops()[0]
	_plan(1)
	dir = path[1] - path[0]
	x = center(path[0] - dir)
	y = - T.DIG_START_UP
	trail.append(Vector2(x, y))
	ensure(CHUNK)

static func key(c: int, r: int) -> int:
	return r * 16 + c


static func center(i: int) -> float:
	return (i + 0.5) * T.DIG_CELL


static func layer_of(r: int) -> int:
	return (maxi(r, 0) / T.DIG_LAYER) % T.DIG_LAYERS.size()

static func lap_of(r: int) -> int:
	return maxi(r, 0) / (T.DIG_LAYER * T.DIG_LAYERS.size())


const ROOM_DEEPEST: = 1000000
static var _tops: Array = []

static func room_tops() -> Array:
	if not _tops.is_empty(): return _tops
	var tops: Array = T.DIG_ROOMS.duplicate()
	var gap = float(tops[-1] - tops[-2])
	while tops[-1] < ROOM_DEEPEST:
		gap *= T.DIG_ROOM_LATER
		tops.append(tops[-1] + int(gap))
	_tops = tops
	return _tops


static func room_above(r: int) -> int:
	var found = -1
	for top in room_tops():
		if top > r: break
		found = top
	return found

static func room_below(r: int) -> int:
	for top in room_tops():
		if top > r: return top
	return ROOM_DEEPEST * 2


static func in_room(r: int) -> bool:
	var top = room_above(r)
	return top >= 0 and r - top < T.DIG_ROOM_ROWS

static func in_bonanza(r: int) -> bool:
	var top = room_above(r)
	return top >= 0 and r - top >= T.DIG_ROOM_ROWS and r - top < T.DIG_ROOM_ROWS + T.DIG_BONANZA_ROWS



static func speed_at(t: float) -> float:
	return minf(T.DIG_SPEED_START + T.DIG_SPEED_GAIN * maxf(0.0, t), T.DIG_SPEED_MOST)


func speed() -> float:
	var v = speed_at(climb)
	if star > 0.0: v *= float(T.DIG_PALS.look_star.speed)
	else:
		if quick > 0.0: v *= float(T.DIG_PALS.lupa_weak.speed)
		if fever_left > 0.0: v *= T.DIG_FEVER_SPEED
		v = minf(v, T.DIG_SPEED_MOST)
	if taken.has("slow"): v *= float(T.DIG_CARDS.slow.value)
	if sleepy > 0.0: v *= float(T.DIG_PALS.lupa_sleep.speed)
	return v


func hit_r() -> float:
	return T.DIG_HIT * (float(T.DIG_CARDS.slim.value) if taken.has("slim") else 1.0)


func mult() -> int:
	return 2 if fever_left > 0.0 or quick > 0.0 else 1


func breaking() -> bool:
	return smash > 0.0 or star > 0.0 or safe > 0.0


func steered() -> bool:
	return star > 0.0 or count > 0.0


func hold() -> void :
	if end < 0.0: count = T.DIG_COUNT


func tough() -> bool:
	return breaking() or guard or shield > 0


func fever_time() -> float:
	return T.DIG_FEVER_TIME + (float(T.DIG_CARDS.fever.value) if taken.has("fever") else 0.0)



static func gap_at(r: int) -> float:
	if r >= T.DIG_HARD_FROM: return lerpf(T.DIG_GAP[1], T.DIG_HARD_GAP, clampf(float(r - T.DIG_HARD_FROM) / T.DIG_HARD_GAP_AT, 0.0, 1.0))
	return lerpf(T.DIG_GAP[0], T.DIG_GAP[1], clampf(float(r) / T.DIG_GAP_AT, 0.0, 1.0))



static func rock_k(r: int) -> float:
	if r < T.DIG_CLEAR: return 0.0
	var most = T.DIG_LAP_MOST
	if r >= T.DIG_HARD_FROM: most = minf(most + T.DIG_HARD_ROCK * floorf(float(r - T.DIG_HARD_FROM) / 100.0 + 1.0), T.DIG_HARD_ROCK_MOST)
	return clampf(float(r - T.DIG_CLEAR + 1) / T.DIG_WARM, 0.0, 1.0) * minf(1.0 + T.DIG_LAP_MORE * lap_of(r), most)


func cell(c: int, r: int) -> int:
	if c < 0 or c >= T.DIG_COLS: return ROCK
	if r < first: return HOLE
	ensure(r)
	return rows[r - first][c]

func _put(c: int, r: int, kind: int) -> void :
	rows[r - first][c] = kind


func ensure(r: int) -> void :
	while made <= r: _make_chunk()



func _plan(to: int) -> void :
	while path.size() <= to:
		if path.is_empty():
			path.append(T.DIG_COLS / 2)
			path_dir = 1 if rng.randf() < 0.5 else -1
			path_run = rng.randi_range(2, T.DIG_PATH_RUN[1])
			continue
		var r = path.size()
		if in_room(r) and in_room(r - 1):
			path.append(T.DIG_COLS / 2)
			path_dir = 1 if rng.randf() < 0.5 else -1
			path_run = rng.randi_range(2, T.DIG_PATH_RUN[1])
			continue
		var c: int = path.back()
		var want = - path_dir if path_run <= 0 else path_dir
		if c + want < T.DIG_PATH_COLS[0] or c + want > T.DIG_PATH_COLS[1]: want = - want
		if want != path_dir: path_run = rng.randi_range(T.DIG_PATH_RUN[0], T.DIG_PATH_RUN[1])
		path_dir = want
		path.append(c + want)
		path_run -= 1


func _leg(r: int) -> Array:
	if r < 0:
		var from = path[0] - (path[1] - path[0])
		return [Vector2(center(from), - T.DIG_START_UP), Vector2(center(path[0]), center(0))]
	return [Vector2(center(path[r]), center(r)), Vector2(center(path[r + 1]), center(r + 1))]


static func _leg_reach(a: Vector2, b: Vector2, c: int, r: int) -> float:
	var box = Rect2(c * T.DIG_CELL, r * T.DIG_CELL, T.DIG_CELL, T.DIG_CELL)
	var best = INF
	for i in range(17):
		var p = a.lerp(b, i / 16.0)
		best = minf(best, Vector2(maxf(maxf(box.position.x - p.x, p.x - box.end.x), 0.0), maxf(maxf(box.position.y - p.y, p.y - box.end.y), 0.0)).length())
	return best


func _make_chunk() -> void :
	var r0 = made
	var r1 = made + CHUNK
	_plan(r1 + 2)

	var safe_cells: = {}
	for r in range(r0 - 2, r1 + 2):
		if r < -1: continue
		var leg = _leg(r)
		var reach = T.DIG_HIT + gap_at(maxi(r, 0)) + 4.0
		var mid = int(path[maxi(r, 0)])
		for rr in range(maxi(r - 1, r0), mini(r + 3, r1)):
			for c in range(maxi(mid - 3, 1), mini(mid + 4, T.DIG_COLS - 1)):
				if not safe_cells.has(key(c, rr)) and _leg_reach(leg[0], leg[1], c, rr) <= reach: safe_cells[key(c, rr)] = true
	var grid: = {}
	for r in range(r0, r1):
		var line = PackedByteArray()
		line.resize(T.DIG_COLS)
		line.fill(HOLE if in_room(r) else SOIL)
		line[0] = ROCK
		line[T.DIG_COLS - 1] = ROCK
		grid[r] = line

	for r in range(r0 + 1, r1 - 1):
		var layer: Dictionary = T.DIG_LAYERS[layer_of(r)]
		if plain or not layer.has("roro") or in_room(r - 1) or in_room(r) or in_room(r + 1) or in_bonanza(r): continue
		if next_roro < r - T.DIG_LAYER: next_roro = r + rng.randi_range(2, layer.roro[1])
		if r < next_roro: continue
		next_roro = r + rng.randi_range(layer.roro[0], layer.roro[1])
		_burrow(grid[r], r)

	for r in range(maxi(r0, 2), r1):
		if plain or in_room(r): continue
		if in_bonanza(r):
			for c in range(1, T.DIG_COLS - 1):
				if rng.randf() >= T.DIG_BONANZA: continue
				grid[r][c] = GEM
				gems[key(c, r)] = _gem_tier(r)
			continue
		if rng.randf() >= T.DIG_GEM: continue
		var c = _beside(grid, r, safe_cells)
		if c < 0: continue
		grid[r][c] = GEM
		gems[key(c, r)] = _gem_tier(r)

	for r in range(maxi(r0, 2), r1):
		if plain or in_room(r) or in_bonanza(r): continue
		var roll = rng.randf()
		var pal_share = T.DIG_PAL * (float(T.DIG_CARDS.pals.value) if taken.has("pals") else 1.0) if r >= T.DIG_PAL_FROM else 0.0
		var rare = roll >= pal_share and r >= T.DIG_RARE_FROM and roll < pal_share + T.DIG_RARE
		var shoot = roll >= pal_share + T.DIG_RARE and r >= T.DIG_STAR_FROM and roll < pal_share + T.DIG_RARE + T.DIG_STAR
		if roll >= pal_share and not rare and not shoot: continue
		var c = _beside(grid, r, safe_cells)
		if c < 0: continue
		grid[r][c] = PAL
		var kinds = T.DIG_PALS.keys().filter( func(id): return not T.DIG_PALS[id].get("rarest", false))
		if rare: pals[key(c, r)] = {"id": rare_looks()[rng.randi() % rare_looks().size()], "rare": true}
		elif shoot: pals[key(c, r)] = {"id": "look_star", "rare": false}
		else: pals[key(c, r)] = {"id": kinds[rng.randi() % kinds.size()], "rare": false}

	for r in range(r0, r1):
		var layer: Dictionary = T.DIG_LAYERS[layer_of(r)]
		var k = rock_k(r)
		if k <= 0.0 or in_room(r) or in_bonanza(r): continue
		for c in range(1, T.DIG_COLS - 1):
			if safe_cells.has(key(c, r)) or grid[r][c] != SOIL: continue
			var roll = rng.randf()
			if roll < float(layer.clump) * k:
				var shape: Array = CLUMPS[rng.randi() % CLUMPS.size()]
				var put = 0
				for s in shape:
					var cc = c + int(s[0])
					var rr = r + int(s[1])
					if rr >= r1 or cc > T.DIG_COLS - 2 or safe_cells.has(key(cc, rr)) or grid[rr][cc] != SOIL or in_bonanza(rr): continue
					grid[rr][cc] = ROCK
					put += 1
				if shape.size() == 4 and put == 4:
					looks[key(c, r)] = 3
					for s in shape.slice(1): looks[key(c + int(s[0]), r + int(s[1]))] = -1
			elif roll < (float(layer.clump) + float(layer.rock)) * k: grid[r][c] = ROCK
	for r in range(r0, r1): rows.append(grid[r])
	made = r1


func _beside(grid: Dictionary, r: int, safe_cells: Dictionary) -> int:
	var side = 1 if rng.randf() < 0.5 else -1
	var off = rng.randi_range(1, 2)
	var c = int(path[r]) + side * off
	if c < 1 or c > T.DIG_COLS - 2: c = int(path[r]) - side * off
	if c < 1 or c > T.DIG_COLS - 2 or grid[r][c] != SOIL: return -1
	for between in range(mini(c, int(path[r])), maxi(c, int(path[r])) + 1): safe_cells[key(between, r)] = true
	return c


static func rare_looks() -> Array:
	return T.RARE_LOOKS.filter( func(id): return not T.DIG_PALS.has(id))


func _burrow(line: PackedByteArray, r: int) -> void :
	var p: = int(path[r])
	var left = [1, p - T.DIG_RORO_AWAY]
	var right = [p + T.DIG_RORO_AWAY, T.DIG_COLS - 2]
	var wl = left[1] - left[0] + 1
	var wr = right[1] - right[0] + 1
	var space: Array = left if wl > wr or (wl == wr and rng.randf() < 0.5) else right
	var wide = space[1] - space[0] + 1
	if wide < 2: return
	var n = rng.randi_range(2, mini(T.DIG_RORO_RUN, wide))
	var c0 = space[0] + rng.randi_range(0, wide - n)
	for c in range(c0, c0 + n): line[c] = HOLE
	var lo = center(c0)
	var hi = center(c0 + n - 1)
	roros.append({"row": r, "x": rng.randf_range(lo, hi), "lo": lo, "hi": hi, "dir": 1 if rng.randf() < 0.5 else -1, 
		"speed": rng.randf_range(T.DIG_RORO_SPEED[0], T.DIG_RORO_SPEED[1])})


func _gem_tier(r: int) -> int:
	var sum = 0.0
	for g in T.DIG_GEMS:
		if r >= g.from: sum += g.share
	var roll = rng.randf() * sum
	for i in range(T.DIG_GEMS.size()):
		if r < T.DIG_GEMS[i].from: continue
		roll -= T.DIG_GEMS[i].share
		if roll < 0.0: return i
	return 0


func rock_look(c: int, r: int) -> int:
	return int(looks.get(key(c, r), (c * 7 + r * 13) % 3))


func flip() -> bool:
	if end >= 0.0 or stun >= 0.0 or not room.is_empty() or not offer.is_empty() or steered(): return false
	dir = - dir
	flips += 1
	trail.append(Vector2(x, y))
	news.append({"kind": "flip"})
	return true


func path_x(at: float) -> float:
	var r = int(floorf(at / T.DIG_CELL - 0.5))
	if r < 0:
		var leg = _leg(-1)
		return lerpf(leg[0].x, leg[1].x, clampf((at - leg[0].y) / (leg[1].y - leg[0].y), 0.0, 1.0))
	_plan(r + 1)
	return lerpf(center(path[r]), center(path[r + 1]), (at - center(r)) / T.DIG_CELL)



func want_dir(ahead: float = 6.0) -> int:
	var to = path_x(y + ahead)
	return 1 if absf(x + ahead - to) <= absf(x - ahead - to) else -1

func step(dt: float) -> void :
	if end >= 0.0:
		end += dt
		return
	if stun >= 0.0:
		stun += dt
		return
	if not offer.is_empty(): return
	if count > 0.0:
		count = maxf(0.0, count - dt)
		return
	played += dt
	if wake > 0.0:
		wake = maxf(0.0, wake - dt)
		return
	for o in roros:
		o.x += o.dir * o.speed * dt
		if o.x >= o.hi:
			o.x = o.hi
			o.dir = -1
		elif o.x <= o.lo:
			o.x = o.lo
			o.dir = 1
	if not room.is_empty(): _room_step(dt)
	else:
		climb += dt
		_tick(dt)

		var v = speed()
		var n = maxi(1, ceili(v * dt / T.DIG_STEP_MOST))
		for i in range(n):
			y += v * dt / n
			x += dir * v * dt / n
			_touch()
			if end >= 0.0 or stun >= 0.0: return
			if y >= room_next * T.DIG_CELL - T.DIG_ROOM_IN:
				_room_enter()
				break
	var now = int(floorf(maxf(0.0, y) / T.DIG_CELL))
	if now > depth:
		for r in range(depth + 1, now + 1):
			row_points += T.DIG_ROW_POINTS * mult()

			if r % T.DIG_LAYER == 0 and not in_room(r): news.append({"kind": "layer", "n": layer_of(r), "lap": lap_of(r), "depth": r})
		depth = now
	score = row_points + gem_points + rock_points

	while depth - first > KEEP:
		for c in range(T.DIG_COLS):
			gems.erase(key(c, first))
			looks.erase(key(c, first))
			pals.erase(key(c, first))
		rows.pop_front()
		first += 1
	roros = roros.filter( func(o): return o.row >= first)
	while trail.size() > 2 and trail[1].y < first * T.DIG_CELL: trail.pop_front()


func _tick(dt: float) -> void :
	safe = maxf(0.0, safe - dt)
	if smash > 0.0:
		smash = maxf(0.0, smash - dt)
		if smash <= 0.0:
			safe = maxf(safe, T.DIG_SAFE)
			news.append({"kind": "unform", "id": "lupa_strong"})
	if fever_left > 0.0: fever_left = maxf(0.0, fever_left - dt)
	if star > 0.0:
		star = maxf(0.0, star - dt)
		if star <= 0.0:
			safe = maxf(safe, T.DIG_SAFE)
			news.append({"kind": "unform", "id": "look_star"})
	if not breaking(): chain = 0
	if sleepy > 0.0:
		sleepy = maxf(0.0, sleepy - dt)
		if sleepy <= 0.0: news.append({"kind": "unform", "id": "lupa_sleep"})
	if quick > 0.0:
		quick = maxf(0.0, quick - dt)
		if quick <= 0.0: news.append({"kind": "unform", "id": "lupa_weak"})
	if link > 0.0:
		link = maxf(0.0, link - dt)
		if link <= 0.0: fever_n = 0


func _touch() -> void :
	var c0 = int(floorf((x - T.DIG_REACH) / T.DIG_CELL))
	var c1 = int(floorf((x + T.DIG_REACH) / T.DIG_CELL))
	var r0 = maxi(int(floorf((y - T.DIG_REACH) / T.DIG_CELL)), 0)
	var r1 = int(floorf((y + T.DIG_REACH) / T.DIG_CELL))
	if r1 < 0: return
	ensure(r1)
	var body = hit_r()
	for r in range(r0, r1 + 1):
		for c in range(c0, c1 + 1):
			if cell(c, r) == ROCK and _reach(c, r, T.DIG_ROCK_INSET) < body:
				if not _block("wall" if c <= 0 or c >= T.DIG_COLS - 1 else "rock", Vector2i(c, r), {}): return
	for o in roros.duplicate():
		if Vector2(o.x - x, center(o.row) - y).length() < body + T.DIG_RORO_HIT:
			if not _block("roro", Vector2i(int(floorf(o.x / T.DIG_CELL)), o.row), o): return
	for r in range(r0, r1 + 1):
		for c in range(maxi(c0, 0), mini(c1, T.DIG_COLS - 1) + 1):
			var kind = cell(c, r)
			if (kind != SOIL and kind != GEM and kind != PAL) or _reach(c, r, 0.0) >= T.DIG_REACH: continue
			_put(c, r, HOLE)
			if kind == SOIL: news.append({"kind": "dig", "c": c, "r": r})
			elif kind == GEM: _take_gem(c, r, false)
			else: _take_pal(c, r)
	if not taken.has("magnet"): return
	var far = float(T.DIG_CARDS.magnet.value)
	var n = int(ceilf(far / T.DIG_CELL))
	var row = int(floorf(y / T.DIG_CELL))
	for r in range(maxi(row - n, maxi(first, 0)), row + n + 1):
		for c in range(1, T.DIG_COLS - 1):
			if cell(c, r) != GEM or Vector2(center(c) - x, center(r) - y).length() > far: continue
			_put(c, r, SOIL)
			_take_gem(c, r, true)



func _block(cause: String, at: Vector2i, roro: Dictionary) -> bool:

	if not breaking():
		if not guard and (shield <= 0 or cause != "rock"):
			_end(cause, at)
			return false
		safe = maxf(safe, T.DIG_GUARD_SAFE if guard else T.DIG_SAFE)
		if guard:
			guard = false
			news.append({"kind": "guard", "c": at.x, "r": at.y, "left": shield, "form": true})
			news.append({"kind": "unform", "id": "lupa_guard"})
		else:
			shield -= 1
			news.append({"kind": "guard", "c": at.x, "r": at.y, "left": shield, "form": false})
	_clear(cause, at, roro, true)
	return true



func _clear(cause: String, at: Vector2i, roro: Dictionary, pay: bool = false) -> void :
	if cause == "wall":
		var inward = 1 if at.x <= 0 else -1
		if dir == inward: return
		dir = inward
		trail.append(Vector2(x, y))
		news.append({"kind": "bounce"})
	elif cause == "roro":
		roros.erase(roro)
		news.append({"kind": "shoo", "x": roro.x, "r": roro.row, "points": _smash_points(T.DIG_RORO_TIMES) if pay else 0, "chain": chain})
	else: _break(at.x, at.y, pay)


func _smash_points(times: int) -> int:
	chain += 1
	var points = int(roundf(T.DIG_ROCK_POINTS * times * (1.0 + T.DIG_CHAIN_STEP * (chain - 1)))) * mult()
	rock_points += points
	return points


func _break(c: int, r: int, pay: bool = false) -> void :
	if r < first or c <= 0 or c >= T.DIG_COLS - 1 or cell(c, r) != ROCK: return
	_put(c, r, HOLE)
	if looks.has(key(c, r)):
		for from in [[0, 0], [-1, 0], [0, -1], [-1, -1]]:
			var oc = c + int(from[0])
			var orow = r + int(from[1])
			if int(looks.get(key(oc, orow), 0)) != 3: continue
			for s in CLUMPS[0]: looks.erase(key(oc + int(s[0]), orow + int(s[1])))
			break
	broke += 1
	news.append({"kind": "crack", "c": c, "r": r, "points": _smash_points(1) if pay else 0, "chain": chain})


func _take_gem(c: int, r: int, pulled: bool) -> void :
	var tier = int(gems.get(key(c, r), 0))
	gems.erase(key(c, r))
	got[tier] += 1
	var points = int(T.DIG_GEMS[tier].points) * mult()
	gem_points += points
	news.append({"kind": "gem", "c": c, "r": r, "tier": tier, "points": points, "pull": pulled})
	if fever_left > 0.0: return
	fever_n += 1
	link = T.DIG_FEVER_LINK
	if fever_n < T.DIG_FEVER_NEED: return
	fever_n = 0
	link = 0.0
	fever_left = fever_time()
	fevers += 1
	news.append({"kind": "fever"})


func _take_pal(c: int, r: int) -> void :
	var p: Dictionary = pals.get(key(c, r), {})
	pals.erase(key(c, r))
	if p.is_empty(): return
	if p.rare:
		rares += 1
		bonus += T.DIG_RARE_UNITS
		news.append({"kind": "rare", "c": c, "r": r, "id": p.id})
		return
	saved += 1

	if star > 0.0 and p.id != "look_star":
		news.append({"kind": "pal", "c": c, "r": r, "id": p.id, "was": form(), "kept": true})
		return
	news.append({"kind": "pal", "c": c, "r": r, "id": p.id, "was": become(p.id)})



func become(id: String) -> String:
	var was = form()
	if smash > 0.0 or star > 0.0: safe = maxf(safe, T.DIG_SAFE)
	guard = false
	smash = 0.0
	star = 0.0
	sleepy = 0.0
	quick = 0.0
	match id:
		"lupa_guard": guard = true
		"lupa_strong": smash = float(T.DIG_PALS.lupa_strong.time)
		"lupa_sleep": sleepy = float(T.DIG_PALS.lupa_sleep.time)
		"lupa_weak": quick = float(T.DIG_PALS.lupa_weak.time)
		"look_star": star = float(T.DIG_PALS.look_star.time)
	return was


func form() -> String:
	if star > 0.0: return "look_star"
	if guard: return "lupa_guard"
	if smash > 0.0: return "lupa_strong"
	if sleepy > 0.0: return "lupa_sleep"
	if quick > 0.0: return "lupa_weak"
	return ""

func form_left() -> float:
	if star > 0.0: return star
	if guard: return INF
	return maxf(smash, maxf(sleepy, quick))

func form_time() -> float:
	var id = form()
	if id == "" or guard: return INF
	return float(T.DIG_PALS[id].time)


func _room_enter() -> void :
	var top = room_next
	room = {"row": top, "phase": "drop", "t": 0.0, "from": Vector2(x, y), 
		"to": Vector2(center(T.DIG_COLS / 2), (top + T.DIG_ROOM_ROWS) * T.DIG_CELL - T.DIG_ROOM_STAND)}
	trail.append(Vector2(x, y))
	news.append({"kind": "room_in", "depth": top})


func _room_step(dt: float) -> void :
	room.t += dt
	if room.phase == "drop":
		var k = clampf(room.t / T.DIG_ROOM_DROP, 0.0, 1.0)
		x = lerpf(room.from.x, room.to.x, k)
		y = lerpf(room.from.y, room.to.y, k * k)
		if k < 1.0: return
		room.phase = "greet"
		room.t = 0.0
		rooms += 1
		bonus += T.DIG_ROOM_UNITS
		news.append({"kind": "room", "n": rooms, "depth": room.row})
	elif room.phase == "greet":
		if room.t < T.DIG_CARD_WAIT: return
		room.phase = "leave"
		room.t = 0.0
		if cards_on: _offer_cards()
	elif room.t >= T.DIG_ROOM_LEAVE: _room_leave()


func _room_leave() -> void :
	var top: int = room.row
	var last = top + T.DIG_ROOM_ROWS - 1
	room = {}
	room_next = room_below(top)
	_plan(last + 1)
	dir = int(path[last + 1]) - int(path[last])
	trail.append(Vector2(x, y))
	news.append({"kind": "layer", "n": layer_of(top), "lap": lap_of(top), "depth": top})


func _offer_cards() -> void :
	var pool = T.DIG_CARDS.keys().filter(card_open)
	offer = []
	while offer.size() < T.DIG_CARD_SHOW and not pool.is_empty():
		offer.append(pool.pop_at(rng.randi() % pool.size()))
	if not offer.is_empty(): news.append({"kind": "offer"})

func card_open(id: String) -> bool:
	return not (T.DIG_CARDS[id].get("once", false) and taken.has(id))


func choose(i: int) -> String:
	if i < 0 or i >= offer.size(): return ""
	var id: String = offer[i]
	offer = []
	taken[id] = int(taken.get(id, 0)) + 1
	if id == "hard": shield = mini(shield + int(T.DIG_CARDS.hard.value), T.DIG_SHIELD_MOST)
	news.append({"kind": "card", "id": id})
	return id


func badges() -> Array:
	return T.DIG_CARDS.keys().filter( func(id): return T.DIG_CARDS[id].get("once", false) and taken.has(id))


func boosts() -> Array:
	return [[T.DIG_CARDS.hard.pic, shield]] if shield > 0 else []


func _reach(c: int, r: int, inset: float) -> float:
	var lo = Vector2(c, r) * T.DIG_CELL + Vector2(inset, inset)
	var hi = Vector2(c + 1, r + 1) * T.DIG_CELL - Vector2(inset, inset)
	return Vector2(maxf(maxf(lo.x - x, x - hi.x), 0.0), maxf(maxf(lo.y - y, y - hi.y), 0.0)).length()


func _end(cause: String, at: Vector2i) -> void :
	why = cause
	bonk = at
	var ask = revive_on and revived < revives
	if ask: stun = 0.0
	else: end = 0.0
	news.append({"kind": "bonk", "c": at.x, "r": at.y, "why": cause, "ask": ask})


func down() -> bool:
	return end < 0.0 and stun >= 0.0


func revive() -> bool:
	if not down(): return false
	stun = -1.0
	revived += 1
	count = T.DIG_COUNT
	safe = maxf(safe, T.DIG_WAKE_SAFE)
	if why == "roro":
		var body = hit_r() + T.DIG_RORO_HIT
		for o in roros.filter( func(q): return Vector2(q.x - x, center(q.row) - y).length() < body + 8.0): _clear("roro", bonk, o)
	else: _clear(why, bonk, {})
	news.append({"kind": "revive"})
	return true


func quit() -> bool:
	if end >= 0.0: return false
	stun = -1.0
	offer = []
	why = "quit"
	end = 0.0
	return true


func give_up() -> bool:
	if not down(): return false
	stun = -1.0
	end = 0.0
	news.append({"kind": "over"})
	return true


func gem_count() -> int:
	var sum = 0
	for n in got: sum += int(n)
	return sum


func units() -> int:
	return mini(score / T.DIG_UNIT_POINTS + bonus, unit_most())


func unit_most() -> int:
	return T.DIG_UNIT_FREE + int(played / 60.0 * T.DIG_UNIT_RATE)
