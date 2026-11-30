extends RefCounted











const T = preload("res://scripts/tuning.gd")
const GogumaTrip = preload("res://scripts/goguma_trip.gd")
const Lang = preload("res://scripts/lang.gd")
const DIR: = "res://assets/launch/"
const LEFT = HORIZONTAL_ALIGNMENT_LEFT

const LINES = ["미니루뺘", "월드!"]
static func title_lines() -> Array:
	if Lang.now == "zh": return ["迷你露帕", "世界！"]
	if Lang.now == "ja": return LINES
	if Lang.now == "en": return LINES
	return LINES
const TAG = "고구마를 주고, 루뺘를 키우자!"
const NOTE = "명조 팬게임 · 비공식"

const FILLS = [Color("f7c531"), Color("e2607f")]
const BAND = Color("c9506f")
const DARK = Color("4a2c2a")
const CREAM = Color("fff6e4")
const TAG_TEXT = Color("fff1d6")

const BIG: = 172.0
const LINE_K: = 0.9
const TITLE_WIDE: = 604.0

const INK_TOP: = 0.807
const INK_FOOT: = 0.042
const EMBOLDEN: = 0.4
const GAP: = 0.06
const EDGE: = 0.05
const LEAD: = 0.02
const BOB: = 0.035
const LEAN = [0.05, -0.04]
const SWAY: = 0.02
const TILT: = -0.025

const RIM: = 3.75
const RIM_CREAM: = 3.5
const OUTLINE_REACH: = 4.0

const RIBBON_SIDE: = 110.0

const TITLE_DOWN: = 40.0

const TITLE_SPARE: = 0.16

const RIBBON_PAD: = -20.0
const RIBBON_BAND = Vector2(8.0, 84.0)
const RIBBON_HIGH: = 92.0
const TAG_FONT: = 27

const HILL_CREST: = 40.0
const HILL_HIGH: = 192.0
const HILL_FLAT: = 0.86

const BREATH: = 0.02
const GONE_TIME: = 0.25

const POKE_TIME: = 0.6
const POKE_HIGH: = 46.0






const DOOR_TAPS: = 20
const DOOR_TAPS_AGAIN: = 10
const LIFT_TIME: = 0.35

const LIFT_CLEAR: = 0.08

static var _held: Dictionary = {}
static var _face: FontVariation

static var _pokes: Dictionary = {}

static var taps: = 0

static var need: = DOOR_TAPS
static var _lift_from: = Vector2.ZERO
static var door_held: = false




static func pic(name: String) -> Texture2D:
	if not _held.has(name):
		var p = DIR + name + ".png"
		_held[name] = load(p) if ResourceLoader.exists(p) else null
	return _held[name]


static func art(path: String, wide: float) -> Texture2D:
	var px = int(ceilf(wide * 1.5 / 16.0)) * 16
	var key = "%s@%d" % [path, px]
	if not _held.has(key):
		var src: Texture2D = load("res://assets/%s.png" % path)
		if src == null or src.get_width() <= px * 1.3: _held[key] = src
		else:
			var img: Image = src.get_image()
			if img.is_compressed(): img.decompress()
			img.clear_mipmaps()
			img.convert(Image.FORMAT_RGBA8)
			img.fix_alpha_edges()
			img.resize(px, maxi(1, int(round(px * float(src.get_height()) / src.get_width()))), Image.INTERPOLATE_LANCZOS)
			_held[key] = ImageTexture.create_from_image(img)
	return _held[key]

static func _xf(m, p: Vector2, r: float = 0.0, s: Vector2 = Vector2.ONE) -> void :
	_cv(m).draw_set_transform_matrix(_base_of(m) * Transform2D(r, s, 0.0, p))

static func _off(m) -> void :
	_cv(m).draw_set_transform_matrix(_base_of(m))


static func _base_of(m) -> Transform2D:
	return m.draw_base if _c == null else Transform2D.IDENTITY


static func _put(m, tex: Texture2D, at: Vector2, wide: float, hold: Vector2 = Vector2(0.5, 1.0), turn: float = 0.0, tint: Color = Color.WHITE, flip: bool = false, 
		squash: Vector2 = Vector2.ONE) -> void :
	if tex == null: return
	var size = Vector2(wide, wide * tex.get_height() / tex.get_width())
	_xf(m, at, turn, Vector2(-1.0 if flip else 1.0, 1.0) * squash)
	_cv(m).draw_texture_rect(tex, Rect2( - size * hold, size), false, tint)
	_off(m)


static func _lup(m, name: String, at: Vector2, wide: float, hold: Vector2 = Vector2(0.5, 1.0), turn: float = 0.0, flip: bool = false, squash: Vector2 = Vector2.ONE) -> void :
	_put(m, art("sprites/" + name, wide), at, wide, hold, turn, Color.WHITE, flip, squash)


static func _h(a: float, b: float) -> float:
	return fposmod(sin(a * 127.1 + b * 311.7) * 43758.5453, 1.0)

static func _now() -> float:
	return Time.get_ticks_msec() / 1000.0


static func backs(m) -> bool:
	return m.title and m.jar == null and m.tower == null and m.cling == null


static func shown(m) -> float:
	if not backs(m) or m.dig != null or m.games_open: return 0.0
	if m.launch: return 1.0
	if m.launch_out >= 0.0: return clampf(1.0 - (m.LAUNCH_OUT_TIME - m.launch_out) / GONE_TIME, 0.0, 1.0)
	return clampf(1.0 - m.launch_in / GONE_TIME, 0.0, 1.0)


static func breath() -> float:
	return 1.0 + BREATH * sin(_now() * 3.0)




