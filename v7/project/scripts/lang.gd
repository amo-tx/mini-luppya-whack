extends RefCounted






const Text = preload("res://scripts/lang_text.gd")
const TextJa = preload("res://scripts/lang_text_ja.gd")
const TextZh = preload("res://scripts/lang_text_zh.gd")


const CODES = ["ko", "en", "ja", "zh"]

const NAMES = {"ko": "한국어", "en": "English", "ja": "日本語", "zh": "简体中文"}



const ZEN = preload("res://assets/fonts/ZenMaruGothic-Bold.ttf")
const ZH_FONT = preload("res://assets/fonts/ZCOOLKuaiLe-Regular.ttf")
static var _fonts_set: = _set_fonts()
static func _set_fonts() -> bool:
	var pot: = _potato_font()
	for f in [preload("res://assets/fonts/Jua-Regular.ttf"), preload("res://assets/fonts/Pretendard-Bold.otf")]:
		# ZH_FONT first: covers 100% of simplified Chinese glyphs uniformly.
		# ZEN after it supplies Japanese kana; both keep Korean glyphs on the main font.
		if not ZH_FONT in f.fallbacks: f.fallbacks = f.fallbacks + [ZH_FONT]
		if not ZEN in f.fallbacks: f.fallbacks = f.fallbacks + [ZEN]
		if pot != null and not pot in f.fallbacks: f.fallbacks = f.fallbacks + [pot]
		for sc in ["Hira", "Kana", "Hani"]: f.set_script_support_override(sc, false)
	return true




const POTATO_CHAR: = ""
const _POT_PX: = 48

const POT_TALL: = 1.2
const POT_PAD: = 0.06
const POT_MID: = 0.36
static var _pot_tex: Texture2D
static func _potato_font() -> FontFile:
	_pot_tex = load("res://assets/sprites/potato.png")
	if _pot_tex == null: return null
	var s: = _POT_PX
	var f: = FontFile.new()
	f.fixed_size = s
	f.fixed_size_scale_mode = TextServer.FIXED_SIZE_SCALE_ENABLED
	f.set_cache_ascent(0, s, s * 0.78)
	f.set_cache_descent(0, s, s * 0.2)
	f.set_glyph_advance(0, s, POTATO_CHAR.unicode_at(0), Vector2(_pot_wide(s), 0))
	return f


static func _pot_wide(size: float) -> float:
	return size * POT_TALL * _pot_tex.get_width() / _pot_tex.get_height() + size * POT_PAD * 2.0


