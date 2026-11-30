extends Node







signal finished(ok: bool)

const PACK: = "res://goguma.pck"
const WEB_PACK: = "user://goguma_web.pck"
const MAIN: = "res://goguma/scenes/main.tscn"
const MOBILE: = "res://goguma/scripts/mobile.gd"
const SIZE: = Vector2i(1280, 800)
const CLEAR: = Color(1, 0.953, 0.863)
const WEB_SHARE: = 0.8

var progress: = 0.0
var auto_enter: = true
var scene: PackedScene
var _http: HTTPRequest
var _reading: = false



static func opened() -> bool:
	return ResourceLoader.exists(MAIN)


func start() -> void :
	if opened():
		_read()
	elif OS.has_feature("web"):
		_download()
	elif ProjectSettings.load_resource_pack(PACK, false):
		_read()
	else:
		_fail("묶음을 못 읽음: " + PACK)



static func prepare(tree: SceneTree) -> void :
	DirAccess.make_dir_recursive_absolute("user://goguma")
	RenderingServer.set_default_clear_color(CLEAR)
	tree.root.content_scale_size = SIZE
	if not tree.root.has_node("Mobile"):
		var m: = Node.new()
		m.set_script(load(MOBILE))
		m.name = "Mobile"
		tree.root.add_child(m)


func _download() -> void :
	_http = HTTPRequest.new()
	_http.body_size_limit = -1

	_http.accept_gzip = false
	add_child(_http)
	_http.request_completed.connect(_downloaded)
	var url: = str(JavaScriptBridge.eval("new URL('goguma.pck', location.href).href", true))
	if _http.request(url) != OK:
		_fail("받기를 못 시작함: " + url)



func _downloaded(result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void :
	_http.queue_free()
	_http = null
	if result != HTTPRequest.RESULT_SUCCESS or code != 200:
		_fail("받기 실패: %d / %d" % [result, code])
		return
	var f: = FileAccess.open(WEB_PACK, FileAccess.WRITE)
	if f == null or not f.store_buffer(body):
		_fail("받은 묶음을 못 씀")
		return
	f.close()
	if ProjectSettings.load_resource_pack(WEB_PACK, false):
		_read()
	else:
		_fail("받은 묶음을 못 읽음")


func _read() -> void :
	if ResourceLoader.load_threaded_request(MAIN) != OK:
		_fail("고구마 장면을 못 읽음")
		return
	_reading = true


func _process(_delta: float) -> void :
	var base: = WEB_SHARE if OS.has_feature("web") else 0.0
	if _http != null:
		var total: = _http.get_body_size()
		if total > 0:
			progress = WEB_SHARE * float(_http.get_downloaded_bytes()) / float(total)
	if not _reading:
		return
	var share: = []
	var status: = ResourceLoader.load_threaded_get_status(MAIN, share)
	if status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		progress = base + (1.0 - base) * float(share[0] if share.size() > 0 else 0.0)
	elif status == ResourceLoader.THREAD_LOAD_LOADED:
		_reading = false
		progress = 1.0
		scene = ResourceLoader.load_threaded_get(MAIN) as PackedScene
		if auto_enter:
			prepare(get_tree())
			get_tree().change_scene_to_packed(scene)
		finished.emit(true)
		queue_free()
	else:
		_reading = false
		_fail("고구마 장면 읽기 실패")


func _fail(why: String) -> void :
	push_error("goguma_door: " + why)
	finished.emit(false)
	queue_free()