static func lay(m) -> Dictionary:
	var cx: float = m.col_x()
	var gy: float = m.ground_y()
	var room = gy - T.HUD_TOP
	var spare = maxf(0.0, room - 924.0)
	var big = BIG * clampf(1.0 + minf(0.0, room - 924.0) / 924.0 * 1.2, 0.84, 1.0)
	var face = _title_face()
	var s0 = big * LINE_K
	var wide0 = 0.0
	for i in range(title_lines()[0].length()): wide0 += face.get_string_size(title_lines()[0][i], LEFT, -1, int(s0)).x
	wide0 += big * GAP * (title_lines()[0].length() - 1)
	if wide0 > TITLE_WIDE: big *= TITLE_WIDE / wide0
	s0 = big * LINE_K
	var zoom = 0.6 * big / 150.0
	var outer = (RIM + RIM_CREAM) * zoom
	var edge = big * EDGE


	var top = T.HUD_TOP + 38.0 + TITLE_DOWN + spare * 0.22
	var drop = spare * TITLE_SPARE
	top += drop
	var base0 = top + outer + s0 * INK_TOP
	var base1 = base0 + s0 * INK_FOOT + edge + outer * 2.0 + big * LEAD + big * INK_TOP
	var foot = base1 + big * INK_FOOT + edge + outer
	var tag = Vector2(cx + T.COLUMN_W * 0.5, foot + 6.0 + RIBBON_HIGH * 0.38)
	var stage_top = foot + 6.0 + RIBBON_HIGH * 0.8 - drop
	return {"cx": cx, "gy": gy, "mid": cx + T.COLUMN_W * 0.5, "big": big, "top": top, "bases": [base0, base1], "foot": foot, "tag": tag, "spare": spare, 
		"stage_top": stage_top, "hero": Vector2(cx + T.COLUMN_W * 0.5, lerpf(stage_top, gy, 0.5 - 0.07 * clampf(spare / 320.0, 0.0, 1.0)) + 8.0), 
		"button": Rect2(cx + 170.0, gy + 104.0, T.COLUMN_W - 340.0, 118.0)}


static func spot(m) -> Vector2:
	return lay(m).hero


const HERO_WIDE: = 520.0
const HERO_TALL: = 0.72
static func scale(m) -> float:
	var l = lay(m)
	var r: Rect2 = m.my_rect()
	return clampf(minf(HERO_WIDE / r.size.x, (l.gy - l.stage_top) * HERO_TALL / r.size.y), 0.45, 1.7)



static func _grain(m, size: Vector2, gy: float) -> void :
	var gx = 0.0
	while gx < size.x:
		var y = 0.0
		while y < gy:
			_cv(m).draw_texture_rect(m.art.sky_grain, Rect2(gx, y, 256.0, 256.0), false, Color(1.0, 1.0, 1.0, 0.045))
			y += 256.0
		gx += 256.0


static func _hy(m, x: float, h: Array) -> float:
	var u = (x - m.col_x()) / T.COLUMN_W
	var y = h[0] - h[1] * (0.5 + 0.32 * sin(u * TAU * h[2] + h[3]) + 0.18 * sin(u * TAU * h[2] * 2.3 + h[3] * 1.7))
	if h.size() > 4:
		for k in h[4]: y -= k[1] * exp( - pow((u - k[0]) / k[2], 2.0))
	return y


static func _hill(m, size: Vector2, h: Array, zoom: float, tint: Color, low: Color) -> void :
	var tex = pic("hill")
	if tex == null: return
	tint = m.field_tint(tint)
	low = m.field_tint(low)
	var tile = tex.get_width() * zoom
	var x0 = fposmod(m.col_x() - h[3] * 97.0, tile) - tile
	var steps = 16
	while x0 < size.x:
		var points = PackedVector2Array()
		var uvs = PackedVector2Array()
		for j in range(steps + 1):
			var x = x0 + tile * j / steps
			points.append(Vector2(x, _hy(m, x, h) - HILL_CREST * zoom))
			uvs.append(Vector2(float(j) / steps, 0.0))
		for j in range(steps, -1, -1):
			var x = x0 + tile * j / steps
			points.append(Vector2(x, _hy(m, x, h) + (HILL_HIGH - HILL_CREST) * zoom))
			uvs.append(Vector2(float(j) / steps, 1.0))
		_cv(m).draw_polygon(points, PackedColorArray([tint]), uvs, tex)
		x0 += tile
	var flat = Color(tint.r * HILL_FLAT, tint.g * HILL_FLAT, tint.b * HILL_FLAT)
	var n = 40
	var under = (HILL_HIGH - HILL_CREST - 3.0) * zoom
	for j in range(n):
		var xa = size.x * j / n
		var xb = size.x * (j + 1) / n + 0.5
		_cv(m).draw_polygon(PackedVector2Array([Vector2(xa, _hy(m, xa, h) + under), Vector2(xb, _hy(m, xb, h) + under), Vector2(xb, size.y), Vector2(xa, size.y)]), 
			PackedColorArray([flat, flat, low, low]))


static func _mist(m, size: Vector2, y0: float, y1: float, a: float) -> void :
	var c: Color = m.sky_colors()[1].lerp(Color.WHITE, 0.3 * (1.0 - m.sky_mood()[1]))
	var y2 = y1 + (y1 - y0) * 0.6
	_cv(m).draw_polygon(PackedVector2Array([Vector2(0.0, y0), Vector2(size.x, y0), Vector2(size.x, y1), Vector2(0.0, y1)]), 
		PackedColorArray([Color(c, 0.0), Color(c, 0.0), Color(c, a), Color(c, a)]))
	_cv(m).draw_polygon(PackedVector2Array([Vector2(0.0, y1), Vector2(size.x, y1), Vector2(size.x, y2), Vector2(0.0, y2)]), 
		PackedColorArray([Color(c, a), Color(c, a), Color(c, 0.0), Color(c, 0.0)]))


static func _on_hill(m, name: String, h: Array, u: float, wide: float, sink: float = 4.0, flip: bool = false, hold_y: float = 1.0) -> void :
	var x = m.col_x() + u * T.COLUMN_W
	_put(m, pic(name), Vector2(x, _hy(m, x, h) + sink), wide, Vector2(0.5, hold_y), 0.0, m.field_tint(Color.WHITE), flip)


