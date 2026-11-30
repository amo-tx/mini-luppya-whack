extends Node


















const Door = preload("res://scripts/goguma_door.gd")
const T = preload("res://scripts/tuning.gd")
const Lang = preload("res://scripts/lang.gd")
const SELF: = "res://scripts/goguma_trip.gd"
const LOOK: = "res://scripts/launch_look.gd"
const HOME: = "res://scenes/main.tscn"
const POTATO: = "res://assets/sprites/potato.png"
const FONT: = "res://assets/fonts/Jua-Regular.ttf"

const HOST: = "goguma_host"

const RISE: = 0.5
const GROW_LEAST: = 1.8
const COVER_HOLD: = 0.15
const REVEAL: = 0.8

const SETTLE: = 0.2
const SETTLE_MOST: = 1.0
const CALM: = 0.9

const BACK_GROW: = 1.0
const LAND: = 0.8

const RAMP: = 0.45

const NOTE_TIME: = 6.0
const NOTE_BACK: = Color("1a1e26f0")
const NOTE_INK: = Color("fff2d5")

const WINDOW_HIGH: = 0.86
const WINDOW_WIDE: = 0.94

const NOISE_DB: = -16.0
const GLITCH: = "\r\nshader_type canvas_item;\r\nrender_mode unshaded;\r\nuniform sampler2D screen_tex : hint_screen_texture, filter_nearest;\r\nuniform float amount = 0.0;\r\nuniform float seed = 0.0;\r\nfloat hash(float n) { return fract(sin(n) * 43758.5453); }\r\nvoid fragment() {\r\n\tvec2 uv = SCREEN_UV;\r\n\tfloat band = floor(uv.y * 18.0);\r\n\tfloat shift = 0.0;\r\n\tif (hash(band * 12.9898 + seed * 7.233) < 0.45 * amount) shift = (hash(band * 3.7 + seed * 1.31) - 0.5) * 0.16 * amount;\r\n\tshift += (hash(floor(uv.y * 240.0) * 1.7 + seed * 9.1) - 0.5) * 0.008 * amount;\r\n\tfloat split = 0.014 * amount;\r\n\tfloat x = clamp(uv.x + shift, 0.0, 1.0);\r\n\tvec3 c;\r\n\tc.r = texture(screen_tex, vec2(clamp(x + split, 0.0, 1.0), uv.y)).r;\r\n\tc.g = texture(screen_tex, vec2(x, uv.y)).g;\r\n\tc.b = texture(screen_tex, vec2(clamp(x - split, 0.0, 1.0), uv.y)).b;\r\n\tvec2 cell = floor(FRAGCOORD.xy / 3.0);\r\n\tfloat grain = hash(cell.x * 0.1271 + cell.y * 0.3117 + seed * 0.731);\r\n\tc = mix(c, vec3(grain), 0.28 * amount);\r\n\tc *= 1.0 - 0.18 * amount * step(0.5, fract(FRAGCOORD.y / 4.0));\r\n\tCOLOR = vec4(c, 1.0);\r\n}\r\n"



























static var current: Node

var home: Node
var make_home: Callable
var tune_goguma: Callable
var phase: = ""
var t: = 0.0
var grown: = 0.0
var note_left: = 0.0
var door: Node
var scene: PackedScene
var volume: = 0.0
var _from: = []
var _to: = []
var _held_at: = -1.0
var _keep: = {}
var sound_in: = {}
var _options: = ""
var _back: = {}
var _aim: = Rect2()
var _back_from: = Rect2()
var _handed: = false
var _paint: Control
var _glitch: ColorRect
var _noise: AudioStreamPlayer
var _tex: Texture2D
var _skin: = Color("c56a72")
var _font: Font



static func busy() -> bool:
	return is_instance_valid(current)



static func open(m: Node) -> Node:
	if busy(): return current
	var trip = (load(SELF) as GDScript).new()
	trip.name = "GogumaTrip"
	trip.home = m
	current = trip
	if OS.has_feature("web"): _web_full(true)
	m.get_tree().root.add_child.call_deferred(trip)
	return trip