static func draw_potatoes(ci: CanvasItem, font: Font, base: Vector2, text: String, size: int, a: float = 1.0) -> void :
	if _pot_tex == null or not POTATO_CHAR in text: return
	var h: = size * POT_TALL
	var w: = _pot_wide(size) - size * POT_PAD * 2.0
	var at: = text.find(POTATO_CHAR)
	while at >= 0:
		var x: = font.get_string_size(text.substr(0, at), HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
		ci.draw_texture_rect(_pot_tex, Rect2(base + Vector2(x + size * POT_PAD, - size * POT_MID - h * 0.5), Vector2(w, h)), false, Color(1, 1, 1, a))
		at = text.find(POTATO_CHAR, at + 1)


static var _pot_re: RegEx
static func potato_icon(s: String) -> String:
	if now != "en" or not ("otato" in s): return s
	if _pot_re == null:
		_pot_re = RegEx.new()
		_pot_re.compile("(?<![A-Za-z])(?<!Sweet )[Pp]otato(es)?(?![A-Za-z])")
	return _pot_re.sub(s, POTATO_CHAR, true)


static var now: = "ko"

static var misses: = {}


static func from_locale(loc: String) -> String:
	var l = loc.to_lower().replace("-", "_")
	# zh_CN / zh_SG -> 简体中文；zh_TW / zh_HK / zh_MO -> keep zh too (single simplified build)
	if l.begins_with("zh"): return "zh"
	for c in CODES:
		if l == c or l.begins_with(c + "_"): return c
	return "en"

static func device() -> String:
	return from_locale(OS.get_locale())

static func table() -> Dictionary:
	match now:
		"en": return Text.EN
		"ja": return TextJa.JA
		"zh": return TextZh.ZH
	return {}

static func L(s: String) -> String:
	if now == "ko" or s == "": return s
	var t = table().get(s)
	if t == null or t == "":
		misses[s] = true
		return s
	return potato_icon(t)


const UNITS_KO = [["만", 10000.0], ["억", 100000000.0], ["조", 1000000000000.0], ["경", 1e+16], ["해", 1e+20], ["자", 1e+24], ["양", 1e+28], ["구", 1e+32], ["간", 1e+36], ["정", 1e+40], 
	["재", 1e+44], ["극", 1e+48], ["항하사", 1e+52], ["아승기", 1e+56], ["나유타", 1e+60]]
const UNITS_EN = [["K", 1000.0], ["M", 1000000.0], ["B", 1000000000.0], ["T", 1000000000000.0], ["Qa", 1e+15], ["Qi", 1e+18], ["Sx", 1e+21], ["Sp", 1e+24], ["Oc", 1e+27], ["No", 1e+30], 
	["Dc", 1.0000000000000001e+33], ["Ud", 1e+36], ["Dd", 1.0000000000000001e+39], ["Td", 1e+42], ["Qad", 1.0000000000000001e+45], ["Qid", 1e+48], ["Sxd", 1e+51], ["Spd", 1e+54], ["Ocd", 1.0000000000000002e+57], ["Nod", 1e+60], ["Vg", 1e+63]]


const UNITS_JA = [["万", 10000.0], ["億", 100000000.0], ["兆", 1000000000000.0], ["京", 1e+16], ["垓", 1e+20], ["じょ", 1e+24], ["穣", 1e+28], ["溝", 1e+32], ["澗", 1e+36], ["正", 1e+40], 
	["載", 1e+44], ["極", 1e+48], ["恒河沙", 1e+52], ["阿僧祇", 1e+56], ["那由他", 1e+60]]


const UNITS_ZH = [["万", 10000.0], ["亿", 100000000.0], ["兆", 1000000000000.0], ["京", 1e+16], ["垓", 1e+20], ["秭", 1e+24], ["穰", 1e+28], ["沟", 1e+32], ["涧", 1e+36], ["正", 1e+40],
	["载", 1e+44], ["极", 1e+48], ["恒河沙", 1e+52], ["阿僧祇", 1e+56], ["那由他", 1e+60]]

const UNIT_JA = {"개": "個", "마리": "匹", "번": "回", "초": "秒", "대": "発"}
const UNIT_ZH = {"개": "个", "마리": "只", "번": "次", "초": "秒", "대": "下"}

static func units() -> Array:
	match now:
		"en": return UNITS_EN
		"ja": return UNITS_JA
		"zh": return UNITS_ZH
	return UNITS_KO





static var _shown: = {}
static var _shown_lang: = ""
static var _num: RegEx
static func shown(s: String) -> String:
	if now == "ko" or s == "": return s
	if not has_hangul(s): return potato_icon(one(s)) if now == "en" else s

	if _shown_lang != now:
		_shown.clear()
		_shown_lang = now
	if _shown.has(s): return _shown[s]
	var t = _shown_find(s)
	if t == "":
		misses[s] = true
		t = s
	elif now == "en": t = potato_icon(one(t))
	if _shown.size() > 6000: _shown.clear()
	_shown[s] = t
	return t


static var _one: RegEx
static func one(s: String) -> String:
	if not "1 " in s: return s
	if _one == null:
		_one = RegEx.new()
		_one.compile("(?<![0-9.,])1 (times|pts|floors|treasures|Potatoes|potatoes|perfect drops|perfect waves|milestones|Kings|uses|taps|rounds|players|minigames|picks|Jackpots|helpers|Helpers)(?![A-Za-z])(?! as | the | farther| damage)")
	var out: = ""
	var at: = 0
	for m in _one.search_all(s):
		var w: = m.get_string(1)
		out += s.substr(at, m.get_start(1) - at) + (w.left(w.length() - 2) if w.ends_with("toes") else w.left(w.length() - 1))
		at = m.get_end(1)
	return out + s.substr(at) if at > 0 else s

static func has_hangul(s: String) -> bool:
	for c in s:
		if c >= "가" and c <= "힣": return true
	return false


static func form(s: String) -> Array:
	if _num == null:
		_num = RegEx.new()
		_num.compile("[0-9](?:[0-9,.]*[0-9])?(?:e[+-]?[0-9]+)?(?:(?:Qad|Qid|Sxd|Spd|Ocd|Nod|Qa|Qi|Sx|Sp|Oc|No|Dc|Ud|Dd|Td|Vg|K|M|B|T)(?![A-Za-z])|恒河沙|阿僧祇|那由他|じょ|[万億兆京垓穣溝澗正載極])?")
	var out: = ""
	var nums: = []
	var at: = 0
	for m in _num.search_all(s):
		out += s.substr(at, m.get_start() - at).replace("%", "%%") + "%s"
		nums.append(m.get_string())
		at = m.get_end()
	out += s.substr(at).replace("%", "%%")
	return [out, nums]

static func _shown_find(s: String) -> String:
	var tab: = table()
	var t = tab.get(s)
	if t != null and t != "": return t
	var f: = form(s)
	if f[1].size() > 0 or f[0] != s:
		t = tab.get(f[0])
		if t == null or t == "":
			t = tab.get(f[0].replace("%s", "%d"))
			if t != null and t != "": t = t.replace("%d", "%s")
		if t != null and t != "" and t.count("%s") == f[1].size(): return t % f[1]
	if " · " in s:
		var parts = s.split(" · ")
		var outs = []
		var any: = false
		for p in parts:
			var q = p if not has_hangul(p) else _shown_find(p)

			if q == "": q = p
			elif q != p: any = true
			outs.append(q)
		return " · ".join(outs) if any else ""
	return ""


const UNIT_EN = {"개": "", "마리": "", "번": "", "초": "s", "대": " hits"}
static func unit(u: String) -> String:
	if now == "en": return UNIT_EN.get(u, u)
	if now == "ja": return UNIT_JA.get(u, u)
	if now == "zh": return UNIT_ZH.get(u, u)
	return u