const FLOCK = [[0.0, 0.0, 1.0], [-30.0, -13.0, 0.9], [-35.0, 15.0, 0.92], [-62.0, -25.0, 0.8], [-70.0, 31.0, 0.84]]
static func _birds(m, y: float, now: float, from: float = 0.62) -> void :
	var wing = pic("wing")
	var body = pic("bird")
	if wing == null or body == null: return
	var along = fposmod(now / 60.0 + from, 1.0)
	var lead = Vector2(m.col_x() + lerpf(-80.0, T.COLUMN_W + 120.0, along), y - 40.0 * along + sin(now * 0.4) * 8.0)
	var ink = Color(0.42, 0.48, 0.6, 0.7 * (1.0 - 0.5 * m.sky_mood()[1]))

	for part in range(2):
		for i in range(FLOCK.size()):
			var s: Array = FLOCK[i]
			var at = lead + Vector2(s[0], s[1]) * 1.15 + Vector2(0.0, sin(now * 1.7 + i * 1.3) * 2.5)
			var beat = sin(now * 6.2 + i * 1.1)
			var reach = 19.0 * float(s[2])
			at.y -= beat * 1.5
			if part == 0:
				for side in [-1.0, 1.0]:
					_xf(m, at, side * (-0.1 - beat * 0.55) - 0.1, Vector2(side * reach / 88.0, reach / 88.0))
					_cv(m).draw_texture_rect(wing, Rect2(-4.0, -24.0, 96.0, 48.0), false, ink)
			else:
				_xf(m, at, -0.1, Vector2.ONE * reach / 34.0)
				_cv(m).draw_texture_rect(body, Rect2(-16.0, -15.0, 32.0, 32.0), false, ink)
	_off(m)



static func _butterfly(m, home: Vector2, i: int, now: float, tint: Color, wide: float = 26.0, part: int = -1) -> void :
	var tex = pic("bfly")
	if tex == null or tint.a <= 0.0: return
	var at = home + Vector2(sin(now * 0.7 + i * 2.3) * 34.0 + sin(now * 1.9 + i) * 9.0, cos(now * 0.9 + i * 1.7) * 20.0 + sin(now * 2.6 + i * 0.6) * 7.0)
	var flap = 0.3 + 0.7 * absf(sin(now * 8.0 + i * 1.9))
	var lean = sin(now * 0.7 + i * 2.3) * 0.3 + 0.2
	var k = wide / 64.0
	if part != 1:
		for side in [-1.0, 1.0]:
			_xf(m, at, lean, Vector2(side * flap * k, k))
			_cv(m).draw_texture_rect(tex, Rect2(-4.0, -32.0, 64.0, 64.0), false, tint)
	if part != 0:
		_xf(m, at, lean)
		_cv(m).draw_line(Vector2(0.0, - wide * 0.2), Vector2(0.0, wide * 0.24), Color(0.36, 0.28, 0.26, 0.85 * tint.a), 2.2, true)
	_off(m)




static func hills(gy: float) -> Array:
	return [[gy - 150.0, 86.0, 1.1, 0.4], [gy - 96.0, 78.0, 0.8, 2.3], [gy - 22.0, 40.0, 0.62, 4.4, [[0.08, 46.0, 0.17], [0.93, 38.0, 0.15]]]]


const ROWS = [0.2, 0.3, 0.5]
const FIELD_DOWN: = 46.0
const RIDGE_TOP: = 56.0
const RIDGE_REACH: = 1.45
const RIDGE_NEAR = Color(0.86, 0.8, 0.78)




static func back(m, size: Vector2, gy: float) -> void :
	var now = _now()
	var quiet: bool = m.gazua_on()
	var keep = _keep_out(m, size, gy)
	var key = [size, gy, m.col_x(), quiet, m.sky_colors(), m.sky_mood(), m.sky_night(), keep, m.gazua.grass_y() if quiet else 0.0]
	_m = m
	_size = size
	_gy = gy
	var fresh = key != _key
	if fresh:
		_key = key
		_plan_plants(m, size, gy, keep)
	if _layers_ready(m):
		for i in range(_layers.size()):
			var l: Node2D = _layers[i]
			l.visible = true
			if l.transform != m.draw_base: l.transform = m.draw_base
			if fresh or not i in STILL: l.queue_redraw()
		_bake_step(m, fresh)
	else:
		for i in range(PARTS): _part(m, i)
	if quiet: return
	var day = 1.0 - m.sky_night()
	var cx: float = m.col_x()
	for part in range(2):
		for bf in [[240.0, -52.0, Color("fff3c4")], [590.0, -60.0, Color("ffd3e0")]]:
			_butterfly(m, Vector2(cx + bf[0], gy + bf[1]), int(bf[0]), now, Color(bf[2], day), BFLY_WIDE, part)

	var petal = pic("petal")
	for i in range(5):
		var t = fposmod(now * (0.03 + 0.02 * _h(i, 1.0)) + _h(i, 2.0), 1.0)
		var at = Vector2(cx - 40.0 + fposmod(_h(i, 3.0) * 800.0 + t * 380.0, 800.0), gy - 470.0 + t * 520.0 + sin(now * 1.4 + i) * 12.0 + _h(i, 4.0) * 120.0)
		_put(m, petal, at, 15.0 + 9.0 * _h(i, 5.0), Vector2(0.5, 0.5), now * (0.8 + _h(i, 6.0)) + i, Color(1.0, 0.86 + 0.12 * _h(i, 7.0), 0.9, 0.9 * sin(t * PI) * day))
	_motes(m, cx, gy, now)


static func off(m) -> void :
	for l in _layers:
		if is_instance_valid(l) and l.get_parent() == m and l.visible: l.visible = false





class Layer extends Node2D:
	var job: Callable
	func _draw() -> void :
		job.call(self)

const PARTS: = 10

const STILL = [1, 3, 5, 7, 9]
static var _layers: Array = []
static var _key: Array = []
static var _m = null
static var _size: = Vector2.ZERO
static var _gy: = 0.0

static var _plants: Array = [[], [], []]

static var _c = null

static func _cv(m):
	return _c if _c != null else m

static func _layers_ready(m) -> bool:
	if _layers.size() == PARTS and is_instance_valid(_layers[0]) and _layers[0].get_parent() == m: return true
	if not _layers.is_empty() and is_instance_valid(_layers[0]) and _layers[0].get_parent() == null: return false
	_layers.clear()
	_bake_at = 0
	_vp = SubViewport.new()
	_vp.name = "LaunchBake"
	_vp.transparent_bg = true
	_vp.disable_3d = true
	_vp.size = Vector2i(2, 2)
	_vp.render_target_update_mode = SubViewport.UPDATE_DISABLED
	_pen = Layer.new()
	_pen.job = func(c):
		if _m == null or not is_instance_valid(_m): return
		_c = c
		_part(_m, BAKE_PART)
		_c = null
	_vp.add_child(_pen)
	m.add_child.call_deferred(_vp)
	for i in range(PARTS):
		var l = Layer.new()
		l.name = "LaunchBack%d" % i
		l.show_behind_parent = true
		var n = i
		l.job = func(c): _run(c, n)
		_layers.append(l)
		m.add_child.call_deferred(l)
	return false