func _ready() -> void :
	process_mode = Node.PROCESS_MODE_ALWAYS
	_keep_now()
	if is_instance_valid(home) and home.get("options_path") is String: _options = home.options_path
	_tex = load(POTATO)
	var img: = _tex.get_image()
	if img:
		if img.is_compressed(): img.decompress()
		_skin = img.get_pixelv(img.get_size() / 2)
	_font = load(FONT)
	var low: = CanvasLayer.new()
	low.layer = 126
	add_child(low)
	_paint = Control.new()
	_paint.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_paint.draw.connect(_draw_paint)
	low.add_child(_paint)
	var high: = CanvasLayer.new()
	high.layer = 127
	add_child(high)
	_glitch = ColorRect.new()
	_glitch.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_glitch.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var shader: = Shader.new()
	shader.code = GLITCH
	var mat: = ShaderMaterial.new()
	mat.shader = shader
	_glitch.material = mat
	_glitch.visible = false
	high.add_child(_glitch)
	volume = _sound_share(home)
	_noise = AudioStreamPlayer.new()
	_noise.stream = _crackle()
	_noise.volume_db = -80.0
	add_child(_noise)
	door = Door.new()
	door.auto_enter = false
	door.finished.connect(_loaded)
	add_child(door)
	door.start()
	phase = "rise"
	t = 0.0


func _loaded(ok: bool) -> void :
	if ok:
		scene = door.scene
		return

	if OS.has_feature("web"): _web_full(false)
	_look().door_held = false
	_look().sink()
	_close()


func _process(delta: float) -> void :
	t += delta
	var root: = get_tree().root
	if get_index() != root.get_child_count() - 1: root.move_child.call_deferred(self, -1)
	match phase:
		"rise":
			if t >= RISE and is_instance_valid(home):
				_from = _look().pop_shape(home, 1.0)
				_look().door_held = true
				_next("grow")
		"grow":

			grown = minf(1.0, t / GROW_LEAST)
			if grown >= 1.0 and _cover_held() and scene != null: _enter()
		"settle":
			if _menu_potato().size.x > 0.0:
				_goguma_hide(true)
				if t >= SETTLE: _next("reveal")
			elif t >= SETTLE_MOST: _next("reveal")
		"reveal":

			var r: = _menu_potato()
			if r.size.x > 0.0: _aim = r
			if t >= REVEAL and not _handed:
				_handed = true
				_goguma_hide(false)
			if t >= maxf(REVEAL, CALM): _next("there")
		"back":
			grown = minf(1.0, t / BACK_GROW)
			if grown >= 1.0 and _cover_held(): _go_back()
		"land":

			if _to.is_empty():
				t = 0.0
				if is_instance_valid(home) and home.is_inside_tree() and home.get("sound") != null: _to = _look().pop_shape(home, 1.0)
			elif t >= LAND:
				_look().door_held = false
				_look().sink()
				if not _phone():
					_close()
					return
				note_left = NOTE_TIME
				_next("turn")
		"turn":

			if OS.has_feature("web") and _upright(): note_left = minf(note_left, 0.3)
			note_left -= delta
			if note_left <= 0.0:
				_close()
				return
	if phase == "there" and note_left > 0.0 and not _upright(): note_left -= delta
	var amount: = _amount()
	_glitch.visible = amount > 0.001
	if _glitch.visible:
		var mat: = _glitch.material as ShaderMaterial
		mat.set_shader_parameter("amount", amount)
		mat.set_shader_parameter("seed", float(int(Time.get_ticks_msec() / 50) % 997))
	var level: = amount * volume
	if level > 0.01:
		_noise.volume_db = NOISE_DB + linear_to_db(level)
		if not _noise.playing: _noise.play()
	elif _noise.playing: _noise.stop()
	_paint.mouse_filter = Control.MOUSE_FILTER_IGNORE if _idle() else Control.MOUSE_FILTER_STOP
	_paint.queue_redraw()



func _idle() -> bool:
	return phase == "there" and note_left <= 0.0


func _input(event: InputEvent) -> void :
	if _idle(): return
	var press = (event is InputEventScreenTouch or event is InputEventMouseButton or event is InputEventKey) and event.pressed
	if phase == "there" and press and not _upright(): note_left = 0.0
	if phase == "turn" and press: note_left = minf(note_left, 0.3)
	get_viewport().set_input_as_handled()



static func _phone() -> bool:
	return OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios")


func _next(to: String) -> void :
	phase = to
	t = 0.0
	_held_at = -1.0


func _cover_held() -> bool:
	if _held_at < 0.0: _held_at = t
	return t - _held_at >= COVER_HOLD




func go_home(info: Dictionary = {}) -> bool:
	if phase != "there": return false
	_back = info
	_back_from = _menu_potato()
	if _back_from.size.x > 0.0: _goguma_hide(true)
	note_left = 0.0
	grown = 0.0
	_next("back")
	return true



func _menu_potato() -> Rect2:
	var g: = get_tree().current_scene
	if g == null or not g.has_method("host_potato"): return Rect2()
	return g.host_potato()


