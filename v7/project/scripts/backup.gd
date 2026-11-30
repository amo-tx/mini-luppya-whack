extends Node






const Rank = preload("res://scripts/rank.gd")
const FILE = "user://backup.json"
const EVERY = 300.0

const GAP = 30.0
const CODE_CHARS = "23456789ABCDEFGHJKMNPQRSTUVWXYZ"
const CODE_LENGTH = 12
const TIMEOUT = 8.0

var live: = false
var server: = Rank.SERVER
var path: = ""

var fake: Callable

var data: Dictionary = {}

var since: = EVERY
var busy: = false

func enabled() -> bool:
	return fake.is_valid() or (live and server != "")

func start() -> void :
	load_file()

func load_file() -> void :
	data = {}
	if path == "" or not FileAccess.file_exists(path): return
	var parsed = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not parsed is Dictionary: return
	var id = str(parsed.get("locker", ""))
	if id.length() == 32 and id.is_valid_hex_number(): data.locker = id.to_lower()
	var code = str(parsed.get("code", ""))
	if valid_code(code): data.code = code
	if parsed.get("sent", null) is String: data.sent = parsed.sent

func save_file() -> void :
	if path == "": return
	var temp = path + ".tmp"
	var file = FileAccess.open(temp, FileAccess.WRITE)
	if file == null: return
	file.store_string(JSON.stringify(data))
	file.close()
	DirAccess.rename_absolute(ProjectSettings.globalize_path(temp), ProjectSettings.globalize_path(path))


func forget() -> void :
	data = {}
	since = EVERY
	if path != "" and FileAccess.file_exists(path): DirAccess.remove_absolute(ProjectSettings.globalize_path(path))

func locker() -> String:
	var id = str(data.get("locker", ""))
	if id.length() != 32:
		id = Crypto.new().generate_random_bytes(16).hex_encode()
		data.locker = id
		save_file()
	return id


func code() -> String:
	return str(data.get("code", ""))


static func shown(c: String) -> String:
	return "%s-%s-%s" % [c.substr(0, 4), c.substr(4, 4), c.substr(8, 4)] if c.length() == CODE_LENGTH else c

static func valid_code(c: String) -> bool:
	if c.length() != CODE_LENGTH: return false
	for ch in c:
		if not CODE_CHARS.contains(ch): return false
	return true


static func typed_code(typed: String) -> String:
	var c = RegEx.create_from_string("[^0-9A-Z]").sub(typed.to_upper(), "", true)
	return c if valid_code(c) else ""



func push(save: String, rank_device: String, force: bool = false, done: Callable = Callable()) -> void :
	since = 0.0
	var key = save.sha256_text()
	var same = code() != "" and key == str(data.get("sent", ""))
	if not enabled() or busy or save == "" or (same and not force):
		if done.is_valid(): done.call(200 if code() != "" else 0, {})
		return
	busy = true
	_send("/backup", {"locker": locker(), "save": save, "rank": rank_device}, func(status: int, body: Dictionary):
		busy = false
		if status == 200 and valid_code(str(body.get("code", ""))):
			data.code = str(body.code)
			data.sent = key
			save_file()
		if done.is_valid(): done.call(status, body))


func restore(c: String, done: Callable) -> void :
	if not enabled() or busy:
		done.call(0, {})
		return
	busy = true
	_send("/restore", {"code": c, "locker": locker()}, func(status: int, body: Dictionary):
		busy = false
		var ok = status == 200 and body.get("save", null) is String and valid_code(str(body.get("code", "")))
		if ok:
			data.code = str(body.code)
			data.sent = str(body.save).sha256_text()
			save_file()
		done.call(status if ok or status != 200 else 0, body))

func _send(route: String, body: Dictionary, done: Callable) -> void :
	if route == "/backup": body = Rank.tagged(body)
	if fake.is_valid():
		var answer: Array = fake.call("POST", route, body)
		done.call(int(answer[0]), answer[1] if answer[1] is Dictionary else {})
		return
	if not enabled() or not is_inside_tree():
		done.call(0, {})
		return
	var request = HTTPRequest.new()
	request.timeout = TIMEOUT
	add_child(request)
	request.request_completed.connect( func(result: int, status: int, _headers: PackedStringArray, raw: PackedByteArray):
		request.queue_free()
		var parsed = JSON.parse_string(raw.get_string_from_utf8()) if raw.size() > 0 else null
		done.call(status if result == HTTPRequest.RESULT_SUCCESS else 0, parsed if parsed is Dictionary else {}))
	var error = request.request(server.trim_suffix("/") + route, PackedStringArray(["Content-Type: application/json"]), HTTPClient.METHOD_POST, JSON.stringify(body))
	if error != OK:
		request.queue_free()
		done.call(0, {})