static func _run(c, i: int) -> void :
	if _m == null or not is_instance_valid(_m): return
	_c = c
	if i == BAKE_PART and _bake_at >= BAKE_SHOWN and _bake_ok(): c.draw_texture_rect(_vp.get_texture(), _bake_rect, false)
	else: _part(_m, i)
	_c = null




const BAKE_PART: = 1

const BAKE_SIDE: = 40.0
const BAKE_UP: = 460.0
const BAKE_DOWN: = 34.0

const BAKE_SHOWN: = 3
static var _vp: SubViewport = null
static var _pen: Node2D = null
static var _bake_at: = 0
static var _bake_rect: = Rect2()
static var _premult: CanvasItemMaterial = null

static func _bake_ok() -> bool:
	return _vp != null and is_instance_valid(_vp) and _vp.is_inside_tree()

static func _bake_step(m, fresh: bool) -> void :
	var l: Node2D = _layers[BAKE_PART]
	if fresh or not _bake_ok():
		if _bake_at >= BAKE_SHOWN:
			l.material = null
			l.queue_redraw()
		_bake_at = 0
		if not _bake_ok(): return
		_vp.render_target_update_mode = SubViewport.UPDATE_DISABLED
		return
	if _bake_at >= BAKE_SHOWN: return
	_bake_at += 1
	if _bake_at == 1:

		var xf: Transform2D = m.get_global_transform_with_canvas()
		var s = xf.get_scale().x
		var corner = (xf * Vector2( - BAKE_SIDE, _gy - BAKE_UP)).floor()
		var px = Vector2i(ceili((_size.x + BAKE_SIDE * 2.0) * s), ceili((BAKE_UP + BAKE_DOWN) * s))
		if s <= 0.0 or px.x < 1 or px.y < 1 or px.x > 8192 or px.y > 8192:
			_bake_at = 0
			return
		var at = xf.affine_inverse() * corner
		_bake_rect = Rect2(at, Vector2(px) / s)
		_vp.size = px
		_pen.transform = Transform2D(0.0, Vector2(s, s), 0.0, - at * s)
		_pen.queue_redraw()
	elif _bake_at == 2:
		_vp.render_target_update_mode = SubViewport.UPDATE_ONCE
	else:
		if _premult == null:
			_premult = CanvasItemMaterial.new()
			_premult.blend_mode = CanvasItemMaterial.BLEND_MODE_PREMULT_ALPHA
		l.material = _premult
		l.queue_redraw()


static func _part(m, i: int) -> void :
	var size = _size
	var gy = _gy
	var quiet: bool = m.gazua_on()
	var cx: float = m.col_x()
	var hs = hills(gy)
	var day = 1.0 - m.sky_night()
	match i:
		0:
			m._draw_sky(size, gy, true, _cv(m))
			if not quiet: _birds(m, gy - 380.0, _now())
		1:
			_hill(m, size, hs[0], 0.46, Color("d0e7dd"), Color("c6e2d4"))


			for t in ([[0.48, 30.0]] if quiet else [[0.34, 40.0], [0.39, 30.0], [0.66, 34.0]]): _on_hill(m, "tree_far", hs[0], t[0], t[1], 4.0)
			_mist(m, size, gy - 230.0, gy - 110.0, 0.4)
			for t in ([[0.26, 30.0], [0.74, 46.0]] if quiet else [[0.17, 46.0], [0.78, 54.0], [0.84, 36.0]]): _on_hill(m, "tree_far", hs[1], t[0], t[1], 5.0)
			_hill(m, size, hs[1], 0.66, Color("bfe3b0"), Color("a9d79c"))
			if not quiet:

				var dots = [Color("fffaf0"), Color("f9c7d6"), Color("fbe08a"), Color("cfc2f2")]
				for g in range(8):
					var x = cx + _h(g, 3.0) * T.COLUMN_W
					var home = Vector2(x, _hy(m, x, hs[1]) + 22.0 + _h(g, 5.0) * 30.0)
					for k in range(4 + int(_h(g, 7.0) * 6.0)):
						var at = home + Vector2((_h(g * 13.0 + k, 1.0) - 0.5) * 100.0, (_h(g * 17.0 + k, 2.0) - 0.5) * 14.0)
						_cv(m).draw_circle(at, 1.5 + _h(g * 5.0 + k, 4.0) * 1.5, m.field_tint(dots[int(_h(g * 3.0 + k, 6.0) * 4.0)]), true, -1.0, true)
				_on_hill(m, "flowers_2", hs[1], 0.04, 42.0, 30.0)
				_on_hill(m, "flowers_1", hs[1], 0.56, 36.0, 26.0, true)
			_mist(m, size, gy - 150.0, gy - 60.0, 0.22)
			if not quiet:
				_on_hill(m, "tree_1", hs[2], 0.27, 64.0, 6.0)
				_on_hill(m, "tree_0", hs[2], 0.985, 104.0, 8.0, true)
				_on_hill(m, "bush_1", hs[2], 0.62, 66.0, 10.0)
			_hill(m, size, hs[2], 0.9, Color("a8d98c"), Color("93cc7a"))
			_patch(m, Vector2(cx + 520.0, gy - 26.0), Vector2(200.0, 38.0), Color(1.0, 0.98, 0.7, 0.2 * day))
			_patch(m, Vector2(cx + 150.0, gy - 6.0), Vector2(170.0, 34.0), Color(0.2, 0.45, 0.3, 0.12))
		2:
			if quiet: return
			var green: Color = m.field_tint(Color.WHITE)
			var now = _now()
			for f in [[0.6, -8.0, 0.32, 1], [0.87, -20.0, 0.34, 4]]:
				_put(m, pic("flowers_%d" % f[3]), Vector2(cx + f[0] * T.COLUMN_W, gy + f[1]), 210.0 * f[2], Vector2(0.5, 140.0 / 150.0), sin(now * 1.2 + f[0] * 9.0) * 0.03, green)
		3, 5, 7:
			var row = (i - 3) / 2
			if row == 0:
				_grain(m, size, gy)
				var tint: Color = m.field_tint(Color.WHITE)
				var x = fposmod(m.col_x(), 512.0) - 512.0
				while x < size.x:
					var y = gy + 30.0
					while y < size.y:
						_cv(m).draw_texture_rect(m.art.field_soil, Rect2(x, y, 512.0, 512.0), false, tint)
						y += 512.0
					x += 512.0
			_ridge(m, size, gy, row)
		4, 6, 8:
			var now = _now()
			for p in _plants[(i - 4) / 2]:
				_put(m, p[0], p[1], p[2], p[3], 0.0 if p[6] < 0.0 else sin(now * 1.3 + p[6]) * 0.035, p[4], p[5])
		9:
			var tint: Color = m.field_tint(Color.WHITE)
			var x = fposmod(m.col_x() + 180.0, 512.0) - 512.0
			while x < size.x:
				_cv(m).draw_texture_rect(m.art.field_grass, Rect2(x, gy - 22.0, 512.0, 110.0), false, tint)
				x += 512.0
			if quiet: return
			var clump: Texture2D = m.art.field_clump
			for c in [[226.0, 0.4, 14.0], [664.0, 0.36, 12.0]]:
				_put(m, clump, Vector2(m.col_x() + c[0], gy + c[2] + 10.0), clump.get_width() * c[1], Vector2(0.5, 1.0), 0.0, tint)