func _goguma_hide(on: bool) -> void :
	var g: = get_tree().current_scene
	if g != null and g.has_method("host_hide_potato"): g.host_hide_potato(on)



func _enter() -> void :
	if is_instance_valid(home) and home.has_method("_save_progress"): home._save_progress()
	if is_instance_valid(home) and home.get("sound") != null and home.get("muted") != true and not home.sound.muted:
		sound_in = {"sfx": home.sound.sfx_volume, "music": home.sound.music_volume}
	_look().door_held = false
	_look().forget()
	Engine.set_meta(HOST, self)
	var node: = scene.instantiate()
	if tune_goguma.is_valid(): tune_goguma.call(node)

	get_tree().change_scene_to_node(node)
	home = null
	_landscape(true)
	Door.prepare(get_tree())
	if OS.has_feature("mobile") or OS.has_feature("web_android"): note_left = NOTE_TIME
	_aim = Rect2()
	_handed = false
	_next("settle")



func _go_back() -> void :
	if Engine.has_meta(HOST): Engine.remove_meta(HOST)
	_look().forget()
	_look().door_held = true

	var goguma: = get_tree().current_scene
	var root: = get_tree().root
	if goguma:
		for link in root.size_changed.get_connections():
			var who = link.callable.get_object()
			if who == goguma and not (who is Control): root.size_changed.disconnect(link.callable)
	_restore()
	_write_home()
	var node: Node = make_home.call() if make_home.is_valid() else (load(HOME) as PackedScene).instantiate()
	get_tree().change_scene_to_node(node)
	home = node
	_to = []
	_next("land")




func _write_home() -> void :
	if _options == "" or _back.is_empty(): return
	var file: = ConfigFile.new()
	file.load(_options)
	if _back.has("sfx"): file.set_value("sound", "sfx", clampf(float(_back.sfx), 0.0, 1.0))
	if _back.has("music"): file.set_value("sound", "music", clampf(float(_back.music), 0.0, 1.0))
	if _back.get("played") == true: file.set_value("goguma", "played", true)
	file.save(_options)


func _close() -> void :
	if current == self: current = null
	queue_free()


static func _look() -> GDScript:
	return load(LOOK)



func _keep_now() -> void :
	var root: = get_tree().root
	_keep = {
		"size": root.content_scale_size, "factor": root.content_scale_factor, "aspect": root.content_scale_aspect, "mode": root.content_scale_mode, 
		"fps": Engine.max_fps, "time": Engine.time_scale, "quit": get_tree().auto_accept_quit, 
		"effects": AudioServer.get_bus_effect_count(0), "buses": AudioServer.bus_count, "db": AudioServer.get_bus_volume_db(0), "mute": AudioServer.is_bus_mute(0), 
		"clear": RenderingServer.get_default_clear_color(), "mobile": root.has_node("Mobile"), 
		"window": DisplayServer.window_get_mode(), "win_size": DisplayServer.window_get_size(), "win_at": DisplayServer.window_get_position(), "win_min": DisplayServer.window_get_min_size(), 
		"turn": DisplayServer.screen_get_orientation(), 
	}


func _restore() -> void :
	var root: = get_tree().root
	root.content_scale_mode = _keep.mode
	root.content_scale_aspect = _keep.aspect
	root.content_scale_size = _keep.size
	root.content_scale_factor = _keep.factor
	Engine.max_fps = _keep.fps
	Engine.time_scale = _keep.time
	get_tree().auto_accept_quit = _keep.quit
	get_tree().paused = false
	while AudioServer.get_bus_effect_count(0) > _keep.effects: AudioServer.remove_bus_effect(0, AudioServer.get_bus_effect_count(0) - 1)
	while AudioServer.bus_count > _keep.buses: AudioServer.remove_bus(AudioServer.bus_count - 1)
	AudioServer.set_bus_volume_db(0, _keep.db)
	AudioServer.set_bus_mute(0, _keep.mute)
	RenderingServer.set_default_clear_color(_keep.clear)
	var mobile: = root.get_node_or_null("Mobile")
	if mobile and not _keep.mobile:
		root.remove_child(mobile)
		mobile.queue_free()
	_landscape(false)



