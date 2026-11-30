extends RefCounted




const CHO: = "ㄱㄲㄴㄷㄸㄹㅁㅂㅃㅅㅆㅇㅈㅉㅊㅋㅌㅍㅎ"
const JUNG: = "ㅏㅐㅑㅒㅓㅔㅕㅖㅗㅘㅙㅚㅛㅜㅝㅞㅟㅠㅡㅢㅣ"
const JONG: = ["", "ㄱ", "ㄲ", "ㄳ", "ㄴ", "ㄵ", "ㄶ", "ㄷ", "ㄹ", "ㄺ", "ㄻ", "ㄼ", "ㄽ", "ㄾ", "ㄿ", "ㅀ", "ㅁ", "ㅂ", "ㅄ", "ㅅ", "ㅆ", "ㅇ", "ㅈ", "ㅊ", "ㅋ", "ㅌ", "ㅍ", "ㅎ"]
const VOWEL_PAIRS: = {"ㅗㅏ": "ㅘ", "ㅗㅐ": "ㅙ", "ㅗㅣ": "ㅚ", "ㅜㅓ": "ㅝ", "ㅜㅔ": "ㅞ", "ㅜㅣ": "ㅟ", "ㅡㅣ": "ㅢ"}
const FINAL_PAIRS: = {"ㄱㅅ": "ㄳ", "ㄴㅈ": "ㄵ", "ㄴㅎ": "ㄶ", "ㄹㄱ": "ㄺ", "ㄹㅁ": "ㄻ", "ㄹㅂ": "ㄼ", "ㄹㅅ": "ㄽ", "ㄹㅌ": "ㄾ", "ㄹㅍ": "ㄿ", "ㄹㅎ": "ㅀ", "ㅂㅅ": "ㅄ"}

const DIGITS: = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"]
const KO: = [["ㅂ", "ㅈ", "ㄷ", "ㄱ", "ㅅ", "ㅛ", "ㅕ", "ㅑ", "ㅐ", "ㅔ"], ["ㅁ", "ㄴ", "ㅇ", "ㄹ", "ㅎ", "ㅗ", "ㅓ", "ㅏ", "ㅣ"], ["ㅋ", "ㅌ", "ㅊ", "ㅍ", "ㅠ", "ㅜ", "ㅡ"]]
const KO_SHIFT: = {"ㅂ": "ㅃ", "ㅈ": "ㅉ", "ㄷ": "ㄸ", "ㄱ": "ㄲ", "ㅅ": "ㅆ", "ㅐ": "ㅒ", "ㅔ": "ㅖ"}
const EN: = [["q", "w", "e", "r", "t", "y", "u", "i", "o", "p"], ["a", "s", "d", "f", "g", "h", "j", "k", "l"], ["z", "x", "c", "v", "b", "n", "m"]]


const SHIFT: = "shift"
const BACK: = "back"
const LANG: = "lang"
const CLOSE: = "close"

const SYMBOLS: = [SHIFT, BACK]

var korean: = true

var shift: = false

var _composing: = false
var _last: = ""


func rows() -> Array:
	var out = [DIGITS.map( func(k): return {"key": k, "label": k, "wide": 1.0})]
	var letters = KO if korean else EN
	for i in range(3):
		var row = []
		if i == 2: row.append({"key": SHIFT, "label": "⇧", "wide": 1.5})
		for k in letters[i]:
			var typed = _shifted(k)
			row.append({"key": typed, "label": typed, "wide": 1.0})
		if i == 2: row.append({"key": BACK, "label": "⌫", "wide": 1.5})
		out.append(row)
	out.append([{"key": LANG, "label": "ABC" if korean else "한글", "wide": 5.0}, {"key": CLOSE, "label": "자판 닫기", "wide": 5.0}])
	return out

func _shifted(k: String) -> String:
	if not shift: return k
	return KO_SHIFT.get(k, k) if korean else k.to_upper()


func press(text: String, key: String, most: int) -> String:
	if text != _last: _composing = false
	var out = text
	match key:
		SHIFT: shift = not shift
		LANG:
			korean = not korean
			shift = false
			_composing = false
		BACK: out = _back(text)
		CLOSE: pass
		_:
			if key.length() == 1:

				out = _type(text, _shifted(key), most)
				shift = false
	_last = out
	return out


func reset() -> void :
	shift = false
	_composing = false
	_last = ""

func _type(text: String, ch: String, most: int) -> String:
	var vowel = JUNG.contains(ch)
	if not vowel and not CHO.contains(ch):
		_composing = false
		return text + ch if text.length() < most else text
	var parts = _split(text.right(1)) if _composing and text != "" else []
	var head = text.left(-1) if not parts.is_empty() else text
	var made = ""
	if not parts.is_empty():
		var cho: String = parts[0]
		var jung: String = parts[1]
		var jong: String = parts[2]
		if vowel:
			if cho != "" and jung == "": made = _join(cho, ch, "")
			elif jung != "" and jong == "" and VOWEL_PAIRS.has(jung + ch): made = _join(cho, VOWEL_PAIRS[jung + ch], "")
			elif jong != "":

				var keep = ""
				var move = jong
				for pair in FINAL_PAIRS:
					if FINAL_PAIRS[pair] == jong:
						keep = pair[0]
						move = pair[1]
				made = _join(cho, jung, keep) + _join(move, ch, "")
		elif cho != "" and jung != "":
			if jong == "" and JONG.has(ch): made = _join(cho, jung, ch)
			elif jong != "" and FINAL_PAIRS.has(jong + ch): made = _join(cho, jung, FINAL_PAIRS[jong + ch])
	if made == "":
		if text.length() >= most: return text
		_composing = true
		return text + ch
	if (head + made).length() > most: return text
	_composing = true
	return head + made

func _back(text: String) -> String:
	if text == "": return text
	var head = text.left(-1)
	var parts = _split(text.right(1)) if _composing else []
	if parts.is_empty():
		_composing = false
		return head
	var cho: String = parts[0]
	var jung: String = parts[1]
	var jong: String = parts[2]
	if jong != "":
		var keep = ""
		for pair in FINAL_PAIRS:
			if FINAL_PAIRS[pair] == jong: keep = pair[0]
		return head + _join(cho, jung, keep)
	if jung != "":
		for pair in VOWEL_PAIRS:
			if VOWEL_PAIRS[pair] == jung: return head + _join(cho, pair[0], "")
		if cho != "": return head + cho
	_composing = false
	return head


static func _split(c: String) -> Array:
	if c == "": return []
	var code = c.unicode_at(0)
	if code >= 44032 and code <= 55203:
		var n = code - 44032
		return [CHO[n / 588], JUNG[(n % 588) / 28], JONG[n % 28]]
	if CHO.contains(c): return [c, "", ""]
	if JUNG.contains(c): return ["", c, ""]
	return []

static func _join(cho: String, jung: String, jong: String) -> String:
	if jung == "": return cho
	if cho == "": return jung
	return String.chr(44032 + (CHO.find(cho) * 21 + JUNG.find(jung)) * 28 + JONG.find(jong))