const MOTES: = 34
const BFLY_WIDE: = 18.0
static func _motes(m, cx: float, gy: float, now: float) -> void :
	var star: Texture2D = m.art.sky_twinkle
	var stars = []
	var glows = []
	var cores = []
	for i in range(MOTES):
		var t = fposmod(now * (0.012 + 0.01 * _h(i, 31.0)) + _h(i, 32.0), 1.0)
		var at = Vector2(cx + fposmod(_h(i, 33.0) * T.COLUMN_W + sin(now * 0.3 + i) * 18.0, T.COLUMN_W), gy - 40.0 - t * 640.0)
		var glint = pow(maxf(0.0, sin(now * (1.1 + _h(i, 34.0)) + i * 2.3)), 3.0)
		var a = minf(1.0, sin(t * PI) * 1.6) * (0.45 + 0.55 * glint)
		if a <= 0.02: continue
		if star and _h(i, 35.0) < 0.35:
			var r = (5.0 + 4.0 * _h(i, 36.0)) * (0.6 + 0.4 * glint)
			stars.append([Rect2(at - Vector2(r, r), Vector2(r, r) * 2.0), Color(1.0, 0.95, 0.7, a)])
		else:
			glows.append([at, 4.0 + 2.0 * _h(i, 37.0), Color(1.0, 0.86, 0.45, 0.3 * a)])
			cores.append([at, 1.6 + 0.9 * _h(i, 37.0), Color(1.0, 0.96, 0.74, a)])

	for g in glows: dot(m, g[0], g[1], g[2])
	for g in cores: dot(m, g[0], g[1], g[2])
	for g in stars: m.draw_texture_rect(star, g[0], false, g[1])



static var _disc: Texture2D = null
static func disc_image() -> Image:
	var n: = 24
	var img = Image.create(n, n, false, Image.FORMAT_RGBA8)
	var half = n * 0.5
	for y in range(n):
		for x in range(n):
			var d = Vector2(x + 0.5 - half, y + 0.5 - half).length()
			img.set_pixel(x, y, Color(1.0, 1.0, 1.0, clampf((half - d) / 1.2, 0.0, 1.0)))
	return img

static func dot(cv: CanvasItem, at: Vector2, r: float, colour: Color) -> void :
	if _disc == null: _disc = ImageTexture.create_from_image(disc_image())
	cv.draw_texture_rect(_disc, Rect2(at - Vector2(r, r), Vector2(r, r) * 2.0), false, colour)

static func _crest(m, x: float, i: int, y: float, tall: float) -> float:
	var u = (x - m.col_x()) / T.COLUMN_W
	return y + tall * 0.2 + sin(u * TAU * (1.3 + i * 0.5) + i * 1.9) * tall * 0.07


static func _row(size: Vector2, gy: float, i: int) -> Vector2:
	var room = size.y - (gy + FIELD_DOWN)
	var y = gy + FIELD_DOWN
	for k in range(i): y += room * float(ROWS[k])
	return Vector2(y, room * float(ROWS[i]))


static func _keep_out(m, size: Vector2, gy: float) -> Array:

	var keep_out: Array = []
	for b in m.buttons(): if b.rect.position.y > gy - 60.0: keep_out.append(b.rect.grow(10.0))

	if m.gazua_on(): keep_out.append(Rect2(m.col_x(), m.gazua.grass_y(), T.COLUMN_W, size.y))

	if m.launch: keep_out.append(Rect2(m.col_x() + 30.0, m.hub_act_y() - 10.0, T.COLUMN_W - 60.0, size.y))
	if shown(m) > 0.0:
		var ps = spots(m, lay(m))
		for id in ps: keep_out.append(Rect2(ps[id][0] - Vector2(ps[id][2], ps[id][2] * 1.4), Vector2(ps[id][2] * 2.0, ps[id][2] * 1.6)))
		for b in bunches(lay(m)): keep_out.append(Rect2(b[0] - Vector2(b[1] * 0.6, b[1] * 0.9), Vector2(b[1] * 1.2, b[1])))
	return keep_out


static func _ridge(m, size: Vector2, gy: float, i: int) -> void :
	var r = _row(size, gy, i)
	var y = r.x
	var tall = r.y
	var close = float(i + 1) / ROWS.size()
	var soil = m.field_tint(Color.WHITE.lerp(RIDGE_NEAR, close))
	var tex = pic("ridge_%d" % (i % 2))
	if tex == null: return
	var zoom = tall * RIDGE_REACH / (tex.get_height() - RIDGE_TOP)
	var tile = tex.get_width() * zoom
	var x0 = fposmod(m.col_x() - _h(i, 11.0) * tile, tile) - tile
	while x0 < size.x:
		var points = PackedVector2Array()
		var uvs = PackedVector2Array()
		for j in range(17):
			var px = x0 + tile * j / 16.0
			points.append(Vector2(px, _crest(m, px, i, y, tall) - RIDGE_TOP * zoom))
			uvs.append(Vector2(j / 16.0, 0.0))
		for j in range(16, -1, -1):
			var px = x0 + tile * j / 16.0
			points.append(Vector2(px, _crest(m, px, i, y, tall) - RIDGE_TOP * zoom + tex.get_height() * zoom))
			uvs.append(Vector2(j / 16.0, 1.0))
		_cv(m).draw_polygon(points, PackedColorArray([soil]), uvs, tex)
		x0 += tile