func _landscape(on: bool) -> void :
	if DisplayServer.get_name() == "headless": return
	if OS.has_feature("web"):
		if not on: _web_full(false)
		return
	if OS.has_feature("mobile"):
		DisplayServer.screen_set_orientation(DisplayServer.SCREEN_SENSOR_LANDSCAPE if on else _keep.turn)
		return
	if not on:
		DisplayServer.window_set_min_size(_keep.win_min)
		if DisplayServer.window_get_mode() != _keep.window: DisplayServer.window_set_mode(_keep.window)
		if _keep.window == DisplayServer.WINDOW_MODE_WINDOWED:
			DisplayServer.window_set_size(_keep.win_size)
			DisplayServer.window_set_position(_keep.win_at)
		return
	if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_WINDOWED: return
	var room: = DisplayServer.screen_get_usable_rect(DisplayServer.window_get_current_screen())
	var high: = room.size.y * WINDOW_HIGH
	var wide: = high * Door.SIZE.x / Door.SIZE.y
	if wide > room.size.x * WINDOW_WIDE:
		wide = room.size.x * WINDOW_WIDE
		high = wide * Door.SIZE.y / Door.SIZE.x
	var size: = Vector2i(int(wide), int(high))
	DisplayServer.window_set_size(size)
	DisplayServer.window_set_position(room.position + (room.size - size) / 2)



static func _web_full(on: bool) -> void :
	if on:
		JavaScriptBridge.eval("(function(){var d=document.documentElement;var f=d.requestFullscreen||d.webkitRequestFullscreen;if(!f)return;" + 
			"var lock=function(){try{if(screen.orientation&&screen.orientation.lock)screen.orientation.lock('landscape').catch(function(){})}catch(e){}};" + 
			"try{var p=f.call(d);if(p&&p.then)p.then(lock).catch(function(){});else setTimeout(lock,300)}catch(e){}})()", true)
	else:
		JavaScriptBridge.eval("(function(){try{if(screen.orientation&&screen.orientation.unlock)screen.orientation.unlock()}catch(e){}" + 
			"try{var x=document.exitFullscreen||document.webkitExitFullscreen;if((document.fullscreenElement||document.webkitFullscreenElement)&&x)x.call(document)}catch(e){}})()", true)



func _upright() -> bool:
	var size: = get_tree().root.size
	return size.y > size.x



func _amount() -> float:
	var base: = 0.0
	match phase:
		"grow": base = clampf(t / RAMP, 0.0, 1.0)
		"settle": base = 1.0
		"reveal": base = 1.0 - clampf(t / CALM, 0.0, 1.0)
		"back": base = clampf(t / RAMP, 0.0, 1.0)
		"land": base = 1.0 if _to.is_empty() else 1.0 - clampf(t / CALM, 0.0, 1.0)
	if base <= 0.0: return 0.0
	var n: = float(int(Time.get_ticks_msec() / 70))
	var h: = fposmod(sin(n * 91.3) * 43758.5453, 1.0)
	return base * (1.0 if h > 0.7 else 0.55 + 0.3 * h)


func _sound_share(m: Node) -> float:
	if m == null or m.get("sound") == null or m.get("muted") == true or m.sound.muted: return 0.0
	return clampf(m.sound.sfx_volume / T.SFX_DEFAULT, 0.0, 2.0)



func _crackle() -> AudioStreamWAV:
	var rate: = 22050
	var n: = int(rate * 1.2)
	var data: = PackedByteArray()
	data.resize(n * 2)
	var rng: = RandomNumberGenerator.new()
	rng.seed = 7
	var i: = 0
	var low: = 0.0
	while i < n:
		var piece: = rng.randi_range(int(rate * 0.012), int(rate * 0.07))
		var kind: = rng.randf()
		var amp: = 0.0 if kind < 0.25 else rng.randf_range(0.25, 0.9)
		var k: = rng.randf_range(0.15, 0.9)
		for j in range(piece):
			if i >= n: break
			low += (rng.randf_range(-1.0, 1.0) - low) * k
			var s: = low * amp
			if kind > 0.82: s = s * 0.5 + (0.3 if fmod(i * 90.0 / rate, 1.0) < 0.5 else -0.3) * amp
			data.encode_s16(i * 2, int(clampf(s, -1.0, 1.0) * 30000.0))
			i += 1
	var wav: = AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = rate
	wav.stereo = false
	wav.data = data
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_end = n
	return wav



func _cover(view: Vector2) -> float:
	return 2.4 * maxf(view.x, view.y / 1.31)


