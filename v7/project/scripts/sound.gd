extends Node







const T = preload("res://scripts/tuning.gd")
const DIR = "res://assets/audio/sfx/"
const TRACKS = {"menu": "res://assets/audio/menu_hidamari.mp3", "game": "res://assets/audio/bgm_game.ogg"}
const FADE_DB_PER_SECOND = 60.0
const SILENT_DB = -60.0
const NAMES = ["hit0", "hit1", "hit2", "pick0", "pick1", "ui", "hurt", "jackpot", "crit", "sy_pop", "lose", "prey", "buy", "level", "king", "chief", "wisp", "paid"]
const TAKES = {"hit": 3, "pick": 2}
const VOICES = 12
const BOOST_DB = 6.0

const NO_RAISE = ["prey", "king", "chief"]
const PITCH_CAP = 1.1


var muted: = false
var sfx_volume: float = T.SFX_DEFAULT
var music_volume: float = T.MUSIC_DEFAULT
var samples: Dictionary = {}
var voices: Array = []
var tracks: Dictionary = {}

var scene: = "menu"
var _next: = 0
var _paused: = false

var crowd: = false

var _ends: Array = []
var _last: Dictionary = {}
var clock: = -1.0

func _ready() -> void :
	_limit_master()
	for id in NAMES:
		if ResourceLoader.exists(DIR + id + ".wav"): samples[id] = load(DIR + id + ".wav")
	for i in range(VOICES):
		var player = AudioStreamPlayer.new()
		add_child(player)
		voices.append(player)
		_ends.append(0.0)
	if muted: return
	for id in TRACKS:
		if not ResourceLoader.exists(TRACKS[id]): continue
		var stream = load(TRACKS[id])
		stream.loop = true
		var player = AudioStreamPlayer.new()
		player.stream = stream
		player.volume_db = SILENT_DB
		add_child(player)
		tracks[id] = player

func _limit_master() -> void :
	for i in AudioServer.get_bus_effect_count(0):
		if AudioServer.get_bus_effect(0, i) is AudioEffectHardLimiter: return
	var limiter = AudioEffectHardLimiter.new()
	limiter.ceiling_db = -1.0
	AudioServer.add_bus_effect(0, limiter)


func play(kind: String, pitch: float = 1.0, db: float = 0.0, rise: bool = false) -> void :
	if muted or sfx_volume <= 0.001: return
	if not rise and kind in NO_RAISE: pitch = minf(pitch, PITCH_CAP)
	var id = "%s%d" % [kind, randi() % int(TAKES[kind])] if TAKES.has(kind) else kind
	if not samples.has(id): return
	var now = clock if clock >= 0.0 else Time.get_ticks_usec() / 1000000.0
	var cut = crowd_db(kind, now)
	if cut == - INF: return
	db += cut
	_last[kind] = now
	_ends[_next] = now + samples[id].get_length() / maxf(pitch, 0.01)
	var player: AudioStreamPlayer = voices[_next]
	_next = (_next + 1) % VOICES
	player.stream = samples[id]
	player.pitch_scale = pitch
	if kind == "buy": db += T.BUY_DB
	player.volume_db = BOOST_DB + T.VOLUME_TRIM_DB + db + linear_to_db(sfx_volume / T.SFX_DEFAULT)
	player.play()


func crowd_db(kind: String, now: float) -> float:
	if not crowd or kind in T.CROWD_KEEP: return 0.0
	if now - _last.get(kind, -1.0) < T.CROWD_SAME: return - INF
	var busy: = 0
	for end in _ends:
		if end > now: busy += 1
	if busy >= T.CROWD_VOICES: return - INF
	return T.CROWD_STEP_DB * mini(busy, T.CROWD_STEPS)

func set_sfx(value: float) -> void :
	sfx_volume = clampf(value, 0.0, 1.0)

func set_music(value: float) -> void :
	music_volume = clampf(value, 0.0, 1.0)

func music(which: String) -> void :
	scene = which


func pause_music(on: bool) -> void :
	_paused = on
	for player in tracks.values(): player.stream_paused = on


func _process(delta: float) -> void :
	if _paused: return
	for id in tracks:
		var player: AudioStreamPlayer = tracks[id]
		var target = SILENT_DB
		if id == scene and music_volume > 0.001: target = T.MUSIC_DB + T.VOLUME_TRIM_DB + linear_to_db(music_volume / T.MUSIC_DEFAULT)
		if target > SILENT_DB and not player.playing:
			player.volume_db = SILENT_DB
			player.play()
		player.volume_db = move_toward(player.volume_db, target, FADE_DB_PER_SECOND * delta)
		if target <= SILENT_DB and player.playing and player.volume_db <= SILENT_DB + 0.1: player.stop()