static func _plan_plants(m, size: Vector2, gy: float, keep_out: Array) -> void :
	_plants = [[], [], []]
	for i in range(ROWS.size()):
		var r = _row(size, gy, i)
		var y = r.x
		var tall = r.y
		var close = float(i + 1) / ROWS.size()
		var soil = m.field_tint(Color.WHITE.lerp(RIDGE_NEAR, close))
		var leaf = m.field_tint(Color.WHITE.lerp(RIDGE_NEAR, close * 0.35))
		var gap = 150.0 + 120.0 * close
		var px = m.col_x() - gap * (1.0 + _h(i, 1.0))
		var n = 0
		while px < size.x + gap:
			var vine = pic("vine_%d" % int(_h(i * 31.0 + n, 2.0) * 3.0))
			var vine_w = 200.0 * (0.5 + 0.44 * close) * (0.85 + 0.3 * _h(i * 13.0 + n, 6.0))
			var at = Vector2(px, _crest(m, px, i, y, tall) + tall * 0.1)
			if vine and _h(i * 17.0 + n, 4.0) > 0.25 and _clear(keep_out, vine, at, vine_w, Vector2(0.5, 100.0 / 132.0)):
				_plants[i].append([vine, at, vine_w, Vector2(0.5, 100.0 / 132.0), leaf, _h(i * 7.0 + n, 8.0) > 0.5, n * 1.7 + i])
			px += gap * (0.7 + 0.6 * _h(i * 5.0 + n, 10.0))
			n += 1
		gap = 210.0 + 110.0 * close
		px = m.col_x() - gap * (1.0 + _h(i, 21.0))
		n = 0
		while px < size.x + gap:
			var kind = 2 if i >= 1 and _h(i * 3.0 + n, 14.0) < 0.4 else int(_h(i * 5.0 + n, 15.0) * 2.0)
			var tuber = pic("tuber_%d" % kind)
			var tuber_w = 200.0 * (0.46 + 0.5 * close) * (0.85 + 0.3 * _h(i * 19.0 + n, 16.0))
			var at = Vector2(px, _crest(m, px, i, y, tall) + tall * 0.16)
			if tuber and _h(i * 23.0 + n, 12.0) < 0.8 and _clear(keep_out, tuber, at, tuber_w, Vector2(0.5, 128.0 / 140.0)):
				_plants[i].append([tuber, at, tuber_w, Vector2(0.5, 128.0 / 140.0), soil, _h(i * 11.0 + n, 18.0) > 0.5, -1.0])
			px += gap * (0.75 + 0.5 * _h(i * 9.0 + n, 20.0))
			n += 1


static func _clear(keep_out: Array, tex: Texture2D, at: Vector2, wide: float, hold: Vector2) -> bool:
	var size = Vector2(wide, wide * tex.get_height() / tex.get_width())
	var box = Rect2(at - size * hold, size)
	for r in keep_out:
		if r.intersects(box): return false
	return true


static func _patch(m, at: Vector2, half: Vector2, colour: Color) -> void :
	_cv(m).draw_texture_rect(m.art.sky_glow, Rect2(at - half, half * 2.0), false, colour)






static func spots(m, l: Dictionary) -> Dictionary:

	return {"pop": [Vector2(l.cx + 632.0, l.gy + 150.0), 58.0, 76.0, 0.3]}


const SOFT_FOOT: = 0.32
static func _soft_foot(m, tex: Texture2D, foot: Vector2, wide: float, keep: float, tint: Color, flip: bool = false) -> void :
	if tex == null: return
	var size = Vector2(wide, wide * tex.get_height() / tex.get_width())
	_xf(m, foot, 0.0, Vector2(-1.0 if flip else 1.0, 1.0))
	var solid = keep - SOFT_FOOT
	m.draw_texture_rect_region(tex, Rect2( - size.x * 0.5, - size.y * keep, size.x, size.y * solid), Rect2(0.0, 0.0, tex.get_width(), tex.get_height() * solid), tint)
	var n = 10
	for k in range(n):
		var v0 = solid + SOFT_FOOT * k / n
		var fade = 1.0 - (k + 0.5) / n
		m.draw_texture_rect_region(tex, Rect2( - size.x * 0.5, size.y * (v0 - keep), size.x, size.y * SOFT_FOOT / n + 0.5), 
			Rect2(0.0, tex.get_height() * v0, tex.get_width(), tex.get_height() * SOFT_FOOT / n), Color(tint, tint.a * fade * fade))
	_off(m)


static func bunches(l: Dictionary) -> Array:
	return [[Vector2(l.cx + 44.0, l.gy + 74.0), 110.0, 2, true], [Vector2(l.cx + 92.0, l.gy + 186.0), 136.0, 2, false], [Vector2(l.cx + 462.0, l.gy + 70.0), 104.0, 1, true]]


static func jolt(id: String, now: float) -> Vector3:
	if not _pokes.has(id): return Vector3.ZERO
	var u = (now - float(_pokes[id])) / POKE_TIME
	if u < 0.0 or u >= 1.0: return Vector3.ZERO
	var up = sin(clampf(u / 0.8, 0.0, 1.0) * PI) * POKE_HIGH
	var squash = -0.12 * sin(clampf(u / 0.8, 0.0, 1.0) * PI) + (0.22 * sin((u - 0.8) / 0.2 * PI) if u > 0.8 else 0.0)
	return Vector3(up, squash, sin(u * TAU * 1.5) * 0.12 * (1.0 - u))

static func _sq(j: Vector3) -> Vector2:
	return Vector2(1.0 + j.y, 1.0 - j.y)


static func poke(m, p: Vector2) -> bool:
	if shown(m) < 1.0: return false
	var l = lay(m)
	var now = _now()
	var best = ""
	var near = INF
	var list = spots(m, l)
	for id in list:
		var d = p.distance_to(list[id][0])
		if d <= list[id][1] and d < near:
			best = id
			near = d
	if best != "":
		if GogumaTrip.busy(): return true
		if jolt(best, now) == Vector3.ZERO or now - float(_pokes[best]) > POKE_TIME * 0.5: _pokes[best] = now
		m._glitter(list[best][0], 10, ["ffd75e", "fff3c4", "ffb84d"])
		m.sound.play("sy_pop", 1.2 + 0.3 * _h(near, now), -6.0)
		m._buzz(12)
		need = door_need(m)
		if best == "pop" and taps < need:
			_lift_from = Vector2(lift(now), now)
			taps += 1
			if taps >= need: GogumaTrip.open(m)
		return true
	return false