func _draw_paint() -> void :
	var view: = _paint.size
	var mid: = view * 0.5
	var cover: = _cover(view)
	var at: = mid
	var wide: = 0.0
	var fill: = 0.0
	var turn: = 0.0
	var shape: = Vector2.ZERO
	var near: float = _from[1].x if not _from.is_empty() else 0.0
	var cover_size: = Vector2(cover, cover * _tex.get_height() / _tex.get_width())
	match phase:
		"grow":
			if _from.is_empty(): return
			var e: = smoothstep(0.0, 1.0, grown)
			at = (_from[0] as Vector2).lerp(mid, smoothstep(0.0, 0.7, grown))
			wide = _from[1].x * pow(cover / _from[1].x, e)
			fill = smoothstep(0.82, 1.0, grown)
			turn = sin(t * 9.0) * 0.08 * grown
		"settle":
			wide = cover
			fill = 1.0
		"reveal":
			var u: = clampf(t / REVEAL, 0.0, 1.0)
			fill = 1.0 - smoothstep(0.0, 0.25, u)
			if _aim.size.x > 0.0:
				at = mid.lerp(_aim.get_center(), smoothstep(0.3, 1.0, u))
				shape = _toward(cover_size, _aim.size, smoothstep(0.0, 1.0, u))
				near = _aim.size.x
			else: wide = cover * pow(0.02, pow(u, 1.2))
			if u >= 1.0:
				wide = 0.0
				shape = Vector2.ZERO
		"back":
			fill = smoothstep(0.82, 1.0, grown)
			turn = sin(t * 9.0) * 0.08 * grown
			if _back_from.size.x > 0.0:
				at = _back_from.get_center().lerp(mid, smoothstep(0.0, 0.7, grown))
				shape = _toward(_back_from.size, cover_size, smoothstep(0.0, 1.0, grown))
				near = _back_from.size.x
			else: wide = cover * pow(0.02, 1.0 - smoothstep(0.0, 1.0, grown))
		"land":
			if _to.is_empty():
				wide = cover
				fill = 1.0
			else:
				var u: = clampf(t / LAND, 0.0, 1.0)
				at = mid.lerp(_to[0], smoothstep(0.25, 1.0, u))
				wide = cover * pow(_to[1].x / cover, smoothstep(0.0, 1.0, u))
				fill = 1.0 - smoothstep(0.0, 0.2, u)
	if shape == Vector2.ZERO and wide > 0.5: shape = Vector2(wide, wide * _tex.get_height() / _tex.get_width())
	if shape.x > 0.5:
		var small: bool = near > 0.0 and shape.x < near * 1.6
		var tex: Texture2D = _look().art("sprites/potato", near) if small else _tex
		var size: = shape
		_paint.draw_set_transform(at, turn)
		_paint.draw_texture_rect(tex, Rect2( - size * 0.5, size), false)
		_paint.draw_set_transform(Vector2.ZERO)
	if fill > 0.0: _paint.draw_rect(Rect2(Vector2.ZERO, view), Color(_skin, fill))
	if phase == "there" and note_left > 0.0 and not _upright(): _draw_note(view)
	elif phase == "turn" and note_left > 0.0: _draw_note(view, true)



static func _toward(a: Vector2, b: Vector2, e: float) -> Vector2:
	return Vector2(a.x * pow(b.x / a.x, e), a.y * pow(b.y / a.y, e))




func _draw_note(view: Vector2, upright: = false) -> void :
	var a: = clampf(note_left / 0.3, 0.0, 1.0)
	_paint.draw_rect(Rect2(Vector2.ZERO, view), Color(NOTE_BACK, NOTE_BACK.a * a))
	var ink: = Color(NOTE_INK, a)
	var spin: = fmod(Time.get_ticks_msec() / 1000.0 / 2.4, 1.0)
	var phone_at: = Vector2(view.x * 0.5, view.y * 0.5 - 70.0)
	var lay: = smoothstep(0.25, 0.65, spin)
	_paint.draw_set_transform(phone_at, - PI * 0.5 * ((1.0 - lay) if upright else lay))
	_paint.draw_rect(Rect2(Vector2(-46, -82), Vector2(92, 164)), ink, false, 7.0)
	_paint.draw_circle(Vector2(0, 66), 6.0, ink)
	_paint.draw_set_transform(Vector2.ZERO)
	if _font:
		var words: = Lang.L("화면을 세로로 돌려 주세요" if upright else "화면을 가로로 돌려 주세요")
		var font_size: = 56
		while font_size > 24 and _font.get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > view.x - 48.0: font_size -= 2
		_paint.draw_string(_font, Vector2(0.0, phone_at.y + 170.0), words, HORIZONTAL_ALIGNMENT_CENTER, view.x, font_size, ink)
		_paint.draw_string(_font, Vector2(0.0, phone_at.y + 220.0), Lang.L("누르면 닫혀요"), HORIZONTAL_ALIGNMENT_CENTER, view.x, 26, Color(ink, a * 0.7))