static func door_need(m) -> int:
	return DOOR_TAPS_AGAIN if m.get("goguma_played") == true else DOOR_TAPS


static func forget() -> void :
	_pokes.clear()
	taps = 0
	_lift_from = Vector2.ZERO


static func sink() -> void :
	taps = 0
	_lift_from = Vector2(1.0, _now())


static func lift(now: float) -> float:
	var goal = float(taps) / need
	var u = clampf((now - _lift_from.y) / LIFT_TIME, 0.0, 1.0)
	return lerpf(_lift_from.x, goal, 1.0 - pow(1.0 - u, 3.0))


static func _lift_px(k: float, wide: float, high: float) -> float:
	return k * maxf(0.0, high * 0.5 - wide * 0.24 + wide * LIFT_CLEAR)


static func pop_shape(m, k: float) -> Array:
	var s = spots(m, lay(m))["pop"]
	var wide: float = s[2]
	var tex = art("sprites/potato", wide)
	var high = wide * tex.get_height() / tex.get_width() if tex else wide
	var c = s[0] - Vector2(0.0, wide * 0.42 + _lift_px(k, wide, high))
	var xf: Transform2D = m.get_global_transform_with_canvas()
	return [xf * c, Vector2(wide, high) * xf.get_scale().x]


static func _potato(m, at: Vector2, wide: float, hold: Vector2 = Vector2(0.5, 0.5), turn: float = 0.0, squash: Vector2 = Vector2.ONE, a: float = 1.0) -> void :
	_put(m, art("sprites/potato", wide), at, wide, hold, turn, Color(1.0, 1.0, 1.0, a), false, squash)



static func _pop(m, foot: Vector2, wide: float, now: float, i: float, j: Vector3, a: float = 1.0) -> void :
	var ink = Color(1.0, 1.0, 1.0, a)
	var u = fposmod(now / 3.4 + i, 1.0)

	var hop = sin(u / 0.24 * PI) * 30.0 if u < 0.24 and taps < need else 0.0
	var turn = sin(u / 0.24 * TAU) * 0.12 if u < 0.24 and taps < need else sin(now * 1.7 + i) * 0.04

	var tex = art("sprites/potato", wide)
	if tex and not door_held:
		var high = wide * tex.get_height() / tex.get_width()
		var c = foot - Vector2(0.0, wide * 0.42 + hop + j.x * 1.4 + _lift_px(lift(now), wide, high))
		var size = Vector2(wide, high) * _sq(j)
		var cut = clampf((foot.y - wide * 0.18 - (c.y - size.y * 0.5)) / size.y, 0.0, 1.0)
		if cut > 0.0:
			_xf(m, c, turn + j.z)
			m.draw_texture_rect_region(tex, Rect2( - size * 0.5, Vector2(size.x, size.y * cut)), Rect2(Vector2.ZERO, Vector2(tex.get_width(), tex.get_height() * cut)), ink)
			_off(m)

	_soft_foot(m, pic("mound"), foot, wide * 1.5, 78.0 / 90.0, ink)


static func front(m) -> void :
	var a = shown(m)
	if a <= 0.0: return
	var l = lay(m)
	var now = _now()
	var s = spots(m, l)
	need = door_need(m)
	for b in bunches(l): _soft_foot(m, pic("tuber_%d" % b[2]), b[0], b[1], 128.0 / 140.0, Color(m.field_tint(Color.WHITE), a), b[3])
	for id in s: _pop(m, s[id][0], s[id][2], now, s[id][3], jolt(id, now), a)
	_title(m, l, now, a)
	if not m.launch: _start(m, l, now, a)



static func _title_face() -> FontVariation:
	if _face == null:
		_face = FontVariation.new()
		_face.base_font = preload("res://assets/fonts/Jua-Regular.ttf")
		var zh = preload("res://assets/fonts/ZCOOLKuaiLe-Regular.ttf")
		zh.set_script_support_override("Hani", true)
		_face.fallbacks = [preload("res://assets/fonts/Pretendard-Bold.otf"), zh]
		_face.variation_embolden = EMBOLDEN
	return _face



static func _title(m, l: Dictionary, now: float, a: float, tag: String = TAG, note: String = NOTE) -> void :
	tag = m.L(tag)
	note = m.L(note)
	var face = _title_face()
	var big: float = l.big
	var sizes = [int(big * LINE_K), int(big)]
	var zoom = 0.6 * big / 150.0
	var rim = RIM * zoom
	var outer = rim + RIM_CREAM * zoom
	var edge = Vector2(0.0, big * EDGE)
	var up = Vector2(0.0, -90.0 * (1.0 - a) * (1.0 - a))
	var pivot = Vector2(l.mid, (l.top + l.foot) * 0.5) + up

	if note != "":
		var note_size = 20
		var note_w = m.BODY.get_string_size(note, LEFT, -1, note_size).x
		var note_at = Vector2(l.mid - note_w * 0.5, T.HUD_TOP + 20.0) + up
		m.draw_string_outline(m.BODY, note_at, note, LEFT, -1, note_size, 6, Color(m.PAPER, 0.9 * a))
		m.draw_string(m.BODY, note_at, note, LEFT, -1, note_size, Color(Color("8a5a3a"), a))
		Lang.draw_potatoes(m, m.BODY, note_at, note, note_size, a)

	var letters: Array = []
	var ends: Array = []
	for line in range(title_lines().size()):
		var size: int = sizes[line]
		var widths = []
		var wide = 0.0
		for i in range(title_lines()[line].length()):
			widths.append(face.get_string_size(title_lines()[line][i], LEFT, -1, size).x)
			wide += widths[i]
		wide += big * GAP * (title_lines()[line].length() - 1)
		var x = l.mid - wide * 0.5
		ends.append([x, x + wide])
		for i in range(title_lines()[line].length()):
			var n = letters.size()
			var bob = sin(now * 2.4 - n * 0.7) * big * BOB
			var lean = LEAN[n % 2] + sin(now * 1.9 - n * 0.9) * SWAY
			letters.append([title_lines()[line][i], Vector2(x + widths[i] * 0.5, l.bases[line] + bob) + up, lean, size, line, widths[i]])
			x += widths[i] + big * GAP
	var first: Array = letters[title_lines()[0].length()]
	var base1: float = l.bases[1] + up.y

	var sprout_foot = first[1] + Vector2(first[5] * -0.36, first[3] * -0.6)
	_xf(m, pivot + (sprout_foot - pivot).rotated(TILT), TILT - 0.75 + sin(now * 1.7) * 0.07, Vector2( - zoom, zoom))
	m.draw_texture_rect(pic("sprout"), Rect2( - Vector2(117.6, 200.0), Vector2(280.0, 250.0)), false, Color(1, 1, 1, a))
	var dark_size = int(rim * OUTLINE_REACH)
	var cream_size = int(outer * OUTLINE_REACH)
	var cream = Color(CREAM, a)
	var dark = Color(DARK, a)
	for lt in letters:
		_turn(m, pivot, lt)
		for at in [Vector2.ZERO, edge]:
			m.draw_string_outline(face, Vector2( - lt[5] * 0.5, 0.0) + at, lt[0], LEFT, -1, lt[3], cream_size, cream)

	for lt in letters:
		_turn(m, pivot, lt)
		for at in [Vector2.ZERO, edge * 0.5, edge]:
			m.draw_string_outline(face, Vector2( - lt[5] * 0.5, 0.0) + at, lt[0], LEFT, -1, lt[3], dark_size, dark)
	for lt in letters:
		_turn(m, pivot, lt)
		for at in [edge * 0.5, edge]:
			m.draw_string(face, Vector2( - lt[5] * 0.5, 0.0) + at, lt[0], LEFT, -1, lt[3], dark)
	for lt in letters:
		_turn(m, pivot, lt)
		m.draw_string(face, Vector2( - lt[5] * 0.5, 0.0), lt[0], LEFT, -1, lt[3], Color(FILLS[lt[4]], a))
		Lang.draw_potatoes(m, face, Vector2( - lt[5] * 0.5, 0.0), lt[0], lt[3], a)
	_off(m)

	var gap_l = Vector2(ends[1][0], base1 - big * 0.4)
	for s in [[gap_l + Vector2(-26.0, 62.0), 14.0, 2.6], [Vector2(ends[0][1] + 10.0, l.bases[0] + up.y - sizes[0] * 0.15), 15.0, 1.3]]:
		var tw = 0.45 + 0.55 * absf(sin(now * 2.2 + s[2]))
		var at: Vector2 = pivot + (s[0] - pivot).rotated(TILT)
		m.draw_texture_rect(m.art.sky_twinkle, Rect2(at - Vector2(s[1], s[1]) * tw, Vector2(s[1], s[1]) * 2.0 * tw), false, Color(1.0, 1.0, 1.0, a))

	if tag == "": return
	var tag_w = m.JUA.get_string_size(tag, LEFT, -1, TAG_FONT).x
	var k = RIBBON_HIGH / 120.0
	var side = RIBBON_SIDE * k
	var wide = tag_w + side * 2.0 + RIBBON_PAD * 2.0
	var art_r = pic("ribbon")
	var tint = Color(BAND, a)
	_xf(m, l.tag + up, TILT)
	var left = - wide * 0.5
	var top = - RIBBON_HIGH * (RIBBON_BAND.x + RIBBON_BAND.y) * 0.5 / 120.0
	if art_r:
		m.draw_texture_rect_region(art_r, Rect2(left, top, side, RIBBON_HIGH), Rect2(0.0, 0.0, RIBBON_SIDE, 120.0), tint)
		m.draw_texture_rect_region(art_r, Rect2(left + side, top, wide - side * 2.0, RIBBON_HIGH), Rect2(RIBBON_SIDE, 0.0, 384.0 - RIBBON_SIDE * 2.0, 120.0), tint)
		m.draw_texture_rect_region(art_r, Rect2(left + wide - side, top, side, RIBBON_HIGH), Rect2(384.0 - RIBBON_SIDE, 0.0, RIBBON_SIDE, 120.0), tint)
	var tag_at = Vector2( - tag_w * 0.5, (m.JUA.get_ascent(TAG_FONT) - m.JUA.get_descent(TAG_FONT)) * 0.5)
	m.draw_string(m.JUA, tag_at, tag, LEFT, -1, TAG_FONT, Color(TAG_TEXT, a))
	Lang.draw_potatoes(m, m.JUA, tag_at, tag, TAG_FONT, a)
	_off(m)


static func _turn(m, pivot: Vector2, lt: Array) -> void :
	_xf(m, pivot + (lt[1] - pivot).rotated(TILT), TILT + lt[2])


static func _deco(m, pivot: Vector2, name: String, at: Vector2, zoom: float, turn: float, a: float, hold: Vector2 = Vector2(-1.0, -1.0)) -> void :
	var tex = pic(name)
	if tex == null: return
	var size = Vector2(tex.get_width(), tex.get_height())
	if hold.x < 0.0: hold = size * 0.5
	_xf(m, pivot + (at - pivot).rotated(TILT), TILT + turn, Vector2(zoom, zoom))
	m.draw_texture_rect(tex, Rect2( - hold, size), false, Color(1, 1, 1, a))
	_off(m)


static func _start(m, l: Dictionary, now: float, a: float) -> void :
	var r: Rect2 = l.button
	var s = lerpf(0.8, 1.0, a)
	var font: Font = m.JUA
	var size: int = m.LAUNCH_HINT_FONT
	_xf(m, r.get_center() + Vector2(0.0, 120.0 * (1.0 - a)), 0.0, Vector2(s, s))
	var w = font.get_string_size(m.LAUNCH_HINT, LEFT, -1, size).x
	var at = Vector2( - w * 0.5, (font.get_ascent(size) - font.get_descent(size)) * 0.5)
	m.draw_string_outline(font, at, m.LAUNCH_HINT, LEFT, -1, size, 8, Color(m.INK, a))
	m.draw_string(font, at, m.LAUNCH_HINT, LEFT, -1, size, Color(m.PAPER, a))
	Lang.draw_potatoes(m, font, at, m.LAUNCH_HINT, size, a)
	_off(m)
