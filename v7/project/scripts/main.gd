extends Node2D





















































const T = preload("res://scripts/tuning.gd")
const Sound = preload("res://scripts/sound.gd")
const JUA = preload("res://assets/fonts/Jua-Regular.ttf")
const BODY = preload("res://assets/fonts/Pretendard-Bold.otf")
const ZH_FONT = preload("res://assets/fonts/ZCOOLKuaiLe-Regular.ttf")
const Lang = preload("res://scripts/lang.gd")
const Licenses = preload("res://scripts/licenses.gd")
const Jar = preload("res://scripts/jar.gd")
const Tower = preload("res://scripts/tower.gd")
const Dig = preload("res://scripts/dig.gd")
const Cling = preload("res://scripts/cling.gd")
const Whack = preload("res://scripts/whack.gd")
const Rank = preload("res://scripts/rank.gd")
const Backup = preload("res://scripts/backup.gd")
const TouchKeys = preload("res://scripts/touch_keys.gd")

const CREDITS = [["제작", "@febrero_"], ["루뺘 그림", "@monyami_"], ["시작 화면 곡", "OtoLogic"], 
	["효과음 일부", "earshot (MIT)"], ["글꼴", "주아 · Pretendard (OFL)"], ["엔진", "Godot Engine (MIT)"]]





const ARTIST_URL = "https://x.com/monyami_"
const ARTIST_PICS = ["lupa_2", "lupa_extra2", "lupa_extra4"]
const ARTIST_HEAD = "루뺘를 그린 작가님"
const ARTIST_NAME = "모냐미"
const ARTIST_HANDLE = "@monyami_"
const ARTIST_LINES = ["게임 속 귀여운 루뺘는 모두", "모냐미 작가님의 그림이에요!"]
const ARTIST_GO = "작가님 트위터 보러 가기"

const INK = Color("4a2f24")
const PAPER = Color("fbf3e0")
const SOIL = Color("8a5a3a")
const SOIL_EDGE = Color("6b4226")
const SOIL_HOLE = Color("5c381f")
const GOLD = Color("c8901a")
const PAIR_GLOW = Color("ffcf3a")
const LEGEND_HUES = ["ff8fb1", "ffd75e", "8fe3a0", "7fd0ff", "c79bff"]

const TIER_EDGE = {"common": Color("a9b1bd"), "rare": Color("4f8fe8")}
const FEVER_GLOW = Color("ffb52e")
const WARN = Color("d9482b")

const LOCK_HINT = Color("9c4f2e")
const STICKER_INK = Color("5a3b33")
const SHADE = Color(0.29, 0.18, 0.14, 0.34)
const SHIELD = Color("6fb4f0")
const WARD = Color("ffb52e")
const LEFT = HORIZONTAL_ALIGNMENT_LEFT
const CENTER = HORIZONTAL_ALIGNMENT_CENTER
const RIGHT = HORIZONTAL_ALIGNMENT_RIGHT


const PICTURES = {
	"potato": "sprites/potato", "candy": "icons/candy_mini", "sparkle": "ui/open_sparkle", "burst": "ui/open_burst", "star": "sprites/item_star", 
	"grabber": "ui/slider_grabber", "sprout": "props/event_sprout", "result_eat": "sprites/result_eat", "result_stand": "sprites/result_stand", 
	"candy_big": "icons/candy", "buddy": "sprites/lupa_2", "stall": "props/shop_stall", "merchant": "sprites/lupa_extra4", 
	"sky_cloud_0": "bg/sky_cloud_0", "sky_cloud_1": "bg/sky_cloud_1", "sky_cloud_2": "bg/sky_cloud_2", 
	"sky_shade_0": "bg/sky_cloud_0_shade", "sky_shade_1": "bg/sky_cloud_1_shade", "sky_shade_2": "bg/sky_cloud_2_shade", 
	"sky_hill": "bg/sky_hill", "sky_moon": "bg/sky_moon", "sky_glow": "bg/sky_glow", "sky_twinkle": "bg/sky_twinkle", "sky_grain": "bg/sky_grain", 
	"field_soil": "bg/field_soil", "field_grass": "bg/field_grass", "field_ridge": "bg/field_ridge", "field_clump": "bg/field_clump", 
	"roro": "pests/roro", "tower_mound": "props/tower_mound", "rebirth_star": "sprites/rebirth_star", 
	"attend_mound": "launch/mound", "attend_sprout": "launch/sprout", "attend_flowers_0": "launch/flowers_0", "attend_flowers_3": "launch/flowers_3", 
	"attend_flowers_5": "launch/flowers_5", "attend_farmer": "sprites/lupa_drummer", 
	"dig_soil": "dig/soil", "dig_wall": "dig/wall", "dig_rock_0": "dig/rock_0", "dig_rock_1": "dig/rock_1", "dig_rock_2": "dig/rock_2", "dig_rock_big": "dig/rock_big", 
	"dig_potato_1": "dig/potato_1", "dig_potato_2": "dig/potato_2", "dig_potato_3": "dig/potato_3", "dig_root_0": "dig/root_0", "dig_root_1": "dig/root_1", 
	"dig_root_2": "dig/root_2", 
	"cling_potato": "cling/potato", "cling_potato_bite_1": "cling/potato_bite_1", "cling_potato_bite_2": "cling/potato_bite_2", 
	"cling_potato_bite_3": "cling/potato_bite_3", 
	"cling_king": "cling/king", "cling_king_bite_1": "cling/king_bite_1", "cling_king_bite_2": "cling/king_bite_2", "cling_king_bite_3": "cling/king_bite_3", 
	"cling_candy": "cling/candy", "cling_candy_bite_1": "cling/candy_bite_1", "cling_candy_bite_2": "cling/candy_bite_2", "cling_candy_bite_3": "cling/candy_bite_3"
}

const SHARD_TINT = Color(1.25, 1.0, 0.45)


const SKIES = [[Color("b9dbe2"), Color("f4ecd4")], [Color("8ecbee"), Color("e6f3df")], [Color("a5c8e6"), Color("fbe3b0")], 
	[Color("f0a078"), Color("fde0a6")], [Color("6d68a6"), Color("f2ab8e")], [Color("1c2750"), Color("4b4d84")], 
	[Color("34406f"), Color("c99aae")], [Color("8fb0d8"), Color("fbc99a")]]
const SKY_BLEND: = 8.0
const NIGHT_SKY: = 5


const ENDLESS_SKIES = [5, 6, 7, 0, 1, 2, 3, 4]

const SKY_MOODS = [[0.0, 0.0], [0.0, 0.0], [0.2, 0.0], [0.85, 0.05], [0.55, 0.45], [0.0, 0.85], [0.4, 0.55], [0.75, 0.08]]

const SKY_NIGHT = [0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.5, 0.0]
const TITLE_MOODS = [[0.0, 0.0], [0.25, 0.0], [0.85, 0.05], [0.5, 0.45], [0.05, 0.85], [0.0, 1.0]]


const TITLE_SKIES = [[Color("acd9ee"), Color("f7f5e6")], [Color("a3c7e3"), Color("fbe8c8")], [Color("e3b39c"), Color("fbe3c0")], 
	[Color("8c88b6"), Color("ecc1aa")], [Color("3b4780"), Color("6e6fa3")], [Color("1b2550"), Color("43477e")]]

const LOGO_GAP: = 6
const LOGO_PINK = Color("de5a7e")

















const HUB_K: = 0.85
const MY_SCALE: = 1.1
const MY_MOST: = 510.0
const HUB_OLD_GROUND: = 370.0
const HUB_OLD_HEADS: = 60.0
const HUB_TOP: = 150.0
const HUB_LUPPYA_DOWN: = 60.0
const HUB_GROUND_H: = 330.0
const HUB_SLIDE: = 0.35
const HUB_ACT_H: = 112.0 * HUB_K
const HUB_ACT_DOWN: = 80.0 * HUB_K
const HUB_ROW_DOWN: = 214.0 * HUB_K
const HUB_ROW_H: = 90.0 * HUB_K
const HUB_HEADS: = 60.0 * HUB_K
const HUB_UNDER: = 105.0
const HUB_ROOM: = 700.0
const MY_GROW: = 1.2
const MY_BIG: = 1.25

const GOLD_ID = "gold"
const DEX_COLS: = 5
const DEX_AUG_ROW: = 56.0





const BOOK_H: = 1040.0
const BOOK_PAD_L: = 22.0
const BOOK_PAD_R: = 34.0
const DEX_INFO_H: = 230.0
const BOOK_ROW_Y: = 22.0
const BOOK_ROW_H: = 72.0
const BOOK_TAB_W: = 120.0
const BOOK_SUB_Y: = 102.0
const BOOK_SUB_H: = 78.0
const DEX_TOP: = 194.0
const BOOK_LIST_Y: = 116.0

const FRAMES = {"clock_plate": 20, "button": 18, "button_pressed": 18, "button_primary": 18, "button_primary_pressed": 18, "popup": 34, 
	"bar_back": 8, "bar_fill": 8}
const STAR_TINT = Color("cfe9ff")
const SLIDER_NAMES = {"music": "배경음", "sfx": "효과음"}

const MOUSE = -1


var muted: = false
var seed_value: = 0
var view_override: = Vector2.ZERO

var options_path: = "user://options.cfg"

var goguma_played: = false
var progress_path: = "user://progress.cfg"

var auto: = 0.0

var pc: = false
var pc_auto: = true
var pc_device: = false


var notch: = 0.0
var notch_auto: = false
var notch_left: = 0.0

var mouse_at: = Vector2.ZERO
var mouse_in: = false
var sweep_left: = 0.0

var spared: Array = []

var art: Dictionary = {}
var boxes: Dictionary = {}
var sound: Node

var sky_force: = -1.0

var title_dark: = 0.0

var logo_font: = _make_logo_font()
var ad_font: = _make_logo_font(2)
var rng: = RandomNumberGenerator.new()

var luck_got: = 0
var luck_rng: = RandomNumberGenerator.new()
var luck_on: = true

var spawned: = 0

var luppyas: Array = []
var stars: Array = []
var star_left: = 0.0

var area_left: = 0.0
var area_pop: = 0.0
var settings_open: = false

var drags: Dictionary = {}
var rings: Array = []
var floats: Array = []
var bits: Array = []
var sparks: Array = []

var looks: = {"sparkle": true}
var look: = "sparkle"
var looks_tab: = false

var look_hub: = true
var fx_rng: = RandomNumberGenerator.new()

var shapes: = {}
var slots: Array = []
var candy: = 0
var shown: = 0.0
var caught: = 0
var combo: = 0
var best_combo: = 0
var combo_left: = 0.0
var combo_pop: = 0.0
var counter_pop: = 0.0
var clock: = 0.0
var spawn_left: = 0.0

var title: = false


var food: = 0.0
var lv: = 1

var feed_steps: = 0
var look_pop: = 0.0





var squish: = {"x": 0.0, "v": 0.0}
var tilt: = {"x": 0.0, "v": 0.0}
var hop_age: = -1.0
var food_age: = 9.0
var lv_age: = 9.0
var press_age: Dictionary = {}
var win_age: = 9.0
var win_seen: = ""
var look_shown: = -1.0
var draw_base: = Transform2D.IDENTITY
var win_base: = Transform2D.IDENTITY
var pressing: Array = []
var still: = Rect2()
var hub_save_left: = -1.0
var games_open: = false





var launch: = false
const LaunchLook = preload("res://scripts/launch_look.gd")
var launch_in: = 9.0

var launch_nudge: = 0.0

var launch_out: = -1.0
var artist_again: = false
var game_info_open: = false

var game_page: = 0
var page_swipes: = {}


var page_shift: = 0.0
var page_from: = 0.0
var page_t: = 9.0
var page_who: = -1
var page_grab: = 0.0
var page_pull: = Vector2.ZERO

var page_pop: = -1.0
var page_back: = false



var vids: Array = []
var vid_game: = -1
var vid_age: = 0.0
var vid_clip: = [-1, -1]
var vid_ready: = [false, false]
var vid_on: = true

var previews: = {}


var shot_bare: = false


var shot_clean: = false

const SHOT_CLEAN_BAND: = 300.0
const SHOT_BARE_IDS = ["settings", "mini_pause"]

var jar_from: = Vector2.ZERO
var jar_from_long: = 300.0

var hub_lucky: float = T.TAP_LUCKY


const FOOD_MOST: = 1e+300

var FOOD_WIDE: = 9.999e+55

const SHARD_MOST: = 999999999






var crew: Dictionary = {}
var crew_open: = false

var crew_cheer: Dictionary = {}

var boosts: Dictionary = {}
var boost_open: = false


var boost_ten: = false
var crew_ten: = false
var boost_looks: = false


var hub_stats: Dictionary = {}
var trophy_paid: Dictionary = {}
var trophy_told: Dictionary = {}
var trophy_open: = false
var food_bit: = 0.0
var work_tick: = -1.0
var wall_seen: = 0.0
var away_food: = 0.0
var fake_wall: = -1.0
var fake_tick: = -1.0

var fake_clear: = -1.0

var hub_up: = 1.0
const AWAY_GAP: = 2.0



var jar = null
var jar_in: = 0.0
var jar_aim = null


var jar_best: = 0
var jar_prev: = 0

var jar_paid: = 0
var jar_got: = 0.0

var jar_flash: = {}

var jar_trails: Array = []

var jar_flies: Array = []
const JAR_FLY_TIME: = 0.9
const JAR_FLY_SPEED: = 700.0
const JAR_TRAIL_TIME: = 0.45


var jar_zoom: = 1.0
var jar_look: = Vector2(0.5, 0.5)
var jar_fingers: = {}
var jar_pinch: = {}



var tower = null
var tower_in: = 0.0
var tower_cam: = 0.0
var tower_best: = 0
var tower_prev: = 0
var tower_paid: = 0
var tower_got: = 0.0
var tower_flash: = {}

var tower_ad: = {}
var tower_ad_wait: = -1.0



var tower_look: = {}


var tower_pics: = {}
var tower_hop: = -1.0
var tower_hop_big: = false
var tower_sad: = -1.0




var dig = null
var dig_in: = 0.0
var dig_best: = 0
var dig_deep: = 0

var dig_roro_tells: = 0
var dig_roro_now: = false
var dig_prev: = 0
var dig_prev_deep: = 0
var dig_paid: = 0
var dig_got: = 0.0
var dig_flash: = {}
var dig_pops: Array = []
var dig_bits: Array = []
var dig_lean: = 0.0




var dig_ad: = {}
var dig_ad_wait: = -1.0
var dig_view: = {}
var dig_hop: = -1.0
var dig_flies: Array = []
var dig_glow: = -1.0
var dig_poof: = -1.0






var cling = null
var cling_ad: = {}
var cling_ad_wait: = -1.0
var cling_view: = {}
var cling_hop: = -1.0
var cling_hop_big: = false
var cling_sad: = -1.0
var cling_glow: = -1.0
var cling_in: = 0.0
var cling_best: = 0
var cling_top: = 0

var cling_from: = 1


var cling_fives: Array = []
var cling_quick_new: = false
var cling_prev: = 0
var cling_prev_top: = 0


# 动画帧数（原版打地鼠透明视频逐帧抽出）
const WHACK_ANIM_N = {"peek": 35, "happy": 8, "hurt": 14, "bomb": 4}

# ---- 第 7 个小游戏：打地鼠 ----
var whack = null
var whack_in: = 0.0
var whack_prev: = 0
var whack_best: = 0
var whack_gold: = 0
var whack_got: = 0.0
var whack_paid: = 0
var whack_diff: = 1
var whack_settled: = false
var whack_flash: = {}


const Gazua = preload("res://scripts/gazua.gd")
var gazua = null
var gazua_bet: Dictionary = gazua_none()

var gazua_pick: Dictionary = gazua_pick_none()

var gazua_replay: Dictionary = gazua_replay_none()
var gazua_profit: = 0.0
var gazua_day: = ""
var gazua_today: = 0.0

var gazua_won: = 0.0
var gazua_lost: = 0.0
var gazua_fake: = false
var gazua_clock: = -1.0
var cling_paid: = 0
var cling_got: = 0.0
var cling_flash: = {}
var cling_pops: Array = []
var cling_falls: Array = []
var cling_bit: = 0
var over: = false
var over_wait: = -1.0
var cleared: = false
var clear_wait: = -1.0
var endless: = false

var wave_seen: = -1
var banner: Dictionary = {}
var kings: = 0
var kings_caught: = 0
var boss_next: = 0.0
var boss_turns: = 0
var king_cards: = 0
var chief_slot: = 0
var chiefs: = 0
var chiefs_caught: = 0
var group: = 0
var best_candy: = 0
var best_time: = 0.0
var new_best: = false
var pressed_id: = ""
var pressed_left: = 0.0

var screen_guard: = 0.0
var _auto_left: = 0.0

var shards: = 0
var credited: = 0

var fed: = 0.0
var earned: = 0

var moved: = 0.0

var ups: Dictionary = {}
var shop_open: = false

var buys: Dictionary = {}
var cart: Dictionary = {}
var market_open: = false
var cart_waves: = 0

var cart_next: = 0.0


var log_dir: = "user://판기록"
const LOG_EVERY: = 15.0
var run_log: Dictionary = {}

var mini_log: Dictionary = {}

var rank = Rank.new()




var rank_board: = ""
var rank_scroll: = 0
var rank_drags: Dictionary = {}
var rank_note: = ""
var rank_note_bad: = false
var rank_loading: = false
var rank_fetched: = -1000000
var rank_naming: = false
var rank_busy: = false
var name_note: = ""
var name_layer: CanvasLayer = null
var name_field: LineEdit = null

var name_keys: = TouchKeys.new()
var name_keys_open: = false
var rank_setup: = false


var backup = Backup.new()
var backup_open: = false
var backup_wait: = false
var backup_note: = ""
var backup_note_bad: = false
var name_mode: = "nick"
var log_next: = 0.0


var spicy_open: = 0
var spicy_pick: = 0
var opened_now: = false

var star_now: = false

var endless_shards: = 0
var shard_clock: = 0.0
var endless_caught: = 0
var shard_pop: = 0.0

var augs: Dictionary = {}
var offer: Array = []
var wave_picks: = 0
var picks_queued: = 0
var rerolls: = 0

var legends_on: = true
var offer_tier: = ""

var bonus_on: = true
var wave_lost: = 0

var fever_on: = true
var fever: = 0
var fever_need: = 0
var fever_left: = 0.0
var fever_pop: = 0.0

var held: = false

var event: Dictionary = {}
var event_at: = -1.0
var last_event: = ""
var drops: Array = []
var drop_left: = 0.0
var sprouts: Array = []



var ads: Array = []
var ad_left: = 0.0
var ad_queue: = 0
var ad_next: = INF
var ad_bursts: = 0
var ads_on: = true
var swipes: Dictionary = {}





var pests: Array = []
var pest_next: = INF
var last_pest: = ""
var pests_on: = true
var grabs: Dictionary = {}

var bin_k: = 0.0

var rubs: Dictionary = {}

var holds: Dictionary = {}

var feed_holds: Dictionary = {}
var feed_batch: = false

var feed_quiet_db: = 0.0

var feed_hush: = false

var dex: Dictionary = {}
var dex_open: = false
var dex_pick: = -1

var dex_augs: = false

var dex_tier: = "common"
var seen: Dictionary = {}



var dex_hub: = false
var dex_page: = "looks"
var rare_met: Dictionary = {}
var dex_pics: Dictionary = {}


var goals_open: = false
var stats: Dictionary = {}
var goal_paid: Dictionary = {}
var goal_told: Dictionary = {}
var goal_pop: = 0.0
var goals_on: = true
var run_lost: = 0

var unsaved: = false

var dot_seen: Dictionary = {}

var nudge_time: = 0.0
var nudge_due: = false
var nudge_age: = -1.0

var games_tipped: = false
var games_tip_age: = 0.0
var games_tip_dim_off: = false
var games_tip_on: = true
var games_tip_box: StyleBoxFlat

var perfect_gain: = 0

var guide: Dictionary = {}
var tip: Dictionary = {}

var credits_open: = false
var license_layer: CanvasLayer



var lang_open: = false
var lang_first: = false
var lang_saved: = false
var lang_tip: = false

var banners: Array = []
var introduced: Dictionary = {}
var debuts: Array = []




var met: Dictionary = {}
var meet: Array = []
var meet_due: Array = []
var meet_age: = 0.0
var meets_on: = true


var artist_seen: = false
var artist_on: = true
var artist_age: = 0.0



const CODE_TIP_FEEDS: = 20
const CODE_TIP_HUB: = 90.0
var code_tip_on: = false
var code_tip_seen: = false
var code_tip_due: = false
var code_tip_age: = 0.0
var code_tip_hub: = 0.0
var code_tip_feeds: = 0
var code_tip_away: = false
var code_tip_joined: = -1
var code_tip_note: = ""
var links_live: = true
var last_link: = ""

var breath_left: = 0.0
var ease_left: = 0.0
var endless_from: = 0.0
var zest_seen: = 0

var confirm: = ""

var stolen: Dictionary = {}
var found: Array = []
var star_bonus: = 0
var late_bonus: = 0

var paid: Dictionary = {}

var buddy_left: = 0.0
var buddy_pop: = 0.0

var potato_left: = 0.0

var fertile_left: = 0.0

var hops: Dictionary = {}
var pops: Array = []
var zaps: Array = []

var item_left: = 0.0
var bread_left: = 0.0

var sneak_left: = 0.0
var signals: Array = []

var friends: Dictionary = {}
var friend_left: Dictionary = {}
var friend_pop: Dictionary = {}
var friends_tab: = false
var more_tab: = false
var hard_charge: = 0
var cheering: = false

var lost: Dictionary = {}

var masks: Dictionary = {}
var look_only: Array = []
var rare_only: Array = []
var rare: Dictionary = {}
var rare_on: = true
var pass_on: = true
var attend_on: = true
var rare_last: = ""
var rare_wait: = 0.0
var rare_taps: = 0.0
var boons: Dictionary = {}


var hub_fever_left: = 0.0
var hub_fever_taps: = 0.0
var hub_fever_on: = true
var hub_fever_base: float = T.HUB_FEVER_CHANCE

var hub_fever_age: = 99.0
var meteors: Array = []
var auto_bit: = 0.0
var meteor_wait: = 0.0
var hub_ad: = {}
var hub_ad_wait: = -1.0
var hub_ad_view: = {}
var ad_fever_left: = 0.0
var naps: = 0
var picnics: = 0
var picnic_on: = false
var away_nap: = false
const ICE = Color("8fd4ff")
const NOTCH_BAND = Color("15151a")

var buzz_on: = true
var can_buzz: = false

var fps: = T.FPS_DEFAULT

var fps_menu: = false

func _notification(what: int) -> void :
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		_hold(true)
		_away_pause()
	elif what == NOTIFICATION_APPLICATION_FOCUS_IN or what == NOTIFICATION_APPLICATION_RESUMED: _hold(false)
	elif what == NOTIFICATION_WM_MOUSE_EXIT: mouse_in = false
	elif what == NOTIFICATION_WM_GO_BACK_REQUEST and sound != null:
		_hold(false)
		_back()


	if what == NOTIFICATION_APPLICATION_FOCUS_OUT and OS.has_feature("web") and sound != null:
		_bank()
		_jar_record()
		_jar_pay()
		_tower_record()
		_tower_pay()
		_dig_record()
		_dig_pay()
		_cling_record()
		_cling_pay()
		_mini_write()
		if backup.since >= Backup.GAP: _backup_push()
	if (what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_APPLICATION_PAUSED) and sound != null:
		_bank()
		_jar_record()
		_jar_pay()
		_tower_record()
		_tower_pay()
		_dig_record()
		_dig_pay()
		_cling_record()
		_cling_pay()
		_rank_catch()
		_rank_grow()
		if not over and not cleared: _save_log(true)
		if (jar != null and jar.end < 0.0) or (tower != null and tower.end < 0.0) or (dig != null and dig.end < 0.0) or (cling != null and cling.end < 0.0): _save_mini_log("앱 닫음")

		_mini_write()

		if backup.since >= Backup.GAP: _backup_push()




func _away_pause() -> void :
	if sound == null: return
	if mini_live():
		if not mini_pause and not settings_open: _mini_pause_open()
	elif not title and not over and not cleared and not settings_open: _open_settings(true)


func _hold(on: bool) -> void :
	if held and not on: _ease()
	held = on
	if on: _drop_drags()
	if sound != null: sound.pause_music(on)


func _ease() -> void :
	if on_board(): ease_left = T.RESUME_TIME


func _buzz(ms: int) -> void :
	if buzz_on and can_buzz and not muted: Input.vibrate_handheld(ms)


func _apply_fps() -> void :
	if rank.live: Engine.max_fps = fps

func _init() -> void :
	rank.name = "Rank"
	add_child(rank)
	backup.name = "Backup"
	add_child(backup)

func _ready() -> void :
	setup()



func setup() -> void :
	if sound != null: return
	attend_rng.randomize()

	JUA.set_fallbacks([BODY, ZH_FONT])
	BODY.set_fallbacks([ZH_FONT])

	if DisplayServer.get_name() == "headless": vid_on = false
	if pc_auto:
		pc_device = not (OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios"))
		pc = pc_device

	notch_auto = notch_auto or OS.has_feature("android")
	for kind in T.KINDS.values():
		for id in kind.art: art[id] = load("res://assets/sprites/%s.png" % id)
	for id in PICTURES: art[id] = load("res://assets/%s.png" % PICTURES[id])
	_pack_sky_art()

	for id in T.AUGMENTS: art["aug_" + id] = load("res://assets/icons/aug/%s.png" % id)
	for id in T.AD_PICS: art[id] = load("res://assets/ads/%s.png" % id)
	for item in T.ITEMS.values(): art[item.art] = load("res://assets/sprites/%s.png" % item.art)
	for mate in T.FRIENDS.values(): art[mate.art] = load("res://assets/sprites/%s.png" % mate.art)
	for id in T.JAR_LADDER + [T.JAR_POTATO_ART, T.JAR_HELP_ART]: art[id] = load("res://assets/sprites/%s.png" % id)
	for id in T.TOWER_LUPS: art[id] = load("res://assets/sprites/%s.png" % id)
	for id in T.HEAD_FACES: art[id] = load("res://assets/sprites/%s.png" % id)
	for id in ARTIST_PICS: art[id] = load("res://assets/sprites/%s.png" % id)
	art["bg_field_soil"] = load("res://assets/bg/field_soil.png")
	art["bg_field_clump"] = load("res://assets/bg/field_clump.png")
	art["bg_field_grass"] = load("res://assets/bg/field_grass.png")

	# 第 7 个小游戏：打地鼠帧动画
	for wa in WHACK_ANIM_N.keys():
		for i in range(int(WHACK_ANIM_N[wa])):
			var fid: String = "%s_%02d" % [wa, i]
			art[fid] = load("res://assets/whack/anim/%s.png" % fid)


	look_only = T.MY_LOOKS.filter( func(id): return not art.has(id))
	rare_only = T.RARE_LOOKS.filter( func(id): return not art.has(id))
	for id in ["buddy"] + T.FRIENDS.values().map( func(mate): return mate.art): _make_mask(id)
	for id in FRAMES:
		var box = StyleBoxTexture.new()
		box.texture = load("res://assets/ui/%s.png" % id)
		box.set_texture_margin_all(FRAMES[id])
		boxes[id] = box
	var pill = StyleBoxFlat.new()
	pill.set_border_width_all(2)
	pill.set_corner_radius_all(19)
	pill.anti_aliasing = true
	boxes["pill"] = pill
	games_tip_box = StyleBoxFlat.new()
	games_tip_box.draw_center = false
	games_tip_box.set_corner_radius_all(22)
	games_tip_box.anti_aliasing = true
	var pair = StyleBoxFlat.new()
	pair.set_border_width_all(7)
	pair.set_corner_radius_all(26)
	pair.anti_aliasing = true
	boxes["pair"] = pair


	for id in ["card_rim", "card_rim_back"]:
		var rim = StyleBoxFlat.new()
		rim.draw_center = false
		rim.border_color = Color(1.0, 1.0, 1.0, CARD_RIM if id == "card_rim" else CARD_RIM_BACK)
		rim.set_border_width_all(4 if id == "card_rim" else 3)
		rim.set_corner_radius_all(18 if id == "card_rim" else 16)
		rim.anti_aliasing = true
		boxes[id] = rim
	boxes["card_shade"] = _flat_box(Color(0.0, 0.0, 0.0, 0.0), 18, Color(INK, CARD_SHADE), 18, 6.0)


	boxes["ad_card"] = _flat_box(AD_PAPER, AD_ROUND, Color(INK, AD_SHADE), 18, 6.0)
	boxes["notice_card"] = _flat_box(AD_PAPER, 28, Color(INK, AD_SHADE), 18, 6.0)
	var ad_rim = StyleBoxFlat.new()
	ad_rim.draw_center = false
	ad_rim.set_border_width_all(int(AD_RIM))
	ad_rim.set_corner_radius_all(AD_ROUND)
	ad_rim.anti_aliasing = true
	boxes["ad_rim"] = ad_rim
	var ad_glass = StyleBoxFlat.new()
	ad_glass.set_border_width_all(1)
	ad_glass.set_corner_radius_all(26)
	ad_glass.anti_aliasing = true
	boxes["ad_glass"] = ad_glass

	for id in ["jar_glass", "jar_edge"]:
		var glass = StyleBoxFlat.new()
		glass.corner_radius_bottom_left = 44
		glass.corner_radius_bottom_right = 44
		glass.anti_aliasing = true
		if id == "jar_glass": glass.bg_color = Color(1.0, 1.0, 1.0, 0.24)
		else:
			glass.draw_center = false
			glass.set_border_width_all(7)
			glass.border_width_top = 0
			glass.border_color = Color(1.0, 1.0, 1.0, 0.85)
		boxes[id] = glass
	_make_shapes()
	_make_wood_boxes()
	boxes.bar_fill.modulate_color = Color("f0b445")

	can_buzz = can_buzz or OS.has_feature("android") or OS.has_feature("web_android")
	sound = Sound.new()
	sound.muted = muted

	_load_options()
	_load_progress()

	mini_resume = _mini_find()

	rank.live = is_inside_tree() and get_tree().current_scene == self
	_apply_fps()
	rank.rainbow_owned = rainbow_name()
	if rank.live:
		rank.path = Rank.FILE
		rank.start()
		rank.check_version()
	backup.live = rank.live
	code_tip_on = backup.live
	if backup.live:
		backup.path = Backup.FILE
		backup.start()
	add_child(sound)
	if held: sound.pause_music(true)
	go_home()

	launch = rank.live

	if rank.live and not lang_saved:
		set_lang(Lang.device())
		lang_tip = true


func reset() -> void :

	if not over and not cleared:
		_rank_catch()
		_save_log()

	elif cleared: rank.release_run()
	late_bonus = _bank()

	picnic_on = false
	star_bonus = 0
	credited = 0
	fed = 0.0
	pass_run = 0
	pass_at = pass_points
	pass_open = false
	earned = 0
	opened_now = false
	buys = {}
	cart = {}
	market_open = false
	cart_waves = 0
	endless_shards = 0
	star_now = false
	shard_clock = 0.0
	endless_caught = 0
	shard_pop = 0.0
	banners.clear()
	introduced = {}
	debuts.clear()
	meet.clear()
	meet_due.clear()
	meet_age = 0.0
	breath_left = 0.0
	ease_left = 0.0
	endless_from = 0.0
	zest_seen = 0
	confirm = ""
	stolen = {}
	found = []
	buddy_pop = 0.0
	potato_left = T.POTATO_CANDY_EVERY
	fertile_left = 0.0
	hops = {}
	pops.clear()
	sweep_left = 0.0
	zaps.clear()
	item_left = T.ITEM_FIRST
	bread_left = 0.0
	sneak_left = 0.0
	signals.clear()
	friends = {}
	friend_left = {}
	friend_pop = {}
	friends_tab = false
	more_tab = false
	hard_charge = 0
	cheering = false
	lost = {}
	augs = {}

	buddy_left = buddy_gap()
	offer = []
	wave_picks = 0
	picks_queued = 0
	rerolls = int(up_total("reroll"))
	offer_tier = ""
	wave_lost = 0
	run_lost = 0
	perfect_gain = 0
	fever = 0
	fever_need = T.FEVER_NEED
	fever_left = 0.0
	fever_pop = 0.0
	shop_open = false
	if seed_value != 0:
		rng.seed = seed_value
		luck_rng.seed = seed_value + 7919
	else:
		rng.randomize()
		luck_rng.randomize()
	luck_got = 0
	spawned = 0
	luppyas.clear()
	stars.clear()
	star_left = T.STAR_FIRST * star_pace()
	area_left = 0.0
	area_pop = 0.0
	rings.clear()
	floats.clear()
	bits.clear()
	sparks.clear()
	slots.clear()
	for i in range(potato_max()): slots.append(true)

	candy = int(up_total("purse"))
	shown = float(candy)
	caught = 0
	combo = 0
	best_combo = 0
	combo_left = 0.0
	combo_pop = 0.0
	counter_pop = 0.0
	clock = 0.0
	spawn_left = 0.6
	title = false
	over = false
	over_wait = -1.0
	cleared = false
	clear_wait = -1.0
	endless = false
	wave_seen = -1
	banner = {}
	kings = 0
	kings_caught = 0
	boss_next = INF
	boss_turns = 0
	king_cards = 0
	chief_slot = 0
	chiefs = 0
	chiefs_caught = 0
	group = 0
	new_best = false
	_auto_left = 0.0
	event = {}
	event_at = -1.0
	last_event = ""
	drops.clear()
	drop_left = 0.0
	sprouts.clear()
	ads.clear()
	ad_left = 0.0
	ad_queue = 0
	ad_bursts = 0
	ad_next = ad_next_time()
	swipes.clear()
	pests.clear()
	pest_next = T.HEAT_AT + T.PEST_FIRST
	last_pest = ""
	grabs.clear()
	bin_k = 0.0
	holds.clear()
	tip = {}
	dex_open = false
	dex_pick = -1
	dex_augs = false
	dex_hub = false
	dex_pics = {}
	goals_open = false
	games_open = false
	game_info_open = false
	crew_open = false
	crew_cheer = {}
	boost_open = false
	boost_looks = false
	trophy_open = false
	rebirth_open = false
	rebirth_ask = false
	rank_board = ""
	rank_drags.clear()
	rank_setup = false
	backup_open = false
	_close_name()
	cheer_left = 0.0
	hub_save_left = -1.0
	squish = {"x": 0.0, "v": 0.0}
	tilt = {"x": 0.0, "v": 0.0}
	hop_age = -1.0
	look_pop = 0.0
	jar = null
	jar_aim = null
	jar_fingers.clear()
	jar_pinch = {}
	tower = null
	dig = null
	cling = null
	cart_next = 0.0
	log_next = 0.0
	var now = Time.get_datetime_string_from_system(false, true)

	run_log = {"기록": 1, "시작": now, "파일": now.replace(":", "-").replace(" ", "_") + ".json", "열쇠": Rank.new_key()}


func _leave_run() -> void :
	go_home()
	_back_to_game(0)

func go_home() -> void :
	reset()
	run_log = {}
	title = true

	title_dark = title_dark_goal()
	hub_mix = hub_mix_goal()

	if moved > 0:
		tip = {"text": L(MOVED_TIP) % big_text(moved), "age": 0.0}
		moved = 0

	elif seed_back > 0:
		tip = {"text": L(SEED_BACK_TIP) % comma(seed_back), "age": 0.0}
		seed_back = 0

	elif late_bonus > 0: tip = {"text": L(DEX_TIP) % comma(late_bonus), "age": 0.0}

const MOVED_TIP = "옛 보상 → 고구마 +%s"
const SEED_BACK_TIP = "없어진 상점 줄 → 환생 포인트 +%s"
const DEX_TIP = "도감 보상! 별의 소리 +%s"

func _go_endless() -> void :
	cleared = false
	endless = true
	endless_from = clock
	boss_next = clock + T.BOSS_EVERY
	event_at = clock + T.EVENT_EVERY * 0.5
	ad_next = clock + T.AD_ENDLESS_FIRST


	banners.clear()
	banner = {}
	_say({"title": L("무한 모드"), "line": ""}, true)
	_open_pick()

	_cart_in()
	cart_next = clock + T.CART_ENDLESS_EVERY
	_log_add("무한", {"시각": snappedf(clock, 0.1)})



func _title_tap(p: Vector2, who: int = MOUSE) -> void :
	if cling != null:


		if cling.end < 0.0 and cling_in >= T.CLING_IN: cling.throw()
		return
	if dig != null:

		if dig.end < 0.0 and dig_in >= T.DIG_IN and dig.flip(): sound.play("pick", 1.0 + 0.06 * dig.dir, -8.0)
		return
	if tower != null:

		if not tower_look.is_empty():
			_tower_look_grab(p, who)
			return
		if tower.end >= 0.0: return
		if tower_in >= T.TOWER_IN and tower.drop(): sound.play("pick", 1.0, -8.0)
		return

	if not hub_ad_view.is_empty(): return

	if jar == null and hub_shown() and boon_hit(p) != "":
		boon_tip = {"id": boon_hit(p), "age": 0.0}
		sound.play("ui", 1.1, -10.0)
		return
	if jar == null and hub_ad_hit(p):
		_hub_ad_watch()
		return
	if jar == null and rare_hit(p):
		_rare_take()
		return
	if jar == null and meteor_hit(p) >= 0:
		_meteor_take(meteor_hit(p))
		return
	if jar != null:
		if jar.end >= 0.0: return
		if jar_in < T.JAR_IN or jar_picking(): return

		jar_fingers[who] = p
		if not jar_pinch.is_empty(): return
		if jar_fingers.size() >= 2:
			var other = jar_fingers.keys().filter( func(k): return k != who)
			_jar_pinch_start(jar_aim if jar_aim != null and jar_fingers.has(jar_aim) and jar_aim != who else other[0], who)
			return
		if jar_aim != null: return
		jar_aim = who
		_jar_point(p)
		return
	if hub_touch(p): _hub_tap(p)


func hub_touch(p: Vector2) -> bool:
	return p.y < hub_act_y() - 6.0



func _hub_tap(p: Vector2) -> void :
	_rare_tap()
	var gain = poke_food()
	var lucky = fx_rng.randf() < lucky_chance()
	if lucky: gain = minf(gain * lucky_times(), FOOD_MOST)
	var before = food
	food = minf(food + gain, FOOD_MOST)

	_hub_stat("taps")
	if lucky: _hub_stat("lucky")
	_hub_stat("earned", food - before)

	_squish(T.SQUISH_KICK)
	var mine = my_rect()
	var side = clampf((p.x - mine.get_center().x) / maxf(1.0, mine.size.x * 0.5), -1.0, 1.0)
	tilt.x = clampf(tilt.x + T.TILT_KICK * side, - T.TILT_MOST, T.TILT_MOST)
	food_age = 0.0

	var ring_hex = look_ring(look, Time.get_ticks_msec() / 1000.0).to_html(false) if look_hub else aura_ring()
	rings.append({"p": p, "age": 0.0, "r": 58.0, "hit": lucky, "tint": ring_hex})
	if look_hub: _look_burst(p)

	var hot = hub_fever_k() > 1.0
	var hops = int(boon_value("hops", 0.0)) + (T.HUB_FEVER_HOPS if hot else 0)
	_potato_pop(p, (T.TAP_LUCKY_POTATOES if lucky else T.TAP_POTATOES) + hops, lucky)
	_hub_fever_tap()
	_aura_tap(p)
	if lucky:
		floats.append({"p": p - Vector2(0.0, 40.0), "text": L("대박! +%s") % big_text(gain), "age": 0.0, "gold": true, "big": true})
		_glitter(p, 18, ["ffd75e", "ff9ec4", "9fd8ff"])
		sound.play("jackpot", 1.0, -4.0)
		_buzz(40)
	else:

		floats.append({"p": p - Vector2(0.0, 30.0), "text": "+%s" % big_text(gain), "age": 0.0, "gold": hot, "tap": true, "drift": fx_rng.randf_range(-1.0, 1.0)})
		sound.play("sy_pop", aura().pitch + fx_rng.randf() * 0.25, -8.0)
		if aura().chime > 0.0: sound.play("pick", aura().chime + fx_rng.randf() * 0.1, -16.0)
	unsaved = true
	if hub_save_left < 0.0: hub_save_left = T.HUB_SAVE_EVERY


func _potato_pop(at: Vector2, n: int, big: bool = false) -> void :
	for i in range(n):
		var up = fx_rng.randf_range(520.0, 820.0) if big else fx_rng.randf_range(330.0, 520.0)
		var side = fx_rng.randf_range(-340.0, 340.0) if big else fx_rng.randf_range(-220.0, 220.0)
		sparks.append({"p": at + Vector2(fx_rng.randf_range(-10.0, 10.0), 0.0), "v": Vector2(side, - up), "age": 0.0, "life": fx_rng.randf_range(0.75, 1.0), 
			"color": Color.WHITE, "size": fx_rng.randf_range(44.0, 62.0), "shape": "potato", "turn": fx_rng.randf_range(-0.5, 0.5), 
			"spin": fx_rng.randf_range(-7.0, 7.0), "weight": 2.0})



func _feed() -> void :
	var cost = press_cost()
	if food < cost:
		sound.play("hit", 1.8, -6.0)
		return
	food -= cost
	code_tip_feeds += 1
	if code_tip_feeds >= CODE_TIP_FEEDS: code_tip_due = true

	if not feed_hush: sound.play("prey", pow(2.0, feed_steps * T.FEED_POP_SEMI / 12.0), T.FEED_POP_DB + feed_quiet_db, true)
	feed_steps += 1
	if feed_steps >= feed_presses():
		feed_steps = 0
		_level_up()
		return
	_squish(-0.3)
	_feed_save()


func _feed_hold_step(delta: float) -> void :
	if feed_holds.is_empty(): return
	var r: Rect2 = button_rect("feed")
	for who in feed_holds.keys():
		var h: Dictionary = feed_holds[who]
		var at = rubs.get(who, mouse_at if who == MOUSE else Vector2(-1000000000.0, -1000000000.0))
		if not r.has_area() or not r.has_point(at) or food < press_cost():
			feed_holds.erase(who)
			continue
		h.t += delta
		while h.t >= h.next and food >= press_cost():
			feed_batch = true
			feed_quiet_db = T.FEED_HOLD_QUIET_DB * clampf((h.t - T.FEED_HOLD_QUIET_FROM) / T.FEED_HOLD_QUIET_RAMP, 0.0, 1.0)
			var k = clampf((h.t - T.FEED_HOLD_WAIT) / T.FEED_HOLD_RAMP, 0.0, 1.0)

			for i in range(T.FEED_HOLD_BATCH if k >= 1.0 else 1):
				if food < press_cost(): break
				feed_hush = i > 0
				_feed()
			feed_hush = false
			feed_batch = false
			feed_quiet_db = 0.0
			h.next += lerpf(T.FEED_HOLD_GAP_START, T.FEED_HOLD_GAP_END, k)


func feed_presses() -> int:
	return T.FEED_PRESSES if lv < T.FEED_PRESS_UNTIL else 1


func press_cost() -> float:

	if lv_end(): return INF
	var n = feed_presses()
	var cost = feed_cost()
	if n <= 1: return cost
	var i = clampi(feed_steps, 0, n - 1)
	return maxf(1.0, roundf(cost * (i + 1) / n) - roundf(cost * i / n))


func _level_up() -> void :
	if lv_end(): return
	var before = my_stage()
	lv += 1
	if lv_end():
		_ending_hit()
		return
	if lv >= T.FEED_PRESS_UNTIL: feed_steps = 0

	hop_age = 0.0
	_squish(-0.6)
	lv_age = 0.0
	var r = my_rect()
	var top = Vector2(r.get_center().x, r.position.y)
	if my_stage() != before:
		look_pop = 1.0
		_glitter(title_luppya_spot(), 24, ["ffd75e", "ff9ec4", "9fd8ff"])
		sound.play("buy")
		sound.play("jackpot", 1.1, -12.0)
		_buzz(40)
		floats.append({"p": top, "text": L("새 모습!"), "age": 0.0, "gold": true, "big": true})
	else:
		if not feed_hush: sound.play("buy", 1.0, feed_quiet_db)
		floats.append({"p": top, "text": "Lv.%s" % comma(lv), "age": 0.0, "gold": true})
	_feed_save()


const ENDING_TIP = "엔딩! Lv.%s 달성"
const FEED_END = "최대 레벨"
func _ending_hit() -> void :
	feed_steps = 0
	feed_holds.clear()
	hop_age = 0.0
	_squish(-0.6)
	lv_age = 0.0
	look_pop = 1.0
	_glitter(title_luppya_spot(), 48, ["ffd75e", "ff9ec4", "9fd8ff"])
	sound.play("jackpot", 1.0, -4.0)
	_buzz(80)
	var r = my_rect()
	floats.append({"p": Vector2(r.get_center().x, r.position.y), "text": L(ENDING_TIP) % comma(T.LV_END), "age": 0.0, "gold": true, "big": true, "life": T.RARE_TEXT_TIME, "over": true})
	hub_save_left = -1.0
	_save_progress()
	rank.grow_due = true


func feed_cost_text() -> String:
	return L(FEED_END) if lv_end() else big_text(press_cost())


func _feed_save() -> void :
	if feed_batch:
		unsaved = true
		if hub_save_left < 0.0: hub_save_left = T.HUB_SAVE_EVERY
		return
	hub_save_left = -1.0
	_save_progress()




func tap_food(at: int = -1, with_crew: bool = true) -> float:
	var gain = T.TAP_FOOD * tap_grow(at) * pow(T.BOOST_TIMES, boost_n("tap")) * trophy_mult() * pass_mult() * rank_mult() * seed_mult() * seed_tap_mult()\
	+ crew_rate() * (T.BOOST_MAGIC * boost_n("magic") + (T.TAP_CREW_SHARE if with_crew else 0.0))
	return maxf(1.0, minf(roundf(gain), FOOD_MOST))



func tap_grow(at: int = -1) -> float:
	if at >= 0: return pow(T.TAP_GROW, at - 1)
	return pow(T.TAP_GROW, lv - 1 + float(feed_steps) / feed_presses())


func lucky_chance() -> float:
	if hub_lucky <= 0.0: return 0.0
	var chance = minf(1.0, hub_lucky * hub_luck_mult() * seed_often("lucky_often"))
	chance = maxf(chance, boon_value("lucky", 0.0))
	return chance



func hub_luck(k: int = -1) -> int:
	return (boost_n("luck") if k < 0 else k) * T.HUB_LUCK_STEP + seed_luck()

func hub_luck_mult(k: int = -1) -> float:
	return 1.0 + hub_luck(k) * T.HUB_LUCK_EACH


func feed_cost(at: int = -1) -> float:
	var l = lv if at < 0 else at
	var k = (sale_k() if at < 0 else 1.0) * feed_sale()
	return maxf(1.0, minf(roundf(T.FEED_COST * pow(T.FEED_GROW, l - 1) * k), FOOD_MOST))


static func final_look() -> int:
	return T.MY_LOOKS.find("look_final")



func my_stage(at: int = -1) -> int:
	var l = lv if at < 0 else at
	var top = final_look()
	if l >= T.LOOK_FINAL_LV: return top + (l - T.LOOK_FINAL_LV) / T.LOOK_LATE_EVERY
	return clampi((l - 1) / T.LOOK_EVERY, 0, top - 1)


func my_look(at: int = -1) -> int:
	return mini(my_stage(at), T.MY_LOOKS.size() - 1)


func ring_tier(at: int = -1) -> int:
	var l = lv if at < 0 else at
	if l < T.LOOK_FINAL_LV: return 0
	return clampi((l - T.LOOK_FINAL_LV) / T.LOOK_LATE_EVERY + 1, 1, T.RING_TIERS)


static func ring_part(tier: int) -> Array:
	return [(tier - 1) / 4, (tier - 1) % 4 + 1]


func look_art(i: int) -> Texture2D:
	var id: String = T.MY_LOOKS[clampi(i, 0, T.MY_LOOKS.size() - 1)]
	if not art.has(id):
		var keep = [T.MY_LOOKS[my_look()], T.MY_LOOKS[mini(my_look() + 1, T.MY_LOOKS.size() - 1)], id, rare.get("id", "")]
		for old in look_only:
			if not keep.has(old): art.erase(old)
		art[id] = load("res://assets/sprites/%s.png" % id)
	return art[id]






func _rare_step(delta: float) -> void :

	if not hub_ad_view.is_empty():
		if hub_bare() and _ad_view_step(hub_ad_view, delta): _hub_ad_done()
		return
	_hub_fever_step(delta)
	if boon_live(): _boon_step(delta)
	if not hub_shown(): return
	_meteor_step(delta)
	_hub_ad_step(delta)

	if meteor_gap() > 0.0:
		meteor_wait += delta
		if meteor_wait >= meteor_gap():
			meteor_wait = 0.0
			var half = T.METEOR_SIZE * 0.5 + 30.0
			meteors.append({"x": fx_rng.randf_range(half, T.COLUMN_W - half), "k": 0.0, "wait": 0.0, "turn": fx_rng.randf_range( - PI, PI), "solo": true})
	rare_taps = minf(T.RARE_TAP_CAP, rare_taps + delta * T.RARE_TAP_CAP)
	if not rare.is_empty():
		rare.age += delta
		rare.pop = maxf(0.0, rare.pop - delta * 3.0)
		if rare.age >= T.RARE_STAY: _rare_drop()
		return
	if not rare_on: return
	rare_wait += delta
	var often = boon_value("often", 1.0)
	if rare_wait < T.RARE_QUIET / often: return
	if rare_wait >= T.RARE_CEIL / often or fx_rng.randf() < 1.0 - pow(1.0 - rare_sec_chance(), delta): _rare_spawn()


func rare_sec_chance() -> float:
	return minf(1.0, T.RARE_PER_SEC * boon_value("often", 1.0) * hub_luck_mult() * seed_rare_mult())

func rare_tap_chance() -> float:
	return minf(1.0, T.RARE_PER_TAP * boon_value("often", 1.0) * hub_luck_mult() * seed_rare_mult())


func _rare_tap() -> void :
	if not rare_on or not rare.is_empty() or rare_taps < 1.0: return
	rare_taps -= 1.0
	var often = boon_value("often", 1.0)
	if rare_wait >= T.RARE_QUIET / often and fx_rng.randf() < rare_tap_chance(): _rare_spawn()


func _rare_pick(skip: Array) -> String:
	var early = not rebirth_shown()
	var pool = T.RARE_LOOKS.filter( func(x): return not skip.has(x) and not (early and T.RARE_POWERS[x].has("seeds")))
	var sum = 0.0
	for id in pool: sum += T.RARE_POWERS[id].weight
	var roll = fx_rng.randf() * sum
	for id in pool:
		roll -= T.RARE_POWERS[id].weight
		if roll < 0.0: return id
	return pool[-1]


func _rare_spawn(id: String = "") -> void :
	if id == "": id = _rare_pick([rare_last])
	if not art.has(id): art[id] = load("res://assets/sprites/%s.png" % id)
	var half = T.RARE_SIZE * 0.5
	var x = fx_rng.randf_range(half + 16.0, half + 120.0)
	if fx_rng.randf() < 0.5: x = T.COLUMN_W - x

	var y = fx_rng.randf_range(maxf(HUB_TOP, gear_rect().end.y + TIP_DOWN - 10.0) + half + 20.0, ground_y() - HUB_HEADS - half - 20.0)
	rare = {"id": id, "at": Vector2(col_x() + x, y), "age": 0.0, "pop": 1.0}
	sound.play("sy_pop", 1.5, -6.0)


func _rare_drop() -> void :
	if rare.is_empty(): return
	var mine = [T.MY_LOOKS[my_look()], T.MY_LOOKS[mini(my_look() + 1, T.MY_LOOKS.size() - 1)]]
	if rare_only.has(rare.id) and not mine.has(rare.id): art.erase(rare.id)
	rare_last = rare.id
	rare = {}
	rare_wait = 0.0


func rare_rect() -> Rect2:
	if rare.is_empty() or not art.has(rare.id): return Rect2()
	var texture: Texture2D = art[rare.id]
	var k = T.RARE_SIZE / maxf(texture.get_width(), texture.get_height())
	var s = Vector2(texture.get_width(), texture.get_height()) * k
	return Rect2(rare.at - s * 0.5, s)


func rare_hit(p: Vector2) -> bool:
	return not rare.is_empty() and hub_shown() and rare_rect().grow(20.0).has_point(p)


func rare_food() -> float:
	var id = power_with("seconds")
	var p: Dictionary = T.RARE_POWERS[id]
	var gain = maxf(tap_food() * p.taps, crew_rate() * p.seconds) * rare_k(id)
	return maxf(1.0, minf(roundf(gain), FOOD_MOST))


func rare_own(id: String) -> int:
	return mini(int(rare_met.get(id, 0)), T.RARE_OWN_MOST)

func rare_k(id: String) -> float:
	return 1.0 + T.RARE_OWN_STEP * rare_own(id)


func _rare_extra(id: String) -> int:
	return 1 if rare_own(id) > 0 and fx_rng.randf() < T.RARE_OWN_STEP * rare_own(id) else 0


func _rare_take() -> void :
	var at: Vector2 = rare.at
	var id: String = rare.id

	rare_met[id] = mini(int(rare_met.get(id, 0)) + 1, RARE_MET_MOST)
	_hub_stat("rare")
	_rare_drop()

	if int(rare_met[id]) <= T.RARE_OWN_MOST:
		var got = L("%d/%d 모음!") % [rare_own(id), T.RARE_OWN_MOST]
		floats.append({"p": at - Vector2(0.0, T.RARE_SIZE * 0.5 + 58.0), "text": got, "age": 0.0, "gold": true, "size": RARE_LINE_FONT, "life": T.RARE_TEXT_TIME, "over": true})
	_potato_pop(at, T.TAP_LUCKY_POTATOES, true)
	_glitter(at, 22, ["ffd75e", "ff9ec4", "9fd8ff"])
	sound.play("jackpot", 1.2, -4.0)
	_buzz(40)
	_power(id, at - Vector2(0.0, T.RARE_SIZE * 0.5))



func _power(id: String, at: Vector2) -> void :
	var p: Dictionary = T.RARE_POWERS[id]
	var line = power_line(id)
	var k = rare_k(id)
	if p.has("seconds"): _add_food(rare_food())
	if p.has("drops"): _meteor_rain(p, roundi(p.drops * k))
	elif p.has("time"): boons[id] = float(p.time) * k * seed_often("rare_t")
	if p.has("levels"):
		for i in range(int(p.levels) + _rare_extra(id)): _level_up()
	if p.has("fever"): _hub_fever_start(k)
	if p.has("seeds"): _add_seeds(int(p.seeds) + _rare_extra(id))
	if p.has("away"): naps = mini(naps + 1, T.RARE_STORE_MOST)
	if p.has("game"): picnics = mini(picnics + 1, T.RARE_STORE_MOST)
	floats.append({"p": at, "text": L(p.name), "age": 0.0, "gold": true, "big": true, "life": T.RARE_TEXT_TIME, "over": true})
	if line != "": floats.append({"p": at + Vector2(0.0, 62.0), "text": line, "age": 0.0, "gold": true, "size": RARE_LINE_FONT, "life": T.RARE_TEXT_TIME, "over": true})
	if p.has("two"):
		var gifts = [_rare_pick([id])]
		if fx_rng.randf() < p.two * k: gifts.append(_rare_pick([id, gifts[0]]))
		for i in range(gifts.size()): _power(gifts[i], at + Vector2(0.0, 130.0 * (i + 1)))
	_save_progress()

const RARE_LINE_FONT: = 30


func power_line(id: String) -> String:
	var p: Dictionary = T.RARE_POWERS[id]
	var k = rare_k(id)
	var span = span_text(p.get("time", 0.0) * k * seed_often("rare_t"))
	var more = L(" (%d%% 확률로 +%d)") % [roundi(T.RARE_OWN_STEP * rare_own(id) * 100.0), int(p.get("levels", p.get("seeds", 0))) + 1] if rare_own(id) > 0 else ""
	if p.has("crew"): return L("%s 동안 도와줘 루뺘 고구마 ×%s") % [span, num_text(p.crew)]
	if p.has("drops"): return L("별똥 고구마 %d개! 누르면 고구마") % roundi(p.drops * k)
	if p.has("often"): return L("%s 동안 레어 루뺘 %s배 자주") % [span, num_text(p.often)]
	if p.has("tap"): return L("%s 동안 누름 고구마 ×%s") % [span, num_text(p.tap)]
	if p.has("seconds"): return L("고구마 +%s") % big_text(rare_food())
	if p.has("away"): return L("다음에 꺼 둔 동안 고구마 ×%s") % num_text(power_value("away"))
	if p.has("lucky"): return L("%s 동안 대박 확률 %s%%") % [span, num_text(p.lucky * 100.0)]
	if p.has("levels"): return L("레벨 +%d%s") % [int(p.levels), more]
	if p.has("auto"): return L("%s 동안 저절로 누름") % span
	if p.has("game"): return L("다음 미니게임 고구마 ×%s") % num_text(power_value("game"))
	if p.has("sale"): return L("%s 동안 모든 값 -%s%%") % [span, num_text((1.0 - p.sale) * 100.0)]
	if p.has("fever"): return L("%s 동안 피버") % span_text(hub_fever_time() * k)
	if p.has("seeds"): return L("환생 포인트 +%d%s") % [int(p.seeds), more]
	if p.has("both"): return L("%s 동안 누름 · 도와줘 고구마 ×%s") % [span, num_text(p.both)]
	return ""


static func power_with(key: String) -> String:
	for id in T.RARE_POWERS:
		if T.RARE_POWERS[id].has(key): return id
	return ""


func power_value(key: String) -> float:
	var id = power_with(key)
	return float(T.RARE_POWERS[id][key]) * rare_k(id) if id != "" else 1.0



func boon_live() -> bool:
	return title and not launch and jar == null and tower == null and dig == null and cling == null and not held and not games_open and not trophy_open and not rebirth_open and not settings_open and not shop_open and not dex_open and not goals_open\
	and rank_board == "" and hub_ad_view.is_empty()


func boon_value(key: String, none: float) -> float:
	if not boon_live(): return none
	for id in boons:
		if T.RARE_POWERS[id].has(key): return float(T.RARE_POWERS[id][key])
	return none


func sale_k() -> float:
	return boon_value("sale", 1.0)

func work_rate() -> float:
	return crew_rate() * boon_value("crew", 1.0) * boon_value("both", 1.0) * hub_fever_k() * ad_fever_k()

func poke_food() -> float:
	return maxf(1.0, minf(roundf(tap_food() * boon_value("tap", 1.0) * boon_value("both", 1.0) * hub_fever_k() * ad_fever_k()), FOOD_MOST))




func ad_fever_k() -> float:
	return T.HUB_AD_TIMES if ad_fever_left > 0.0 and boon_live() else 1.0

func ad_fever_time() -> float:
	return T.HUB_AD_FEVER + ad_fever_plus()

const HUB_AD_LINE = "광고가 끝나면 %s초 동안 고구마 ×%s"
func hub_ad_line() -> String:
	return HUB_AD_LINE % [num_text(ad_fever_time()), num_text(T.HUB_AD_TIMES)]



func _hub_ad_step(delta: float) -> void :
	if not hub_ad.is_empty():
		hub_ad.age += delta
		if hub_ad.age >= T.HUB_AD_FLY:
			hub_ad = {}
			hub_ad_wait = fx_rng.randf_range(T.HUB_AD_GAP[0], T.HUB_AD_GAP[1])
		return
	if hub_ad_wait < 0.0: hub_ad_wait = fx_rng.randf_range(T.HUB_AD_GAP[0], T.HUB_AD_GAP[1])
	if ad_fever_left > 0.0: return
	hub_ad_wait -= delta
	if hub_ad_wait <= 0.0: _hub_ad_spawn()



func _hub_ad_spawn(pic: String = "", dir: float = 0.0) -> void :
	if pic == "": pic = ad_plain(ad_pick())
	if dir == 0.0: dir = -1.0 if fx_rng.randf() < 0.5 else 1.0
	var ratio = ad_ratio(pic)
	var low = my_rect().position.y + 90.0
	var h = minf(T.HUB_AD_W * ratio, low - T.TOWER_FLY_BOB - (hub_head_end() + 4.0 + CLING_FLY_ROOM * HUB_AD_PUFF))
	hub_ad_wait = fx_rng.randf_range(T.HUB_AD_GAP[0], T.HUB_AD_GAP[1])
	if h < 110.0: return
	var w = h / ratio
	var left = col_x() - w * 0.5 - T.TOWER_FLY_OUT
	var right = col_x() + T.COLUMN_W + w * 0.5 + T.TOWER_FLY_OUT
	hub_ad = {"pic": pic, "size": Vector2(w, h), "from": left if dir > 0.0 else right, "hover": col_x() + T.COLUMN_W * 0.5, "to": right if dir > 0.0 else left, 
		"low": low, "age": 0.0}
	sound.play("ui", 0.8, -8.0)

const HUB_AD_PUFF: = 0.75


func hub_ad_box() -> Rect2:
	var t: float = hub_ad.age
	var s = clampf(t / T.HUB_AD_FLY, 0.0, 1.0)
	var x: float
	if s < 0.5: x = lerpf(hub_ad.from, hub_ad.hover, 1.0 - pow(1.0 - s * 2.0, T.TOWER_FLY_EASE))
	else: x = lerpf(hub_ad.hover, hub_ad.to, pow(s * 2.0 - 1.0, T.TOWER_FLY_EASE))
	var size: Vector2 = hub_ad.size
	return Rect2(x - size.x * 0.5, hub_ad.low - size.y + sin(t * 2.4) * T.TOWER_FLY_BOB, size.x, size.y)


func hub_ad_hit(p: Vector2) -> bool:
	if hub_ad.is_empty() or not hub_shown(): return false
	var r = hub_ad_box()
	var room = CLING_FLY_ROOM * HUB_AD_PUFF
	return Rect2(r.position.x - 16.0, r.position.y - room + 30.0, r.size.x + 32.0, r.size.y + room - 14.0).has_point(p)


func _hub_ad_watch(twist: int = -1) -> void :
	if hub_ad.is_empty(): return
	if twist < 0: twist = 2 if fx_rng.randf() < T.AD_STALL_SHARE else 1
	hub_ad_view = ad_view_new(hub_ad.pic, twist)
	hub_ad = {}
	screen_guard = 0.2
	sound.play("wisp", 1.0, -6.0)


func _hub_ad_done() -> void :
	hub_ad_view = {}
	ad_fever_left = ad_fever_time()
	var r = my_rect()
	_glitter(r.get_center(), 26, ["ffe08a", "ffb52e", "ff9ec4", "fff3c4"])
	floats.append({"p": Vector2(r.get_center().x, r.position.y + 40.0), "text": L("광고 피버 ×%s!") % num_text(T.HUB_AD_TIMES), "age": 0.0, "gold": true, "big": true, 
		"life": T.RARE_TEXT_TIME, "over": true})
	sound.play("jackpot", 1.15, -4.0)
	_buzz(40)
	screen_guard = 0.3





func hub_fever_mult(k: int = -1) -> float:
	var n = boost_n("fever") if k < 0 else k
	return snappedf(float(T.HUB_FEVER_TIMES[0]) + n * T.HUB_FEVER_STEP + seed_fever_plus(), 0.001)


func hub_fever_k() -> float:
	return hub_fever_mult() if hub_fever_left > 0.0 and boon_live() else 1.0


func _hub_fever_step(delta: float) -> void :
	if boon_live() and ad_fever_left > 0.0:
		ad_fever_left = maxf(0.0, ad_fever_left - delta)
		if ad_fever_left <= 0.0: floats.append({"p": Vector2(my_rect().get_center().x, my_rect().position.y + 40.0), "text": L("광고 피버 끝"), "age": 0.0, "gold": false, "small": true})
	if boon_live() and hub_fever_left > 0.0:
		hub_fever_age += delta
		hub_fever_left = maxf(0.0, hub_fever_left - delta)
		if hub_fever_left <= 0.0: _hub_fever_end()
	if hub_shown(): hub_fever_taps = minf(T.HUB_FEVER_TAP_CAP, hub_fever_taps + delta * T.HUB_FEVER_TAP_CAP)


func hub_fever_chance() -> float:
	return minf(1.0, hub_fever_base * hub_luck_mult() * seed_often("fever_often"))


func _hub_fever_tap() -> void :
	if not hub_fever_on or hub_fever_left > 0.0 or hub_fever_taps < 1.0: return
	hub_fever_taps -= 1.0
	if fx_rng.randf() < hub_fever_chance(): _hub_fever_start()


func _hub_fever_start(k: float = 1.0) -> void :
	hub_fever_left = hub_fever_time() * k
	hub_fever_age = 0.0
	var r = my_rect()
	_glitter(r.get_center(), 30, ["ffe08a", "ffb52e", "ff8a5c", "fff3c4"])
	_glitter(hub_fever_cry_rect().get_center(), 16, ["ffe08a", "ffb52e", "fff3c4"])
	rings.append({"p": r.get_center(), "age": 0.0, "r": 420.0, "hit": true, "wide": true, "tint": "ffb52e"})
	sound.play("jackpot", 1.3, -4.0)
	sound.play("prey", 1.1, -8.0)
	_buzz(40)


func _hub_fever_end() -> void :
	var r = hub_fever_rect()

	floats.append({"p": Vector2(r.get_center().x, r.end.y + 64.0), "text": L("피버 끝"), "age": 0.0, "gold": false, "small": true})
	sound.play("prey", 0.8, -10.0)


const HUB_FEVER_FILL: = 0.5
const HUB_FEVER_FADE: = 0.8
func hub_fever_glow() -> float:
	if hub_fever_left <= 0.0 or not boon_live(): return 0.0
	return clampf(hub_fever_age / HUB_FEVER_FILL, 0.0, 1.0) * clampf(hub_fever_left / HUB_FEVER_FADE, 0.0, 1.0)


const HUB_FEVER_SHAKE: = 0.4
const HUB_FEVER_FLASH: = 0.3
func hub_shake_xf() -> Transform2D:
	if not hub_shown() or hub_fever_left <= 0.0 or hub_fever_age >= HUB_FEVER_SHAKE: return Transform2D.IDENTITY
	var k = 1.0 - hub_fever_age / HUB_FEVER_SHAKE
	var s = 1.0 + 0.035 * k
	var c = Vector2(col_x() + T.COLUMN_W * 0.5, view().y * 0.5)
	var off = Vector2(sin(hub_fever_age * 71.0), cos(hub_fever_age * 53.0)) * 11.0 * k
	return Transform2D(0.0, Vector2(s, s), 0.0, c - c * s + off)


const HUB_FEVER_CRY: = 1.5
const HUB_FEVER_CRY_FONT: = 92
const HUB_FEVER_SUB_FONT: = 40
func hub_fever_cry_rect() -> Rect2:
	var mid = (hub_fever_rect().end.y + my_rect().position.y) * 0.5
	return Rect2(col_x() + 20.0, mid - 66.0, T.COLUMN_W - 40.0, 102.0)

func hub_fever_sub_rect() -> Rect2:
	var r = hub_fever_cry_rect()
	return Rect2(r.position.x, r.end.y, r.size.x, 54.0)


func hub_fever_cry_look(age: float) -> Array:
	if age < 0.0: return [0.0, 0.0]
	var pop = lerpf(0.3, 1.0, boing(age / 0.4))
	var alpha = minf(clampf(age / 0.12, 0.0, 1.0), clampf((HUB_FEVER_CRY + 0.3 - age) / 0.3, 0.0, 1.0))
	return [pop, alpha]


func _boon_step(delta: float) -> void :
	var auto = boon_value("auto", 0.0) + seed_auto()
	for id in boons.keys():
		boons[id] -= delta
		if boons[id] <= 0.0: boons.erase(id)
	if auto <= 0.0:
		auto_bit = 0.0
		return
	auto_bit += delta * auto
	while auto_bit >= 1.0:
		auto_bit -= 1.0
		_fish_tap()


func _fish_tap() -> void :
	var gain = poke_food()
	_add_food(gain)
	if hub_save_left < 0.0: hub_save_left = T.HUB_SAVE_EVERY
	if not hub_shown(): return
	var r = my_rect()
	var p = r.get_center() + Vector2(fx_rng.randf_range(-0.3, 0.3) * r.size.x, fx_rng.randf_range(-0.3, 0.2) * r.size.y)

	squish.x = maxf(squish.x, T.SQUISH_KICK * 0.4)
	_potato_pop(p, 1)
	floats.append({"p": p - Vector2(0.0, 30.0), "text": "+%s" % big_text(gain), "age": 0.0, "gold": false})
	if fx_rng.randf() < 0.5: sound.play("sy_pop", 1.1 + fx_rng.randf() * 0.3, -14.0)


func _meteor_rain(p: Dictionary, n: int) -> void :
	var span = maxf(0.0, float(p.time) - T.METEOR_FALL)
	var half = T.METEOR_SIZE * 0.5 + 30.0
	for i in range(n):
		meteors.append({"x": fx_rng.randf_range(half, T.COLUMN_W - half), "k": 0.0, "wait": span * i / maxf(1.0, n - 1.0) + fx_rng.randf_range(0.0, 0.3), 
			"turn": fx_rng.randf_range( - PI, PI)})

func _meteor_step(delta: float) -> void :
	for m in meteors:
		if m.wait > 0.0: m.wait -= delta
		else: m.k += delta / T.METEOR_FALL
	meteors = meteors.filter( func(m): return m.k < 1.0)


func meteor_spot(m: Dictionary) -> Vector2:
	return Vector2(col_x() + m.x, lerpf( - T.METEOR_SIZE * 0.5, ground_y() - HUB_HEADS, m.k))


func meteor_hit(p: Vector2) -> int:
	if not hub_shown(): return -1
	for i in range(meteors.size()):
		if meteors[i].wait <= 0.0 and meteor_spot(meteors[i]).distance_to(p) < T.METEOR_SIZE * 0.5 + 26.0: return i
	return -1


func _meteor_take(i: int) -> void :
	var at = meteor_spot(meteors[i])
	meteors.remove_at(i)
	_hub_stat("meteors")
	var gain = maxf(1.0, minf(roundf(poke_food() * T.RARE_POWERS[power_with("drops")].taps), FOOD_MOST))
	_add_food(gain)
	if hub_save_left < 0.0: hub_save_left = T.HUB_SAVE_EVERY
	_potato_pop(at, 6, true)
	floats.append({"p": at - Vector2(0.0, 40.0), "text": "+%s" % big_text(gain), "age": 0.0, "gold": true})
	_glitter(at, 10, ["ffd75e", "ff9ec4", "9fd8ff"])
	sound.play("jackpot", 1.25, -8.0)
	_buzz(20)

func _draw_meteor(m: Dictionary) -> void :
	if m.wait > 0.0: return
	var at = meteor_spot(m)
	var w = T.METEOR_SIZE * 0.3
	draw_polygon(PackedVector2Array([at + Vector2(0.0, - T.METEOR_SIZE * 1.6), at + Vector2( - w, 0.0), at + Vector2(w, 0.0)]), 
		PackedColorArray([Color(1.0, 0.9, 0.5, 0.0), Color(1.0, 0.84, 0.35, 0.75), Color(1.0, 0.84, 0.35, 0.75)]))
	var potato: Texture2D = art.potato
	var k = T.METEOR_SIZE / maxf(potato.get_width(), potato.get_height())
	var s = Vector2(potato.get_width(), potato.get_height()) * k
	_dst(at, m.turn + Time.get_ticks_msec() / 1000.0 * 2.0)
	draw_texture_rect(potato, Rect2( - s * 0.5, s), false)
	_dst(Vector2.ZERO)


const BOON_FONT: = 22
const BOON_PAD: = 16.0
const BOON_H: = 36.0
func boon_tags() -> Array:

	var words = []
	if ad_fever_left > 0.0: words.append([L("광고 피버 ×%s %s") % [num_text(T.HUB_AD_TIMES), boon_left_text(ad_fever_left)], "ad"])
	for id in T.RARE_LOOKS:
		if boons.has(id): words.append(["%s %s" % [L(T.RARE_POWERS[id].name), boon_left_text(boons[id])], id])
	var rain = meteor_rain_left()
	if rain > 0: words.append([L("%s %d개") % [L(T.RARE_POWERS[power_with("drops")].name), rain], power_with("drops")])
	for key in ["away", "game"]:
		var n = naps if key == "away" else picnics
		if n <= 0: continue
		var word = L("%s ×%s 대기") % [L(T.RARE_POWERS[power_with(key)].name), num_text(power_value(key))]
		words.append([word if n == 1 else word + L(" %d번") % n, power_with(key)])

	var most = (gear_rect().position.x - 12.0 - (col_x() + T.COLUMN_W * 0.5)) * 2.0
	var rows = []
	for word in words:
		var wide = BODY.get_string_size(word[0], LEFT, -1, BOON_FONT).x + BOON_PAD * 2.0
		if rows.is_empty() or rows[-1].wide + 8.0 + wide > most: rows.append({"items": [], "wide": -8.0})
		rows[-1].items.append([word[0], wide, word[1]])
		rows[-1].wide += 8.0 + wide
	var out = []
	var y = hub_fever_rect().end.y + 8.0
	for row in rows:
		var x = col_x() + (T.COLUMN_W - row.wide) * 0.5
		for item in row.items:
			out.append({"rect": Rect2(x, y, item[1], BOON_H), "text": item[0], "id": item[2]})
			x += item[1] + 8.0
		y += BOON_H + 6.0
	return out


func meteor_rain_left() -> int:
	return meteors.filter( func(m): return not m.get("solo", false)).size()



const BOON_TIP_TIME: = 2.5
var boon_tip: = {}

func boon_hit(p: Vector2) -> String:
	for tag in boon_tags():
		if tag.rect.grow(6.0).has_point(p): return tag.id
	return ""


func boon_tip_lines(id: String) -> Array:
	if id == "ad":
		return [L("광고 피버"), L("누름 · 도와줘 루뺘 고구마 ×%s · 남은 시간 %s") % [num_text(T.HUB_AD_TIMES), boon_left_text(ad_fever_left)]]
	if not T.RARE_POWERS.has(id): return ["", ""]
	var p: Dictionary = T.RARE_POWERS[id]
	var what = ""
	if p.has("crew"): what = L("도와줘 루뺘 고구마 ×%s") % num_text(p.crew)
	elif p.has("drops"): return [L(p.name), L("떨어지는 별똥 고구마를 누르면 고구마 · 남은 %d개") % meteor_rain_left()]
	elif p.has("often"): what = L("레어 루뺘가 %s배 자주 나옴") % num_text(p.often)
	elif p.has("tap"): what = L("누름 고구마 ×%s") % num_text(p.tap)
	elif p.has("lucky"): what = L("대박 확률 %s%%") % num_text(p.lucky * 100.0)
	elif p.has("auto"): what = L("1초에 %s번 저절로 누름") % num_text(p.auto)
	elif p.has("sale"): what = L("모든 값 -%s%%") % num_text((1.0 - p.sale) * 100.0)
	elif p.has("both"): what = L("누름 · 도와줘 루뺘 고구마 ×%s") % num_text(p.both)
	elif p.has("away"): return [L(p.name), L("다음에 꺼 둔 동안 고구마 ×%s · %d번 남음") % [num_text(p.away), naps]]
	elif p.has("game"): return [L(p.name), L("다음 미니게임 한 판 고구마 ×%s · %d번 남음") % [num_text(p.game), picnics]]
	return [L(p.name), L("%s · 남은 시간 %s") % [what, boon_left_text(boons.get(id, 0.0))]]


func boon_tip_rect() -> Rect2:
	if boon_tip.is_empty(): return Rect2()
	for tag in boon_tags():
		if tag.id != boon_tip.id: continue
		var lines = boon_tip_lines(boon_tip.id)
		var wide = maxf(JUA.get_string_size(lines[0], LEFT, -1, 28).x, BODY.get_string_size(lines[1], LEFT, -1, 24).x) + 48.0
		wide = minf(wide, T.COLUMN_W - 40.0)
		var x = clampf(tag.rect.get_center().x - wide * 0.5, col_x() + 20.0, col_x() + T.COLUMN_W - 20.0 - wide)
		return Rect2(x, tag.rect.end.y + 12.0, wide, 92.0)
	return Rect2()

func boon_tip_alpha() -> float:
	if boon_tip.is_empty(): return 0.0
	return clampf(minf(boon_tip.age / 0.15, (BOON_TIP_TIME - boon_tip.age) / 0.4), 0.0, 1.0)


func boon_tip_shown() -> bool:
	return not boon_tip.is_empty() and hub_shown() and not launch_busy() and boon_tip_rect().has_area()


static func boon_left_text(left: float) -> String:
	var whole = int(ceilf(left))
	return L("%d초") % whole if whole < 60 else "%d:%02d" % [whole / 60, whole % 60]


func _new_run() -> void :
	reset()
	_picnic_start()



func _picnic_start() -> void :
	_hub_stat("games")
	nudge_time = 0.0
	nudge_due = false
	picnic_on = picnics > 0
	if not picnic_on: return
	picnics -= 1
	_save_progress()




func _draw_hub_fever() -> void :
	if hub_fever_left <= 0.0: return
	var icon = hub_fever_icon_rect()
	var now = Time.get_ticks_msec() / 1000.0
	var beat = 0.5 + 0.5 * sin(now * 9.0)
	var glow = (0.7 + 0.25 * sin(now * (14.0 if hub_fever_left < 1.5 else 6.0))) * maxf(0.35, hub_fever_glow())
	for i in range(6):
		var edge = 4.0 + i * 8.0
		draw_rect(Rect2(col_x() + edge, edge, T.COLUMN_W - edge * 2.0, view().y - edge * 2.0), Color(FEVER_GLOW, glow * (1.0 - i * 0.16)), false, 8.0)

	var band = hub_fever_band_rect()
	boxes.pill.bg_color = FEVER_BAND
	boxes.pill.border_color = FEVER_GLOW.darkened(0.25)
	draw_style_box(boxes.pill, band)
	boxes.pill.bg_color = PAPER
	boxes.pill.border_color = GOLD
	draw_texture_rect(art.aug_feverish, icon.grow(0.12 * beat * icon.size.x * 0.5), false)


const FEVER_BAND = Color("fff0b8")
func hub_fever_band_rect() -> Rect2:
	return hub_fever_rect().grow_individual(14.0, 2.0, 16.0, 5.0)


func _draw_rare() -> void :
	var r = rare_rect()
	if not r.has_area(): return
	var now = Time.get_ticks_msec() / 1000.0
	var left = T.RARE_STAY - rare.age
	var alpha = minf(1.0, rare.age / 0.3)
	if left < T.RARE_BLINK: alpha *= 0.55 + 0.45 * absf(cos(now * 9.0)) * (left / T.RARE_BLINK)
	var long = maxf(r.size.x, r.size.y)
	var p = rare.at + Vector2(0.0, sin(now * 2.6) * 10.0)
	_dst(p, - now * 0.6, Vector2.ONE * (1.0 + 0.3 * rare.pop))
	draw_texture_rect(art.burst, Rect2( - long * 0.75, - long * 0.75, long * 1.5, long * 1.5), false, Color(1.0, 0.84, 0.35, 0.75 * alpha))
	_dst(p, sin(now * 2.0) * 0.1, Vector2.ONE * (1.0 + 0.3 * rare.pop))
	draw_texture_rect(art[rare.id], Rect2( - r.size * 0.5, r.size), false, Color(1.0, 1.0, 1.0, alpha))
	_dst(Vector2.ZERO)


func next_look_lv() -> int:
	return look_level(my_stage() + 1)



func my_rect() -> Rect2:
	var texture: Texture2D = look_art(my_look())
	var grow = hub_grow()


	var tall = minf(T.MY_TALL * grow, hub_old_room() - HUB_UNDER)
	var most = minf(MY_MOST * grow / MY_BIG, T.COLUMN_W - 60.0)
	var k = minf(minf(T.MY_SIZE[my_look()] * grow * MY_SCALE, most) / maxf(texture.get_width(), texture.get_height()), tall * MY_SCALE / texture.get_height())
	k = minf(k, (ground_y() - HUB_HEADS - HUB_TOP - HUB_UNDER) / texture.get_height())
	var s = Vector2(texture.get_width(), texture.get_height()) * k
	return Rect2(title_luppya_spot() - s * 0.5, s)


func hub_row() -> Array:
	return ["boost", "trophy", "rebirth", "games"] if rebirth_shown() else ["boost", "trophy", "games"]


func hub_shown() -> bool:
	return hub_bare() and not artist_shown() and not mini_resume_shown() and not attend_shown() and not code_tip_shown()


func hub_bare() -> bool:
	return title and not launch and jar == null and tower == null and dig == null and cling == null and not games_open and not crew_open and not boost_open and not trophy_open and not rebirth_open\
	and not settings_open and not shop_open\
	and not dex_open and not goals_open and rank_board == ""


func launch_bare() -> bool:
	return launch and title and jar == null and tower == null and dig == null and cling == null and not games_open and not settings_open and rank_board == ""


func launch_shown() -> bool:
	return launch_bare() and not artist_shown()



func crew_n(id: String) -> int:
	return crew.get(id, 0)


func crew_cost(id: String, n: int = -1) -> float:
	var k = crew_n(id) if n < 0 else n
	var off = (sale_k() if n < 0 else 1.0) * crew_sale()
	return maxf(1.0, minf(roundf(T.WORKERS[id].cost * pow(T.WORKER_GROW, k) * off), FOOD_MOST))


func crew_price(id: String, k: int) -> float:
	return maxf(1.0, minf(roundf(T.WORKERS[id].cost * pow(T.WORKER_GROW, k) * sale_k() * crew_sale()), FOOD_MOST))


func crew_prices(id: String) -> Array:
	var out = []
	for i in range(10 if crew_ten else 1): out.append(crew_price(id, crew_n(id) + i))
	return out



func buy_plan(prices: Array) -> Array:
	var n = 0
	var sum = 0.0
	for c in prices:
		if sum + c > food: break
		sum += c
		n += 1
	if n > 0: return [n, sum, true]
	var all = 0.0
	for c in prices: all += c
	return [prices.size(), minf(all, FOOD_MOST), false]


func crew_rate() -> float:
	var sum = 0.0
	for id in crew: sum += crew_n(id) * crew_one(id)
	return sum


func crew_one(id: String) -> float:
	return T.WORKERS[id].rate * pow(T.BOOST_TIMES, boost_n(id)) * crew_mile_mult(id) * crew_syn(id) * crew_set_mult() * trophy_mult() * pass_mult() * rank_mult() * seed_mult()\
	* seed_often("crew_x")


func crew_below(id: String) -> int:
	var sum = 0
	for other in T.WORKERS:
		if other == id: break
		sum += crew_n(other)
	return sum

func crew_syn(id: String) -> float:
	return 1.0 + T.CREW_SYNERGY * crew_below(id)


func crew_fewest() -> int:
	var low = -1
	for id in T.WORKERS: low = crew_n(id) if low < 0 else mini(low, crew_n(id))
	return maxi(low, 0)

func crew_set_k() -> int:
	return crew_fewest() / T.CREW_SET_EVERY

func crew_set_mult() -> float:
	return pow(T.CREW_SET_TIMES, crew_set_k())


func crew_syn_text(id: String) -> String:
	var i = T.WORKERS.keys().find(id)
	var give = L("한 명마다 아래 친구 +%s%%") % num_text(T.CREW_SYNERGY * 100.0)
	if i <= 0: return give
	var pct = T.CREW_SYNERGY * 100.0 * crew_below(id)
	var got = L("위 친구 덕 +%s%%") % (num_text(snappedf(pct, 0.1)) if pct < 1000.0 else big_text(roundf(pct)))
	return got if i == T.WORKERS.size() - 1 else got + " · " + give


func crew_set_text() -> String:
	var k = crew_set_k()
	var out = L("친구 모두 %s명 되면 고구마 ×%s · 가장 적은 친구 %s명") % [comma((k + 1) * T.CREW_SET_EVERY), num_text(T.CREW_SET_TIMES), comma(crew_fewest())]
	return out if k == 0 else out + L(" · 지금 ×%s") % big_text(roundf(crew_set_mult()))


func crew_miles(id: String, n: int = -1) -> int:
	var have = crew_n(id) if n < 0 else n
	var k = 0
	for at in T.WORKER_MILES:
		if have >= at: k += 1
	if have > T.WORKER_MILES[-1]: k += (have - T.WORKER_MILES[-1]) / T.WORKER_MILE_STEP
	return k


static func crew_mile_at(k: int) -> int:
	if k < T.WORKER_MILES.size(): return T.WORKER_MILES[k]
	return T.WORKER_MILES[-1] + (k - T.WORKER_MILES.size() + 1) * T.WORKER_MILE_STEP


func crew_mile_mult(id: String) -> float:
	return pow(T.WORKER_MILE_TIMES, crew_miles(id))


func crew_mile_text(id: String) -> String:
	var k = crew_miles(id)
	var now = big_text(roundf(crew_mile_mult(id)))
	var next = L("%s명 되면 고구마 ×%s") % [comma(crew_mile_at(k)), num_text(T.WORKER_MILE_TIMES)]
	return next if k == 0 else next + L(" · 지금 ×%s") % now


func crew_total() -> int:
	var sum = 0
	for id in crew: sum += crew_n(id)
	return sum


func crew_cheapest() -> float:
	var low = -1.0
	for id in T.WORKERS:
		if low < 0 or crew_cost(id) < low: low = crew_cost(id)
	return low


static func crew_name(id: String) -> String:
	return L(T.WORKERS[id].name)


static func rate_text(rate: float) -> String:
	if rate >= 100.0: return big_text(minf(rate, FOOD_MOST))
	var tenths = int(roundf(rate * 10.0))
	return str(tenths / 10) if tenths % 10 == 0 else "%d.%d" % [tenths / 10, tenths % 10]


func _hire(id: String) -> void :
	var plan = buy_plan(crew_prices(id)) if T.WORKERS.has(id) else [0, 0.0, false]
	if not plan[2]:
		sound.play("hit", 1.8, -6.0)
		return
	food -= plan[1]
	var miles_before = crew_miles(id)
	var set_before = crew_set_k()
	crew[id] = crew_n(id) + plan[0]
	if crew_set_k() > set_before:
		crew_cheer = {"id": id, "n": crew_set_k() * T.CREW_SET_EVERY, "set": true, "left": T.WORKER_CHEER_TIME}
		sound.play("jackpot", 1.3, -4.0)
	elif crew_miles(id) > miles_before:
		crew_cheer = {"id": id, "n": crew_mile_at(crew_miles(id) - 1), "left": T.WORKER_CHEER_TIME}
		sound.play("jackpot", 1.3, -4.0)
	else: sound.play("buy")
	hub_save_left = -1.0
	_save_progress()


func crew_seats() -> Array:
	var out = ["buddy"] if up("buddy") > 0 or crew_n("buddy") > 0 else []
	for id in T.WORKERS:
		if id != "buddy" and crew_n(id) > 0: out.append(id)
	return out



const SEAT_GAP: = 12.0
func seat_spot(i: int) -> Vector2:
	return Vector2(col_x() + 52.0, ground_y() + 40.0 * HUB_K) + Vector2(i * (T.FRIEND_STEP * HUB_K + SEAT_GAP), 0.0)



const CREW_WIGGLE_EVERY: = 2.0
const CREW_WIGGLE_STAGGER: = 0.23
const CREW_WIGGLE_TIME: = 0.5
const CREW_WIGGLE_HOP: = 0.3
func crew_wiggle(i: int) -> float:
	var t = fposmod(Time.get_ticks_msec() / 1000.0 - i * CREW_WIGGLE_STAGGER, CREW_WIGGLE_EVERY)
	return 1.0 - t / CREW_WIGGLE_TIME if t < CREW_WIGGLE_TIME else 0.0


func tick_now() -> float:
	return fake_tick if fake_tick >= 0.0 else Time.get_ticks_usec() / 1000000.0

func wall_now() -> float:
	return fake_wall if fake_wall >= 0.0 else Time.get_unix_time_from_system()



func _work() -> void :
	var tick = tick_now()
	var now = wall_now()
	var gap = INF if work_tick < 0.0 else maxf(0.0, tick - work_tick)
	work_tick = tick
	if gap > AWAY_GAP or now - wall_seen > gap + AWAY_GAP:
		var span = clampf(now - wall_seen, 0.0, away_most()) if wall_seen > 0.0 else 0.0

		var nap = naps > 0 and span >= T.AWAY_TELL and crew_rate() > 0.0
		if nap:
			naps -= 1
			away_nap = true
		var got = _gain(crew_rate() * span * T.AWAY_KEEP * (power_value("away") if nap else 1.0))
		if span >= T.AWAY_TELL: away_food = minf(away_food + got, FOOD_MOST)
	else: _gain(work_rate() * gap)
	wall_seen = maxf(wall_seen, now)


func _gain(amount: float) -> float:
	if amount <= 0.0: return 0.0
	food_bit += minf(amount, FOOD_MOST)
	var whole = floorf(food_bit)
	food_bit -= whole
	var before = food
	food = minf(food + whole, FOOD_MOST)
	if food >= FOOD_MOST: food_bit = 0.0
	if food == before: return 0.0
	_hub_stat("earned", food - before)
	unsaved = true
	if hub_save_left < 0.0: hub_save_left = T.HUB_SAVE_EVERY
	return food - before

const AWAY_TIP = "비운 동안 도와준 루뺘들이 모은 고구마 +%s"
const NAP_TIP = "꿀잠 ×%s! 비운 동안 모은 고구마 +%s"


func crew_cheer_text() -> String:
	if crew_cheer.is_empty(): return ""
	if crew_cheer.get("set", false): return L("모두 %s명! 고구마 ×%s") % [comma(crew_cheer.n), num_text(T.CREW_SET_TIMES)]
	return L("%s명 달성! 고구마 ×%s") % [comma(crew_cheer.n), num_text(T.WORKER_MILE_TIMES)]



const CREW_TOP: = 151.0
const CREW_ROW: = 150.0
const CREW_STEP: = 160.0
const CREW_FOOT: = 219.0
func crew_rect() -> Rect2:
	return _sky_panel(Vector2(680.0, CREW_TOP + T.WORKERS.size() * CREW_STEP + CREW_FOOT))

func crew_row(i: int) -> Rect2:
	var c = crew_rect()
	return Rect2(c.position.x + 24.0, c.position.y + CREW_TOP + i * CREW_STEP, c.size.x - 48.0, CREW_ROW)

func crew_pic(i: int) -> Rect2:
	var row = crew_row(i)
	return Rect2(row.position.x + 4.0, row.position.y + 14.0, 112.0, 112.0)

func crew_buy(i: int) -> Rect2:
	var row = crew_row(i)
	return Rect2(row.position.x + 440.0, row.position.y + 34.0, 184.0, 84.0)


func crew_pill_rect(i: int) -> Rect2:
	var row = crew_row(i)
	var w = BODY.get_string_size(L("%s명") % comma(crew_n(T.WORKERS.keys()[i])), LEFT, -1, 21).x + 22.0
	return Rect2(row.position.x + 60.0 - w * 0.5, row.position.y + 114.0, w, 28.0)

func crew_bar_rect(i: int) -> Rect2:
	var row = crew_row(i)
	return Rect2(row.position.x + 132.0, row.position.y + 98.0, 196.0, 14.0)


func crew_bar_k(id: String) -> float:
	var k = crew_miles(id)
	var from = crew_mile_at(k - 1) if k > 0 else 0
	return clampf(float(crew_n(id) - from) / maxi(1, crew_mile_at(k) - from), 0.0, 1.0)


func crew_set_y() -> float:
	return crew_rect().position.y + CREW_TOP + T.WORKERS.size() * CREW_STEP + 6.0

func crew_set_line() -> String:
	var k = crew_set_k()
	var out = L("모두 %s명  ×%s") % [comma((k + 1) * T.CREW_SET_EVERY), num_text(T.CREW_SET_TIMES)]
	return out if k == 0 else out + L(" · 지금 ×%s") % big_text(roundf(crew_set_mult()))

func crew_set_bar_rect() -> Rect2:
	var c = crew_rect()
	var w = BODY.get_string_size(crew_set_line(), LEFT, -1, 22).x
	var x = c.position.x + 40.0 + 204.0
	return Rect2(x, crew_set_y() + 11.0, maxf(40.0, c.position.x + 640.0 - w - 16.0 - x), 14.0)


func crew_syn_short(id: String) -> String:
	var i = T.WORKERS.keys().find(id)
	var out = L("한 명마다 아래 친구 +%s%%") % num_text(T.CREW_SYNERGY * 100.0)
	if i > 0:
		var pct = T.CREW_SYNERGY * 100.0 * crew_below(id)
		out = L("위 친구 덕 +%s%%") % (num_text(snappedf(pct, 0.1)) if pct < 1000.0 else big_text(roundf(pct)))
	return out if crew_miles(id) == 0 else out + L("  ·  지금 ×%s") % big_text(roundf(crew_mile_mult(id)))


func _draw_crew_back() -> void :
	_dim()
	draw_style_box(boxes.popup, crew_rect())
	var ids = T.WORKERS.keys()
	for i in range(ids.size()):
		var id: String = ids[i]
		var row = crew_row(i)

		var lit = crew_cheer.left / T.WORKER_CHEER_TIME if crew_cheer.get("id", "") == id else 0.0
		if lit > 0.0: _draw_soft(row, Color(PAIR_GLOW, 0.5 * lit * (0.75 + 0.25 * sin(lit * 30.0))), 18)
		if i < ids.size() - 1: _draw_row_line(row, crew_row(i + 1))
		var box = crew_pic(i)
		_draw_soft(box, SOFT_TILE, 16)
		_draw_pal(id, Vector2(box.get_center().x, box.end.y - 14.0), 80.0, 0.0, float(i), false)
		if crew_n(id) > 0:
			boxes.pill.bg_color = INK
			boxes.pill.border_color = INK
			draw_style_box(boxes.pill, crew_pill_rect(i))
			boxes.pill.bg_color = PAPER
			boxes.pill.border_color = GOLD
		_draw_food_icon(row.position + Vector2(144.0, 68.0), 30.0)
		_draw_bar(crew_bar_rect(i), crew_bar_k(id))
	var x = crew_rect().position.x + 40.0
	for i in range(ids.size()): _draw_pal(ids[i], Vector2(x + i * 38.0 + 18.0, crew_set_y() + 34.0), 32.0, 0.0, float(i), false)
	_draw_bar(crew_set_bar_rect(), clampf(float(crew_fewest() - crew_set_k() * T.CREW_SET_EVERY) / T.CREW_SET_EVERY, 0.0, 1.0))

func crew_close_rect() -> Rect2:
	var c = crew_rect()
	return Rect2(c.end.x - 282.0, c.end.y - 112.0, 246.0, 84.0)


func ten_rect(c: Rect2, ten: bool) -> Rect2:
	return Rect2(c.position.x + (176.0 if ten else 36.0), c.end.y - 112.0, 132.0, 84.0)

func look_hub_rect(c: Rect2) -> Rect2:
	return Rect2(c.position.x + 36.0, c.end.y - 112.0, 330.0, 84.0)


func plan_texts(buy: Rect2, plan: Array, ten: bool, shut: bool = false) -> Array:
	var price = big_text(plan[1])
	var w = buy.size.x - 78.0
	if not ten or plan[0] <= 0:
		return [{"rect": Rect2(buy.position.x + 62.0, buy.position.y + 10.0, w, buy.size.y - 26.0), "text": price, "font": JUA, 
			"size": fit_size(JUA, price, 30, w, 0.55), "color": Color(INK, 0.4) if shut else INK, "align": CENTER}]
	return [{"rect": Rect2(buy.position.x + 62.0, buy.position.y + 6.0, w, 24.0), "text": "×%d" % plan[0], "font": BODY, "size": 19, "color": Color(INK, 0.7), 
			"align": CENTER}, 
		{"rect": Rect2(buy.position.x + 62.0, buy.position.y + 28.0, w, buy.size.y - 40.0), "text": price, "font": JUA, "size": fit_size(JUA, price, 28, w, 0.55), 
			"color": Color(INK, 0.4) if shut else INK, "align": CENTER}]


func ten_texts(c: Rect2) -> Array:
	var out = []
	for ten in [false, true]:
		out.append({"rect": ten_rect(c, ten).grow_individual(-8.0, -10.0, -8.0, -14.0), "text": L("10번씩") if ten else L("1번씩"), "font": JUA, "size": 30, "color": INK, 
			"align": CENTER})
	return out


func crew_food_rect() -> Rect2:
	var c = crew_rect()
	return Rect2(c.position.x + 396.0, c.position.y + 44.0, 254.0, 54.0)



func crew_texts() -> Array:
	var out = []
	var c = crew_rect()
	out.append({"rect": Rect2(c.position.x + 40.0, c.position.y + 30.0, 330.0, 64.0), "text": L("도와줘 루뺘"), "font": JUA, "size": 50, "color": INK, "align": LEFT})
	out.append({"rect": Rect2(c.position.x + 40.0, c.position.y + 96.0, 600.0, 36.0), "text": L("모두 초당 고구마 +%s") % rate_text(work_rate()), "font": BODY, "size": 24, 
		"color": Color(INK, 0.75), "align": LEFT})
	out.append({"rect": crew_food_rect(), "text": big_text(food), "font": JUA, "size": 40, "color": INK, "align": RIGHT})
	for i in range(T.WORKERS.size()):
		var id: String = T.WORKERS.keys()[i]
		var p = crew_row(i).position
		var n = crew_n(id)
		out.append(_word_at(crew_name(id), p.x + 132.0, p.y + 6.0, 300.0, 32, JUA, INK))
		if n > 0: out.append({"rect": crew_pill_rect(i), "text": L("%s명") % comma(n), "font": BODY, "size": 21, "color": PAPER, "align": CENTER})

		var big = _word_at((L("초당 +%s") % rate_text(n * crew_one(id))) if n > 0 else L("한 명 +%s") % rate_text(crew_one(id)), p.x + 164.0, p.y + 52.0, 270.0, 28, JUA, INK)
		out.append(big)

		if n > 0:
			var at = p.x + 164.0 + JUA.get_string_size(big.text, LEFT, -1, big.size).x + 12.0
			var one = _word_at(L("한 명 +%s") % rate_text(crew_one(id)), at, p.y + 57.0, p.x + 434.0 - at, 22, BODY, Color(INK, 0.55))
			if one.rect.size.x > 0.0 and BODY.get_string_size(one.text, LEFT, -1, one.size).x <= one.rect.size.x: out.append(one)
		var bar = crew_bar_rect(i)
		var mile = L("%s명  ×%s") % [comma(crew_mile_at(crew_miles(id))), num_text(T.WORKER_MILE_TIMES)]
		out.append(_word_at(mile, bar.end.x + 12.0, p.y + 88.0, p.x + 436.0 - bar.end.x - 12.0, 22, BODY, GOLD.darkened(0.3)))
		out.append(_word_at(crew_syn_short(id), p.x + 132.0, p.y + 120.0, 300.0, 21, BODY, Color(INK, 0.5)))
		out.append_array(plan_texts(crew_buy(i), buy_plan(crew_prices(id)), crew_ten))
	out.append(_word_at(crew_set_line(), c.position.x + 40.0, crew_set_y() + 4.0, 600.0, 22, BODY, GOLD.darkened(0.3), RIGHT).merged({"keep": true}))
	out.append(_word_at(L("꺼 둔 동안도 일해요 · 최대 %s시간") % num_text(away_most() / 3600.0), c.position.x + 24.0, crew_set_y() + 46.0, c.size.x - 48.0, 22, BODY, 
		Color(INK, 0.6), CENTER))
	out.append_array(ten_texts(c))
	out.append({"rect": crew_close_rect().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out




func boost_ids() -> Array:
	return T.BOOSTS.keys() + T.WORKERS.keys()

func boost_n(id: String) -> int:
	return boosts.get(id, 0)


func boost_most(id: String) -> int:
	if not T.BOOST_CAPPED.has(id): return T.BOOST_ENDLESS_MOST
	var sum = 0
	for size in boost_splits(id): sum += size
	return sum



func boost_splits(id: String) -> Array:
	if not T.BOOSTS.has(id): return []
	if T.BOOSTS[id].has("split"):
		var out = []
		for g in range(T.BOOSTS[id].cost.size()): out.append(int(T.BOOSTS[id].split))
		return out
	if id == "fever":
		var out = []
		var list = T.HUB_FEVER_TIMES
		for g in range(list.size() - 1): out.append(maxi(1, int(roundf((float(list[g + 1]) - float(list[g])) / T.HUB_FEVER_STEP))))
		return out
	return []


func boost_group(id: String, n: int) -> Array:
	var sizes = boost_splits(id)
	var g = 0
	for size in sizes:
		if n < size: return [g, size]
		n -= size
		g += 1
	var last: int = sizes[-1] if sizes.size() > 0 else 1
	return [g + n / last, last]


func boost_endless(id: String) -> bool:
	return not T.BOOST_CAPPED.has(id)


static func _table_at(list: Array, k: int) -> int:
	if k < list.size(): return int(list[k])
	var n = list.size()
	var step = int(list[n - 1]) - int(list[n - 2]) if n >= 2 else maxi(1, int(list[n - 1]))
	return int(list[n - 1]) + step * (k - n + 1)

static func _table_grow(list: Array, k: int) -> float:
	if k < list.size(): return float(list[k])
	var n = list.size()
	var ratio = float(list[n - 1]) / float(list[n - 2]) if n >= 2 else 10.0
	return float(list[n - 1]) * pow(ratio, k - n + 1)


func boost_cost(id: String, at: int = -1) -> float:
	var k = boost_n(id) if at < 0 else at
	if k >= boost_most(id): return -1.0
	var cost: float
	if T.BOOSTS.has(id):

		var grp = boost_group(id, k)
		cost = _table_grow(T.BOOSTS[id].cost, grp[0]) / float(grp[1])
	else: cost = T.WORKERS[id].cost * _table_grow(T.BOOST_WORKER_COST, k)
	return maxf(1.0, minf(roundf(cost * sale_k() * boost_sale()), FOOD_MOST))


func boost_need(id: String, at: int = -1) -> Array:
	var k = boost_n(id) if at < 0 else at
	if k >= boost_most(id): return [0, 0]
	if not T.BOOSTS.has(id): return [crew_n(id), _table_at(T.BOOST_WORKER_AT, k)]
	var b = T.BOOSTS[id]
	var g: int = boost_group(id, k)[0]
	if b.need == "lv": return [lv, _table_at(b.at, g)]
	if b.need == "crew": return [crew_total(), _table_at(b.at, g)]
	return [0, 0]


func boost_unlocked(id: String, at: int = -1) -> bool:
	var k = boost_n(id) if at < 0 else at
	var need = boost_need(id, k)
	return k < boost_most(id) and need[0] >= need[1]


func boost_prices(id: String) -> Array:
	var out = []
	var k = boost_n(id)
	while out.size() < (10 if boost_ten else 1) and boost_unlocked(id, k):
		out.append(boost_cost(id, k))
		k += 1
	return out


func boost_ready(id: String) -> bool:
	return boost_unlocked(id) and food >= boost_cost(id)


func boosts_ready() -> bool:
	return boost_ids().any( func(id): return boost_ready(id))


func _boost(id: String) -> void :
	var plan = buy_plan(boost_prices(id)) if boost_ids().has(id) else [0, 0.0, false]
	if not plan[2]:
		sound.play("hit", 1.8, -6.0)
		return
	food -= plan[1]
	boosts[id] = boost_n(id) + plan[0]
	var i = boost_ids().find(id)
	_glitter(boost_pic(i).get_center(), 12, ["ffd75e", "ff9ec4", "9fd8ff"])
	sound.play("buy")
	hub_save_left = -1.0
	_save_progress()


func boost_now(id: String) -> String:
	var k = boost_n(id)
	if id == "luck": return L("행운 %s") % comma(hub_luck(k))
	if id == "fever": return L("지금 ×%s") % num_text(hub_fever_mult(k))
	if k == 0: return ""
	if id == "magic": return L("지금 %s%%") % num_text(k * T.BOOST_MAGIC * 100.0)
	return L("지금 ×%s") % big_text(pow(T.BOOST_TIMES, k))


func boost_line(id: String) -> String:
	if id == "tap": return L("누를 때 고구마 ×%s") % num_text(T.BOOST_TIMES)
	if id == "magic": return L("누를 때 초당 고구마의 %s%%를 더") % num_text(T.BOOST_MAGIC * 100.0)
	if id == "luck": return L("피버 · 대박 · 레어 확률 +%s%%") % num_text(T.HUB_LUCK_STEP * T.HUB_LUCK_EACH * 100.0)
	if id == "fever": return L("피버 동안 고구마 ×%s") % num_text(hub_fever_mult(boost_n(id) + 1))
	return L("모으는 고구마 ×%s") % num_text(T.BOOST_TIMES)


func boost_step(id: String) -> String:
	var k = boost_n(id)
	if k >= boost_most(id): return L("%d/%d단계 · 다 배움") % [k, k]
	if boost_unlocked(id): return L("%s단계") % comma(k) if boost_endless(id) else L("%d/%d단계") % [k, boost_most(id)]
	var need = boost_need(id)
	if not T.BOOSTS.has(id): return L("%s명 되면 열림 · 지금 %s명") % [comma(need[1]), comma(need[0])]
	if T.BOOSTS[id].need == "lv": return L("Lv.%s 되면 열림") % comma(need[1])
	return L("도와줘 루뺘 모두 %s명 되면 열림") % comma(need[1])


func boost_name(id: String) -> String:
	return L(T.BOOSTS[id].name) if T.BOOSTS.has(id) else crew_name(id)


const BOOST_ROW: = 104.0

func boost_rect() -> Rect2:
	return _sky_panel(Vector2(680.0, 150.0 + boost_ids().size() * BOOST_ROW + 140.0))

func boost_row(i: int) -> Rect2:
	var c = boost_rect()
	return Rect2(c.position.x + 24.0, c.position.y + 150.0 + i * BOOST_ROW, c.size.x - 48.0, BOOST_ROW - 6.0)

func boost_pic(i: int) -> Rect2:
	var row = boost_row(i)
	return Rect2(row.position.x + 6.0, row.position.y + 6.0, 82.0, 82.0)

func boost_buy(i: int) -> Rect2:
	var row = boost_row(i)
	return Rect2(row.end.x - 196.0, row.position.y + 8.0, 190.0, 78.0)

func boost_close_rect() -> Rect2:
	var c = boost_rect()
	return Rect2(c.end.x - 282.0, c.end.y - 112.0, 246.0, 84.0)


func boost_tab_rect(for_looks: bool) -> Rect2:
	var c = boost_rect()
	return Rect2(c.position.x + (172.0 if for_looks else 28.0), c.position.y + 24.0, 168.0 if for_looks else 136.0, 78.0)


func boost_rows() -> int:
	return T.LOOKS.size() if boost_looks else boost_ids().size()


func look_can_buy(id: String) -> bool:
	return not looks.has(id) and shards >= T.LOOKS[id].cost


func look_buy_text(id: String, buy: Rect2) -> Dictionary:
	if id == look: return {"rect": buy.grow_individual(-12.0, -10.0, -12.0, -14.0), "text": L("쓰는 중"), "font": JUA, "size": 32, "color": GOLD, "align": CENTER}
	if looks.has(id): return {"rect": buy.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("고르기"), "font": JUA, "size": 32, "color": INK, "align": CENTER}
	return {"rect": Rect2(buy.position.x + 62.0, buy.position.y + 10.0, buy.size.x - 78.0, buy.size.y - 26.0), "text": comma(T.LOOKS[id].cost), "font": JUA, 
		"size": 32, "color": INK, "align": CENTER}


func look_hub_text(c: Rect2) -> Dictionary:
	return {"rect": look_hub_rect(c).grow_individual(-12.0, -10.0, -12.0, -14.0), "text": L("키우기에서도 %s") % (L("켬") if look_hub else L("끔")), "font": JUA, "size": 30, 
		"color": INK, "align": CENTER}

func boost_food_rect() -> Rect2:
	var c = boost_rect()
	return Rect2(c.position.x + 396.0, c.position.y + 44.0, 254.0, 54.0)


func boost_texts() -> Array:
	var out = []
	var c = boost_rect()
	out.append({"rect": boost_tab_rect(false).grow_individual(-14.0, -10.0, -14.0, -16.0), "text": L("강화"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	out.append({"rect": boost_tab_rect(true).grow_individual(-14.0, -10.0, -14.0, -16.0), "text": L("꾸미기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	var sub = Rect2(c.position.x + 40.0, c.position.y + 108.0, 600.0, 34.0)
	if boost_looks:

		out.append({"rect": boost_food_rect(), "text": comma(shards), "font": JUA, "size": 40, "color": INK, "align": RIGHT})
		var poor = T.LOOKS.keys().all( func(id): return looks.has(id) or not look_can_buy(id)) and looks.size() < T.LOOKS.size()
		out.append({"rect": sub, "text": L("별의 소리는 잡아라! 루뺘! 에서 모아요"), "font": BODY, "size": 23, "color": LOCK_HINT if poor else Color(INK, 0.75), "align": LEFT})
		for i in range(T.LOOKS.size()):
			var id: String = T.LOOKS.keys()[i]
			var row = boost_row(i)
			out.append({"rect": Rect2(row.position.x + 96.0, row.position.y + 6.0, 332.0, 40.0), "text": L(T.LOOKS[id].name), "font": JUA, "size": 30, "color": INK, "align": LEFT})
			out.append({"rect": Rect2(row.position.x + 96.0, row.position.y + 48.0, 332.0, 30.0), "text": L(T.LOOKS[id].line), "font": BODY, "size": fit_size(BODY, L(T.LOOKS[id].line), 23, 332.0), "color": Color(INK, 0.8), 
				"align": LEFT})
			out.append(look_buy_text(id, boost_buy(i)))
		out.append(look_hub_text(c))
		out.append({"rect": boost_close_rect().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
		return out
	out.append({"rect": sub, "text": L("한 번 누르면 +%s · 초당 +%s") % [big_text(poke_food()), rate_text(work_rate())], "font": BODY, "size": 23, "color": Color(INK, 0.75), 
		"align": LEFT})
	out.append({"rect": boost_food_rect(), "text": big_text(food), "font": JUA, "size": 40, "color": INK, "align": RIGHT})
	var ids = boost_ids()
	for i in range(ids.size()):
		var id: String = ids[i]
		var row = boost_row(i)
		out.append({"rect": Rect2(row.position.x + 96.0, row.position.y + 4.0, 220.0, 36.0), "text": boost_name(id), "font": JUA, "size": 30, "color": INK, "align": LEFT})
		var now = boost_now(id)
		if now != "":
			out.append({"rect": Rect2(row.position.x + 316.0, row.position.y + 10.0, 112.0, 30.0), "text": now, "font": BODY, "size": fit_size(BODY, now, 22, 112.0), 
				"color": Color(INK, 0.75), "align": RIGHT})
		out.append({"rect": Rect2(row.position.x + 96.0, row.position.y + 40.0, 332.0, 30.0), "text": boost_line(id), "font": BODY, "size": fit_size(BODY, boost_line(id), 23, 332.0), 
			"color": INK, "align": LEFT})
		var shut = boost_n(id) < boost_most(id) and not boost_unlocked(id)
		out.append({"rect": Rect2(row.position.x + 96.0, row.position.y + 70.0, 332.0, 28.0), "text": boost_step(id), "font": BODY, "size": fit_size(BODY, boost_step(id), 21, 332.0), 
			"color": LOCK_HINT if shut else Color(INK, 0.6), "align": LEFT})
		var buy = boost_buy(i)
		if boost_n(id) >= boost_most(id):
			out.append({"rect": buy.grow_individual(-12.0, -10.0, -12.0, -14.0), "text": L("최대"), "font": JUA, "size": 30, "color": GOLD, "align": CENTER})
		else:
			var plan = buy_plan(boost_prices(id))
			if plan[0] == 0: plan = [0, boost_cost(id), false]
			out.append_array(plan_texts(buy, plan, boost_ten, shut))
	out.append_array(ten_texts(c))
	out.append({"rect": boost_close_rect().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out




const TROPHY_STATS = ["taps", "lucky", "earned", "rare", "meteors", "games", "level", "crew", "kinds", "boosts"]
const STAT_MOST: = FOOD_MOST


func _hub_stat(id: String, n: float = 1.0) -> void :
	if n == 0.0: return
	hub_stats[id] = clampf(float(hub_stats.get(id, 0)) + n, 0.0, STAT_MOST)


func trophy_now(id: String) -> int:
	if id == "level": return lv
	if id == "crew": return crew_total()
	if id == "kinds": return T.WORKERS.keys().filter( func(w): return crew_n(w) > 0).size()
	if id == "boosts":
		var sum = 0
		for b in boost_ids(): sum += boost_n(b)
		return sum
	return 0


func trophy_value(id: String) -> float:
	return maxf(float(hub_stats.get(id, 0)), float(trophy_now(id)))


func trophy_reached(id: String) -> int:
	var value = trophy_value(id)
	return T.TROPHIES[id].steps.filter( func(step): return value >= step).size()


func trophy_due(id: String) -> int:
	return maxi(0, trophy_reached(id) - trophy_paid.get(id, 0))


func trophies_ready() -> int:
	return T.TROPHIES.keys().filter( func(id): return trophy_due(id) > 0).size()


func trophy_done(id: String) -> bool:
	return trophy_paid.get(id, 0) >= T.TROPHIES[id].steps.size()


func trophy_stars() -> int:
	var sum = 0
	for id in trophy_paid: sum += trophy_paid[id]
	return sum

func trophy_stars_all() -> int:
	var sum = 0
	for id in T.TROPHIES: sum += T.TROPHIES[id].steps.size()
	return sum


func trophy_mult() -> float:
	return 1.0 + T.TROPHY_BONUS * trophy_stars()



var jar_kings: = 0
var jar_kings_paid: = 0




func record_stars(i: int) -> int:
	if i == 0: return spicy_open + (1 if stats.get("spicy", 0) >= T.SPICY.size() else 0)
	if i == 1: return _steps_passed(T.RECORD_JAR_SCORE, jar_best) + _steps_passed(T.RECORD_JAR_KINGS, jar_kings)
	if i == 3: return 0 if dig_deep < T.RECORD_DIG_FROM else 1 + (dig_deep - T.RECORD_DIG_FROM) / T.RECORD_DIG_EVERY
	if i == 4: return 0 if cling_top < T.RECORD_CLING_FROM else mini(1 + (cling_top - T.RECORD_CLING_FROM) / T.RECORD_CLING_EVERY, record_stars_most(4))
	if tower_best < T.RECORD_TOWER_FROM: return 0
	return 1 + (tower_best - T.RECORD_TOWER_FROM) / T.RECORD_TOWER_EVERY


func record_stars_most(i: int) -> int:
	if i == 0: return T.SPICY.size() + 1
	if i == 1: return T.RECORD_JAR_SCORE.size() + T.RECORD_JAR_KINGS.size()
	if i == 4: return 1 + (T.CLING_LAST - T.RECORD_CLING_FROM) / T.RECORD_CLING_EVERY
	return -1

static func _steps_passed(steps: Array, value: int) -> int:
	var n = 0
	for s in steps:
		if value >= s: n += 1
	return n

func record_stars_all() -> int:
	return record_stars(0) + record_stars(1) + record_stars(2) + record_stars(3) + record_stars(4)





var pass_points: = 0
var pass_old: = 0
var pass_paid: = 0
var pass_tail: = 0
var pass_hidden: = false
var pass_at: = 0
var pass_run: = 0
var pass_best_got: = false

var attend_tickets: = 0
const PASS_MOST: = 999999999

const PASS_VER: = 2


static func pass_tier(p: int) -> int:
	return mini(p / T.PASS_STEP, T.PASS_TIERS)

static func pass_level(p: int) -> int:
	return p / T.PASS_STEP

static func pass_tails(p: int) -> int:
	return maxi(0, p / T.PASS_STEP - T.PASS_TIERS)


static func pass_page_of(k: int) -> int:
	return clampi((k - 1) / T.PASS_PAGE, 0, T.PASS_TIERS / T.PASS_PAGE - 1)

static func pass_pages_open(p: int) -> int:
	return mini(T.PASS_TIERS / T.PASS_PAGE, pass_tier(p) / T.PASS_PAGE + 1)

func pass_hidden_due() -> bool:
	return not pass_hidden and pass_level(pass_points) >= T.PASS_HIDDEN_AT


func pass_due() -> int:
	return maxi(0, pass_tier(pass_points) - pass_paid) + maxi(0, pass_tails(pass_points) - pass_tail) + (1 if pass_hidden_due() else 0)


func pass_perm() -> float:
	var sum = 0.0
	for k in range(mini(pass_paid, T.PASS_REWARDS.size())):
		if T.PASS_REWARDS[k][0] == "perm": sum += float(T.PASS_REWARDS[k][1])
	if pass_hidden: sum += T.PASS_HIDDEN_PERM
	return sum


func pass_bonus_pct() -> float:
	return snappedf((T.RECORD_BONUS * pass_old + pass_perm()) * 100.0, 0.01)


func pass_mult() -> float:
	return 1.0 + pass_bonus_pct() / 100.0


func _pass_add(n: int) -> void :
	if n <= 0 or not pass_on: return
	pass_points = mini(pass_points + n, PASS_MOST)
	unsaved = true


func _pass_reward(k: int) -> Array:
	var r: Array = T.PASS_REWARDS[k - 1]
	match r[0]:
		"food":
			_give(int(r[1]))
			return ["food", int(r[1])]
		"perm": return ["perm", float(r[1])]
		"nap":
			if naps < T.RARE_STORE_MOST:
				naps += 1
				return ["nap", 1]
		"picnic":
			if picnics < T.RARE_STORE_MOST:
				picnics += 1
				return ["picnic", 1]
		"ticket":
			if attend_tickets < T.ATTEND_TICKETS_MOST:
				attend_tickets += 1
				return ["ticket", 1]
	_give(T.PASS_FULL_UNITS)
	return ["food", T.PASS_FULL_UNITS]



func _pass_claim() -> void :
	if not pass_claim.is_empty() or pass_due() <= 0: return
	var top = pass_tier(pass_points)
	var tiers = range(pass_paid + 1, top + 1)
	var tails = maxi(0, pass_tails(pass_points) - pass_tail)
	var hidden = pass_hidden_due()
	var pct_from = pass_bonus_pct()
	var sums = {"food": 0, "perm": 0.0, "picnic": 0, "nap": 0, "ticket": 0}
	var kinds = {}
	for k in tiers:
		var got = _pass_reward(k)
		sums[got[0]] += got[1]
		kinds[k] = got[0]
	pass_paid = maxi(pass_paid, top)
	if tails > 0:
		pass_tail += tails
		_give(T.PASS_TAIL_UNITS * tails)
	if hidden: pass_hidden = true
	_save_progress()
	var rows = []
	if sums.food > 0: rows.append(["food", L("고구마"), "+%s" % big_text(unit_value(sums.food))])
	if sums.perm > 0.0: rows.append(["perm", L("영구 고구마"), "+%s%%" % num_text(snappedf(sums.perm * 100.0, 0.01))])
	if sums.picnic > 0: rows.append(["picnic", L("소풍"), L("+%d번") % sums.picnic])
	if sums.nap > 0: rows.append(["nap", L("꿀잠"), L("+%d번") % sums.nap])
	if sums.ticket > 0: rows.append(["ticket", L("캐기 권"), L("+%d장") % sums.ticket])
	if tails > 0: rows.append(["tail", L("완주 덤 %s번") % comma(tails), "+%s" % big_text(unit_value(T.PASS_TAIL_UNITS * tails))])
	for edge in range(T.PASS_PAGE, T.PASS_TIERS, T.PASS_PAGE):
		if edge in tiers: rows.append(["open", L("%d~%d칸 열림!") % [edge + 1, edge + T.PASS_PAGE], L("새 칸 %d개") % T.PASS_PAGE])
	if hidden: rows.append(["hidden", L("%d칸 히든 보상") % T.PASS_HIDDEN_AT, L("고구마 +%s%%") % num_text(T.PASS_HIDDEN_PERM * 100.0)])

	var got_at = {}
	var flips = []
	var t = 0.15
	var page = pass_page
	var gap = clampf(1.6 / maxf(1.0, float(tiers.size())), 0.05, 0.16)
	for k in tiers:
		var pg = pass_page_of(k)
		if pg != page:
			flips.append([t, pg])
			page = pg
			t += PASS_FLIP_TIME + 0.1
		got_at[k] = t
		t += gap
	var tail_at = -1.0
	if tails > 0:
		t += 0.1
		tail_at = t
		t += 0.55
	var hidden_at = -1.0
	if hidden:
		t += 0.15
		hidden_at = t
		t += PASS_HIDDEN_SHOW
	pass_pick = 0
	pass_claim = {"t": 0.0, "tiers": tiers, "kinds": kinds, "got": got_at, "flips": flips, "tail_at": tail_at, "tails": tails, "hidden_at": hidden_at, 
		"card_at": t + PASS_FLY_TIME * 0.6, "rows": rows, "pct_from": pct_from, "end_page": page}
	sound.play("ui", 1.3, -4.0)


func _pass_claim_skip() -> void :
	if pass_claim.is_empty() or pass_claim_card(): return
	pass_claim.t = pass_claim.card_at
	pass_page = pass_claim.end_page
	pass_flip = -1.0
	_pass_card_sound()

func _pass_card_sound() -> void :
	if pass_claim.hidden_at >= 0.0:
		sound.play("jackpot", 1.0, -2.0)
		_buzz(40)
	else: sound.play("buy", 1.0, -4.0)


func pass_claim_card() -> bool:
	return not pass_claim.is_empty() and pass_claim.t >= pass_claim.card_at

func _pass_claim_done() -> void :
	pass_claim = {}
	pass_pick = 0
	screen_guard = maxf(screen_guard, 0.2)


func _pass_best(beat: bool) -> bool:
	if not beat or pass_best_got: return false
	pass_best_got = true
	_pass_add(T.PASS_BEST)
	return true


func _end_pass_lines() -> Array:
	var got = pass_points - pass_at
	if got <= 0: return []
	var out = [[L("패스 +%s점") % comma(got), BODY, 26, LOGO_PINK, 42.0]]
	var level = pass_level(pass_points)
	if level > pass_level(pass_at): out.append([L("패스 %s칸 달성!") % comma(level), BODY, 26, GOLD.darkened(0.3), 42.0])
	return out


func rank_top_place() -> Array:
	var best = 0
	var kind = ""
	for k in Rank.BOARDS:
		if k in RANK_NO_BONUS: continue
		var p = rank.my_rank(k)
		if p > 0 and (best == 0 or p < best):
			best = p
			kind = k
	return [best, kind]


const RANK_NO_BONUS = ["gazua"]


static func rank_bonus_at(place: int) -> float:
	if place <= 0: return 0.0
	for tier in T.RANK_BONUS:
		if place <= tier[0]: return tier[1]
	return 0.0


func rank_bonus_sum() -> float:
	var sum = 0.0
	for k in Rank.BOARDS:
		if not k in RANK_NO_BONUS: sum += rank_bonus_at(rank.my_rank(k))
	return sum

func rank_mult() -> float:
	return 1.0 + rank_bonus_sum()


func pass_info_line() -> String:
	return L("할수록 루뺘패스 점수 · 신기록이면 +%d점") % T.PASS_BEST



var pass_open: = false
var pass_band_val: = 0.0
var pass_band_from: = 0.0
var pass_band_age: = -1.0
var pass_band_pop: = -1.0
const PASS_BAND_FILL: = 0.6
const PASS_BAND_POP: = 1.08
const PASS_BAND_POP_TIME: = 0.35
const PASS_PIC_PICNIC = preload("res://assets/sprites/lupa_2.png")
const PASS_PIC_NAP = preload("res://assets/sprites/lupa_sleep.png")

func pass_band_rect() -> Rect2:
	var foot = game_go_rect().position.y - GAME_CARD_UP - GAME_TOOLS_UP - 6.0
	return Rect2(col_x() + (T.COLUMN_W - 520.0) * 0.5, foot - 48.0, 520.0, 48.0)


func pass_band_scale() -> float:
	return 1.0 + (PASS_BAND_POP - 1.0) * punch(pass_band_pop / PASS_BAND_POP_TIME) if pass_band_pop >= 0.0 else 1.0

func pass_shown() -> bool:
	return pass_open and games_shown() and not rank_naming and not game_info_shown()


func games_covered() -> bool:
	return rank_ask_shown() or pass_shown()


func _pass_band_step(delta: float) -> void :
	if pass_band_pop >= 0.0:
		pass_band_pop += delta
		if pass_band_pop >= PASS_BAND_POP_TIME: pass_band_pop = -1.0
	var goal = float(pass_points)
	if pass_band_val > goal:
		pass_band_val = goal
		pass_band_age = -1.0
	if pass_band_val >= goal or not games_shown() or games_covered(): return
	if pass_band_age < 0.0:
		pass_band_age = 0.0
		pass_band_from = pass_band_val
	pass_band_age += delta
	var k = 1.0 - pow(1.0 - clampf(pass_band_age / PASS_BAND_FILL, 0.0, 1.0), 3.0)
	var now = lerpf(pass_band_from, goal, k)
	var shown_level = pass_level(int(pass_band_val))
	if pass_level(int(now)) > shown_level:
		pass_band_pop = 0.0
		if shown_level == pass_level(int(pass_band_from)):
			sound.play("level", 1.0, -6.0)
	pass_band_val = now
	if pass_band_age >= PASS_BAND_FILL:
		pass_band_val = goal
		pass_band_age = -1.0


static func pass_next(p: int) -> int:
	return 0 if pass_tier(p) >= T.PASS_TIERS else pass_tier(p) + 1


static func pass_band_parts(r: Rect2) -> Dictionary:
	var cy = r.get_center().y
	return {"word": Rect2(r.position.x + 12.0, r.position.y, 150.0, r.size.y), "bar": Rect2(r.position.x + 168.0, cy - 8.0, 230.0, 16.0), 
		"pic": Rect2(r.position.x + 404.0, cy - 15.0, 30.0, 30.0), "count": Rect2(r.position.x + 436.0, r.position.y, 72.0, r.size.y)}


func pass_band_texts() -> Array:
	var p = int(pass_band_val)
	var parts = pass_band_parts(pass_band_rect())
	var pop = pass_band_scale()
	var word = L("루뺘패스 %s칸") % comma(pass_level(p))
	var out = [{"rect": parts.word, "text": word, "font": JUA, "size": fit_size(JUA, word, 24, parts.word.size.x), "color": INK, "align": LEFT, "pop": pop}, 
		{"rect": parts.count, "text": "%d/%d" % [p % T.PASS_STEP, T.PASS_STEP], "font": BODY, "size": 20, "color": Color(INK, 0.7), "align": CENTER, "pop": pop}]
	var next = pass_next(p)
	if next > 0 and T.PASS_REWARDS[next - 1][0] == "perm":
		var pct = "+%s%%" % num_text(float(T.PASS_REWARDS[next - 1][1]) * 100.0)
		out.append({"rect": parts.pic.grow_individual(6.0, 0.0, 2.0, 0.0), "text": pct, "font": JUA, "size": 16, "color": LOGO_PINK, "align": CENTER, "pop": pop})
	var due = pass_band_due()
	if due > 0:
		var b = pass_band_badge()
		var n = L("받기 %s") % comma(due) if due < 1000 else L("받기!")
		out.append({"rect": b, "text": n, "font": JUA, "size": fit_size(JUA, n, 20, b.size.x - 14.0), "color": Color.WHITE, "align": CENTER, "pop": pass_badge_pop()})
	return out


func pass_band_due() -> int:
	return pass_due() if int(pass_band_val) >= pass_points else 0


func pass_band_badge() -> Rect2:
	var r = pass_band_rect()
	return Rect2(r.end.x - 96.0, r.position.y - 22.0, 104.0, 34.0)

func pass_badge_pop() -> float:
	var u = fmod(pass_win_age, 2.0) / 0.4
	return 1.0 + 0.12 * punch(u) if u < 1.0 else 1.0


func _draw_pass_band() -> void :
	var r = pass_band_rect()
	var s = pass_band_scale()
	var c = r.get_center()
	var due = pass_band_due() > 0
	var wob = sin(pass_win_age * 2.0 * TAU) * 0.012 if due and fmod(pass_win_age, 2.0) < 0.5 else 0.0
	_dst(c, wob, Vector2(s, s))
	var local = Rect2(r.position - c, r.size)
	if due: _attend_flat(local.grow(4.0 + 2.0 * sin(pass_win_age * 5.0)), Color(Color("ffd75e"), 0.45), 28)
	draw_style_box(boxes.pass_band, local)
	var p = int(pass_band_val)
	var parts = pass_band_parts(local)
	draw_style_box(boxes.pass_track, parts.bar)
	var k = float(p % T.PASS_STEP) / T.PASS_STEP
	if k > 0.0: draw_style_box(boxes.pass_fill, Rect2(parts.bar.position, Vector2(maxf(parts.bar.size.y, parts.bar.size.x * k), parts.bar.size.y)))
	_dst(Vector2.ZERO)

	var next = pass_next(p)
	var bob = Vector2(0.0, -3.0 * absf(sin(pass_win_age * 4.0))) if due else Vector2.ZERO

	var kind = "food" if next == 0 else T.PASS_REWARDS[next - 1][0]
	if kind != "perm": _draw_pass_pic(kind, c + parts.pic.get_center() * s + bob, 30.0 * s, 1.0)
	if due:
		var b = pass_band_badge()
		var bs = pass_badge_pop()
		_dst(b.get_center(), 0.0, Vector2(bs, bs))
		_attend_flat(Rect2( - b.size * 0.5, b.size), LOGO_PINK.darkened(0.08), 17, 3, PAPER, Color(INK, 0.25), 4, 2.0)
		_dst(Vector2.ZERO)


func _draw_pass_pic(kind: String, at: Vector2, size: float, a: float) -> void :
	var box = Rect2(at - Vector2(size, size) * 0.5, Vector2(size, size))
	match kind:
		"food":
			var potato: Texture2D = art.potato
			var w = size * 0.8
			var h = w * potato.get_height() / potato.get_width()
			if h > size:
				w *= size / h
				h = size
			draw_texture_rect(potato, Rect2(at - Vector2(w, h) * 0.5, Vector2(w, h)), false, Color(1.0, 1.0, 1.0, a))
		"picnic": _draw_fit_tint(PASS_PIC_PICNIC, box, Color(1.0, 1.0, 1.0, a))
		"nap": _draw_fit_tint(PASS_PIC_NAP, box, Color(1.0, 1.0, 1.0, a))
		"ticket":
			var tint = Color(1.0, 1.0, 1.0, a)
			_attend_cut(art.attend_mound, ATTEND_MOUND, at + Vector2(0.0, size * 0.42), size * 0.95, size * 0.35, 0.0, tint)
			_attend_cut(art.attend_sprout, ATTEND_SPROUT, at + Vector2(0.0, size * 0.12), size * 0.6, 0.0, 0.0, tint)

		"perm":
			_attend_oval(at, size * 0.42, size * 0.42, Color(LOGO_PINK, a))
			draw_arc(at, size * 0.42, 0.0, TAU, 40, Color(PAPER, a), maxf(2.0, size * 0.06), true)
			_attend_word(JUA, "%", at, int(size * 0.5), Color(1.0, 1.0, 1.0, a))
		"tail":
			for q in [[Vector2(-0.24, 0.1), -0.3], [Vector2(0.24, 0.1), 0.3], [Vector2(0.0, -0.14), 0.0]]:
				_attend_pic_h(art.potato, at + q[0] * size, size * 0.52, q[1], Color(1.0, 1.0, 1.0, a))
		"hidden":
			_draw_round_star(at, size * 0.46, Color(Color("ffc93c"), a))
			_draw_round_star(at, size * 0.3, Color(Color("fff3c4"), a))
		"open": _draw_pass_lock(at, size, true, a)


func _draw_pass_lock(at: Vector2, size: float, open: bool, a: float) -> void :
	var ink = Color(INK, a)
	var body = Rect2(at + Vector2(-0.3, -0.05) * size, Vector2(0.6, 0.45) * size)
	var hook = at + Vector2(0.0, -0.05) * size + (Vector2(0.16, -0.12) * size if open else Vector2.ZERO)
	draw_arc(hook, size * 0.19, PI, TAU, 16, ink, maxf(2.0, size * 0.09), true)
	draw_line(hook + Vector2(-0.19, 0.0) * size, hook + Vector2(-0.19, 0.06) * size, ink, maxf(2.0, size * 0.09))
	if not open: draw_line(hook + Vector2(0.19, 0.0) * size, hook + Vector2(0.19, 0.06) * size, ink, maxf(2.0, size * 0.09))
	_attend_flat(body, Color(Color("f5d36b") if open else Color("d9cdb4"), a), int(size * 0.1), int(maxf(2.0, size * 0.06)), ink)
	_attend_oval(body.get_center(), size * 0.05, size * 0.05, ink)







var pass_pick: = 0
var pass_page: = 0
var pass_flip: = -1.0
var pass_flip_dir: = 1.0
var pass_claim: = {}

var pass_tab_shake: = [-1, 0.0]
var pass_win_age: = 0.0
const PASS_FLIP_TIME: = 0.3
const PASS_FLY_TIME: = 0.42
const PASS_HIDDEN_SHOW: = 1.6
const PASS_CARD_RISE: = 0.35
const PASS_RED: = Color("e84a5f")

func pass_rect() -> Rect2:
	return _sky_panel(Vector2(660.0, 1040.0))


func _pass_at(x: float, y: float, w: float, h: float) -> Rect2:
	return Rect2(pass_rect().position + Vector2(x, y), Vector2(w, h))


func pass_slide() -> Array:
	if pass_flip < 0.0: return [0.0, 1.0]
	var e = 1.0 - pow(1.0 - clampf(pass_flip / PASS_FLIP_TIME, 0.0, 1.0), 3.0)
	return [pass_flip_dir * 110.0 * (1.0 - e), e]


func pass_cell_rect(k: int) -> Rect2:
	var i = (k - 1) % T.PASS_PAGE
	return _pass_at(29.0 + (i % 5) * 122.0 + pass_slide()[0], 364.0 + (i / 5) * 80.0, 112.0, 72.0)


func pass_page_tiers() -> Array:
	return range(pass_page * T.PASS_PAGE + 1, mini(T.PASS_TIERS, (pass_page + 1) * T.PASS_PAGE) + 1)


func pass_cell_pic(k: int) -> Vector2:
	return pass_cell_rect(k).get_center() + Vector2(6.0, -6.0 if pass_cell_state(k) == 1 else 2.0)

func pass_tail_rect() -> Rect2:
	return _pass_at(30.0, 856.0, 600.0, 60.0)

func pass_card_rect() -> Rect2:
	return _pass_at(24.0, 100.0, 612.0, 214.0)

func pass_card_bar() -> Rect2:
	return _pass_at(224.0, 216.0, 392.0, 24.0)


func pass_claim_rect() -> Rect2:
	return _pass_at(224.0, 222.0, 392.0, 80.0)

func pass_orb() -> Vector2:
	return pass_rect().position + Vector2(120.0, 207.0)

func pass_tab_rect(i: int) -> Rect2:
	var shake = sin(pass_tab_shake[1] * 40.0) * 7.0 * (1.0 - pass_tab_shake[1] / 0.35) if pass_tab_shake[0] == i else 0.0
	return _pass_at(330.0 + i * 102.0 + shake, 318.0, 96.0, 38.0)


func pass_result_rect() -> Rect2:
	var n = pass_claim.rows.size() if pass_claim.has("rows") else 8
	var h = minf(604.0, 196.0 + 58.0 * n)
	return _pass_at(30.0, 318.0 + (604.0 - h) * 0.5, 600.0, h)


func pass_result_k() -> float:
	return clampf((pass_claim.t - pass_claim.card_at) / PASS_CARD_RISE, 0.0, 1.0) if pass_claim_card() else 0.0


func pass_grid_covered() -> bool:
	if pass_claim.is_empty(): return false
	return pass_claim_card() or (pass_claim.hidden_at >= 0.0 and pass_claim.t >= pass_claim.hidden_at)


func pass_chip_pct() -> float:
	if pass_claim.is_empty() or pass_claim_card(): return pass_bonus_pct()
	var pct: float = pass_claim.pct_from
	for k in pass_claim.tiers:
		if pass_claim.kinds[k] == "perm" and pass_claim.t >= pass_claim.got[k] + PASS_FLY_TIME: pct += float(T.PASS_REWARDS[k - 1][1]) * 100.0
	if pass_claim.hidden_at >= 0.0 and pass_claim.t >= pass_claim.hidden_at + PASS_HIDDEN_SHOW * 0.5: pct += T.PASS_HIDDEN_PERM * 100.0
	return snappedf(pct, 0.01)


func pass_chip_pop() -> float:
	if pass_claim.is_empty(): return 1.0
	var s = 1.0
	for k in pass_claim.tiers:
		if pass_claim.kinds[k] == "perm": s = maxf(s, 1.0 + 0.25 * punch((pass_claim.t - pass_claim.got[k] - PASS_FLY_TIME) / 0.35))
	return s

func pass_chip_text() -> String:
	return L("고구마 +%s%%") % num_text(pass_chip_pct())


func pass_chip_rect() -> Rect2:
	if pass_chip_pct() <= 0.0: return Rect2()
	var w = JUA.get_string_size(pass_chip_text(), LEFT, -1, 24).x + 31.0
	return _pass_at(630.0 - w, 40.0, w, 41.0)


func pass_buttons() -> Array:
	var close = _pass_at(207.0, 934.0, 246.0, 84.0)
	if pass_claim_card(): return [{"id": "pass_ok", "rect": close, "frame": "button_primary"}]
	if not pass_claim.is_empty(): return [{"id": "pass_skip", "rect": pass_rect(), "frame": ""}]
	var out = [{"id": "pass_close", "rect": close, "frame": "button"}]
	if pass_card_view()[1] == 3: out.append({"id": "pass_claim", "rect": pass_claim_rect(), "frame": "button_primary"})
	for i in range(T.PASS_TIERS / T.PASS_PAGE): out.append({"id": "pass_tab_%d" % i, "rect": pass_tab_rect(i), "frame": ""})
	for k in pass_page_tiers(): out.append({"id": "pass_cell_%d" % k, "rect": pass_cell_rect(k), "frame": ""})
	return out


func pass_enter_id() -> String:
	if pass_claim_card(): return "pass_ok"
	if not pass_claim.is_empty(): return "pass_skip"
	return "pass_claim" if pass_card_view()[1] == 3 else "pass_close"


func pass_cell_state(k: int) -> int:
	if k <= pass_paid:
		if not pass_claim.is_empty() and pass_claim.got.has(k) and pass_claim.t < pass_claim.got[k]: return 3
		return 2
	if k <= pass_tier(pass_points): return 3
	return 1 if k == pass_next(pass_points) else 0


func pass_page_due(i: int) -> bool:
	return pass_paid < pass_tier(pass_points) and pass_page_of(pass_tier(pass_points)) >= i and pass_page_of(pass_paid + 1) <= i


func pass_claim_last() -> Array:
	var c = pass_claim
	var last = [c.tiers[0] if c.tiers.size() > 0 else 0, -1.0]
	for k in c.tiers:
		if c.t >= c.got[k] + PASS_FLY_TIME: last = [k, c.got[k] + PASS_FLY_TIME]
	return last


func pass_card_view() -> Array:
	if not pass_claim.is_empty(): return [pass_claim_last()[0], 5]
	if pass_pick > 0:
		var s = pass_cell_state(pass_pick)
		return [pass_pick, 3 if s == 3 else s]
	if pass_due() > 0: return [pass_paid + 1 if pass_paid < pass_tier(pass_points) else 0, 3]
	var now = pass_next(pass_points)
	return [now, 1] if now > 0 else [0, 4]


func pass_home_page() -> int:
	if pass_paid < pass_tier(pass_points): return pass_page_of(pass_paid + 1)
	var now = pass_next(pass_points)
	return pass_page_of(now) if now > 0 else T.PASS_TIERS / T.PASS_PAGE - 1

func _pass_flip_to(i: int) -> void :
	if i == pass_page: return
	pass_flip_dir = 1.0 if i > pass_page else -1.0
	pass_page = i
	pass_flip = 0.0
	sound.play("ui", 0.9, -8.0)


func _pass_tab(i: int) -> void :
	if i >= pass_pages_open(pass_points):
		pass_tab_shake = [i, 0.0]
		sound.play("hit", 1.8, -6.0)
		return
	pass_pick = 0
	_pass_flip_to(i)


func _pass_win_step(delta: float) -> void :
	pass_win_age += delta
	if pass_flip >= 0.0:
		pass_flip += delta
		if pass_flip >= PASS_FLIP_TIME: pass_flip = -1.0
	if pass_tab_shake[0] >= 0:
		pass_tab_shake[1] += delta
		if pass_tab_shake[1] >= 0.35: pass_tab_shake = [-1, 0.0]
	if pass_claim.is_empty() or not pass_shown(): return
	var c = pass_claim
	var was: float = c.t
	c.t += delta
	for f in c.flips:
		if was < f[0] and c.t >= f[0]: _pass_flip_to(f[1])
	var n = 0
	for k in c.tiers:
		if was < c.got[k] and c.t >= c.got[k]:
			sound.play("sy_pop", minf(1.0 + 0.035 * n, 1.9), -7.0)
			if c.kinds[k] == "perm": _buzz(15)
		n += 1
	if c.tail_at >= 0.0 and was < c.tail_at and c.t >= c.tail_at: sound.play("buy", 1.15, -5.0)
	if c.hidden_at >= 0.0 and was < c.hidden_at and c.t >= c.hidden_at:
		sound.play("jackpot", 0.9, -2.0)
		_buzz(60)
	if was < c.card_at and c.t >= c.card_at: _pass_card_sound()


func pass_reward_name(k: int, got: bool) -> String:
	var r: Array = T.PASS_REWARDS[k - 1]
	match r[0]:
		"food": return L("고구마") if got else L("고구마 %s") % big_text(unit_value(int(r[1])))
		"perm": return L("영구 고구마 +%s%%") % num_text(float(r[1]) * 100.0)
		"picnic": return L("소풍 1번")
		"nap": return L("꿀잠 1번")
	return L("캐기 권 1장")


func _pass_line(x: float, y: float, w: float, text: String, font: Font, size: int, color: Color, align: int = LEFT, pop: float = 1.0) -> Dictionary:
	return {"rect": _pass_at(x - w if align == RIGHT else x, y, w, font.get_height(size)), "text": text, "font": font, 
		"size": fit_size(font, text, size, w), "color": color, "align": align, "pop": pop}

func pass_texts() -> Array:
	var out = [_pass_line(30.0, 28.0, 360.0, L("루뺘패스"), JUA, 48, INK)]
	var chip = pass_chip_rect()
	if chip.has_area(): out.append({"rect": chip, "text": pass_chip_text(), "font": JUA, "size": 24, "color": LOGO_PINK.darkened(0.25), "align": CENTER, "pop": pass_chip_pop()})

	var view = pass_card_view()
	var k: int = view[0]
	var into = pass_points % T.PASS_STEP
	var small = ""
	var nm = ""
	var left = ""
	var right = ""
	var hint = true
	match view[1]:
		1:
			small = L("다음 보상 · %d칸") % k
			nm = pass_reward_name(k, false)
			left = "%d / %d" % [into, T.PASS_STEP]
			right = L("%d점 더!") % (T.PASS_STEP - into)
		2:
			small = L("받은 보상 · %d칸") % k
			nm = pass_reward_name(k, true)
			left = L("받았어요")
		0:
			small = L("%d칸 보상") % k
			nm = pass_reward_name(k, false)
			right = L("%s점 더") % comma(k * T.PASS_STEP - pass_points)
		3:
			small = L("받을 보상 %s개!") % comma(pass_due())
			nm = pass_reward_name(k, false) if k > 0 else (L("완주 덤 고구마") if pass_tails(pass_points) > pass_tail else "???")
			hint = false
		4:
			small = L("완주! · %d점마다 덤") % T.PASS_STEP
			nm = L("고구마 %s") % big_text(unit_value(T.PASS_TAIL_UNITS))
			left = L("덤 %s번") % comma(pass_tail)
			right = L("%d점 더!") % (T.PASS_STEP - into)
		5:
			small = L("받았어요!") if pass_claim_card() else L("받는 중…")
			nm = pass_reward_name(k, true) if k > 0 else (L("완주 덤") if pass_claim.tails > 0 else L("히든 보상"))
			hint = false
	out.append(_pass_line(224.0, 120.0, 392.0, small, BODY, 22, LOGO_PINK.darkened(0.2) if view[1] == 3 else Color(INK, 0.7)))
	out.append(_pass_line(224.0, 150.0, 392.0, nm, JUA, 46, INK))
	if left != "": out.append(_pass_line(224.0, 250.0, 200.0, left, BODY, 20, Color(INK, 0.7)))
	if right != "": out.append(_pass_line(616.0, 244.0, 180.0, right, JUA, 30, LOGO_PINK.darkened(0.2), RIGHT))
	if hint: out.append(_pass_line(224.0, 282.0, 392.0, L("미니게임을 할수록 채워져요 · 초기화 없음"), BODY, 19, Color(INK, 0.55)))
	if k > 0 and T.PASS_REWARDS[k - 1][0] == "perm":
		var big = "+%s%%" % num_text(float(T.PASS_REWARDS[k - 1][1]) * 100.0)
		var at = pass_orb()
		var hb = JUA.get_height(66)
		out.append({"rect": Rect2(at.x - 70.0, at.y - hb * 0.5 + pass_orb_bob().y, 140.0, hb), "text": big, "font": JUA, "size": fit_size(JUA, big, 66, 140.0), "color": LOGO_PINK, 
			"align": CENTER, "pop": pass_orb_pop()})
	for b in pass_buttons():
		if b.id == "pass_claim": out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("받기!"), "font": JUA, "size": 40, "color": INK, "align": CENTER})
	if pass_grid_covered():
		out.append_array(pass_cover_texts())
		return out

	var slide = pass_slide()
	out.append(_pass_line(30.0, 324.0, 290.0, L("받은 칸 %d / %d") % [pass_paid_shown(), T.PASS_TIERS], BODY, 22, INK, LEFT, pass_count_pop()))
	for i in range(T.PASS_TIERS / T.PASS_PAGE):
		var r = pass_tab_rect(i)
		var open = i < pass_pages_open(pass_points)
		var word = "%d~%d" % [i * T.PASS_PAGE + 1, (i + 1) * T.PASS_PAGE]
		var wr = r.grow_individual(-24.0 if not open else -6.0, 0.0, -6.0, 0.0)
		out.append({"rect": wr, "text": word, "font": JUA, "size": fit_size(JUA, word, 21, wr.size.x), "color": Color(INK, 1.0 if open else 0.4), "align": CENTER})

	for c in pass_page_tiers():
		var r = pass_cell_rect(c)
		var state = pass_cell_state(c)
		var ca = slide[1]
		out.append({"rect": Rect2(r.position.x + 9.0, r.position.y + 5.0, 40.0, BODY.get_height(17)), "text": str(c), "font": BODY, "size": 17, 
			"color": Color(INK, (0.45 if state == 0 else 0.85) * ca), "align": LEFT})
		if T.PASS_REWARDS[c - 1][0] == "perm":
			var px = 26 if state == 1 else 30
			var mid = pass_cell_pic(c) + pass_cell_bob(c)
			var h = JUA.get_height(px)
			out.append({"rect": Rect2(mid.x - 46.0, mid.y - h * 0.5, 92.0, h), "text": "+%s%%" % num_text(float(T.PASS_REWARDS[c - 1][1]) * 100.0), "font": JUA, "size": px, 
				"color": Color(LOGO_PINK, (0.55 if state == 0 else 1.0) * ca), "align": CENTER, "pop": pass_cell_pop(c)})

	var t = pass_tail_rect()
	var head = L("완주 뒤 덤 · %d점마다 고구마") % T.PASS_STEP
	var done = pass_tier(pass_points) >= T.PASS_TIERS
	var hr = Rect2(t.position.x + 66.0, t.position.y, 294.0 if done else 492.0, t.size.y)
	out.append({"rect": hr, "text": head, "font": JUA, "size": fit_size(JUA, head, 26, hr.size.x), "color": INK, "align": LEFT if done else CENTER})
	if done:
		var n = L("덤 %s번") % comma(pass_tail_shown())
		var nr = Rect2(t.position.x + 496.0, t.position.y, 96.0, t.size.y)
		out.append({"rect": nr, "text": n, "font": BODY, "size": fit_size(BODY, n, 22, nr.size.x), "color": INK, "align": CENTER, "pop": pass_tail_pop()})
	for b in pass_buttons():
		if b.id == "pass_close": out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	if not pass_claim.is_empty():
		out.append(_pass_line(30.0, 976.0, 600.0, L("누르면 바로 보기"), BODY, 20, Color(INK, 0.5), CENTER))
	return out


func pass_paid_shown() -> int:
	if pass_claim.is_empty(): return pass_paid
	var n = pass_paid
	for k in pass_claim.tiers:
		if pass_claim.t < pass_claim.got[k]: n -= 1
	return n

func pass_count_pop() -> float:
	if pass_claim.is_empty(): return 1.0
	var s = 1.0
	for k in pass_claim.tiers: s = maxf(s, 1.0 + 0.12 * punch((pass_claim.t - pass_claim.got[k]) / 0.2))
	return s


func pass_tail_shown() -> int:
	if pass_claim.is_empty() or pass_claim.tail_at < 0.0 or pass_claim.t >= pass_claim.tail_at: return pass_tail
	return pass_tail - pass_claim.tails

func pass_tail_pop() -> float:
	if pass_claim.is_empty() or pass_claim.tail_at < 0.0: return 1.0
	return 1.0 + 0.18 * punch((pass_claim.t - pass_claim.tail_at) / 0.4)


func pass_cell_pop(k: int) -> float:
	if pass_claim.is_empty() or not pass_claim.got.has(k): return 1.0
	return 1.0 + 0.22 * punch((pass_claim.t - pass_claim.got[k]) / 0.35)


func pass_cell_bob(k: int) -> Vector2:
	if pass_cell_state(k) != 3: return Vector2.ZERO
	return Vector2(0.0, -4.0 * absf(sin(pass_win_age * 4.0 + k * 0.6)))


func pass_orb_bob() -> Vector2:
	return Vector2(0.0, -5.0 * absf(sin(pass_win_age * 3.5))) if pass_card_view()[1] == 3 else Vector2.ZERO

func pass_orb_pop() -> float:
	if pass_claim.is_empty(): return 1.0
	var s = 1.0
	var last = pass_claim_last()
	if last[1] >= 0.0: s = 1.0 + 0.16 * punch((pass_claim.t - last[1]) / 0.3)
	if pass_claim.tail_at >= 0.0: s = maxf(s, 1.0 + 0.16 * punch((pass_claim.t - pass_claim.tail_at - 0.35) / 0.3))
	return s


func pass_cover_texts() -> Array:
	var out = []
	var c = pass_claim
	if not pass_claim_card():

		var u = clampf((c.t - c.hidden_at) / PASS_HIDDEN_SHOW, 0.0, 1.0)
		var a = clampf(u * 4.0 - 0.6, 0.0, 1.0)
		var mid = pass_rect().get_center() + Vector2(0.0, 60.0)
		var big = L("%s칸!") % comma(T.PASS_HIDDEN_AT)
		out.append({"rect": Rect2(mid.x - 280.0, mid.y + 120.0, 560.0, JUA.get_height(84)), "text": big, "font": JUA, "size": 84, "color": Color("ffd23e"), "align": CENTER, 
			"outline": 16, "edge": INK, "alpha": a, "pop": 1.0 + 0.2 * punch(u * 3.0 - 0.15)})
		out.append({"rect": Rect2(mid.x - 280.0, mid.y + 230.0, 560.0, JUA.get_height(40)), "text": L("히든 보상 발견!"), "font": JUA, "size": 40, "color": Color.WHITE, "align": CENTER, 
			"outline": 10, "edge": INK, "alpha": a})
		return out
	var rc = pass_result_rect()
	var k = pass_result_k()
	var lift = 26.0 * (1.0 - boing(k))
	var hidden = c.hidden_at >= 0.0
	var head = L("히든 보상!") if hidden else L("받았어요!")
	out.append({"rect": Rect2(rc.position.x, rc.position.y + 26.0 + lift, rc.size.x, JUA.get_height(56)), "text": head, "font": JUA, "size": 56, 
		"color": LOGO_PINK.darkened(0.1) if hidden else INK, "align": CENTER, "alpha": k})
	var sub = L("이번에 %d칸 · 지금 %s칸") % [c.tiers.size(), comma(pass_level(pass_points))] if c.tiers.size() > 0 else L("지금 %s칸") % comma(pass_level(pass_points))
	out.append({"rect": Rect2(rc.position.x + 20.0, rc.position.y + 98.0 + lift, rc.size.x - 40.0, BODY.get_height(22)), "text": sub, "font": BODY, 
		"size": fit_size(BODY, sub, 22, rc.size.x - 40.0), "color": Color(INK, 0.65), "align": CENTER, "alpha": k})
	var rows: Array = c.rows
	var step = pass_result_step()
	for i in range(rows.size()):
		var ra = pass_result_row_k(i)
		var y = rc.position.y + 150.0 + step * (i + 0.5) + 14.0 * (1.0 - ra)
		var label: String = rows[i][1]
		var special = rows[i][0] in ["hidden", "open"]
		var ls = fit_size(JUA, label, 30, 300.0)
		var lw = JUA.get_string_size(label, LEFT, -1, ls).x
		out.append({"rect": Rect2(rc.position.x + 104.0, y - 28.0, lw, 56.0), "text": label, "font": JUA, "size": ls, "color": LOGO_PINK.darkened(0.15) if special else INK, 
			"align": LEFT, "alpha": ra})
		var room = rc.size.x - 104.0 - lw - 20.0 - 30.0
		var value: String = rows[i][2]
		out.append({"rect": Rect2(rc.end.x - 30.0 - room, y - 28.0, room, 56.0), "text": value, "font": JUA, "size": fit_size(JUA, value, 34, room, 0.55), 
			"color": LOGO_PINK.darkened(0.15) if special else GOLD.darkened(0.3), "align": RIGHT, "alpha": ra, "pop": 1.0 + 0.15 * punch(ra * 2.0 - 1.0)})
	for b in pass_buttons():
		if b.id == "pass_ok": out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("좋아요!"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out


func pass_result_step() -> float:
	return minf(58.0, (pass_result_rect().size.y - 172.0) / maxf(1.0, float(pass_claim.rows.size())))

func pass_result_row_k(i: int) -> float:
	return clampf((pass_claim.t - pass_claim.card_at - 0.15 - 0.08 * i) / 0.2, 0.0, 1.0)


func _draw_pass_bar(r: Rect2, k: float) -> void :
	draw_style_box(boxes.pass_track, r)
	if k > 0.0: draw_style_box(boxes.pass_fill, Rect2(r.position, Vector2(maxf(r.size.y, r.size.x * minf(k, 1.0)), r.size.y)))




func _draw_pass_window() -> void :
	var c = pass_claim
	var claiming = not c.is_empty()
	var ct: float = c.get("t", 0.0)
	var chip = pass_chip_rect()
	if chip.has_area():
		var cs = pass_chip_pop()
		_dst(chip.get_center(), 0.0, Vector2(cs, cs))
		draw_style_box(boxes.pass_chip, Rect2( - chip.size * 0.5, chip.size))
		_dst(Vector2.ZERO)
	draw_style_box(boxes.pass_card, pass_card_rect())
	var view = pass_card_view()
	var k: int = view[0]
	var o = pass_orb()
	var ready = view[1] == 3
	if ready or (claiming and not pass_grid_covered()):
		_dst(o, pass_win_age * 0.6)
		draw_texture_rect(art.burst, Rect2(-118.0, -118.0, 236.0, 236.0), false, Color(Color("ffe37a"), 0.5))
		_dst(Vector2.ZERO)
	var op = pass_orb_pop()
	var ob = o + pass_orb_bob()
	draw_circle(ob, 80.0 * op, PAPER)
	draw_arc(ob, 80.0 * op, 0.0, TAU, 64, GOLD, 5.0, true)
	var kind: String = "food" if k == 0 else T.PASS_REWARDS[k - 1][0]
	if k == 0 and claiming: kind = "tail" if c.tails > 0 else "hidden"
	elif k == 0 and ready: kind = "tail" if pass_tails(pass_points) > pass_tail else "hidden"
	if kind != "perm": _draw_pass_pic(kind, ob, 112.0 * op, 1.0)
	var into = float(pass_points % T.PASS_STEP) / T.PASS_STEP
	if ready:
		var g = pass_claim_rect()
		_attend_flat(g.grow(5.0 + 3.0 * sin(pass_win_age * 5.0)), Color(Color("ffd75e"), 0.6), 34)
	elif view[1] != 5: _draw_pass_bar(pass_card_bar(), 1.0 if view[1] == 2 else (0.0 if view[1] == 0 else into))
	if pass_grid_covered():
		_draw_pass_cover()
		return

	for i in range(T.PASS_TIERS / T.PASS_PAGE):
		var r = pass_tab_rect(i)
		var open = i < pass_pages_open(pass_points)
		var sel = i == pass_page
		_attend_flat(r, Color("f5d36b") if sel else (PAPER if open else Color(INK, 0.07)), 19, 3 if sel else 2, INK if sel else Color(INK, 0.3))
		if not open: _draw_pass_lock(Vector2(r.position.x + 17.0, r.get_center().y - 1.0), 22.0, false, 0.55)
		if pass_page_due(i) and not sel: _attend_oval(Vector2(r.end.x - 5.0, r.position.y + 4.0), 8.0, 8.0, PASS_RED)

	var slide = pass_slide()
	var a: float = slide[1]
	for q in pass_page_tiers():
		var r = pass_cell_rect(q)
		var state = pass_cell_state(q)
		var s = pass_cell_pop(q)
		var mid = r.get_center()
		if state == 3: _attend_flat(r.grow(3.0 + 2.5 * sin(pass_win_age * 5.0 + q * 0.7)), Color(Color("ffd75e"), 0.55 * a), 18)
		_dst(mid, 0.0, Vector2(s, s))
		var local = Rect2(r.position - mid, r.size)
		boxes.pass_cell.bg_color = Color(Color("f5d36b"), 0.7 * a) if state == 2 else (Color(PAPER, a) if state == 1 else (Color(Color("fff3c4"), a) if state == 3 else Color(INK, 0.07 * a)))
		boxes.pass_cell.set_border_width_all(5 if state == 1 or state == 3 else 0)
		draw_style_box(boxes.pass_cell, local)
		if state == 1: _draw_pass_bar(Rect2(local.position.x + 12.0, local.end.y - 13.0, local.size.x - 24.0, 6.0), into)
		_dst(Vector2.ZERO)

		var ck: String = T.PASS_REWARDS[q - 1][0]
		if ck != "perm": _draw_pass_pic(ck, mid + (pass_cell_pic(q) - mid) * s + pass_cell_bob(q), (44.0 if state == 1 else 50.0) * s, (0.55 if state == 0 else 1.0) * a)
		if state == 2:
			var g: float = c.got.get(q, -9.0) if claiming else -9.0
			var stamp = 1.0 + 0.9 * (1.0 - clampf((ct - g) / 0.16, 0.0, 1.0)) if claiming and g >= 0.0 else 1.0
			_dst(mid + (Vector2(r.end.x - 18.0, r.position.y + 18.0) - mid) * s, 0.0, Vector2(s, s) * stamp)
			draw_circle(Vector2.ZERO, 11.0, Color(INK, a))
			draw_polyline(PackedVector2Array([Vector2(-5.0, 0.0), Vector2(-1.1, 4.0), Vector2(5.5, -3.7)]), Color(PAPER, a), 3.3, true)
			_dst(Vector2.ZERO)
		if state == 3: _attend_oval(mid + (Vector2(r.end.x - 12.0, r.position.y + 12.0) - mid) * s, 7.0, 7.0, Color(PASS_RED, a))
		if claiming and c.got.has(q) and ct >= c.got[q] and ct < c.got[q] + 0.35:
			var u = (ct - c.got[q]) / 0.35
			_attend_flat(r.grow(2.0), Color(1.0, 1.0, 1.0, 0.75 * (1.0 - u)), 14)
			for d in range(4):
				var dir = Vector2.from_angle(TAU * d / 4.0 + 0.6 + q)
				var sz = 24.0 * (1.0 - u * 0.5)
				draw_texture_rect(art.sparkle, Rect2(mid + dir * (24.0 + 46.0 * u) - Vector2(sz, sz) * 0.5, Vector2(sz, sz)), false, Color(1.0, 0.97, 0.8, 1.0 - u))
		if q == pass_pick: draw_style_box(boxes.pass_pick, r.grow(3.0))

	var t = pass_tail_rect()
	var tail_due = pass_tails(pass_points) > pass_tail and not claiming
	var tp = pass_tail_pop()
	if tail_due: _attend_flat(t.grow(3.0 + 2.5 * sin(pass_win_age * 5.0)), Color(Color("ffd75e"), 0.55), 22)
	_dst(t.get_center(), 0.0, Vector2(tp, tp))
	var tl = Rect2( - t.size * 0.5, t.size)
	draw_style_box(boxes.pass_tail, tl)
	if pass_tier(pass_points) >= T.PASS_TIERS: _draw_pass_bar(Rect2(tl.position.x + 368.0, -8.0, 120.0, 16.0), into)
	if tail_due: _attend_oval(Vector2(tl.end.x - 8.0, tl.position.y + 6.0), 8.0, 8.0, PASS_RED)
	_dst(Vector2.ZERO)
	_draw_pass_pic("food", t.get_center() + Vector2(tl.position.x + 36.0, 0.0) * tp, 44.0 * tp, 1.0)
	if not claiming: return

	for q in c.tiers:
		var u = (ct - c.got[q]) / PASS_FLY_TIME
		if u < 0.0 or u >= 1.0 or pass_page_of(q) != pass_page: continue
		var from = pass_cell_pic(q)
		var to = pass_chip_rect().get_center() if c.kinds[q] == "perm" and pass_chip_rect().has_area() else o
		var e = 1.0 - pow(1.0 - u, 2.0)
		var p = from.lerp(to, e) - Vector2(0.0, sin(u * PI) * 90.0)
		var sz = 50.0 * (1.0 - 0.35 * u)
		if c.kinds[q] == "perm": _attend_word(JUA, "+%s%%" % num_text(float(T.PASS_REWARDS[q - 1][1]) * 100.0), p, int(32.0 * (1.0 - 0.3 * u)), LOGO_PINK, 8, PAPER)
		else: _draw_pass_pic(c.kinds[q], p, sz, 1.0)

	if c.tail_at >= 0.0:
		for d in range(6):
			var u = (ct - c.tail_at - 0.05 * d) / PASS_FLY_TIME
			if u < 0.0 or u >= 1.0: continue
			var from = Vector2(t.position.x + 36.0 + d * 18.0, t.get_center().y)
			var p = from.lerp(o, 1.0 - pow(1.0 - u, 2.0)) - Vector2(-20.0 + d * 8.0, sin(u * PI) * 120.0)
			_draw_pass_pic("food", p, 40.0 * (1.0 - 0.3 * u), 1.0)


func _draw_pass_cover() -> void :
	var c = pass_claim
	if not pass_claim_card():

		var u = clampf((c.t - c.hidden_at) / PASS_HIDDEN_SHOW, 0.0, 1.0)
		var pr = pass_rect()
		_attend_flat(Rect2(pr.position + Vector2(18.0, 318.0), Vector2(pr.size.x - 36.0, 604.0)), Color(INK, 0.55 * clampf(u * 5.0, 0.0, 1.0)), 24)
		var mid = pr.get_center() + Vector2(0.0, 30.0)
		var grow = boing(clampf(u * 2.2, 0.0, 1.0))
		_dst(mid, c.t * 1.2)
		draw_texture_rect(art.burst, Rect2(-260.0, -260.0, 520.0, 520.0), false, Color(Color("ffe37a"), 0.8 * grow))
		_dst(Vector2.ZERO)
		_draw_round_star(mid, 110.0 * grow, Color("ffc93c"))
		_draw_round_star(mid, 74.0 * grow, Color("fff3c4"))
		var rng = RandomNumberGenerator.new()
		rng.seed = 99
		for d in range(14):
			var dir = Vector2.from_angle(rng.randf() * TAU)
			var sz = rng.randf_range(20.0, 40.0)
			var p = mid + dir * rng.randf_range(120.0, 250.0) * grow
			draw_texture_rect(art.sparkle, Rect2(p - Vector2(sz, sz) * 0.5, Vector2(sz, sz)), false, Color(1.0, 0.97, 0.8, 0.5 + 0.5 * sin(c.t * 9.0 + d)))
		return

	var rc = pass_result_rect()
	var k = pass_result_k()
	var b = boing(k)
	var mid = rc.get_center()
	var pr = pass_rect()
	_attend_flat(Rect2(pr.position + Vector2(18.0, 318.0), Vector2(pr.size.x - 36.0, 604.0)), Color(INK, 0.14 * k), 24)
	if c.hidden_at >= 0.0:
		_dst(rc.position + Vector2(rc.size.x * 0.5, 54.0), c.t * 0.8)
		draw_texture_rect(art.burst, Rect2(-200.0, -200.0, 400.0, 400.0), false, Color(Color("ffe37a"), 0.6 * k))
		_dst(Vector2.ZERO)
	_dst(mid, 0.0, Vector2(0.8 + 0.2 * b, 0.8 + 0.2 * b))
	_attend_flat(Rect2( - rc.size * 0.5, rc.size), Color(PAPER, minf(1.0, k * 2.0)), 26, 4, Color(INK, minf(1.0, k * 2.0)), Color(INK, 0.22 * k), 16, 6.0)
	_dst(Vector2.ZERO)
	var step = pass_result_step()
	for i in range(c.rows.size()):
		var ra = pass_result_row_k(i)
		if ra <= 0.0: continue
		var y = rc.position.y + 150.0 + step * (i + 0.5) + 14.0 * (1.0 - ra)
		if i > 0: draw_line(Vector2(rc.position.x + 26.0, y - step * 0.5), Vector2(rc.end.x - 26.0, y - step * 0.5), Color(INK, 0.12 * ra), 2.0)
		var kind: String = c.rows[i][0]
		_draw_pass_pic(kind, Vector2(rc.position.x + 58.0, y), (46.0 if kind in ["picnic", "nap"] else 44.0) * (1.0 + 0.3 * punch(ra * 2.0 - 1.0)), ra)
	var age = c.t - c.card_at
	if age < 1.6:
		var rng = RandomNumberGenerator.new()
		rng.seed = 41
		var hues = ["ffd75e", "fff3c4", "ffb84d", "ff9fbd", "ffffff", "b9e58a", "8fd3ff"]
		var fade = clampf((1.6 - age) / 0.5, 0.0, 1.0)
		for d in range(44):
			var start = Vector2(rc.position.x + rng.randf() * rc.size.x, rc.position.y + rng.randf_range(-10.0, 60.0))
			var vel = Vector2(rng.randf_range(-160.0, 160.0), rng.randf_range(-520.0, -260.0))
			var p = start + vel * age + Vector2(0.0, 700.0 * age * age)
			var hue = Color(hues[rng.randi() % hues.size()])
			_dst(p, rng.randf() * TAU + age * rng.randf_range(-8.0, 8.0))
			draw_rect(Rect2(-7.0, -4.0, 14.0, 8.0), Color(hue, fade))
			_dst(Vector2.ZERO)





var attend_day: = 0
var attend_streak: = 0
var attend_best: = 0
var attend_base: = 0
var attend_slice: = -1

var attend_first: = false
var attend_rng: = RandomNumberGenerator.new()

func attend_cut() -> float:
	return T.ATTEND_FIRST_CUT if attend_first else 1.0



var attend_win: = {}


func attend_win_new(ticket: bool) -> Dictionary:
	var wig = []
	for i in range(8): wig.append([i, T.ATTEND_STAMP_TIME + 0.06 * i])
	return {"ticket": ticket, "phase": "idle", "age": 0.0, "t": 0.0, "pick": -1, "held": [], "slice": maxi(0, attend_slice), "rows": [], "wig": wig, 
		"next_wig": T.ATTEND_STAMP_TIME + 0.5 + T.ATTEND_WIGGLE_EVERY, "pulls": 0}


func attend_today() -> int:
	return int(floorf((wall_now() + Time.get_time_zone_from_system().bias * 60.0) / 86400.0))


func attend_shown() -> bool:
	return attend_on and not attend_win.is_empty() and hub_bare() and not launch_busy() and not mini_resume_shown() and not artist_shown()


func _attend_check() -> void :
	if not attend_on or not attend_win.is_empty(): return
	if not hub_bare() or launch_busy() or mini_resume_shown() or artist_shown() or code_tip_shown(): return
	if attend_base == 0 and attend_slice < 0:
		var today = attend_today()
		if today > attend_day:
			attend_first = attend_day == 0
			attend_streak = attend_streak + 1 if today == attend_day + 1 else 1
			attend_day = today
			attend_best = maxi(attend_best, attend_streak)
			attend_base = int(roundf(T.ATTEND_UNITS * (T.ATTEND_STREAK if attend_streak >= 2 else 1.0)))
			attend_slice = attend_rng.randi_range(0, T.ATTEND_SLICES.size() - 1)
			_save_progress()
		elif attend_tickets > 0:
			attend_tickets -= 1
			attend_slice = attend_rng.randi_range(0, T.ATTEND_SLICES.size() - 1)
			_save_progress()
	if attend_base <= 0 and attend_slice < 0: return
	attend_win = attend_win_new(attend_base <= 0)
	screen_guard = maxf(screen_guard, 0.3)


func _attend_step(delta: float) -> void :
	_attend_check()
	if not attend_shown(): return
	var w = attend_win
	w.age += delta
	w.t += delta
	w.wig = w.wig.filter( func(q): return w.age - q[1] < T.ATTEND_WIGGLE_TIME)
	match w.phase:
		"idle":
			if w.age >= w.next_wig:
				w.wig.append([attend_rng.randi_range(0, 7), w.age])
				w.next_wig += T.ATTEND_WIGGLE_EVERY
		"hop":
			if w.t >= T.ATTEND_HOP:
				w.phase = "pull"
				w.t = 0.0
		"pull":
			var seg = T.ATTEND_PULL / T.ATTEND_PULLS
			if w.pulls < T.ATTEND_PULLS and w.t >= (w.pulls + 0.5) * seg:
				w.pulls += 1
				sound.play("ui", 1.2, -10.0)
			if w.t >= T.ATTEND_PULL: _attend_dug()


func _attend_press() -> void :
	if attend_win.is_empty(): return
	var w = attend_win
	if w.phase == "idle": _attend_dig(attend_rng.randi_range(0, 7))
	elif attend_card_up():
		attend_win = {}
		screen_guard = maxf(screen_guard, 0.3)


func _attend_dig(i: int) -> void :
	var w = attend_win
	if w.is_empty() or w.phase != "idle": return
	var rest = []
	for k in range(T.ATTEND_SLICES.size()):
		if k != w.slice: rest.append(k)
	for k in range(rest.size() - 1, 0, -1):
		var j = attend_rng.randi_range(0, k)
		var swap = rest[k]
		rest[k] = rest[j]
		rest[j] = swap
	var held = []
	for k in range(8): held.append(w.slice if k == i else rest.pop_back())
	w.held = held
	w.pick = i
	w.phase = "hop"
	w.t = 0.0


func _attend_dug() -> void :
	var w = attend_win
	w.phase = "done"
	w.t = 0.0
	w.rows = _attend_pay()
	if T.ATTEND_SLICES[w.slice][0] == "jackpot":
		sound.play("level", 1.0, -2.0)
		_buzz(40)
	else: sound.play("buy", 1.0, -4.0)


func attend_card_up() -> bool:
	return attend_win.get("phase", "") == "done" and attend_win.t >= T.ATTEND_CARD_AT


func _attend_pay() -> Array:
	var rows = []
	var cut = attend_cut()
	if attend_base > 0:
		rows.append([-1, L("출석 고구마"), "+%s" % big_text(unit_value(attend_base, cut))])
		_give(attend_base, cut)
	if attend_slice >= 0:
		var s: Array = T.ATTEND_SLICES[attend_slice]
		match s[0]:
			"food":
				rows.append([attend_slice, L("고구마"), "+%s" % big_text(unit_value(int(s[1]), cut))])
				_give(int(s[1]), cut)
			"jackpot":
				rows.append([attend_slice, L("대박! 고구마"), "+%s" % big_text(unit_value(int(s[1]), cut))])
				_give(int(s[1]), cut)
			"pass":
				rows.append([attend_slice, L("패스"), L("+%d점") % int(s[1])])
				_pass_add(int(s[1]))
			"picnic", "nap":
				var have: int = picnics if s[0] == "picnic" else naps
				if have >= T.RARE_STORE_MOST:
					rows.append([-1, L("가득 차서 고구마로!"), "+%s" % big_text(unit_value(T.ATTEND_FULL_UNITS, cut))])
					_give(T.ATTEND_FULL_UNITS, cut)
				elif s[0] == "picnic":
					picnics += 1
					rows.append([attend_slice, L("소풍 +1"), L("다음 미니게임 고구마 ×%s") % num_text(power_value("game"))])
				else:
					naps += 1
					rows.append([attend_slice, L("꿀잠 +1"), L("다음 비운 동안 고구마 ×%s") % num_text(power_value("away"))])
	attend_base = 0
	attend_slice = -1
	_save_progress()
	return rows



func attend_rect() -> Rect2:
	return _sky_panel(Vector2(660.0, 1080.0))


func _ap(v: Vector2) -> Vector2:
	return attend_rect().position + v


const ATTEND_JITTER = [Vector2(-4, 6), Vector2(5, -6), Vector2(-3, -2), Vector2(4, 8), Vector2(6, -4), Vector2(-5, 5), Vector2(3, -7), Vector2(-4, 2)]
func attend_mound(i: int) -> Vector2:
	return _ap(Vector2(108.0 + (i % 4) * 148.0, 550.0 + (i / 4) * 196.0) + ATTEND_JITTER[i])


func attend_mound_rect(i: int) -> Rect2:
	var c = attend_mound(i)
	return Rect2(c.x - 74.0, c.y - 110.0, 148.0, 150.0)

func attend_buttons() -> Array:
	var w = attend_win
	if w.get("phase", "") == "idle":
		var out = []
		for i in range(8): out.append({"id": "attend_dig_%d" % i, "rect": attend_mound_rect(i), "frame": ""})
		return out
	if attend_card_up(): return [{"id": "attend_go", "rect": Rect2(_ap(Vector2(150.0, 936.0)), Vector2(360.0, 100.0)), "frame": "button_primary"}]
	return []


static func attend_slice_word(i: int) -> String:
	var s: Array = T.ATTEND_SLICES[i]
	match s[0]:
		"pass": return L("패스 +%d") % int(s[1])
		"picnic": return L("소풍")
		"nap": return L("꿀잠")
		"jackpot": return L("대박!")
	return L("고구마")


func attend_stamp_days() -> Array:
	var first = 1 if attend_streak <= 5 else attend_streak - 4
	return range(first, first + 7)

func attend_stamp_spot(k: int) -> Vector2:
	return _ap(Vector2(114.0 + k * 72.0, 128.0))


func attend_chip() -> Dictionary:
	var base = int(roundf(T.ATTEND_UNITS * (T.ATTEND_STREAK if attend_streak >= 2 else 1.0)))
	var word = L("출석 고구마 +%s") % big_text(unit_value(base, attend_cut()))
	var bonus = attend_streak >= 2
	var room = 400.0 - 36.0 - 44.0 - (82.0 if bonus else 0.0)
	var size = fit_size(JUA, word, 30, room, 0.5)
	var ww = JUA.get_string_size(word, LEFT, -1, size).x
	var total = 44.0 + ww + (82.0 if bonus else 0.0)
	var c = _ap(Vector2(420.0, 220.0))
	var r = Rect2(c.x - total * 0.5 - 18.0, c.y - 27.0, total + 36.0, 54.0)
	var x = r.position.x + 18.0
	return {"rect": r, "word": word, "size": size, "pic": Vector2(x + 16.0, c.y), "text": Rect2(x + 44.0, c.y - 28.0, ww, 54.0), 
		"tag": Rect2(x + 44.0 + ww + 12.0, c.y - 18.0, 70.0, 36.0) if bonus else Rect2()}


func attend_board_rect() -> Rect2:
	return Rect2(_ap(Vector2(30.0, 278.0)), Vector2(600.0, 110.0))

func attend_card_rect() -> Rect2:
	return Rect2(_ap(Vector2(30.0, 264.0)), Vector2(600.0, 128.0))


const ATTEND_TAB = "밭에 묻힌 여덟 가지"
func attend_tab_rect() -> Rect2:
	var wide = BODY.get_string_size(L(ATTEND_TAB), LEFT, -1, 18).x + 44.0
	return Rect2(_ap(Vector2(330.0 - wide * 0.5, 261.0)), Vector2(wide, 32.0))


func _attend_line(s: String, font: Font, c: Vector2, size: int, color: Color, wide: float, align: int = CENTER) -> Dictionary:
	return {"rect": Rect2(c.x - wide * 0.5, c.y - size, wide, size * 2.0), "text": s, "font": font, "size": size, "color": color, "align": align}

func attend_texts() -> Array:
	var w = attend_win
	var ticket: bool = w.get("ticket", false)
	var out = [_attend_line(L("한 번 더 캐기!") if ticket else L("출석!"), JUA, _ap(Vector2(330.0, 56.0)), 54, INK, 600.0)]
	var times = num_text(T.ATTEND_STREAK)
	if not ticket:
		var days = L("%s일 연속") % comma(attend_streak)
		out.append(_attend_line(days, JUA, _ap(Vector2(120.0, 220.0)), fit_size(JUA, days, 38, 190.0, 0.5), LOGO_PINK, 190.0))
		var chip = attend_chip()
		out.append({"rect": chip.text, "text": chip.word, "font": JUA, "size": chip.size, "color": GOLD.darkened(0.42), "align": LEFT})
		if chip.tag.has_area(): out.append({"rect": chip.tag, "text": "×%s" % times, "font": JUA, "size": 24, "color": Color.WHITE, "align": CENTER})
		if attend_streak < 2:
			var tag = L("연속이 끊겼어요 · 내일 오면 다시 ×%s") % times if attend_best >= 2 else L("내일도 오면 출석 고구마 ×%s") % times
			out.append(_attend_line(tag, BODY, _ap(Vector2(410.0, 179.0)), fit_size(BODY, tag, 20, 400.0), Color(INK, 0.7), 400.0))
	if attend_card_up():
		var card = attend_card_rect()
		var rows: Array = w.rows
		var step = (card.size.y - 16.0) / maxi(1, rows.size())
		for k in range(rows.size()):
			var y = card.position.y + 8.0 + step * (k + 0.5)
			var label: String = rows[k][1]
			var lw = JUA.get_string_size(label, LEFT, -1, 30).x
			out.append({"rect": Rect2(card.position.x + 92.0, y - 28.0, lw, 54.0), "text": label, "font": JUA, "size": 30, "color": INK, "align": LEFT})
			var room = card.size.x - 92.0 - lw - 24.0 - 30.0
			var value: String = rows[k][2]
			out.append({"rect": Rect2(card.end.x - 30.0 - room, y - 28.0, room, 54.0), "text": value, "font": JUA, "size": fit_size(JUA, value, 36, room, 0.55), 
				"color": GOLD.darkened(0.3), "align": RIGHT})
		for b in attend_buttons():
			out.append({"rect": b.rect.grow_individual(-20.0, -12.0, -20.0, -16.0), "text": L("받기"), "font": JUA, "size": 44, "color": INK, "align": CENTER})
	else:
		var board = attend_board_rect()
		for i in range(T.ATTEND_SLICES.size()):
			out.append(_attend_line(attend_slice_word(i), BODY, Vector2(board.position.x + 44.0 + i * 73.2, board.position.y + 88.0), 16, INK, 72.0))
		out.append(_attend_line(L(ATTEND_TAB), BODY, attend_tab_rect().get_center(), 18, INK, attend_tab_rect().size.x))
	match w.get("phase", ""):
		"idle":
			out.append(_attend_line(L("하나를 골라 캐요!"), JUA, _ap(Vector2(380.0, 956.0)), 44, INK, 440.0))
			out.append(_attend_line(L("어느 보상이든 여덟 가지 중 하나"), BODY, _ap(Vector2(380.0, 1010.0)), 21, Color(INK, 0.65), 440.0))
		"hop", "pull":
			out.append(_attend_line(L("뭐가 나올까…"), JUA, _ap(Vector2(330.0, 972.0)), 46, Color(INK, 0.75), 600.0))
	return out




func _attend_cut(texture: Texture2D, src: Rect2, foot: Vector2, wide: float, tall: float = 0.0, rot: float = 0.0, tint: Color = Color.WHITE, sc: Vector2 = Vector2.ONE) -> void :
	var h = tall if tall > 0.0 else wide * src.size.y / src.size.x
	_dst(foot, rot, sc)
	draw_texture_rect_region(texture, Rect2( - wide * 0.5, - h, wide, h), src, tint)
	_dst(Vector2.ZERO)


func _attend_pic(texture: Texture2D, c: Vector2, wide: float, rot: float = 0.0, tint: Color = Color.WHITE, flip: bool = false) -> void :
	var h = wide * texture.get_height() / texture.get_width()
	_dst(c, rot, Vector2(-1.0 if flip else 1.0, 1.0))
	draw_texture_rect(texture, Rect2( - wide * 0.5, - h * 0.5, wide, h), false, tint)
	_dst(Vector2.ZERO)

func _attend_pic_h(texture: Texture2D, c: Vector2, tall: float, rot: float = 0.0, tint: Color = Color.WHITE) -> void :
	_attend_pic(texture, c, tall * texture.get_width() / texture.get_height(), rot, tint)


func _attend_flat(r: Rect2, fill: Color, radius: int, border: int = 0, edge: Color = INK, shadow: Color = Color(0, 0, 0, 0), blur: int = 0, drop: float = 0.0) -> void :
	var b = StyleBoxFlat.new()
	b.bg_color = fill
	b.set_corner_radius_all(radius)
	b.set_border_width_all(border)
	b.border_color = edge
	b.shadow_color = shadow
	b.shadow_size = blur
	b.shadow_offset = Vector2(0.0, drop)
	b.anti_aliasing = true
	draw_style_box(b, r)


func _attend_oval(c: Vector2, rx: float, ry: float, color: Color) -> void :
	draw_colored_polygon(oval(c, rx, ry, 0.0, TAU, 48).slice(0, 48), color)


func _attend_word(font: Font, s: String, c: Vector2, size: int, color: Color, outline: int = 0, edge: Color = INK) -> void :
	var wide = font.get_string_size(s, LEFT, -1, size).x
	var p = c + Vector2( - wide * 0.5, (font.get_ascent(size) - font.get_descent(size)) * 0.5)
	if outline > 0: draw_string_outline(font, p, s, LEFT, -1, size, outline, edge)
	draw_string(font, p, s, LEFT, -1, size, color)
	Lang.draw_potatoes(self, font, p, s, size, color.a)


func _attend_prize(i: int, c: Vector2, s: float = 1.0, rot: float = 0.0, a: float = 1.0) -> void :
	var kind: String = T.ATTEND_SLICES[i][0]
	var tint = Color(1.0, 1.0, 1.0, a)
	_dst(c, rot)
	match kind:
		"food":
			var n = 1 if int(T.ATTEND_SLICES[i][1]) <= 30 else (2 if int(T.ATTEND_SLICES[i][1]) <= 50 else 3)
			for q in range(n):
				var off = Vector2((q - (n - 1) * 0.5) * 26.0, absf(q - (n - 1) * 0.5) * 7.0) * s
				var t: Texture2D = art.potato
				var h = 44.0 * s
				var wd = h * t.get_width() / t.get_height()
				draw_texture_rect(t, Rect2(off.x - wd * 0.5, off.y - h * 0.5, wd, h), false, tint)
		"jackpot":
			var t: Texture2D = art.dig_potato_2
			var h = 66.0 * s
			var wd = h * t.get_width() / t.get_height()
			draw_texture_rect(t, Rect2( - wd * 0.5, - h * 0.5, wd, h), false, tint)
			for q in [[Vector2(-34.0, -26.0), 24.0], [Vector2(32.0, -18.0), 18.0], [Vector2(26.0, 28.0), 14.0]]:
				draw_texture_rect(art.sparkle, Rect2(q[0] * s - Vector2(q[1], q[1]) * s * 0.5, Vector2(q[1], q[1]) * s), false, tint)
		"pass":
			_attend_flat(Rect2(-34.0 * s, -21.0 * s, 68.0 * s, 42.0 * s), Color(Color("e8638a"), a), int(9 * s), int(maxf(2.0, 3.0 * s)), Color(INK, a))

			_draw_round_star(Vector2(-17.0, 0.5) * s, 9.0 * s, tint)
			_attend_word(JUA, "+%d" % int(T.ATTEND_SLICES[i][1]), Vector2(11.0, 0.0) * s, int(19 * s), tint)
		"picnic", "nap":
			var t: Texture2D = PASS_PIC_PICNIC if kind == "picnic" else PASS_PIC_NAP
			var wd = 74.0 * s
			var h = wd * t.get_height() / t.get_width()
			draw_texture_rect(t, Rect2( - wd * 0.5, - h * 0.5, wd, h), false, tint)
	_dst(Vector2.ZERO)



const ROUND_STAR = [Vector2(0.0, -0.994), Vector2(0.303, -0.376), Vector2(0.982, -0.279), Vector2(0.485, 0.194), Vector2(0.606, 0.873), 
	Vector2(0.0, 0.546), Vector2(-0.606, 0.873), Vector2(-0.485, 0.194), Vector2(-0.982, -0.279), Vector2(-0.303, -0.376)]
const ROUND_STAR_LINE: = 0.364
func _draw_round_star(c: Vector2, r: float, color: Color) -> void :
	var pts = PackedVector2Array()
	for q in ROUND_STAR: pts.append(c + q * r)
	draw_colored_polygon(pts, color)
	var w = ROUND_STAR_LINE * r
	for k in range(pts.size()):
		draw_line(pts[k], pts[(k + 1) % pts.size()], color, w, true)
		draw_circle(pts[k], w * 0.5, color)


static func attend_prize_k(i: int, board: bool) -> float:
	var kind: String = T.ATTEND_SLICES[i][0]
	if board: return 0.72 if kind == "food" else (0.6 if kind in ["picnic", "nap"] else 0.78)
	return 0.62 if kind in ["food", "pass", "jackpot"] else 0.56


const ATTEND_SPROUT = Rect2(53.0, 93.0, 161.0, 118.0)
const ATTEND_MOUND = Rect2(18.0, 59.0, 264.0, 65.0)


func attend_wiggle(i: int) -> float:
	var w = attend_win
	var ang = 0.0
	for q in w.wig:
		var u = (w.age - q[1]) / T.ATTEND_WIGGLE_TIME
		if q[0] == i and u >= 0.0 and u < 1.0: ang += deg_to_rad(7.0) * sin(u * TAU) * (1.0 - u * 0.5)
	return ang


func attend_farmer() -> Array:
	var w = attend_win
	var home = _ap(Vector2(94.0, 972.0))
	if w.phase == "idle": return [home, 128.0, 0.0, false]
	var at = attend_mound(w.pick) + Vector2(8.0, 66.0)
	if w.phase == "hop":
		var u = clampf(w.t / T.ATTEND_HOP, 0.0, 1.0)
		return [home.lerp(at, u) - Vector2(0.0, sin(u * PI) * 90.0), lerpf(128.0, 118.0, u), 0.0, u > 0.5]
	if w.phase == "pull": return [at, 118.0, -0.08, true]
	return [at + Vector2(0.0, -4.0 if w.t < T.ATTEND_CARD_AT else 4.0), 118.0, 0.1 if w.t < T.ATTEND_CARD_AT else 0.0, true]


func _draw_attend() -> void :
	var w = attend_win
	var ticket: bool = w.ticket
	var done = w.phase == "done"
	var card = attend_card_up()
	if not ticket:
		_draw_attend_stamps(done)
		var chip = attend_chip()
		_attend_flat(chip.rect, Color("fbe7a6"), 27, 2, Color(GOLD, 0.55))
		_attend_pic_h(art.potato, chip.pic, 36.0, -0.12)
		if chip.tag.has_area(): _attend_flat(chip.tag, LOGO_PINK, 18)

	if card:
		var r = attend_card_rect()
		_attend_flat(r, PAPER, 22, 4, INK, Color(INK, 0.2), 14, 5.0)
		var rows: Array = w.rows
		var step = (r.size.y - 16.0) / maxi(1, rows.size())
		for k in range(rows.size()):
			var y = r.position.y + 8.0 + step * (k + 0.5)
			if k > 0: draw_line(Vector2(r.position.x + 26.0, y - step * 0.5), Vector2(r.end.x - 26.0, y - step * 0.5), Color(INK, 0.12), 2.0)
			if rows[k][0] < 0: _attend_pic_h(art.potato, Vector2(r.position.x + 52.0, y), 40.0, -0.12)
			else: _attend_prize(rows[k][0], Vector2(r.position.x + 52.0, y), attend_prize_k(rows[k][0], false))
	else:
		var board = attend_board_rect()
		draw_style_box(boxes.button, board)
		for i in range(T.ATTEND_SLICES.size()): _attend_prize(i, Vector2(board.position.x + 44.0 + i * 73.2, board.position.y + 46.0), attend_prize_k(i, true))
		_attend_flat(attend_tab_rect(), PAPER, 16, 3, INK)

	_attend_flat(Rect2(_ap(Vector2(24.0, 408.0)), Vector2(612.0, 462.0)), Color("a3d873"), 28, 4, INK)
	for q in [[Vector2(150.0, 464.0), 130.0, 34.0], [Vector2(490.0, 650.0), 150.0, 30.0], [Vector2(220.0, 830.0), 170.0, 26.0], [Vector2(550.0, 450.0), 70.0, 22.0]]:
		_attend_oval(_ap(q[0]), q[1], q[2], Color(Color("bfe88f"), 0.55))
	_attend_pic(art.attend_flowers_3, _ap(Vector2(74.0, 456.0)), 78.0)
	_attend_pic(art.attend_flowers_0, _ap(Vector2(586.0, 836.0)), 84.0)
	_attend_pic(art.attend_flowers_5, _ap(Vector2(68.0, 838.0)), 62.0)
	_attend_pic(art.attend_flowers_0, _ap(Vector2(334.0, 642.0)), 56.0)
	_attend_pic(art.attend_flowers_5, _ap(Vector2(600.0, 632.0)), 50.0)

	var fade = 1.0
	if w.phase == "hop": fade = lerpf(1.0, 0.6, clampf(w.t / T.ATTEND_HOP, 0.0, 1.0))
	elif w.phase == "pull": fade = 0.6
	var seg = T.ATTEND_PULL / T.ATTEND_PULLS
	var stretch = absf(sin(w.t / seg * PI)) if w.phase == "pull" else 0.0
	var order = 0
	for i in range(8):
		var spot = attend_mound(i)
		var picked = i == w.pick
		var tint = Color(1.0, 1.0, 1.0, 1.0 if picked else fade)
		_attend_oval(spot + Vector2(0.0, 30.0), 98.0, 19.6, Color(Color("7dbb55"), 0.7))
		if not done:
			var pull = picked and w.phase == "pull"
			_attend_cut(art.attend_sprout, ATTEND_SPROUT, spot + Vector2(0.0, -14.0 - (8.0 * stretch if pull else 0.0)), 96.0, 0.0, attend_wiggle(i), tint, 
				Vector2(1.0, 1.0 + 0.3 * stretch if pull else 1.0))
			_attend_cut(art.attend_mound, ATTEND_MOUND, spot + Vector2(0.0, 34.0), 168.0, 62.0, 0.0, tint)
			continue
		_attend_cut(art.attend_mound, ATTEND_MOUND, spot + Vector2(0.0, 34.0), 168.0, 62.0)
		var open_at = 0.0 if picked else T.ATTEND_OPEN_AT + T.ATTEND_OPEN_GAP * order
		if not picked: order += 1
		if w.t < open_at:
			_attend_cut(art.attend_sprout, ATTEND_SPROUT, spot + Vector2(0.0, -14.0), 96.0)
			continue
		_attend_oval(spot + Vector2(0.0, -6.0), 30.0, 9.0, Color(Color("5c381f"), 0.38))
		if not picked:
			var u = clampf((w.t - open_at) / 0.2, 0.0, 1.0)
			var kind: String = T.ATTEND_SLICES[w.held[i]][0]
			_attend_prize(w.held[i], spot + Vector2(0.0, -50.0 + 20.0 * (1.0 - u)), (0.84 if kind in ["picnic", "nap"] else 1.0) * (1.0 + 0.25 * punch(u)), 0.0, u)
	if w.phase == "pull": _draw_attend_pull(attend_mound(w.pick), stretch)
	if done: _draw_attend_won()

	var f = attend_farmer()
	_attend_pic(art.attend_farmer, f[0], f[1], f[2], Color.WHITE, f[3])
	if w.phase == "idle":
		for k in range(3):
			var p = _ap(Vector2(380.0 + (k - 1) * 34.0, 904.0))
			draw_colored_polygon(PackedVector2Array([p + Vector2(-11.0, 8.0), p + Vector2(11.0, 8.0), p + Vector2(0.0, -9.0)]), Color(LOGO_PINK, 0.9 if k == 1 else 0.5))


func _draw_attend_stamps(next: bool) -> void :
	var w = attend_win
	var d = 52.0
	draw_line(attend_stamp_spot(0), attend_stamp_spot(6), Color(INK, 0.13), 5.0, true)
	var days = attend_stamp_days()
	var times = "×%s" % num_text(T.ATTEND_STREAK)
	for k in range(7):
		var day: int = days[k]
		var c = attend_stamp_spot(k)
		if day < attend_streak:
			_attend_oval(c, d * 0.5, d * 0.5, Color("fde0e8"))
			draw_arc(c, d * 0.5 - 1.0, 0.0, TAU, 48, LOGO_PINK, 3.5, true)
			_attend_cut(art.attend_sprout, ATTEND_SPROUT, c + Vector2(0.0, d * 0.26), d * 0.62)
		elif day == attend_streak:
			var r = d * 0.5 + 8.0
			if w.age < T.ATTEND_STAMP_TIME:
				var u = w.age / T.ATTEND_STAMP_TIME
				for q in range(8):
					var dir = Vector2.from_angle(TAU * q / 8.0 + 0.3)
					if dir.y > 0.45: continue
					draw_line(c + dir * (r + 8.0 + 6.0 * u), c + dir * (r + 20.0 + 6.0 * u), Color(LOGO_PINK, 0.75 * (1.0 - u)), 4.0, true)
			_attend_oval(c, r, r, Color("ffd0dc"))
			draw_arc(c, r - 1.5, 0.0, TAU, 48, LOGO_PINK, 5.0, true)
			_attend_cut(art.attend_sprout, ATTEND_SPROUT, c + Vector2(0.0, d * 0.34), d * 0.8)
			_attend_word(JUA, L("오늘"), c + Vector2(0.0, r + 17.0), 20, LOGO_PINK)
		else:
			var gold = next and day == attend_streak + 1
			_attend_oval(c, d * 0.5 - 1.0, d * 0.5 - 1.0, Color("fff3c4") if gold else Color(INK, 0.06))
			draw_arc(c, d * 0.5 - 2.0, 0.0, TAU, 48, GOLD if gold else Color(INK, 0.2), 4.0 if gold else 2.5, true)
			_attend_word(BODY, times, c, 17, GOLD.darkened(0.25) if gold else Color(GOLD.darkened(0.25), 0.7))
			if gold: _attend_word(JUA, L("내일"), c + Vector2(0.0, d * 0.5 + 25.0), 20, GOLD.darkened(0.3))


func _draw_attend_pull(spot: Vector2, stretch: float) -> void :
	for q in [[-62, -34, 9], [-78, -10, 6], [64, -38, 8], [80, -8, 6], [-38, -74, 5], [42, -80, 6]]:
		var out = Vector2(q[0], q[1]) * (0.85 + 0.25 * stretch)
		_attend_oval(spot + out, q[2], q[2], SOIL)
	for q in [-0.5, 0.0, 0.5]:
		var dir = Vector2.from_angle( - PI * 0.5 + q)
		var top = spot + Vector2(0.0, -92.0 - 10.0 * stretch)
		draw_line(top + dir * 46.0, top + dir * 68.0, Color(1.0, 1.0, 1.0, 0.95), 5.0, true)
	_dst(spot + Vector2(-104.0, -104.0), -0.1)
	_attend_word(JUA, L("영차!"), Vector2.ZERO, 38, Color.WHITE, 10, INK)
	_dst(Vector2.ZERO)



func _draw_attend_won() -> void :
	var w = attend_win
	var spot = attend_mound(w.pick)
	var jackpot: bool = T.ATTEND_SLICES[w.slice][0] == "jackpot"
	var rise = clampf(w.t / 0.2, 0.0, 1.0)
	var settle = clampf((w.t - T.ATTEND_CARD_AT) / 0.2, 0.0, 1.0)
	var up = spot + Vector2(0.0, lerpf(-14.0, -128.0, ease(rise, 0.4)) + 36.0 * settle)
	var pop = 1.0 + 0.2 * punch(w.t / 0.5)
	var burst = clampf((w.t - 0.2) / 0.6, 0.0, 1.0)
	var party = clampf((w.t - 0.6) / 0.2, 0.0, 1.0)
	if jackpot:
		var rays = lerpf(300.0, 210.0, burst)
		_dst(up, 0.3)
		draw_texture_rect(art.burst, Rect2( - rays * 0.5, - rays * 0.5, rays, rays), false, Color(Color("ffe37a"), lerpf(0.55, 0.38, burst) * rise))
		_dst(Vector2.ZERO)
		_attend_pic_h(art.dig_potato_2, up, lerpf(156.0, 128.0, settle) * pop, -0.12)
		if party < 1.0:
			var spread = ease(clampf(w.t / 0.3, 0.0, 1.0), 0.4)
			var rng = RandomNumberGenerator.new()
			rng.seed = 23
			var hues = ["ffd75e", "fff3c4", "ffb84d", "ff9fbd", "ffffff", "b9e58a"]
			for k in range(34):
				var p = up + Vector2.from_angle(rng.randf() * TAU) * rng.randf_range(60.0, 220.0) * spread
				var hue = Color(hues[rng.randi() % hues.size()])
				var size = rng.randf_range(22.0, 46.0)
				var turn = rng.randf() * TAU
				if k % 3 == 0: draw_texture_rect(art.sparkle, Rect2(p - Vector2(size, size) * 0.5, Vector2(size, size)), false, Color(1.0, 0.98, 0.82, 1.0 - party))
				else:
					_dst(p, turn)
					draw_rect(Rect2(-7.0, -4.0, 14.0, 8.0), Color(hue, 1.0 - party))
					_dst(Vector2.ZERO)
			_dst(up + Vector2(150.0, -84.0), -0.08, Vector2.ONE * pop)
			_attend_word(JUA, L("대박!"), Vector2.ZERO, 88, Color(Color("ffd23e"), 1.0 - party), 16, Color(INK, 1.0 - party))
			_dst(Vector2.ZERO)
	else:
		_attend_prize(w.slice, up, lerpf(2.0, 1.7, settle) * pop * lerpf(0.5, 1.0, rise))
		for q in [[Vector2(-70.0, -50.0), 36.0], [Vector2(74.0, -20.0), 28.0]]:
			draw_texture_rect(art.sparkle, Rect2(up + q[0] - Vector2(q[1], q[1]) * 0.5, Vector2(q[1], q[1])), false, Color(1.0, 1.0, 1.0, rise))


func trophy_step(id: String) -> int:
	return mini(trophy_paid.get(id, 0), T.TROPHIES[id].steps.size() - 1)

func trophy_line(id: String) -> String:
	return L(T.TROPHIES[id].line) % big_text(T.TROPHIES[id].steps[trophy_step(id)])


func trophy_progress(id: String) -> String:
	var target: float = T.TROPHIES[id].steps[trophy_step(id)]
	return "%s / %s" % [big_text(minf(trophy_value(id), target)), big_text(target)]


func _trophy_claim(id: String) -> void :
	if not T.TROPHIES.has(id) or trophy_due(id) <= 0:
		sound.play("hit", 1.8, -6.0)
		return
	trophy_paid[id] = trophy_reached(id)
	goal_pop = 1.0
	_glitter(trophy_claim_rect(T.TROPHIES.keys().find(id)).get_center(), 12, ["ffe08a", "ffd75e", "fff3c4"])
	sound.play("buy")
	hub_save_left = -1.0
	_save_progress()



func _trophy_check() -> void :
	var fresh = false
	for id in T.TROPHIES:
		var reached = trophy_reached(id)
		if reached <= trophy_told.get(id, 0): continue
		trophy_told[id] = reached
		fresh = true
	if not fresh or not goals_on: return
	cheer_left = CHEER_TIME
	_glitter(button_rect("trophy").get_center(), 12, ["ffe08a", "ffd75e", "fff3c4"])
	sound.play("buy")


const CHEER_TIME: = 1.4
const CHEER_TEXT = "업적 달성!"
var cheer_left: = 0.0



const TROPHY_ROW: = 108.0
const TROPHY_FOOT: = 140.0

func trophy_rect() -> Rect2:
	return _book_panel(BOOK_H)

func trophy_row(i: int) -> Rect2:
	var c = trophy_rect()
	return Rect2(c.position.x + BOOK_PAD_L, c.position.y + BOOK_LIST_Y + i * TROPHY_ROW - book_scroll, c.size.x - BOOK_PAD_L - BOOK_PAD_R, TROPHY_ROW - FEAT_GAP)

func trophy_claim_rect(i: int) -> Rect2:
	return feat_claim(trophy_row(i))

func trophy_close_rect() -> Rect2:
	var c = trophy_rect()
	return Rect2(c.position.x + 190.0, c.end.y - 112.0, 300.0, 84.0)


func trophy_state(id: String) -> int:
	return 1 if trophy_due(id) > 0 else 2 if trophy_done(id) else 0


func trophy_head() -> Rect2:
	return book_note(330.0, 44.0)


func trophy_texts() -> Array:
	var out = book_texts()
	var head = trophy_head()
	var count = "%d / %d" % [trophy_stars(), trophy_stars_all()]
	out.append({"rect": Rect2(head.position, Vector2(110.0, head.size.y)), "text": count, "font": JUA, "size": fit_size(JUA, count, 32, 110.0), "color": INK, 
		"align": LEFT, "pop": 1.0 + 0.18 * goal_pop})
	var bonus = L("모든 고구마 +%s%%") % num_text(T.TROPHY_BONUS * trophy_stars() * 100.0)
	var br = Rect2(head.position.x + 116.0, head.position.y, head.size.x - 116.0, head.size.y)
	out.append({"rect": br, "text": bonus, "font": BODY, "size": fit_size(BODY, bonus, 22, br.size.x), "color": GOLD.darkened(0.35), "align": RIGHT})
	var ids = T.TROPHIES.keys()
	for i in range(ids.size()):
		var id: String = ids[i]
		var reward = "+%s%%" % num_text(T.TROPHY_BONUS * 100.0 * maxi(1, trophy_due(id)))
		out.append_array(feat_texts(trophy_row(i), L(T.TROPHIES[id].name), trophy_line(id), trophy_progress(id), trophy_state(id), reward, T.TROPHIES[id].steps.size()))
	out.append({"rect": trophy_close_rect().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out


func _draw_trophies() -> void :
	var head = trophy_head()
	_draw_big_star(Vector2(head.position.x - 22.0, head.get_center().y), 17.0, true)
	_clip(true)
	for i in range(T.TROPHIES.size()):
		if not book_seen(trophy_row(i)): continue
		var id: String = T.TROPHIES.keys()[i]
		var state = trophy_state(id)
		var target: float = T.TROPHIES[id].steps[trophy_step(id)]
		var k = 1.0 if state > 0 else clampf(trophy_value(id) / maxf(1.0, target), 0.0, 1.0)
		_draw_feat_marks(trophy_row(i), trophy_paid.get(id, 0), T.TROPHIES[id].steps.size(), k, state, "food")
	_clip(false)






const FEAT_GAP: = 8.0
const FEAT_CLAIM_W: = 164.0
const FEAT_TALL: = 84.0
const FEAT_STAR = Color("f2b630")
const FEAT_MEDALS = [Color("e3914a"), Color("a9bdd8"), Color("f7b21c")]
const MEDAL_GLOW: = 5


func feat_claim(row: Rect2) -> Rect2:
	var h = minf(64.0, row.size.y - 12.0)
	return Rect2(row.end.x - FEAT_CLAIM_W - 10.0, row.get_center().y - h * 0.5, FEAT_CLAIM_W, h)


func feat_medal_r(row: Rect2) -> float:
	return minf(30.0, row.size.y * 0.35)

func feat_medal(row: Rect2) -> Vector2:
	return Vector2(row.position.x + 12.0 + feat_medal_r(row), row.get_center().y)


func feat_body(row: Rect2) -> Rect2:
	var left = row.position.x + 12.0 + feat_medal_r(row) * 2.0 + 14.0
	var right = feat_claim(row).position.x - 12.0
	return Rect2(left, row.position.y, right - left, row.size.y)


func feat_name(row: Rect2, n: int = 3) -> Rect2:
	var b = feat_body(row)
	var stars = maxf(96.0, feat_stars_w(row, n) + 10.0)
	return Rect2(b.position.x, b.position.y + (8.0 if row.size.y >= FEAT_TALL else 3.0), b.size.x - stars, 34.0 if row.size.y >= FEAT_TALL else 32.0)


func feat_line(row: Rect2) -> Rect2:
	var n = feat_name(row)
	var b = feat_body(row)
	return Rect2(b.position.x, n.end.y - 2.0, b.size.x, 30.0 if row.size.y >= FEAT_TALL else 26.0)


func feat_bar(row: Rect2) -> Rect2:
	var b = feat_body(row)
	var h = 10.0 if row.size.y >= FEAT_TALL else 7.0
	return Rect2(b.position.x, b.end.y - (14.0 if row.size.y >= FEAT_TALL else 8.0) - h, b.size.x, h)


func feat_star_r(row: Rect2, n: int = 3) -> float:
	return (13.0 if row.size.y >= FEAT_TALL else 11.5) * (1.0 if n <= 3 else 0.85)

func feat_star_gap(n: int) -> float:
	return 5.0 if n <= 3 else 3.0

func feat_stars_w(row: Rect2, n: int) -> float:
	return n * feat_star_r(row, n) * 2.0 + maxi(0, n - 1) * feat_star_gap(n)


func feat_star(row: Rect2, k: int, n: int) -> Vector2:
	var r = feat_star_r(row, n)
	return Vector2(feat_body(row).end.x - r - (n - 1 - k) * (r * 2.0 + feat_star_gap(n)), feat_name(row).get_center().y)


func feat_chip(row: Rect2) -> Rect2:
	return feat_claim(row).grow(-6.0)


func feat_texts(row: Rect2, name: String, line: String, progress: String, state: int, reward: String, stars: int = 3) -> Array:
	var out = []
	if not book_seen(row): return out
	var big = row.size.y >= FEAT_TALL
	var n = feat_name(row, stars)
	out.append({"rect": n, "text": name, "font": JUA, "size": fit_size(JUA, name, 30 if big else 28, n.size.x), "color": INK if state != 2 else Color(INK, 0.75), 
		"align": LEFT})
	var l = feat_line(row)

	var size = 22 if big else 20
	while size > 15 and BODY.get_string_size(line, LEFT, -1, size).x + 12.0 + BODY.get_string_size(progress, LEFT, -1, size).x > l.size.x: size -= 1
	var right_w = BODY.get_string_size(progress, LEFT, -1, size).x
	var left = Rect2(l.position, Vector2(l.size.x - right_w - 12.0, l.size.y))
	out.append({"rect": left, "text": line, "font": BODY, "size": fit_size(BODY, line, size, left.size.x), "color": Color(INK, 0.62), "align": LEFT})
	out.append({"rect": Rect2(l.end.x - right_w, l.position.y, right_w, l.size.y), "text": progress, "font": BODY, "size": size, 
		"color": GOLD.darkened(0.3) if state > 0 else Color(INK, 0.5), "align": RIGHT})
	var c = feat_claim(row)
	if state == 1:
		var word = L("받기 ") + reward
		out.append({"rect": c.grow_individual(-10.0, -8.0, -10.0, -12.0), "text": word, "font": JUA, "size": fit_size(JUA, word, 26, c.size.x - 20.0), "color": INK, 
			"align": CENTER})
	elif state == 2:
		out.append({"rect": Rect2(c.position.x + 60.0, c.position.y, c.size.x - 64.0, c.size.y), "text": L("완료"), "font": JUA, "size": 26, 
			"color": GOLD.darkened(0.3), "align": LEFT})
	else:
		var chip = feat_chip(row)
		var tr = Rect2(chip.position.x + 52.0, chip.position.y, chip.size.x - 60.0, chip.size.y)
		out.append({"rect": tr, "text": reward, "font": JUA, "size": fit_size(JUA, reward, 26, tr.size.x), "color": Color(INK, 0.6), "align": CENTER})
	for d in out: d["clip"] = true
	return out


func _draw_feat_card(row: Rect2, state: int, last: bool = false) -> void :
	if state == 1: draw_style_box(boxes.feat_ready, row.grow_individual(4.0, 2.0, 4.0, 2.0))
	if last: return
	var y = row.end.y + FEAT_GAP * 0.5
	draw_line(Vector2(row.position.x + 12.0, y), Vector2(row.end.x - 12.0, y), Color(INK, 0.1), 2.0)



const SOFT_TILE = Color(0.29, 0.184, 0.141, 0.05)
const SOFT_GOLD = Color(1.0, 0.812, 0.227, 0.24)


func _draw_soft(r: Rect2, color: Color, radius: int = 14, edge: int = 0, edge_color: Color = GOLD) -> void :
	var b: StyleBoxFlat = boxes.soft
	b.bg_color = color
	b.set_corner_radius_all(radius)
	b.set_border_width_all(edge)
	b.border_color = edge_color
	draw_style_box(b, r)
	if edge > 0: b.set_border_width_all(0)


func _draw_bar(r: Rect2, k: float) -> void :
	_draw_soft(r, Color(INK, 0.13), int(r.size.y * 0.5))
	if k > 0.0: _draw_soft(Rect2(r.position, Vector2(maxf(r.size.y, r.size.x * minf(k, 1.0)), r.size.y)), PIP_FILL, int(r.size.y * 0.5))


func _draw_pips(at: Vector2, n: int, most: int, w: float, h: float, gap: float, mid: bool = true) -> void :
	if most > 12: return
	if most == 1: w *= 4.0
	var x = at.x - (most * w + (most - 1) * gap) * 0.5 if mid else at.x
	for i in range(most): _draw_soft(Rect2(x + i * (w + gap), at.y, w, h), PIP_FILL if i < n else Color(INK, 0.13), int(h * 0.5))


func _draw_row_line(row: Rect2, next: Rect2) -> void :
	var y = (row.end.y + next.position.y) * 0.5
	draw_line(Vector2(row.position.x + 12.0, y), Vector2(row.end.x - 12.0, y), Color(INK, 0.1), 2.0)


func _draw_feat_marks(row: Rect2, have: int, n: int, k: float, state: int, icon: String) -> void :
	for i in range(n): _draw_big_star(feat_star(row, i, n), feat_star_r(row, n), i < have)
	_draw_feat_bar(feat_bar(row), k, state)
	_draw_medal(feat_medal(row), feat_medal_r(row), have, n)
	var c = feat_claim(row)
	if state == 0:
		var chip = feat_chip(row)
		var at = Vector2(chip.position.x + 30.0, chip.get_center().y)
		if icon == "shard": _draw_shard(at, 18.0)
		else: _draw_food_icon(at, 34.0)
	elif state == 2:
		var at = Vector2(c.position.x + 36.0, c.get_center().y)
		draw_circle(at, 16.0, FEAT_STAR)
		draw_polyline(PackedVector2Array([at + Vector2(-7.0, 0.5), at + Vector2(-2.0, 6.0), at + Vector2(7.5, -5.5)]), Color.WHITE, 3.5, true)



func _draw_medal(at: Vector2, r: float, have: int, n: int = 3) -> void :
	if have <= 0:
		draw_circle(at, r, Color(INK, 0.07), true, -1.0, true)
		_draw_big_star(at, r * 0.5, true, Color(INK, 0.13))
		return
	var face: Color = FEAT_MEDALS[medal_tier(have, n) - 1]
	var rim = face.darkened(0.22)
	var disc: StyleBoxFlat = boxes.feat_medal
	disc.bg_color = rim
	disc.shadow_color = Color(face, 0.32)
	draw_style_box(disc, Rect2(at - Vector2(r, r), Vector2(r, r) * 2.0))
	draw_circle(at, r - 4.5, face, true, -1.0, true)
	var half = PackedVector2Array()
	for i in range(25): half.append(at + Vector2.from_angle(PI * 0.75 + PI * i / 24.0) * (r - 4.5))
	_fill_loop(half, face.lightened(0.3))
	_draw_big_star(at, r * 0.7, true, Color(1.0, 1.0, 1.0, 0.4))
	_draw_big_star(at, r * 0.58, true, rim.darkened(0.12))
	_draw_big_star(at, r * 0.5, true, Color.WHITE)


static func medal_tier(have: int, n: int) -> int:
	return clampi(ceili(have * 3.0 / maxf(1.0, n)), 1, 3)


func _fill_loop(points: PackedVector2Array, color: Color) -> void :
	draw_colored_polygon(points, color)
	var loop = points.duplicate()
	loop.append(points[0])
	draw_polyline(loop, color, 1.2, true)


func _draw_feat_bar(bar: Rect2, k: float, state: int) -> void :
	draw_style_box(boxes.feat_track, bar)
	if k <= 0.0: return
	var fill = Rect2(bar.position, Vector2(maxf(bar.size.y, bar.size.x * minf(k, 1.0)), bar.size.y))
	draw_style_box(boxes.feat_fill_full if k >= 1.0 and state != 2 else boxes.feat_fill, fill)


func _draw_big_star(at: Vector2, r: float, on: bool, color: Color = Color(0.0, 0.0, 0.0, 0.0)) -> void :
	var points = PackedVector2Array()
	for i in range(10): points.append(at + Vector2.from_angle( - PI * 0.5 + i * PI / 5.0) * (r if i % 2 == 0 else r * 0.5))
	var paint = color if color.a > 0.0 else FEAT_STAR if on else Color(INK, 0.12)
	draw_colored_polygon(points, paint)
	var loop = points.duplicate()
	loop.append(points[0])
	draw_polyline(loop, paint, 1.5, true)



var seeds: = 0
var seeds_all: = 0
var rebirths: = 0
var seed_ups: Dictionary = {}
var seed_back: = 0

var life_start: = 0
var life_taps0: = 0.0
var life_games0: = 0.0

const SEED_MOST: = 999999999
const LIFE_SECS_MOST: = 30 * 24 * 3600
const LIFE_COUNT_MOST: = 1000000000.0



func seeds_due(at: int = -1) -> int:
	var l = maxi(lv if at < 0 else at, T.REBIRTH_LV)
	var miles = float((l - T.REBIRTH_LV) / T.SEED_MILE_EVERY + 1)
	var base = floorf(T.SEED_AT + T.SEED_STEP * (l - T.REBIRTH_LV) + 1e-09) + miles * (miles + 1.0) * 0.5
	return int(minf(floorf(base * seed_more_mult() + 1e-09), float(SEED_MOST)))


func can_rebirth() -> bool:
	return lv >= T.REBIRTH_LV


func rebirth_done() -> bool:
	return rebirths >= T.REBIRTH_MOST


func lv_end() -> bool:
	return lv >= T.LV_END


func ending_rank() -> bool:
	return lv_end() and rebirth_done()


func rebirth_shown() -> bool:
	return seeds_all > 0 or rebirths > 0 or trophy_value("level") >= T.REBIRTH_LV


func seed_mult() -> float:
	return 1.0 + T.SEED_BONUS * seeds_all


func _add_seeds(n: int) -> void :
	seeds = mini(seeds + n, SEED_MOST)
	seeds_all = mini(seeds_all + n, SEED_MOST)


func seed_n(id: String) -> int:
	return seed_ups.get(id, 0)

func seed_most(id: String) -> int:
	return T.BOOST_ENDLESS_MOST if T.SEED_ENDLESS.has(id) else T.SEED_SHOP[id].cost.size()


func seed_cost(id: String) -> int:
	var k = seed_n(id)
	if k >= seed_most(id): return -1
	return int(minf(_table_grow(T.SEED_SHOP[id].cost, k), float(SEED_MOST)))


func seed_ready(id: String) -> bool:
	var cost = seed_cost(id)
	return cost >= 0 and seeds >= cost


func start_food() -> float:
	var k = seed_n("start")
	return float(T.SEED_SHOP.start.food[k - 1]) if k > 0 else 0.0

func crew_sale() -> float:
	return maxf(0.0, 1.0 - T.SEED_SHOP.crew.each * seed_n("crew"))

func away_most() -> float:
	return T.AWAY_MOST + T.SEED_SHOP.away.each * seed_n("away")


func seed_luck() -> int:
	return int(T.SEED_SHOP.luck.each) * seed_n("luck")

func seed_fever_plus() -> float:
	return T.SEED_SHOP.fever_x.each * seed_n("fever_x")

func hub_fever_time() -> float:
	return T.HUB_FEVER_TIME + T.SEED_SHOP.fever_t.each * seed_n("fever_t")

func lucky_times() -> float:
	return T.TAP_LUCKY_TIMES + T.SEED_SHOP.lucky_x.each * seed_n("lucky_x")

func seed_tap_mult() -> float:
	return 1.0 + T.SEED_SHOP.tap.each * seed_n("tap")


func seed_auto() -> float:
	return T.SEED_SHOP.auto.each * seed_n("auto")

func seed_rare_mult() -> float:
	return 1.0 + T.SEED_SHOP.rare.each * seed_n("rare")

func meteor_gap() -> float:
	var k = seed_n("meteor")
	return T.SEED_SHOP.meteor.gap / k if k > 0 else 0.0

func start_lv() -> int:
	return 1 + int(T.SEED_SHOP.start_lv.each) * seed_n("start_lv")

func seed_more_mult() -> float:
	return 1.0 + T.SEED_SHOP.seed_more.each * seed_n("seed_more")

func ad_fever_plus() -> float:
	return T.SEED_SHOP.ad_fever.each * seed_n("ad_fever")



func seed_often(id: String) -> float:
	return 1.0 + T.SEED_SHOP[id].each * seed_n(id)

func feed_sale() -> float:
	return maxf(0.0, 1.0 - T.SEED_SHOP.feed_sale.each * seed_n("feed_sale"))

func boost_sale() -> float:
	return maxf(0.0, 1.0 - T.SEED_SHOP.boost_sale.each * seed_n("boost_sale"))

func rainbow_name() -> bool:
	return seed_n("rainbow") > 0


func dig_revives() -> int:
	return T.DIG_REVIVES + seed_n("revive")

func cling_revives() -> int:
	return T.CLING_REVIVES + seed_n("revive")


func _seed_buy(id: String) -> void :
	if not T.SEED_SHOP.has(id) or not seed_ready(id):
		sound.play("hit", 1.8, -6.0)
		return
	seeds -= seed_cost(id)
	seed_ups[id] = seed_n(id) + 1
	sound.play("buy")
	hub_save_left = -1.0
	_save_progress()

	if id == "rainbow":
		rank.rainbow_owned = true
		rank.send_rainbow()




func rebirth() -> bool:
	if not can_rebirth():
		sound.play("hit", 1.8, -6.0)
		return false
	var got = seeds_due()
	for id in TROPHY_STATS:
		if trophy_value(id) > 0.0: hub_stats[id] = trophy_value(id)
	_add_seeds(got)
	rebirths = mini(rebirths + 1, T.REBIRTH_MOST)
	var now = int(Time.get_unix_time_from_system())
	var elapsed = now - life_start
	var secs = elapsed if life_start > 0 and elapsed >= 0 and elapsed <= LIFE_SECS_MOST else -1
	var taps = float(hub_stats.get("taps", 0))
	var games = float(hub_stats.get("games", 0))
	rank.submit_life({
		"n": rebirths, "level": lv, "seeds": got, "secs": secs, 
		"taps": int(clampf(taps - life_taps0, 0.0, LIFE_COUNT_MOST)), 
		"games": int(clampf(games - life_games0, 0.0, LIFE_COUNT_MOST)), 
		"shop": seed_ups.duplicate(), 
	})
	life_start = now
	life_taps0 = taps
	life_games0 = games
	lv = start_lv()
	feed_steps = 0
	crew = {}
	crew_cheer = {}
	boosts = {}


	dot_seen.erase("boost")
	food = start_food()
	food_bit = 0.0
	hub_save_left = -1.0
	_save_progress()

	rank.grow_due = true
	return true





var rebirth_open: = false
var rebirth_ask: = false
var seed_pick: = ""
const REBIRTH_TIP = "환생! 환생 포인트 +%s"

const UPDATE_TIP = "새 버전이 나왔어요! 설정의 복구 코드를 복사한 뒤 다시 받아 주세요"
var update_told: = false

const REBIRTH_DONE_LINE = "환생 %s번 다 채움 · 이제 포인트만"
const REBIRTH_DONE_KEEP = "환생 수는 %s번 그대로 · 환생 포인트만 받아요"
const SEED_COLS: = 4

const SEED_TILE: = Vector2(152.0, 100.0)
const SEED_GAP: = 8.0
const SEED_TOP: = 258.0
const SEED_INFO_H: = 138.0
const SEED_FOOT: = 136.0
const PIP_FILL = Color("f0b445")

func seed_rows() -> int:
	return ceili(T.SEED_SHOP.size() / float(SEED_COLS))


func rebirth_rect() -> Rect2:
	var tall = SEED_TOP + seed_rows() * (SEED_TILE.y + SEED_GAP) - SEED_GAP + 12.0 + SEED_INFO_H + SEED_FOOT
	return Rect2(col_x() + (T.COLUMN_W - 680.0) * 0.5, maxf(0.0, (view().y - tall) * 0.5), 680.0, tall)


func rebirth_box() -> Rect2:
	var c = rebirth_rect()
	return Rect2(c.position.x + 24.0, c.position.y + 132.0, c.size.x - 48.0, 112.0)

func rebirth_go_rect() -> Rect2:
	var b = rebirth_box()
	return Rect2(b.end.x - 194.0, b.position.y + 14.0, 184.0, 84.0)

func rebirth_bar_rect() -> Rect2:
	var b = rebirth_box()
	return Rect2(b.position.x + 206.0, b.position.y + 58.0, 212.0, 14.0)


func seed_row(i: int) -> Rect2:
	var c = rebirth_rect()
	return Rect2(c.position.x + 24.0 + (i % SEED_COLS) * (SEED_TILE.x + SEED_GAP), c.position.y + SEED_TOP + (i / SEED_COLS) * (SEED_TILE.y + SEED_GAP), SEED_TILE.x, SEED_TILE.y)

func seed_info_rect() -> Rect2:
	var c = rebirth_rect()
	return Rect2(c.position.x + 24.0, c.position.y + SEED_TOP + seed_rows() * (SEED_TILE.y + SEED_GAP) - SEED_GAP + 12.0, c.size.x - 48.0, SEED_INFO_H)

func seed_pic() -> Rect2:
	var s = seed_info_rect()
	return Rect2(s.position.x + 14.0, s.position.y + 14.0, 110.0, 110.0)

func seed_buy_rect() -> Rect2:
	var s = seed_info_rect()
	return Rect2(s.position.x + 444.0, s.position.y + 28.0, 176.0, 82.0)

func rebirth_close_rect() -> Rect2:
	var c = rebirth_rect()
	return Rect2(c.position.x + 190.0, c.end.y - 110.0, 300.0, 84.0)


func rebirth_seeds_rect() -> Rect2:
	var c = rebirth_rect()
	return Rect2(c.position.x + 396.0, c.position.y + 30.0, 252.0, 56.0)


func seed_picked() -> String:
	if T.SEED_SHOP.has(seed_pick): return seed_pick
	return _seed_first()

func _seed_first() -> String:
	for id in T.SEED_SHOP:
		if seed_ready(id): return id
	return T.SEED_SHOP.keys()[0]


func seed_mile_next() -> int:
	return T.REBIRTH_LV + ((maxi(lv, T.REBIRTH_LV) - T.REBIRTH_LV) / T.SEED_MILE_EVERY + 1) * T.SEED_MILE_EVERY

func seed_mile_bonus(at: int) -> int:
	var before = float((at - T.REBIRTH_LV) / T.SEED_MILE_EVERY)
	var base = floorf(T.SEED_AT + T.SEED_STEP * (at - T.REBIRTH_LV) + 1e-09) + before * (before + 1.0) * 0.5
	return int(floorf((base + before + 1.0) * seed_more_mult() + 1e-09) - floorf(base * seed_more_mult() + 1e-09))


func rebirth_bar_k() -> float:
	if not can_rebirth(): return clampf(float(lv) / T.REBIRTH_LV, 0.0, 1.0)
	var next = seed_mile_next()
	return clampf(float(lv - (next - T.SEED_MILE_EVERY)) / T.SEED_MILE_EVERY, 0.0, 1.0)


func rebirth_ask_rect() -> Rect2:
	return _sky_panel(Vector2(600.0, 658.0))

func rebirth_yes_rect() -> Rect2:
	var a = rebirth_ask_rect()
	return Rect2(a.position.x + 36.0, a.end.y - 116.0, 246.0, 86.0)

func rebirth_no_rect() -> Rect2:
	var a = rebirth_ask_rect()
	return Rect2(a.end.x - 282.0, a.end.y - 116.0, 246.0, 86.0)


const REBIRTH_LOSE = [["food", "고구마"], ["lv", "레벨"], ["crew", "도와줘 루뺘"], ["boost", "강화"]]

const REBIRTH_KEEP = "업적 별 · 루뺘패스 · 미니게임 보상은 그대로"


func rebirth_ask_spots() -> Dictionary:
	var p = rebirth_ask_rect().position
	var lose = []

	var px: = 21
	var gap: = 14.0
	while true:
		var total: = 0.0
		for d in REBIRTH_LOSE: total += 46.0 + BODY.get_string_size(L(d[1]), LEFT, -1, px).x + gap
		if 128.0 + total - gap <= 568.0 or px <= 15: break
		if gap > 6.0: gap = 6.0
		else: px -= 1
	var x = p.x + 128.0
	for d in REBIRTH_LOSE:
		var w = BODY.get_string_size(L(d[1]), LEFT, -1, px).x
		lose.append([Rect2(x, p.y + 432.0, 40.0, 40.0), Rect2(x + 46.0, p.y + 440.0 + (21 - px) * 0.5, w + 2.0, BODY.get_height(px)), L(d[1]), d[0], px])
		x += 46.0 + w + gap
	return {"now": Rect2(p.x + 32.0, p.y + 102.0, 230.0, 150.0), "first": Rect2(p.x + 380.0, p.y + 138.0, 150.0, 110.0), 
		"now_chip": Vector2(p.x + 147.0, p.y + 270.0), "first_chip": Vector2(p.x + 455.0, p.y + 270.0), "arrow": Vector2(p.x + 312.0, p.y + 180.0), 
		"gain": Rect2(p.x + 32.0, p.y + 310.0, 536.0, 104.0), "lose": lose}


func rebirth_chip_rect(at: Vector2, text: String) -> Rect2:
	var w = JUA.get_string_size(text, LEFT, -1, 22).x + 26.0
	return Rect2(at.x - w * 0.5, at.y - 17.0, w, 34.0)


func rebirth_ready() -> bool:
	return can_rebirth() or T.SEED_SHOP.keys().any( func(id): return seed_ready(id))


func seed_amount(id: String, k: int) -> String:
	var S = T.SEED_SHOP
	match id:
		"start": return big_text(float(S.start.food[k - 1])) if k > 0 else "0"
		"crew": return "-%s%%" % num_text(S.crew.each * k * 100.0) if k > 0 else "0%"
		"luck": return "+%s" % comma(int(S.luck.each) * k)
		"fever_x": return "+%s" % num_text(S.fever_x.each * k)
		"fever_t": return L("%s초") % num_text(T.HUB_FEVER_TIME + S.fever_t.each * k)
		"lucky_x": return "×%s" % num_text(T.TAP_LUCKY_TIMES + S.lucky_x.each * k)
		"tap": return "+%s%%" % num_text(S.tap.each * k * 100.0)
		"auto": return L("1초 %s번") % num_text(S.auto.each * k) if k > 0 else L("없음")
		"rare": return "×%s" % num_text(1.0 + S.rare.each * k)
		"meteor": return L("%s초마다") % num_text(snappedf(S.meteor.gap / k, 1.0)) if k > 0 else L("없음")
		"start_lv": return "Lv.%d" % (1 + int(S.start_lv.each) * k)
		"seed_more": return "+%s%%" % num_text(S.seed_more.each * k * 100.0)
		"ad_fever": return L("+%s초") % num_text(S.ad_fever.each * k)
		"revive": return L("%d번") % (T.DIG_REVIVES + k)
		"cling_quick": return L("켜짐") if k > 0 else L("꺼짐")
		"crew_x", "rare_t", "fever_often", "lucky_often": return "×%s" % num_text(1.0 + S[id].each * k)
		"feed_sale", "boost_sale": return "-%s%%" % num_text(S[id].each * k * 100.0) if k > 0 else "0%"
		"gazua": return "+%s%%" % num_text(S.gazua.each * k * 100.0)
		"rainbow": return L("있음") if k > 0 else L("없음")
	return L("%s시간") % num_text((T.AWAY_MOST + S.away.each * k) / 3600.0)

func seed_now(id: String) -> String:
	return seed_amount(id, seed_n(id))


func seed_line(id: String) -> String:
	match id:
		"start": return L("환생하면 고구마를 들고 시작")
		"crew": return L("도와줘 루뺘 값이 싸져요")
		"luck": return L("키우기 행운 (강화 행운에 더함)")
		"fever_x": return L("키우기 피버 고구마 배수")
		"fever_t": return L("키우기 피버가 길어져요")
		"lucky_x": return L("대박이 터질 때 고구마 배수")
		"tap": return L("누를 때 얻는 고구마")
		"auto": return L("저절로 눌러 줘요 (고구마만)")
		"rare": return L("레어 루뺘가 나올 확률")
		"meteor": return L("별똥 고구마가 떨어지는 사이")
		"start_lv": return L("환생하면 이 레벨부터")
		"seed_more": return L("환생 때 받는 환생 포인트")
		"ad_fever": return L("광고 피버가 길어져요")
		"revive": return L("내려가 · 먹어라 이어하기 판마다")
		"cling_quick": return L("먹어라 %d단계 뒤부터 빠른 시작") % T.CLING_QUICK_AT
		"crew_x": return L("도와줘 루뺘가 모으는 고구마")
		"feed_sale": return L("레벨 올리는 값이 싸져요")
		"boost_sale": return L("강화 값이 싸져요")
		"rare_t": return L("레어 루뺘 효과 시간")
		"fever_often": return L("키우기 피버가 터지는 확률")
		"lucky_often": return L("대박이 터지는 확률")
		"gazua": return L("가즈아에서 번 고구마 더")
		"rainbow": return L("랭킹 이름이 무지개 빛 (영원히)")
	return L("꺼 둔 동안 일하는 시간")


func _word_at(text: String, x: float, y: float, w: float, px: int, font: Font, color: Color, align: int = LEFT) -> Dictionary:
	return {"rect": Rect2(x, y, w, font.get_height(px)), "text": text, "font": font, "size": fit_size(font, text, px, w), "color": color, "align": align}


func _change_texts(now: String, next: String, x: float, y: float, px: int, right: bool, most: float) -> Array:
	if next == "":
		return [_word_at(now, x - most if right else x, y, most, px, BODY, GOLD.darkened(0.2), RIGHT if right else LEFT)]
	var parts = [now, "  →  ", next]
	var size = fit_size(BODY, "".join(parts), px, most)
	var widths = parts.map( func(s): return BODY.get_string_size(s, LEFT, -1, size).x)
	var at = x - (widths[0] + widths[1] + widths[2]) if right else x
	var colors = [Color(INK, 0.5), Color(INK, 0.35), INK]
	var out = []
	for i in range(3):
		out.append({"rect": Rect2(at, y + (px - size) * 0.5, widths[i] + 1.0, BODY.get_height(size)), "text": parts[i], "font": BODY, "size": size, "color": colors[i], "align": LEFT})
		at += widths[i]
	return out


func rebirth_texts() -> Array:
	if rebirth_ask: return rebirth_ask_texts()
	var out = []
	var p = rebirth_rect().position
	out.append(_word_at(L("환생"), p.x + 40.0, p.y + 26.0, 330.0, 50, JUA, INK))
	var got_line = L("받은 환생 포인트 %s · 모든 고구마 +%s%%") % [comma(seeds_all), num_text(T.SEED_BONUS * seeds_all * 100.0)]
	out.append(_word_at(got_line, p.x + 40.0, p.y + 92.0, 600.0, 24, BODY, Color(INK, 0.75)))
	out.append({"rect": rebirth_seeds_rect(), "text": comma(seeds), "font": JUA, "size": 40, "color": INK, "align": RIGHT})

	var b = rebirth_box().position
	out.append(_word_at(L("지금 환생하면") if can_rebirth() else L("환생하면"), b.x + 18.0, b.y + 8.0, 180.0, 21, BODY, Color(INK, 0.7)))
	out.append(_word_at("+%s" % comma(seeds_due()), b.x + 78.0, b.y + 40.0, 120.0, 48, JUA, INK))
	var bar = rebirth_bar_rect()
	var next = seed_mile_next()
	var need = L("Lv.%s 되면 덤 +%s") % [comma(next), comma(seed_mile_bonus(next))] if can_rebirth() else L("Lv.%s 되면 환생 · 지금 Lv.%s") % [comma(T.REBIRTH_LV), comma(lv)]
	if rebirth_done() and not can_rebirth(): need = L(REBIRTH_DONE_LINE) % comma(T.REBIRTH_MOST)
	out.append(_word_at(need, bar.position.x, bar.position.y - 32.0, bar.size.x, 21, BODY, GOLD.darkened(0.3) if can_rebirth() else LOCK_HINT, RIGHT))
	out.append({"rect": rebirth_go_rect().grow_individual(-12.0, -10.0, -12.0, -14.0), "text": L("환생"), "font": JUA, "size": 34, 
		"color": INK if can_rebirth() else Color(INK, 0.4), "align": CENTER})

	var ids = T.SEED_SHOP.keys()
	for i in range(ids.size()):
		var id: String = ids[i]
		var r = seed_row(i)
		var can = seed_ready(id)
		if seed_n(id) >= seed_most(id): out.append(_word_at(L("최대"), r.position.x + 70.0, r.position.y + 17.0, r.size.x - 82.0, 22, JUA, GOLD, RIGHT))
		else: out.append(_word_at(comma(seed_cost(id)), r.position.x + 70.0, r.position.y + 17.0, r.size.x - 82.0, 24, JUA, INK if can else Color(INK, 0.4), RIGHT).merged({"keep": true}))
		out.append(_word_at(L(T.SEED_SHOP[id].name), r.position.x + 6.0, r.position.y + 53.0, r.size.x - 12.0, 21, BODY, 
			INK if can or seed_n(id) >= seed_most(id) else Color(INK, 0.55), CENTER))

	var pick = seed_picked()
	var s = seed_info_rect().position
	var done = seed_n(pick) >= seed_most(pick)
	out.append(_word_at(L(T.SEED_SHOP[pick].name), s.x + 140.0, s.y + 10.0, 290.0, 32, JUA, INK))
	out.append(_word_at(seed_line(pick), s.x + 140.0, s.y + 50.0, 290.0, 22, BODY, Color(INK, 0.75)))
	out.append_array(_change_texts(seed_now(pick), "" if done else seed_amount(pick, seed_n(pick) + 1), s.x + 140.0, s.y + 80.0, 23, false, 290.0))
	var buy = seed_buy_rect()
	if done: out.append({"rect": buy.grow_individual(-12.0, -10.0, -12.0, -14.0), "text": L("최대"), "font": JUA, "size": 30, "color": GOLD, "align": CENTER})
	else:
		var price = comma(seed_cost(pick))
		out.append({"rect": Rect2(buy.position.x + 62.0, buy.position.y + 10.0, buy.size.x - 78.0, buy.size.y - 26.0), "text": price, "font": JUA, 
			"size": fit_size(JUA, price, 30, buy.size.x - 78.0, 0.55), "color": INK if seed_ready(pick) else Color(INK, 0.4), "align": CENTER})
	out.append({"rect": rebirth_close_rect().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out


func rebirth_ask_texts() -> Array:
	var a = rebirth_ask_rect()
	var p = a.position
	var sp = rebirth_ask_spots()
	var out = []
	out.append({"rect": Rect2(p.x + 30.0, p.y + 32.0, a.size.x - 60.0, 64.0), "text": L("환생할까요?"), "font": JUA, "size": 46, "color": INK, "align": CENTER})
	for pair in [[sp.now_chip, lv], [sp.first_chip, start_lv()]]:
		var chip = "Lv.%s" % comma(pair[1])
		out.append({"rect": rebirth_chip_rect(pair[0], chip), "text": chip, "font": JUA, "size": 22, "color": INK, "align": CENTER})
	var g: Rect2 = sp.gain
	var due = seeds_due()
	out.append(_word_at(L("받아요"), g.position.x + 20.0, g.position.y + 12.0, 200.0, 22, BODY, Color(INK, 0.7)))
	out.append(_word_at("+%s" % comma(due), g.position.x + 80.0, g.position.y + 44.0, 190.0, 44, JUA, INK))
	out.append(_word_at(L("모든 고구마"), g.end.x - 220.0, g.position.y + 12.0, 200.0, 22, BODY, Color(INK, 0.7), RIGHT))

	var pct_now = "+%s%%" % big_text(roundf(T.SEED_BONUS * seeds_all * 100.0))
	var pct_next = "+%s%%" % big_text(roundf(T.SEED_BONUS * mini(seeds_all + due, SEED_MOST) * 100.0))
	out.append_array(_change_texts(pct_now, pct_next, g.end.x - 20.0, g.position.y + 48.0, 28, true, 250.0))
	out.append(_word_at(L("초기화"), p.x + 32.0, p.y + 440.0, 90.0, 22, BODY, WARN))
	for d in sp.lose:
		out.append({"rect": d[1], "text": d[2], "font": BODY, "size": d[4], "color": INK, "align": LEFT})
		if d[3] == "lv": out.append({"rect": d[0], "text": "Lv", "font": JUA, "size": 20, "color": INK, "align": CENTER})
	var keep = L(REBIRTH_DONE_KEEP) % comma(T.REBIRTH_MOST) if rebirth_done() else L(REBIRTH_KEEP)
	out.append(_word_at(keep, p.x + 30.0, p.y + 488.0, a.size.x - 60.0, 22, BODY, GOLD.darkened(0.3) if rebirth_done() else Color(INK, 0.65), CENTER))
	out.append({"rect": rebirth_yes_rect().grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("환생"), "font": JUA, "size": 34, "color": WARN, "align": CENTER})
	out.append({"rect": rebirth_no_rect().grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("취소"), "font": JUA, "size": 34, "color": INK, "align": CENTER})
	return out


func _do_rebirth() -> void :
	var got = seeds_due()
	rebirth_ask = false
	if not rebirth(): return
	rebirth_open = false
	look_pop = 1.0
	hop_age = 0.0
	_squish(-0.6)
	_glitter(title_luppya_spot(), 30, ["ffd75e", "9be37a", "fff3c4"])
	_aura_reborn()
	sound.play("level", 1.0, -2.0)
	_buzz(60)
	tip = {"text": L(REBIRTH_TIP) % comma(got), "age": 0.0}


func _draw_seed_icon(at: Vector2, tall: float, a: float = 1.0) -> void :
	var star: Texture2D = art.rebirth_star
	var wide = tall * star.get_width() / star.get_height()
	draw_texture_rect(star, Rect2(at.x - wide * 0.5, at.y - tall * 0.5, wide, tall), false, Color(1.0, 1.0, 1.0, a))



const SEED_AUG_ICONS = {"luck": "luck", "fever_x": "feverish", "fever_t": "area_time", "lucky_x": "jackpot", "tap": "finger", "auto": "beat", "rare": "gold", 
	"meteor": "star", "start_lv": "strong", "ad_fever": "fireworks", "crew_x": "scare", "feed_sale": "replant", "boost_sale": "artisan", "rare_t": "starlit", 
	"fever_often": "king", "lucky_often": "midas", "gazua": "spud"}
func _draw_seed_shop_icon(id: String, box: Rect2, a: float = 1.0) -> void :
	var tint = Color(1.0, 1.0, 1.0, a)
	if SEED_AUG_ICONS.has(id):
		_draw_fit_tint(art["aug_" + SEED_AUG_ICONS[id]], box, tint)
		return
	match id:
		"start": _draw_fit_tint(art.potato, box.grow( - box.size.x * 0.06), tint)
		"crew":
			var mate = T.FRIENDS.pick
			var pic: Texture2D = art[mate.art]
			var k = minf(box.size.x / pic.get_width(), box.size.y / pic.get_height()) * 0.86
			var r = Rect2(box.get_center() - Vector2(pic.get_width(), pic.get_height()) * k * 0.5, Vector2(pic.get_width(), pic.get_height()) * k)

			_draw_edge(mate.art, r, Color(Color(mate.get("edge", mate.color)), 1.0 - pow(1.0 - a, 1.0 / 12.0) if a < 1.0 else 1.0))
			draw_texture_rect(pic, r, false, tint)
		"seed_more": _draw_seed_icon(box.get_center(), box.size.y * 0.95, a)
		"revive": _draw_fit_tint(art.ad_thumbs, box, tint)
		"cling_quick": _draw_fit_tint(art.cling_king, box.grow( - box.size.x * 0.06), tint)
		"rainbow": _draw_rainbow_band(box, a)
		_: _draw_fit_tint(art.lupa_sleep, box, tint)


const RAINBOW_BANDS = ["e98a8a", "efb27a", "ecd77e", "93cf8f", "8db8e3", "b39be0"]
func _draw_rainbow_band(box: Rect2, a: float = 1.0) -> void :
	var r = minf(box.size.x * 0.5, box.size.y * 0.8) * 0.92
	var c = Vector2(box.get_center().x, box.get_center().y + r * 0.45)
	var w = r * 0.62 / RAINBOW_BANDS.size()
	for i in range(RAINBOW_BANDS.size()):
		draw_arc(c, r - w * (i + 0.5), PI, TAU, 40, Color(Color(RAINBOW_BANDS[i]), a), w + 0.6, true)



func _draw_rebirth_back() -> void :
	_dim()
	if rebirth_ask:
		draw_style_box(boxes.popup, rebirth_ask_rect())
		_draw_rebirth_ask()
		return
	draw_style_box(boxes.popup, rebirth_rect())
	var top = rebirth_seeds_rect()
	_draw_seed_icon(Vector2(top.end.x - JUA.get_string_size(comma(seeds), LEFT, -1, 40).x - 34.0, top.get_center().y), 50.0)
	var b = rebirth_box()
	_draw_soft(b, SOFT_GOLD if can_rebirth() else SOFT_TILE, 18)
	_draw_seed_icon(b.position + Vector2(44.0, 68.0), 54.0)
	_draw_bar(rebirth_bar_rect(), rebirth_bar_k())
	var ids = T.SEED_SHOP.keys()
	var pick = seed_picked()
	for i in range(ids.size()):
		var id: String = ids[i]
		var r = seed_row(i)
		var done = seed_n(id) >= seed_most(id)
		var can = seed_ready(id)
		if id == pick: _draw_soft(r, PAPER, 14, 3, GOLD)
		else: _draw_soft(r, SOFT_GOLD if can else SOFT_TILE, 14)
		var a = 1.0 if can or done else 0.55
		_draw_seed_shop_icon(id, Rect2(r.position.x + 12.0, r.position.y + 5.0, 52.0, 48.0), a)
		if not done:
			var w = JUA.get_string_size(comma(seed_cost(id)), LEFT, -1, fit_size(JUA, comma(seed_cost(id)), 24, r.size.x - 82.0)).x
			_draw_seed_icon(Vector2(r.end.x - 12.0 - w - 18.0, r.position.y + 30.0), 28.0, a)
		_draw_pips(Vector2(r.get_center().x, r.position.y + 87.0), seed_n(id), seed_most(id), 10.0, 8.0, 3.0)
	var s = seed_info_rect()
	_draw_soft(s, PAPER, 18, 3, GOLD)
	_draw_soft(seed_pic(), SOFT_TILE, 14)
	_draw_seed_shop_icon(pick, seed_pic().grow(-12.0))
	_draw_pips(Vector2(s.position.x + 140.0, s.position.y + 114.0), seed_n(pick), seed_most(pick), 24.0, 10.0, 5.0, false)


func _draw_rebirth_ask() -> void :
	var sp = rebirth_ask_spots()
	_draw_fit(look_art(my_look()), sp.now)
	_draw_fit(look_art(my_look(start_lv())), sp.first)
	boxes.pill.bg_color = PAPER
	boxes.pill.border_color = Color(GOLD, 0.8)
	for pair in [[sp.now_chip, lv], [sp.first_chip, start_lv()]]: draw_style_box(boxes.pill, rebirth_chip_rect(pair[0], "Lv.%s" % comma(pair[1])))
	boxes.pill.border_color = GOLD

	var c: Vector2 = sp.arrow
	var h = 60.0 * 0.34
	draw_colored_polygon(PackedVector2Array([c + Vector2(-30.0, - h * 0.35), c + Vector2(6.0, - h * 0.35), c + Vector2(6.0, - h), c + Vector2(30.0, 0.0), 
		c + Vector2(6.0, h), c + Vector2(6.0, h * 0.35), c + Vector2(-30.0, h * 0.35)]), Color(INK, 0.35))
	_draw_soft(sp.gain, SOFT_GOLD, 16)
	_draw_seed_icon(sp.gain.position + Vector2(48.0, 70.0), 48.0)
	for d in sp.lose:
		_draw_soft(d[0], Color(WARN, 0.08), 10)
		match d[3]:
			"food": _draw_food_icon(d[0].get_center(), 30.0)
			"crew": _draw_fit(art[T.FRIENDS.pick.art], d[0].grow(-4.0))
			"boost": _draw_fit(art.aug_power, d[0].grow(-5.0))


func _draw_rebirth_front() -> void :
	if rebirth_ask: return
	var pick = seed_picked()
	if seed_n(pick) >= seed_most(pick): return
	var buy = seed_buy_rect()
	_press_base(buy.get_center())
	_draw_seed_icon(Vector2(buy.position.x + 40.0, buy.get_center().y - 3.0), 42.0)
	_base(win_base)




const BIG_UNITS = [["만", 10000.0], ["억", 100000000.0], ["조", 1000000000000.0], ["경", 1e+16], ["해", 1e+20], ["자", 1e+24], ["양", 1e+28], ["구", 1e+32], ["간", 1e+36], ["정", 1e+40], 
	["재", 1e+44], ["극", 1e+48], ["항하사", 1e+52], ["아승기", 1e+56], ["나유타", 1e+60]]
const BIG_EPS: = 1e-12

static func L(s: String) -> String:
	return Lang.L(s)
const BIG_TOP: = 1e+64
static func big_text(n: float) -> String:
	if is_nan(n): return "0"
	if n < 100000.0: return comma(int(n))

	var units: Array = Lang.units()
	if n < 9e+15:
		var whole: = int(n)
		for i in range(units.size() - 1, -1, -1):
			if units[i][1] > 1000000000000.0: continue
			var unit: = int(units[i][1])
			if whole < unit: continue
			var tenths: int = whole * 10 / unit
			if tenths >= 1000: return comma(whole / unit) + units[i][0]
			return _tenths_text(tenths) + units[i][0]
	if n < BIG_TOP:
		for i in range(units.size() - 1, -1, -1):
			var unit: float = units[i][1]
			if n < unit: continue
			var q = minf(n / unit * (1.0 + BIG_EPS), 9999.0)
			if q >= 100.0: return comma(int(q)) + units[i][0]
			return _tenths_text(int(q * 10.0)) + units[i][0]

	var e = int(floorf(log(n) / log(10.0)))
	var tenths = int(n / pow(10.0, e - 1) * (1.0 + BIG_EPS))
	if tenths >= 100:
		e += 1
		tenths = int(n / pow(10.0, e - 1) * (1.0 + BIG_EPS))
	elif tenths < 10:
		e -= 1
		tenths = int(n / pow(10.0, e - 1) * (1.0 + BIG_EPS))
	return _tenths_text(clampi(tenths, 10, 99)) + "e%d" % e



static func fit_size(font: Font, text: String, size: int, width: float, least: float = 0.7) -> int:
	var wide = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	if wide <= width: return size
	var low = maxi(1, int(ceilf(size * least)))
	var s = clampi(int(floorf(size * width / wide)), low, size)
	while s > low and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x > width: s -= 1
	return s


static func _tenths_text(tenths: int) -> String:
	return "%d" % (tenths / 10) if tenths % 10 == 0 else "%d.%d" % [tenths / 10, tenths % 10]


func _jar_open() -> void :
	mini_pause = false

	var from_page = games_shown()
	jar_from = game_scene_rect().get_center() if from_page else title_luppya_spot()
	jar_from_long = 170.0 if from_page else 300.0
	games_open = false
	game_info_open = false
	jar = Jar.new(jar_rect(), maxi(0, T.JAR_LADDER.find("lupa_basic")), seed_value)
	jar_in = 0.0
	jar_aim = null
	jar_prev = jar_best
	jar_paid = 0
	jar_kings_paid = 0
	jar_got = 0
	jar_flash = {}
	jar_trails = []
	jar_flies = []

	jar_zoom = 1.0
	jar_look = Vector2(0.5, 0.5)
	_picnic_start()
	_drop_drags()
	_glitter(jar_from, 16, ["ffd27a", "ff9ec4"])
	pass_at = pass_points
	pass_best_got = false
	_mini_log_start("합쳐라")
	sound.play("jackpot", 1.3, -6.0)



func _jar_close() -> void :
	_jar_record()
	var midway = jar != null and jar.end < 0.0
	_jar_pay()
	if midway: _save_mini_log("그만둠")
	picnic_on = false
	if midway and jar_got > 0: tip = {"text": JAR_TIP % big_text(jar_got), "age": 0.0}
	jar = null
	jar_aim = null
	jar_fingers.clear()
	jar_pinch = {}
	screen_guard = 0.3
	_back_to_game(1)







var mini_pause: = false


func mini_live() -> bool:
	if jar_on(): return jar.end < 0.0
	if tower_on(): return tower.end < 0.0
	if dig_on(): return dig.end < 0.0
	if cling_on(): return cling.end < 0.0
	if whack_on(): return whack.end < 0.0
	return false

func mini_paused() -> bool:
	return mini_pause and mini_live()

func _mini_pause_open() -> void :
	if not mini_live(): return
	mini_pause = true
	_drop_drags()
	screen_guard = 0.3
	_mini_write()

func _mini_pause_close() -> void :
	mini_pause = false
	mini_parked_back = false

	if dig_on() and dig != null: dig.hold()
	screen_guard = 0.2


func mini_due() -> float:
	if jar_on(): return jar_got + unit_value(maxi(0, jar_units() - jar_paid), T.MINI_FOOD_CUT)
	if tower_on(): return tower_got + unit_value(maxi(0, tower_units() - tower_paid), T.MINI_FOOD_CUT)
	if dig_on(): return dig_got + unit_value(maxi(0, dig_units() - dig_paid), T.MINI_FOOD_CUT)
	if cling_on(): return cling_got + unit_value(maxi(0, cling_units() - cling_paid), T.CLING_FOOD_CUT)
	if whack_on(): return whack_got + unit_value(maxi(0, whack_units() - whack_paid), T.MINI_FOOD_CUT)
	return 0.0


func _mini_quit() -> void :
	if not mini_live(): return
	mini_pause = false
	mini_parked_back = false
	_drop_drags()
	if jar_on():
		jar.quit()
		jar_aim = null
		jar_flash = {}
		_jar_record()
		_jar_pay()
	elif tower_on():
		tower.quit()
		_tower_record()
		_tower_pay()
	elif dig_on():
		dig.quit()
		dig.news.clear()
		dig_view = {}
		dig_ad = {}
		_dig_record()
		_dig_pay()
	elif cling_on():
		cling.quit()
		cling.news.clear()
		cling_view = {}
		cling_ad = {}
		_cling_record()
		_cling_pay()
	elif whack_on():
		whack.finish()
		_whack_record()
		_whack_pay()
		whack_settled = true
	_save_mini_log("그만둠")
	screen_guard = 0.3



func _mini_main() -> void :
	mini_pause = false
	mini_parked_back = false
	var id = mini_game_id()
	if mini_live() and _mini_write(mini_park_path(id)):
		_mini_park_close()
		tip = {"text": L(MINI_PARK_TIP), "age": 0.0}
		_close_games()
		return
	if jar_on(): _jar_close()
	elif tower_on(): _tower_close()
	elif dig_on(): _dig_close()
	elif cling_on(): _cling_close()
	_close_games()


func _mini_park_close() -> void :
	_drop_drags()
	picnic_on = false
	if jar_on():
		jar = null
		jar_aim = null
		jar_fingers.clear()
		jar_pinch = {}
		jar_flash = {}
	elif tower_on():
		tower = null
		tower_cam = 0.0
		tower_pics = {}
		tower_ad = {}
		tower_look = {}
	elif dig_on():
		dig = null
		dig_pops = []
		dig_bits = []
		dig_ad = {}
		dig_view = {}
		dig_flies = []
	elif cling_on():
		cling = null
		cling_flash = {}
		cling_pops = []
		cling_falls = []
		cling_ad = {}
		cling_view = {}
	screen_guard = 0.3

const MINI_QUIT_HEAD = "그만했어요!"
const MINI_PAUSE_DUE = "지금 그만하면 고구마 +%s"
const MINI_PAUSE_NONE = "아직 받을 고구마가 없어요"
const MINI_PAUSE_WORDS = {"pause_go": "이어하기", "pause_quit": "그만하기", "pause_main": "메인으로"}

func mini_pause_rect() -> Rect2:
	var size = Vector2(520.0, 560.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)

func mini_pause_buttons() -> Array:
	var p = mini_pause_rect()
	var x = p.position.x + 70.0
	var w = p.size.x - 140.0
	return [{"id": "pause_go", "rect": Rect2(x, p.position.y + 196.0, w, 88.0), "frame": "button_primary"}, 
		{"id": "pause_quit", "rect": Rect2(x, p.position.y + 300.0, w, 88.0), "frame": "button"}, 
		{"id": "pause_main", "rect": Rect2(x, p.position.y + 404.0, w, 88.0), "frame": "button"}]

func mini_pause_texts() -> Array:
	var p = mini_pause_rect()
	var due = mini_due()
	var line = L(MINI_PAUSE_DUE) % big_text(due) if due > 0.0 else L(MINI_PAUSE_NONE)
	var head = L(MINI_PARK_HEAD) if mini_parked_back else L("멈춤")
	var out = [{"rect": Rect2(p.position.x + 30.0, p.position.y + 44.0, p.size.x - 60.0, 70.0), "text": head, "font": JUA, "size": fit_size(JUA, head, 56, p.size.x - 60.0), "color": INK, "align": CENTER}, 
		{"rect": Rect2(p.position.x + 30.0, p.position.y + 126.0, p.size.x - 60.0, 44.0), "text": line, "font": BODY, "size": fit_size(BODY, line, 28, p.size.x - 60.0), 
			"color": Color(INK, 0.8), "align": CENTER}]
	for b in mini_pause_buttons():
		out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L(MINI_PAUSE_WORDS[b.id]), "font": JUA, "size": 38, "color": INK, "align": CENTER})
	return out


func mini_pause_button() -> Dictionary:
	return {"id": "mini_pause", "rect": Rect2(col_x() + T.COLUMN_W - 190.0, T.HUD_TOP, 170.0, 74.0), "frame": "button"}


func _back_to_game(i: int) -> void :
	mini_pause = false
	_open_games()
	if game_page != i:
		game_page = i
		_save_options()
	_rank_ask_once()


func _mini_again() -> void :
	if jar != null:
		_jar_close()
		_jar_open()
	elif tower != null:
		_tower_close()
		_tower_open()
	elif dig != null:
		_dig_close()
		_dig_open()
	elif cling != null:
		_cling_close()
		_cling_open()
	elif whack != null:
		_whack_close()
		_whack_open()


func _jar_step(delta: float) -> void :
	look_pop = maxf(0.0, look_pop - delta * 1.5)
	if jar == null: return
	jar_in += delta
	jar.place(jar_rect())
	if not jar_flash.is_empty():
		jar_flash.age += delta
		if jar_flash.age >= T.JAR_FLASH_TIME: jar_flash = {}
	for t in jar_trails: t.age += delta
	jar_trails = jar_trails.filter( func(t): return t.age < JAR_TRAIL_TIME)
	for f in jar_flies: f.age += delta
	jar_flies = jar_flies.filter( func(f): return f.age < JAR_FLY_TIME)

	if pc and mouse_in and jar_aim == null and jar.end < 0.0 and not jar_picking(): jar.aim(jar_world(mouse_at).x)

	if jar.end >= 0.0 and jar_zoom > 1.0:
		var v = jar_view()
		_jar_set_cam(move_toward(jar_zoom, 1.0, delta * T.JAR_ZOOM_BACK), v.position + jar_look * v.size)
	var end_before = jar.end
	var playing_before = end_before < 0.0
	if playing_before and not jar_picking() and not mini_log.is_empty(): mini_log["시간"] = float(mini_log["시간"]) + delta
	jar.step(delta)
	for e in jar.made:

		var k = float(e.tier) / Jar.king()

		if e.has("from"):
			jar_trails.append({"a": e.from, "b": e.at, "age": 0.0})
			_jar_glitter(e.from, 6, ["9fd8ff", "fff3c4"])
		if e.get("gone", false):
			_jar_glitter(e.at, 30, ["ffd75e", "ff9ec4", "9fd8ff", "fff3c4"])
			sound.play("jackpot", 1.0, -2.0)
			_buzz(90)
			if playing_before: jar_flash = {"text": JAR_BASKET_POP_FLASH % T.JAR_BASKET_POP, "age": 0.0}
			continue
		_jar_glitter(e.at, 6 + e.tier, ["ffd27a", "ff9ec4", "9fd8ff"])
		sound.play("sy_pop", 1.35 - 0.5 * k, -4.0 + 4.0 * k)
		if e.tier >= 5: _buzz(20 + e.tier * 4)
		if e.tier == Jar.king() and playing_before:
			_jar_glitter(e.at, 24, ["ffd75e", "ff9ec4", "9fd8ff"])
			sound.play("jackpot", 1.2, -2.0)
			jar_flash = {"text": "왕 루뺘 완성!" if jar.kings < 2 else "왕 루뺘 완성! ×%d" % jar.kings, "age": 0.0}
		elif e.tier == Jar.top() and playing_before:

			_jar_glitter(e.at, 34, ["ffd75e", "ff9ec4", "9fd8ff", "fff3c4"])
			sound.play("jackpot", 1.05, -1.0)
			jar_flash = {"text": "바구니 루뺘 완성!" if jar.baskets < 2 else "바구니 루뺘 완성! ×%d" % jar.baskets, "sub": JAR_BASKET_SUB % T.JAR_POINTS[Jar.top()], 
				"age": 0.0}
		elif e.get("by", "") == "fish" and playing_before: jar_flash = {"text": JAR_FISH_FLASH, "age": 0.0}
	jar.made.clear()
	for e in jar.news:
		if e.kind == "bomb":

			rings.append({"p": jar_screen(e.at), "age": 0.0, "r": T.JAR_BOMB_REACH * jar_zoom, "hit": true, "wide": true, "burst": true})
			_jar_glitter(e.at, 14, ["ffb37a", "ffd27a"])
			for at in e.spots: _jar_glitter(at, 5, ["ffb37a", "fff3c4"])
			sound.play("crit", 1.0, -3.0)
			_buzz(60)
			if playing_before:
				jar_flash = {"text": "펑! 작은 루뺘 %d마리" % e.count if e.count > 0 else "펑!", "age": 0.0}
				if e.points > 0: jar_flash["sub"] = "+%s점" % comma(e.points)
		elif e.kind == "sweep":
			for at in e.spots: _jar_glitter(at, 5, ["ffb37a", "fff3c4"])
			sound.play("crit", 1.2, -5.0)
		elif e.kind == "step":

			sound.play("paid", 1.3, -3.0)
			_glitter(Vector2(col_x() + 360.0, T.HUD_TOP + 30.0), 16, ["ffd75e", "fff3c4", "9fd8ff"])
			jar_flash = {"text": JAR_STEP_FLASH % comma(e.score), "sub": JAR_STEP_SUB % big_text(unit_value(e.units, T.MINI_FOOD_CUT)), "age": 0.0}
		elif e.kind == "rain":
			_jar_glitter(e.at, 4, ["9fd8ff", "fff3c4"])
			sound.play("sy_pop", 1.6, -10.0)
		elif e.kind == "fizz":

			_jar_glitter(e.at, 5, ["9fd8ff", "fff3c4"])
			sound.play("sy_pop", 0.8, -10.0)
		elif e.kind == "grow":

			_jar_glitter(e.at, 8, ["ffd75e", "fff3c4", "ff9ec4"])
			sound.play("sy_pop", 1.0, -5.0)
			if playing_before and (jar_flash.is_empty() or jar_flash.text == JAR_GROW_FLASH): jar_flash = {"text": JAR_GROW_FLASH, "age": 0.0}
		elif e.kind == "roro":

			_jar_glitter(e.at, 10, ["b6f0a0", "fff3c4"])
			sound.play("sy_pop", 0.9, -4.0)
			if playing_before: jar_flash = {"text": JAR_RORO_FLASH % e.count if e.count > 0 else JAR_RORO_NONE, "age": 0.0}
		elif e.kind == "roro_off":
			jar_flies.append({"at": e.at, "age": 0.0})
			_jar_glitter(e.at, 6, ["b6f0a0", "fff3c4"])
			sound.play("sy_pop", 1.5, -8.0)
		elif e.kind == "potato_end":

			_jar_glitter(e.at, 12, ["ffd75e", "fff3c4"])
			sound.play("sy_pop", 0.7, -6.0)
		elif e.kind == "help":

			jar_trails.append({"a": e.at, "b": Vector2(jar.hand_x, jar.hand_y()), "age": 0.0})
			_jar_glitter(e.at, 10, ["ff9ec4", "fff3c4"])
			if playing_before: jar_flash = {"text": JAR_HELP_FLASH, "age": 0.0}
		elif e.kind == "offer":

			screen_guard = T.AUG_GUARD
			_drop_drags()
			sound.play("prey", 0.9)
		elif e.kind == "card":
			sound.play("sy_pop", 1.2, -4.0)
			jar_flash = {"text": T.JAR_CARDS[e.id].name + "!", "age": 0.0}
	jar.news.clear()
	if jar.end >= 0.0:
		_mini_result_fx(end_before, jar.end, delta, jar_got, end_last_spot(jar_end_rect(), jar_end_lines()), jar_beat(true))
	if playing_before and jar.end >= 0.0:
		jar_aim = null
		jar_flash = {}
		_jar_record()
		_jar_pay()
		_save_mini_log("넘침")
		sound.play("lose", 1.0, -8.0)

const JAR_TIP = "합쳐라! 루뺘! 보상 고구마 +%s"
const JAR_STEP_FLASH = "%s점 고비!"
const JAR_STEP_SUB = "덤 +%s · 루뺘 소나기!"

const JAR_TAGS = {"bomb": "펑 루뺘 · 닿으면 둘레 작은 루뺘가 펑", "fish": "낚시 루뺘 · 닿은 루뺘로 변해요 · 잘자 루뺘까지", 
	"potato": "고구마 · 닿은 작은 루뺘가 5단계로 · 13초", "help": "따봉 루뺘 · 고른 루뺘를 손으로 데려와요", 
	"roro": "플로로 · 닿은 자리 둘레 루뺘를 들어 그 자리에 내려놔요"}
const JAR_HELP_GUIDE = "옮길 루뺘를 눌러 골라요"
const JAR_HELP_BUTTON = "도와줘 루뺘!"

const JAR_FISH_FLASH = "변신해서 합쳤어요!"
const JAR_GROW_FLASH = "고구마 냠! 쑥 컸어요"
const JAR_HELP_FLASH = "따봉! 손으로 데려왔어요"
const JAR_RORO_FLASH = "플로로가 %d마리 번쩍!"
const JAR_RORO_NONE = "플로로가 그냥 날아갔어요"
const JAR_BASKET_SUB = "왕 둘이 합쳐져 +%d점"
const JAR_BASKET_POP_FLASH = "바구니 둘이 펑! +%d점"
const JAR_NEXT_STEP = "다음 고비 %s점"


func jar_units() -> int:
	if jar == null: return 0
	return jar.units()


func _jar_pay() -> void :
	if jar == null: return

	var best = jar.end >= 0.0 and _pass_best(jar_beat())
	var due = jar_units() - jar_paid
	if due <= 0:
		if best: _save_progress()
		return
	jar_paid += due
	_pass_add(due)
	jar_got = minf(jar_got + _give(due, T.MINI_FOOD_CUT), FOOD_MOST)
	_save_progress()



func _jar_record() -> void :
	if jar == null: return

	if jar.score >= 1: rank.offer("jar", {"score": jar.score, "kings": jar.kings, "time": mini_seconds()})
	var kings_new = jar.kings - jar_kings_paid
	if jar.score <= jar_best and kings_new <= 0: return
	jar_best = maxi(jar_best, jar.score)
	if kings_new > 0:
		jar_kings = mini(jar_kings + kings_new, 999999999)
		jar_kings_paid = jar.kings
	_save_progress()


func jar_beat(include_first: bool = false) -> bool:
	return jar != null and (include_first or jar_prev > 0) and jar.score > jar_prev


func jar_rect() -> Rect2:
	var bottom = ground_y() + 30.0
	return Rect2(col_x() + (T.COLUMN_W - T.JAR_W) * 0.5, bottom - T.JAR_H, T.JAR_W, T.JAR_H)

func jar_on() -> bool:
	return title and jar != null



func jar_view() -> Rect2:
	var r = jar_rect()
	var top = r.position.y - T.JAR_HAND - JAR_VIEW_HEAD
	return Rect2(col_x(), top, T.COLUMN_W, r.end.y + JAR_VIEW_FOOT - top)

const JAR_VIEW_HEAD: = 90.0
const JAR_VIEW_FOOT: = 16.0

func jar_zoomed() -> bool:
	return jar != null and jar_zoom > 1.001


func jar_can_zoom() -> bool:
	return jar_on() and jar_in >= T.JAR_IN and jar.end < 0.0 and not jar_picking() and rank_board == "" and not settings_open and not mini_paused()


func jar_cam() -> Transform2D:
	var v = jar_view()
	var f = v.position + jar_look * v.size
	return Transform2D(0.0, Vector2(jar_zoom, jar_zoom), 0.0, v.get_center() - f * jar_zoom)

func jar_screen(w: Vector2) -> Vector2:
	return jar_cam() * w

func jar_world(s: Vector2) -> Vector2:
	return jar_cam().affine_inverse() * s


func _jar_set_cam(z: float, f: Vector2) -> void :
	var v = jar_view()
	jar_zoom = clampf(z, 1.0, T.JAR_ZOOM_MOST)
	var half = v.size * 0.5 / jar_zoom
	f = Vector2(clampf(f.x, v.position.x + half.x, v.end.x - half.x), clampf(f.y, v.position.y + half.y, v.end.y - half.y))
	jar_look = (f - v.position) / v.size


func _jar_zoom_at(s: Vector2, z: float) -> void :
	var v = jar_view()
	s = s.clamp(v.position, v.end)
	var w = jar_world(s)
	var to = clampf(z, 1.0, T.JAR_ZOOM_MOST)
	_jar_set_cam(to, w - (s - v.get_center()) / to)


func _jar_pinch_start(a: int, b: int) -> void :
	if jar_aim != null:
		jar_aim = null
		jar.help_lift()
	var pa: Vector2 = jar_fingers[a]
	var pb: Vector2 = jar_fingers[b]
	var mid = (pa + pb) * 0.5
	jar_pinch = {"a": a, "b": b, "m": mid, "d": maxf(1.0, pa.distance_to(pb)), "z": jar_zoom, "w": jar_world(mid)}


func _jar_pinch_move() -> void :
	if not jar_can_zoom(): return
	var pa: Vector2 = jar_fingers[jar_pinch.a]
	var pb: Vector2 = jar_fingers[jar_pinch.b]
	var z = clampf(jar_pinch.z * maxf(1.0, pa.distance_to(pb)) / jar_pinch.d, 1.0, T.JAR_ZOOM_MOST)
	_jar_set_cam(z, jar_pinch.w - ((pa + pb) * 0.5 - jar_view().get_center()) / z)


func _jar_glitter(w: Vector2, n: int, colors: Array) -> void :
	var s = jar_screen(w)
	if jar_zoomed() and not jar_view().has_point(s): return
	_glitter(s, n, colors)







const MINI_SAVE_EVERY: = 30.0
const MINI_SAVE_VERSION: = 1
const MINI_GAMES = ["jar", "tower", "dig", "cling", "whack"]

const MINI_SAVE_KEEP = {
	"jar": ["jar_prev", "jar_paid", "jar_kings_paid", "jar_got", "jar_zoom", "jar_look"], 
	"tower": ["tower_cam", "tower_prev", "tower_paid", "tower_got", "tower_ad", "tower_ad_wait"], 
	"dig": ["dig_prev", "dig_prev_deep", "dig_paid", "dig_got", "dig_ad", "dig_ad_wait", "dig_view", "dig_lean", "dig_roro_now"], 
	"cling": ["cling_quick_new", "cling_prev", "cling_prev_top", "cling_paid", "cling_got", "cling_ad", "cling_ad_wait", "cling_view", "cling_bit"], 
	"whack": ["whack_prev", "whack_best", "whack_gold", "whack_paid", "whack_got", "whack_diff"]}
const MINI_SAVE_BOTH = ["mini_log", "pass_at", "pass_best_got", "picnic_on"]



const CATCH_SAVE_KEEP = ["star_bonus", "credited", "fed", "pass_run", "pass_at", "pass_best_got", "earned", "opened_now", "buys", "cart", "market_open", 
	"cart_waves", "endless_shards", "star_now", "shard_clock", "endless_caught", "shard_pop", "banners", "introduced", "debuts", "meet", "meet_due", 
	"meet_age", "breath_left", "endless_from", "zest_seen", "stolen", "found", "buddy_pop", "potato_left", "fertile_left", "hops", "pops", 
	"sweep_left", "zaps", "item_left", "bread_left", "sneak_left", "signals", "friends", "friend_left", "friend_pop", "hard_charge", "cheering", 
	"lost", "augs", "buddy_left", "offer", "wave_picks", "picks_queued", "rerolls", "offer_tier", "wave_lost", "run_lost", "perfect_gain", 
	"fever", "fever_need", "fever_left", "fever_pop", "luck_got", "spawned", "luppyas", "stars", "star_left", "area_left", "area_pop", "rings", 
	"floats", "bits", "sparks", "slots", "candy", "shown", "caught", "combo", "best_combo", "combo_left", "combo_pop", "counter_pop", "clock", 
	"spawn_left", "endless", "wave_seen", "banner", "kings", "kings_caught", "boss_next", "boss_turns", "king_cards", "chief_slot", "chiefs", 
	"chiefs_caught", "group", "new_best", "event", "event_at", "last_event", "drops", "drop_left", "sprouts", "ads", "ad_left", "ad_queue", 
	"ad_bursts", "ad_next", "pests", "pest_next", "last_pest", "bin_k", "cart_next", "log_next", "run_log", "picnic_on", "spicy_pick"]
const MINI_RESUME_HEAD = "하던 판이 있어요"
const MINI_RESUME_LINE2 = "그만하면 그때까지 받은 만큼 보상"
const MINI_RESUME_WORDS = {"resume_go": "이어하기", "resume_quit": "그만하기"}

var mini_save_left: = MINI_SAVE_EVERY
var mini_saved: = false

var mini_resume: = {}


func mini_save_path() -> String:
	return "" if progress_path == "" else progress_path.get_basename() + "_mini.save"


func music_track() -> String:
	return "game" if not title or mini_game_id() != "" or gazua_on() else "menu"


func mini_game_id() -> String:
	for id in MINI_GAMES:
		if get(id) != null: return id
	return ""


func catch_live() -> bool:
	return on_board() and over_wait < 0.0 and clear_wait < 0.0 and sound != null


func save_game_id() -> String:
	if mini_live(): return mini_game_id()
	return "catch" if catch_live() else ""


const CATCH_BAD = {"catch_bad": true}
static func catch_pack(v):
	if v is Resource and v.resource_path != "": return {"res": v.resource_path}
	if v is Object or v is Callable: return CATCH_BAD
	if v is Array:
		var out = []
		for x in v:
			var p = catch_pack(x)
			if p is Dictionary and p == CATCH_BAD: return CATCH_BAD
			out.append(p)
		return out
	if v is Dictionary:
		var out = {}
		for k in v:
			var p = catch_pack(v[k])
			if (p is Dictionary and p == CATCH_BAD) or k is Object: return CATCH_BAD
			out[k] = p
		return out
	return v


static func catch_unpack(v):
	if v is Dictionary and v.size() == 1 and v.get("res") is String:
		return load(v.res) if ResourceLoader.exists(v.res) else null
	if v is Array: return v.map( func(x): return catch_unpack(x))
	if v is Dictionary:
		var out = {}
		for k in v: out[k] = catch_unpack(v[k])
		return out
	return v


func catch_snap() -> Dictionary:
	var out = {"over": over, "cleared": cleared}
	for name in CATCH_SAVE_KEEP:
		var p = catch_pack(get(name))
		if p is Dictionary and p == CATCH_BAD: continue
		out[name] = p
	for id in ["rng", "luck_rng"]:
		var r: RandomNumberGenerator = get(id)
		out[id] = {"rng_seed": r.seed, "rng_state": r.state}
	return out



static func mini_snap(game: Object) -> Dictionary:
	var out = {}
	for p in game.get_property_list():
		if not (p.usage & PROPERTY_USAGE_SCRIPT_VARIABLE): continue
		var v = game.get(p.name)
		if v is RandomNumberGenerator: out[p.name] = {"rng_seed": v.seed, "rng_state": v.state}
		elif v is Object or v is Callable: continue
		elif v is Array or v is Dictionary: out[p.name] = v.duplicate(true)
		else: out[p.name] = v
	return out


static func mini_take(game: Object, snap: Dictionary) -> void :
	for p in game.get_property_list():
		if not (p.usage & PROPERTY_USAGE_SCRIPT_VARIABLE) or not snap.has(p.name): continue
		var now = game.get(p.name)
		var v = snap[p.name]
		if now is RandomNumberGenerator:
			if v is Dictionary and v.get("rng_seed") is int and v.get("rng_state") is int:
				now.seed = v.rng_seed
				now.state = v.rng_state
			continue
		if now is Object or now is Callable or v is Object: continue
		if p.type != TYPE_NIL and typeof(v) != p.type: continue
		game.set(p.name, v.duplicate(true) if v is Array or v is Dictionary else v)


func _mini_write(to: = "") -> bool:
	mini_save_left = MINI_SAVE_EVERY
	var path = mini_save_path() if to == "" else to
	var id = save_game_id()
	if path == "" or id == "": return false
	var keep = {}
	if id != "catch":
		for name in MINI_SAVE_KEEP[id] + MINI_SAVE_BOTH:
			var v = get(name)
			keep[name] = v.duplicate(true) if v is Array or v is Dictionary else v
	var file = FileAccess.open(path + ".tmp", FileAccess.WRITE)
	if file == null: return false
	file.store_var({"version": MINI_SAVE_VERSION, "game": id, "run": catch_snap() if id == "catch" else mini_snap(get(id)), "main": keep})
	file.flush()
	var error = file.get_error()
	file.close()
	if error != OK: return false
	var full = ProjectSettings.globalize_path(path)
	if FileAccess.file_exists(path):
		if FileAccess.file_exists(path + ".bak") and DirAccess.remove_absolute(full + ".bak") != OK: return false
		if DirAccess.rename_absolute(full, full + ".bak") != OK: return false
	if DirAccess.rename_absolute(full + ".tmp", full) != OK: return false
	mini_saved = true
	return true


static func mini_read(path: String) -> Dictionary:
	if path == "" or not FileAccess.file_exists(path): return {}
	var file = FileAccess.open(path, FileAccess.READ)
	if file == null: return {}
	var data = file.get_var(false)
	file.close()
	if not data is Dictionary or data.get("version", 0) != MINI_SAVE_VERSION: return {}
	if not data.get("run") is Dictionary or not data.get("main") is Dictionary: return {}

	if str(data.get("game", "")) == "catch":
		var at = data.run.get("clock")
		return data if data.run.get("over") == false and data.run.get("cleared") == false and (at is float or at is int) else {}
	if not str(data.get("game", "")) in MINI_GAMES: return {}
	var end = data.run.get("end")
	if not (end is float or end is int) or end >= 0.0: return {}
	return data


func _mini_find() -> Dictionary:
	var data = mini_read(mini_save_path())
	return data if not data.is_empty() else mini_read(mini_save_path() + ".bak")


func _mini_drop() -> void :
	mini_saved = false
	var path = mini_save_path()
	if path == "": return
	for suffix in ["", ".bak", ".tmp"]:
		if FileAccess.file_exists(path + suffix): DirAccess.remove_absolute(ProjectSettings.globalize_path(path + suffix))



func mini_park_path(id: String) -> String:
	return "" if progress_path == "" else progress_path.get_basename() + "_mini_" + id + ".save"


func _mini_drop_parks(id: = "") -> void :
	for g in (MINI_GAMES if id == "" else [id]):
		var path = mini_park_path(g)
		if path == "": return
		for suffix in ["", ".bak", ".tmp"]:
			if FileAccess.file_exists(path + suffix): DirAccess.remove_absolute(ProjectSettings.globalize_path(path + suffix))


var mini_parked_back: = false
const MINI_PARK_HEAD = "하던 판이 있어요"
const MINI_PARK_TIP = "하던 판을 남겨 뒀어요"
func _mini_unpark(id: String) -> bool:
	var data = mini_read(mini_park_path(id))
	if data.is_empty(): data = mini_read(mini_park_path(id) + ".bak")
	_mini_drop_parks(id)
	if data.is_empty() or str(data.get("game", "")) != id or not _mini_restore(data): return false
	_mini_pause_open()
	mini_parked_back = true
	return true


func _mini_save_step(delta: float) -> void :
	if save_game_id() != "":
		if mini_paused(): return
		mini_save_left -= delta
		if mini_save_left <= 0.0: _mini_write()
	elif mini_saved: _mini_drop()


func _mini_restore(data: Dictionary) -> bool:
	var id = str(data.get("game", ""))
	if id == "catch": return _catch_restore(data.run)
	if not id in MINI_GAMES: return false
	games_open = false
	game_info_open = false
	mini_pause = false
	match id:
		"jar":
			jar = Jar.new(jar_rect(), 0, seed_value)
			jar_aim = null
			jar_flash = {}
			jar_trails = []
			jar_flies = []
			jar_from = title_luppya_spot()
		"tower":
			tower_pics = {}
			tower_hop = -1.0
			tower_sad = -1.0
			tower = Tower.new(0.0, tower_shape, seed_value)
			tower_flash = {}
			tower_look = {}
		"dig":
			dig = Dig.new(seed_value)
			dig_flash = {}
			dig_pops = []
			dig_bits = []
			dig_hop = 0.0
			dig_flies = []
			dig_glow = -1.0
			dig_poof = -1.0
		"cling":
			cling = Cling.new(seed_value)
			cling_flash = {}
			cling_pops = []
			cling_falls = []
			cling_hop = -1.0
			cling_hop_big = false
			cling_sad = -1.0
			cling_glow = -1.0
		"whack":
			whack = Whack.new(seed_value, whack_diff)
			whack_flash = {}
			whack_settled = false
			for pic in ["lupa_basic", "lupa_strong", "lupa_sad", "lupa_extra1", "lupa_extra5"]: tower_tex(pic)
			for pic in T.CLING_LUPS: tower_tex(pic)
			for pic in T.CLING_PALS: tower_tex(pic)
			for pic in Cling.rare_looks(): tower_tex(pic)
			tower_tex(T.CLING_SLEEPER)
	set(id + "_in", 99.0)
	mini_take(get(id), data.run)

	pass_at = pass_points
	pass_best_got = false
	for name in MINI_SAVE_KEEP[id] + MINI_SAVE_BOTH:
		if not data.main.has(name): continue
		var now = get(name)
		var v = data.main[name]
		if typeof(v) == typeof(now) or (now is float and v is int): set(name, v)

	if id != "jar": _mini_pics(data.run)
	_drop_drags()
	screen_guard = 0.3
	mini_save_left = MINI_SAVE_EVERY
	mini_saved = true

	if id == "dig": dig.hold()
	return true


func _catch_restore(run: Dictionary) -> bool:
	games_open = false
	game_info_open = false
	mini_pause = false
	reset()
	for name in CATCH_SAVE_KEEP:
		if not run.has(name): continue
		var now = get(name)
		var v = catch_unpack(run[name])
		if typeof(v) == typeof(now) or (now is float and v is int): set(name, v)
	for id in ["rng", "luck_rng"]:
		var v = run.get(id)
		if v is Dictionary and v.get("rng_seed") is int and v.get("rng_state") is int:
			var r: RandomNumberGenerator = get(id)
			r.seed = v.rng_seed
			r.state = v.rng_state

	_mini_pics(run)
	_drop_drags()
	screen_guard = 0.3
	mini_save_left = MINI_SAVE_EVERY
	mini_saved = true
	return true


func _mini_pics(v) -> void :
	if v is Array:
		for x in v: _mini_pics(x)
	elif v is Dictionary:
		for k in v:
			var x = v[k]
			if x is String and str(k) in ["art", "id", "look", "lup", "pic"] and x != "" and not art.has(x) and ResourceLoader.exists("res://assets/sprites/%s.png" % x): tower_tex(x)
			elif x is Array or x is Dictionary: _mini_pics(x)


func mini_resume_shown() -> bool:
	return not mini_resume.is_empty() and hub_bare() and not launch_busy() and whack == null


func _mini_resume(quit: bool) -> void :
	var data = mini_resume
	mini_resume = {}
	if data.is_empty() or not _mini_restore(data):
		_mini_drop()
		return

	if str(data.get("game", "")) == "catch":
		if quit:
			go_home()
			_close_games()
		else: _open_settings(true)
		return
	if quit: _mini_quit()
	else: _mini_pause_open()

func mini_resume_rect() -> Rect2:
	return _sky_panel(Vector2(600.0, 430.0))

func mini_resume_buttons() -> Array:
	var a = mini_resume_rect()
	return [{"id": "resume_go", "rect": Rect2(a.position.x + 36.0, a.end.y - 136.0, 246.0, 88.0), "frame": "button_primary"}, 
		{"id": "resume_quit", "rect": Rect2(a.end.x - 282.0, a.end.y - 136.0, 246.0, 88.0), "frame": "button"}]


func mini_resume_line() -> String:
	var id = str(mini_resume.get("game", ""))
	var i = 0 if id == "catch" else MINI_GAMES.find(id) + 1
	if i < 0 or (i == 0 and id != "catch"): return ""
	var run: Dictionary = mini_resume.run
	var name = "%s %s" % GAME_LOGO[i]
	match id:
		"catch":
			var at = int(float(run.get("clock", 0.0)))
			return "%s · %s · %d:%02d" % [name, spicy_name(int(run.get("spicy_pick", spicy_pick))), at / 60, at % 60]
		"tower": return L("%s · %s층") % [name, comma(int(run.get("best", 0)))]
		"cling": return L("%s · %s단계 · %s점") % [name, comma(int(run.get("stage", 1))), comma(int(run.get("score", 0)))]
	return L("%s · %s점") % [name, comma(int(run.get("score", 0)))]

func mini_resume_texts() -> Array:
	var a = mini_resume_rect()
	var line = mini_resume_line()
	var out = [{"rect": Rect2(a.position.x + 30.0, a.position.y + 50.0, a.size.x - 60.0, 64.0), "text": L(MINI_RESUME_HEAD), "font": JUA, "size": 46, "color": INK, "align": CENTER}, 
		{"rect": Rect2(a.position.x + 30.0, a.position.y + 140.0, a.size.x - 60.0, 40.0), "text": line, "font": BODY, "size": fit_size(BODY, line, 27, a.size.x - 60.0), 
			"color": INK, "align": CENTER}, 
		{"rect": Rect2(a.position.x + 30.0, a.position.y + 192.0, a.size.x - 60.0, 34.0), "text": L(MINI_RESUME_LINE2), "font": BODY, 
			"size": fit_size(BODY, L(MINI_RESUME_LINE2), 22, a.size.x - 60.0), "color": Color(INK, 0.7), "align": CENTER}]
	for b in mini_resume_buttons():
		out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L(MINI_RESUME_WORDS[b.id]), "font": JUA, "size": 34, "color": INK, "align": CENTER})
	return out




func _tower_open() -> void :
	mini_pause = false
	games_open = false
	game_info_open = false
	tower_pics = {}
	tower_hop = -1.0
	tower_sad = -1.0
	tower = Tower.new(0.0, tower_shape, seed_value)
	tower_in = 0.0
	tower_cam = 0.0
	tower_prev = tower_best
	tower_paid = 0
	tower_got = 0.0
	tower_flash = {}
	tower_ad = {}
	tower_ad_wait = -1.0
	tower_look = {}
	pass_at = pass_points
	pass_best_got = false
	_mini_log_start("쌓아라")
	_picnic_start()
	_drop_drags()
	sound.play("jackpot", 1.15, -6.0)


func _tower_close() -> void :
	_tower_record()
	var midway = tower != null and tower.end < 0.0
	_tower_pay()
	if midway: _save_mini_log("그만둠")
	picnic_on = false
	if midway and tower_got > 0: tip = {"text": TOWER_TIP % big_text(tower_got), "age": 0.0}
	tower = null
	tower_cam = 0.0
	tower_pics = {}
	tower_ad = {}
	tower_look = {}
	screen_guard = 0.3
	_back_to_game(2)

const TOWER_TIP = "쌓아라! 루뺘! 보상 고구마 +%s"


func _tower_step(delta: float) -> void :
	if tower == null: return
	tower_in += delta
	if not tower_flash.is_empty():
		tower_flash.age += delta
		if tower_flash.age >= TOWER_FLASH_TIME: tower_flash = {}
	if tower_hop >= 0.0:
		tower_hop += delta
		if tower_hop >= TOWER_HOP_TIME: tower_hop = -1.0
	if tower_sad >= 0.0:
		tower_sad += delta
		if tower_sad >= TOWER_SAD_TIME: tower_sad = -1.0

	if not tower_look.is_empty():
		_tower_look_step(delta)
		return
	var end_before = tower_end_age()
	var playing_before = tower.end < 0.0
	if playing_before and not tower_picking() and not mini_log.is_empty(): mini_log["시간"] = float(mini_log["시간"]) + delta
	tower.step(delta)
	_tower_ad_step(delta)
	var rare_now = tower.news.any( func(e): return e.kind == "rare")
	for e in tower.news:
		var at = tower_spot(e.x, e.h)
		if e.kind == "perfect" or e.kind == "rare" or e.kind == "goal" or e.kind == "king":
			tower_hop = 0.0
			tower_hop_big = e.kind == "goal" or e.kind == "king"
		elif e.kind == "miss" or e.kind == "fall" or e.kind == "prop": tower_sad = 0.0
		if e.kind == "miss" and not mini_log.is_empty(): mini_log["미끄러짐"] = int(mini_log["미끄러짐"]) + 1
		if e.kind == "double" and not mini_log.is_empty(): mini_log["묶음"] = int(mini_log["묶음"]) + 1
		if e.kind == "rare":
			sound.play("jackpot", 1.25, -4.0)
			_glitter(at, 18, ["ffd75e", "fff3c4", "ffb84d"])
			tower_flash = {"text": "레어 덤 +%s" % big_text(unit_value(T.TOWER_RARE_UNITS, T.MINI_FOOD_CUT)), "age": 0.0, "gold": true}
		elif e.kind == "double":

			_glitter(at, 12, ["ffd75e", "fff3c4", "ff9ec4"])
			if not rare_now: tower_flash = {"text": TOWER_DOUBLE_FLASH % KOR_COUNT[int(e.get("n", 2))], "age": 0.0, "gold": true}
		elif e.kind == "same":

			sound.play("paid", 1.35, -4.0)
			_glitter(at, 20, ["8fe3a0", "fff3c4", "ffd75e"])
			var n = int(e.n)
			tower_flash = {"text": L(TOWER_SAME_FLASH) % [L(SAME_WORDS[n]) if SAME_WORDS.has(n) else L("%d마리") % n, big_text(unit_value(T.TOWER_SAME_UNITS, T.MINI_FOOD_CUT))], "age": 0.0, "gold": true}
		elif e.kind == "land":
			sound.play("sy_pop", 1.0 + minf(tower.floors(), 20.0) * 0.012, -6.0)
			_glitter(at, 4, ["ffd27a", "fff3c4"])
		elif e.kind == "perfect":
			sound.play("sy_pop", 1.25 + minf(tower.streak, 6.0) * 0.04, -4.0)
			_glitter(at, 10, ["ffd75e", "fff3c4", "ff9ec4"])
			tower_flash = {"text": "딱 맞음!" if tower.streak < 2 else "딱 맞음! ×%d" % tower.streak, "age": 0.0, "gold": true}
		elif e.kind == "miss":
			sound.play("hit", 0.8, -4.0)
			_buzz(40)
			tower_flash = {"text": "미끄러졌어요!", "age": 0.0, "gold": false}
		elif e.kind == "goal":
			sound.play("jackpot", 1.2, -2.0)
			_glitter(at, 24, ["ffd75e", "ff9ec4", "9fd8ff"])
			tower_flash = {"text": "%d층 성공!" % T.TOWER_GOAL, "age": 0.0, "gold": true}
		elif e.kind == "king":

			sound.play("jackpot", 1.2, -2.0)
			_glitter(at, 24, ["ffd75e", "ff9ec4", "9fd8ff"])
			tower_flash = {"text": TOWER_KING_FLASH % [tower.floors(), big_text(unit_value(T.TOWER_EXTRA_UNITS, T.MINI_FOOD_CUT))], "age": 0.0, "gold": true}
		elif e.kind == "heart":
			sound.play("prey", 1.1, -4.0)
			_glitter(at, 12, ["ffd27a", "ff9ec4"])
			tower_flash = {"text": "고구마 +1", "age": 0.0, "gold": true}
		elif e.kind == "prop":
			sound.play("hit", 0.9, -4.0)
			_buzz(60)
			tower_flash = {"text": "버팀목이 막았어요!", "age": 0.0, "gold": false}
		elif e.kind == "offer":

			screen_guard = T.AUG_GUARD
			_drop_drags()
			sound.play("prey", 0.9)
		elif e.kind == "card":
			sound.play("sy_pop", 1.2, -4.0)
			_glitter(at, 14, ["ffd75e", "fff3c4", "9fd8ff"])
			tower_flash = {"text": T.TOWER_CARDS[e.id].name + "!", "age": 0.0, "gold": true}
		elif e.kind == "fall":
			sound.play("lose", 1.0, -6.0)
			_buzz(120)
		elif e.kind == "tick":

			sound.play("ui", 1.5 + 0.12 * (T.TOWER_HOLD_WARN - float(e.n)), -9.0)
		elif e.kind == "late":

			sound.play("pick", 0.9, -6.0)
			if not mini_log.is_empty(): mini_log["시간 초과"] = int(mini_log["시간 초과"]) + 1
	tower.news.clear()

	var goal = maxf(0.0, tower.top_h() - (tower_base_y() - T.TOWER_TOP_Y))
	tower_cam = lerpf(tower_cam, goal, minf(1.0, delta * (T.TOWER_CAM_UP if goal > tower_cam else T.TOWER_CAM_SPEED)))

	if absf(goal - tower_cam) < 0.5: tower_cam = goal
	var result_age = tower_end_age()
	if result_age >= 0.0:
		var at = end_last_spot(tower_end_rect().grow_side(SIDE_BOTTOM, - tower_look_row()), tower_end_lines())
		_mini_result_fx(end_before, result_age, delta, tower_got, at, tower_beat(true))
	if playing_before and tower.end >= 0.0:
		_tower_record()
		_tower_pay()
		_save_mini_log("무너짐" if tower.why == "fall" else "목숨 다 씀")



func _tower_look_open() -> void :
	var blocks: Array = tower.peak_blocks()
	if blocks.is_empty(): return
	var b = blocks.back()
	var top: float = b.y + b.h
	var most = maxf(0.0, top - (tower_base_y() - T.TOWER_TOP_Y))
	_drop_drags()
	tower_look = {"blocks": blocks, "top": top, "most": most, "cam": most, "vel": 0.0, "age": 0.0, "drags": {}, "moved": false, "back": tower_cam}
	tower_cam = most
	tower_ad = {}


func _tower_look_close() -> void :
	tower_cam = tower_look.back
	tower_look = {}

func tower_looking() -> bool:
	return tower_on() and not tower_look.is_empty()


func _tower_look_step(delta: float) -> void :
	var v = tower_look
	v.age += delta
	if v.drags.is_empty() and v.vel != 0.0:
		v.cam += v.vel * delta
		v.vel *= exp( - T.TOWER_LOOK_SLOW * delta)
		if absf(v.vel) < T.TOWER_LOOK_STOP or v.cam <= 0.0 or v.cam >= v.most: v.vel = 0.0
	v.cam = clampf(v.cam, 0.0, v.most)
	tower_cam = v.cam


func _tower_look_grab(p: Vector2, who) -> void :
	tower_look.drags = {who: {"y": p.y, "cam": tower_look.cam, "last": p.y, "at": tower_look.age}}
	tower_look.vel = 0.0


func _tower_look_move(p: Vector2, who) -> void :
	var v = tower_look
	var d: Dictionary = v.drags[who]
	if v.age > d.at:
		v.vel = clampf((p.y - d.last) / (v.age - d.at), - T.TOWER_LOOK_FLING, T.TOWER_LOOK_FLING)
		d.last = p.y
		d.at = v.age
	v.cam = clampf(d.cam + p.y - d.y, 0.0, v.most)
	tower_cam = v.cam
	if absf(p.y - d.y) > BOOK_DRAG: v.moved = true


func _tower_look_lift(who) -> void :
	var d: Dictionary = tower_look.drags[who]
	tower_look.drags.erase(who)
	if tower_look.age - d.at > T.TOWER_LOOK_REST: tower_look.vel = 0.0


func _tower_look_roll(d: float) -> void :
	tower_look.cam = clampf(tower_look.cam + d, 0.0, tower_look.most)
	tower_look.vel = 0.0
	tower_look.moved = true
	tower_cam = tower_look.cam



const TOWER_LOOK_LINE: = 120.0
func tower_look_floors() -> int:
	var h = tower_look.cam + tower_base_y() - T.HUD_TOP - TOWER_LOOK_LINE
	var n = 0
	for b in tower_look.blocks:
		if b.y + b.h * 0.5 < h: n += 1
	return n


const TOWER_LOOK_HINT: = "끌어서 위아래로 봐요"
const TOWER_LOOK_HINT_PC: = "끌거나 휠을 굴려 위아래로 봐요"
func tower_look_texts() -> Array:
	var out = []
	var hint = not tower_look.moved
	var blocks: Array = tower_look.blocks
	for i in range(blocks.size()):
		var n = i + 1
		if n % T.TOWER_LOOK_MARK != 0 and n != blocks.size(): continue
		var b = blocks[i]
		var at = tower_spot(b.x, b.y + b.h * 0.5)
		if at.y < T.HUD_TOP + TOWER_LOOK_LINE or at.y > view().y - 24.0: continue
		if hint and at.y > T.HUD_TOP + 108.0 and at.y < T.HUD_TOP + 196.0: continue
		var right = maxf(col_x() + 176.0, at.x - b.w * 0.5 - 12.0)
		out.append({"rect": Rect2(right - 160.0, at.y - 24.0, 160.0, 48.0), "text": "%s층" % comma(n), "font": JUA, "size": 32, "color": INK, "align": RIGHT, 
			"outline": 7, "edge": PAPER})
	if hint:
		out.append({"rect": Rect2(col_x() + 40.0, T.HUD_TOP + 130.0, T.COLUMN_W - 80.0, 40.0), "text": TOWER_LOOK_HINT_PC if pc else TOWER_LOOK_HINT, "font": BODY, 
			"size": 27, "color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8)})
	return out

const TOWER_FLASH_TIME: = 1.1
const TOWER_HOP_TIME: = 0.5
const TOWER_SAD_TIME: = 0.7
const TOWER_KING_FLASH = "%d층 왕! 덤 +%s"
const TOWER_DOUBLE_FLASH = "%s 층 한 번에!"
const TOWER_SAME_FLASH = "똑같이 %s! 덤 +%s"

const SAME_WORDS = {3: "셋", 4: "넷", 5: "다섯", 6: "여섯"}

const KOR_COUNT = {2: "두", 3: "세", 4: "네"}




func _tower_ad_step(delta: float) -> void :
	if tower == null or tower_picking(): return
	if not tower_ad.is_empty() and tower_ad.kind == "fly":
		_tower_fly_step(delta)
		return
	if not tower_ad.is_empty():
		if tower.end >= 0.0: tower_ad.age = maxf(tower_ad.age, T.TOWER_AD_STAY)
		tower_ad.age += delta
		if tower_ad.age >= T.TOWER_AD_STAY + T.TOWER_AD_FADE:
			tower_ad = {}
			tower_ad_wait = rng.randf_range(T.TOWER_AD_GAP[0], T.TOWER_AD_GAP[1])
		return
	if tower.end >= 0.0 or tower_in < T.TOWER_IN: return
	if tower_ad_wait < 0.0:
		if tower.floors() >= T.TOWER_AD_FROM: tower_ad_wait = rng.randf_range(T.TOWER_AD_FIRST[0], T.TOWER_AD_FIRST[1])
		return
	tower_ad_wait -= delta

	if tower_ad_wait > 0.0 or tower.card_due > 0.0 or tower.hand.is_empty() or tower.hand.art == T.TOWER_KING: return
	if rng.randf() < T.TOWER_NOTICE: _tower_notice_spawn()
	elif rng.randf() < T.TOWER_GAUGE: _tower_ad_spawn("", 0.0, true)
	elif rng.randf() < T.TOWER_FLY: _tower_fly_spawn()
	else: _tower_ad_spawn()



func _tower_fly_spawn(pic: String = "", dir: float = 0.0) -> void :
	if pic == "": pic = ad_pick()
	if dir == 0.0: dir = -1.0 if rng.randf() < 0.5 else 1.0
	var ratio = ad_ratio(pic)
	var h = minf(T.TOWER_FLY_W * ratio, T.TOWER_HAND + T.TOWER_FLY_LOW - T.TOWER_AD_BELOW - T.TOWER_FLY_BOB - 16.0)
	var w = h / ratio
	if ad_is_tip(pic) and minf(w, h) < T.AD_TIP_LEAST:
		_tower_fly_spawn(ad_plain(pic), dir)
		return
	var b = tower.blocks.back() if not tower.blocks.is_empty() else {"x": 0.0}
	var hover = clampf(tower_mid() + b.x, col_x() + w * 0.5 + 12.0, col_x() + T.COLUMN_W - w * 0.5 - 12.0)
	var left = col_x() - w * 0.5 - T.TOWER_FLY_OUT
	var right = col_x() + T.COLUMN_W + w * 0.5 + T.TOWER_FLY_OUT
	tower_ad = {"kind": "fly", "pic": pic, "size": Vector2(w, h), "from": left if dir > 0.0 else right, "hover": hover, "to": right if dir > 0.0 else left, 
		"low": tower_fly_low(), "age": 0.0, "fade": -1.0}
	sound.play("ui", 0.8, -8.0)



func _tower_fly_step(delta: float) -> void :
	if tower.end >= 0.0: tower_ad.fade = maxf(tower_ad.fade, 0.0)
	tower_ad.age += delta
	if tower_ad.fade >= 0.0: tower_ad.fade += delta
	tower_ad.low = lerpf(tower_ad.low, tower_fly_low(), minf(1.0, delta * 3.0))
	if tower_ad.age >= T.TOWER_FLY_TIME or tower_ad.fade >= T.TOWER_AD_FADE:
		tower_ad = {}
		tower_ad_wait = rng.randf_range(T.TOWER_AD_GAP[0], T.TOWER_AD_GAP[1])


func tower_fly_low() -> float:
	var b = tower.blocks.back() if not tower.blocks.is_empty() else {"x": 0.0}
	return tower_settled(b.x, tower.top_h()).y + T.TOWER_FLY_LOW


func _tower_notice_spawn(line: int = -1) -> void :
	if line < 0: line = rng.randi() % T.NOTICES.size()
	tower_ad = {"kind": "notice", "line": line, "rect": Rect2(col_x() + 16.0, T.HUD_TOP + 108.0, T.COLUMN_W - 32.0, T.NOTICE_H), "age": 0.0}
	sound.play("ui", 1.25, -6.0)





func _tower_ad_spawn(pic: String = "", side: float = 0.0, gauge: bool = false) -> void :
	if pic == "" and not gauge: pic = ad_pick()
	var b = tower.blocks.back() if not tower.blocks.is_empty() else {"x": 0.0}
	var top = tower_settled(b.x, tower.top_h())
	var left_room = top.x - T.TOWER_AD_CLEAR - (col_x() + 12.0)
	var right_room = col_x() + T.COLUMN_W - 12.0 - (top.x + T.TOWER_AD_CLEAR)
	if side == 0.0: side = -1.0 if rng.randf() < 0.5 else 1.0
	if (side < 0.0 and left_room < T.TOWER_AD_W * 0.6) or (side > 0.0 and right_room < T.TOWER_AD_W * 0.6): side = - side
	var w = minf(T.TOWER_AD_W, left_room if side < 0.0 else right_room)
	var h = minf(T.TOWER_AD_W, w * (T.TOWER_GAUGE_RATIO if gauge else ad_ratio(pic)))
	if not gauge and ad_is_tip(pic) and minf(w, h) < T.AD_TIP_LEAST:
		_tower_ad_spawn(ad_plain(pic), side)
		return
	var x = top.x - T.TOWER_AD_CLEAR - w if side < 0.0 else top.x + T.TOWER_AD_CLEAR

	var high = top.y - T.TOWER_HAND + T.TOWER_AD_BELOW + h
	var low = rng.randf_range(minf(high, top.y + 60.0), top.y + 60.0)
	tower_ad = {"kind": "gauge" if gauge else "ad", "pic": pic, "rect": Rect2(x, low - h, w, h), "age": 0.0, "side": side}
	if gauge: tower_ad["green"] = rng.randf_range(0.45, 0.95 - T.TOWER_GAUGE_GREEN)
	sound.play("ui", 0.6, -6.0)


func tower_settled(x: float, h: float) -> Vector2:
	return Vector2(tower_mid() + x, maxf(tower_base_y() - h, T.TOWER_TOP_Y))


func tower_ad_alpha() -> float:
	if tower_ad.is_empty(): return 0.0
	if tower_ad.kind == "fly": return 1.0 - clampf(tower_ad.fade / T.TOWER_AD_FADE, 0.0, 1.0) if tower_ad.fade >= 0.0 else 1.0
	var a = clampf(tower_ad.age / (0.12 if tower_ad.kind == "notice" else T.AD_FADE), 0.0, 1.0)
	return a * (1.0 - clampf((tower_ad.age - T.TOWER_AD_STAY) / T.TOWER_AD_FADE, 0.0, 1.0))



func _draw_tower_notice() -> void :
	if tower_ad.is_empty() or tower_ad.kind != "notice": return
	var a = tower_ad_alpha()
	var r = tower_ad_box()
	_draw_notice_card(r, a, false)
	var bar = notice_bar(r)
	_draw_flat(bar, Color(INK, 0.1 * a), 3.0)
	var k = clampf(1.0 - tower_ad.age / T.TOWER_AD_STAY, 0.0, 1.0)
	if k > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * k, bar.size.y)), Color(NOTICE_BAR, a), 3.0)


func _draw_tower_ad() -> void :
	if not tower_ad.is_empty() and tower_ad.kind == "gauge":
		_draw_tower_gauge()
		return
	if tower_ad.is_empty() or tower_ad.kind != "ad": return
	var a = tower_ad_alpha()
	var r = tower_ad_box()
	var t: float = tower_ad.age
	_draw_ad_board(r, tower_ad.pic, a, false, tower_ad_bar(r).position.y - 6.0)
	var bar = tower_ad_bar(r)
	_draw_flat(bar.grow(2.0), Color(AD_GLASS, 0.5 * a), 5.0)
	var k = clampf(1.0 - t / T.TOWER_AD_STAY, 0.0, 1.0)
	if k > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * k, bar.size.y)), Color(1.0, 1.0, 1.0, 0.95 * a), 3.0)



func _draw_tower_gauge() -> void :
	var a = tower_ad_alpha()
	var r = tower_ad_box()
	var card: StyleBoxFlat = boxes.ad_card
	card.bg_color = Color(AD_PAPER, a)
	card.shadow_color = Color(INK, AD_SHADE * a)
	draw_style_box(card, r.grow(AD_RIM))
	_draw_flat(r, Color(GAUGE_WATER, a), AD_ROUND - AD_RIM - 2.0)

	for k in range(2):
		var y = r.end.y - 34.0 - k * 12.0
		var pts = PackedVector2Array()
		for i in range(17):
			var x = r.position.x + 12.0 + (r.size.x - 24.0) * i / 16.0
			pts.append(Vector2(x, y + sin(i * 1.3 + tower_ad.age * 3.0 + k * 2.0) * 3.0))
		draw_polyline(pts, Color(1.0, 1.0, 1.0, 0.25 * a), 2.0, true)
	var rows = tower_gauge_rows(r)
	var g: Rect2 = rows[1]
	var round_r = g.size.y * 0.5
	_draw_flat(g.grow(4.0), Color(INK, 0.9 * a), round_r + 4.0)
	_draw_flat(g, Color(WARN, a), round_r)
	var green = Rect2(g.position.x + g.size.x * float(tower_ad.green), g.position.y, g.size.x * T.TOWER_GAUGE_GREEN, g.size.y)
	_draw_flat(green, Color(GAUGE_GREEN, a), 4.0)
	draw_rect(Rect2(green.position.x, green.position.y, green.size.x, green.size.y * 0.35), Color(1.0, 1.0, 1.0, 0.25 * a))

	var x = g.position.x + g.size.x * tower_gauge_at()
	var top = Vector2(x, g.position.y - 10.0)
	var low = Vector2(x, g.end.y + 10.0)
	draw_line(top, low, Color(PAPER, a), 10.0, true)
	draw_line(top, low, Color(INK, a), 5.0, true)
	draw_circle(top, 7.0, Color(INK, a))
	_draw_glass(ad_tag_rect(r), a)
	var bar = tower_ad_bar(r)
	_draw_flat(bar.grow(2.0), Color(AD_GLASS, 0.5 * a), 5.0)
	var k = clampf(1.0 - tower_ad.age / T.TOWER_AD_STAY, 0.0, 1.0)
	if k > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * k, bar.size.y)), Color(1.0, 1.0, 1.0, 0.95 * a), 3.0)

const GAUGE_WATER = Color("4fa6d6")
const GAUGE_GREEN = Color("3fc25e")
const GAUGE_HEAD: = "초록에서 눌러!"
const GAUGE_BAIT: = "성공하면 고구마 대박!"


func tower_gauge_at() -> float:
	var s = fposmod(float(tower_ad.age) / T.TOWER_GAUGE_PERIOD, 1.0)
	return 1.0 - absf(s * 2.0 - 1.0)


func tower_gauge_rows(r: Rect2) -> Array:
	var head_h = clampf(r.size.y * 0.22, 26.0, 46.0)
	var head = Rect2(r.position.x + 10.0, r.position.y + 46.0, r.size.x - 20.0, head_h)
	var bar_h = clampf(r.size.y * 0.13, 16.0, 28.0)
	var bar = Rect2(r.position.x + 22.0, head.end.y + 14.0, r.size.x - 44.0, bar_h)
	var sub = Rect2(r.position.x + 10.0, bar.end.y + 12.0, r.size.x - 20.0, 30.0)
	if sub.end.y > tower_ad_bar(r).position.y - 4.0: sub = Rect2()
	return [head, bar, sub]


func tower_gauge_texts(r: Rect2) -> Array:
	var a = tower_ad_alpha()
	var rows = tower_gauge_rows(r)
	var head: Rect2 = rows[0]
	var hs = fit_size(JUA, GAUGE_HEAD, int(head.size.y * 0.82), head.size.x - 8.0, 0.4)
	var out = [tower_ad_tag(r), {"rect": head, "text": GAUGE_HEAD, "font": JUA, "size": hs, "color": Color(1.0, 1.0, 1.0, a), "align": CENTER, 
		"outline": maxi(4, int(hs * 0.22)), "edge": Color(INK, a)}]
	var sub: Rect2 = rows[2]
	if sub.size.y > 0.0:
		var ss = fit_size(BODY, GAUGE_BAIT, 22, sub.size.x - 8.0, 0.6)
		out.append({"rect": sub, "text": GAUGE_BAIT, "font": BODY, "size": ss, "color": Color("ffe27a", a), "align": CENTER, "outline": 5, "edge": Color(INK, a)})
	return out


func tower_ad_bar(r: Rect2) -> Rect2:
	return Rect2(r.position.x + 14.0, r.end.y - 20.0, r.size.x - 28.0, 6.0)


func tower_ad_tag(r: Rect2) -> Dictionary:
	return {"rect": ad_tag_rect(r).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("광고"), "font": BODY, "size": 20, 
		"color": Color(1.0, 1.0, 1.0, tower_ad_alpha()), "align": CENTER}




func _draw_tower_fly() -> void :
	if tower_ad.is_empty() or tower_ad.kind != "fly": return
	_draw_fly_ad(tower_ad_box(), tower_ad.pic, tower_ad.age, tower_ad_alpha())




func _draw_fly_ad(r: Rect2, pic: String, t: float, a: float, puff: float = 1.0) -> void :
	var knot = Vector2(r.get_center().x, r.position.y - 30.0 * puff)
	for i in range(FLY_BALLOONS.size()):
		var b: Array = FLY_BALLOONS[i]
		var rad: float = b[1]
		var c: Vector2 = knot + b[0] * puff + Vector2(sin(t * 1.6 + i * 2.1) * 6.0, cos(t * 1.3 + i * 1.7) * 4.0) * puff
		var tilt = sin(t * 1.6 + i * 2.1) * 0.07 + b[0].x / 900.0
		var tie = c + Vector2( - sin(tilt), cos(tilt)) * rad * puff
		var rope = PackedVector2Array()
		var side = (tie - knot).orthogonal().normalized()
		for k in range(13):
			var s = k / 12.0
			rope.append(knot.lerp(tie + Vector2(0.0, 7.0 * puff), s) + side * sin(s * TAU * 1.5 + t * 3.0 + i) * 3.0 * puff * sin(s * PI))
		draw_polyline(rope, Color(INK, 0.5 * a), 1.6, true)
		_dst(c, tilt, Vector2(0.9, 1.0) * puff)
		_draw_balloon(Color(b[2]), rad, a)
		_dst(Vector2.ZERO)

	var keep = draw_base
	_base(keep * Transform2D(sin(t * 2.0) * 0.045, knot) * Transform2D(0.0, - knot))
	for k in [0.15, 0.85]:
		draw_line(knot, Vector2(r.position.x + r.size.x * k, r.position.y - 6.0), Color(INK, 0.6 * a), 2.0, true)
	draw_circle(knot, 5.0, Color(INK, 0.7 * a))
	_draw_ad_board(r, pic, a, false, r.end.y - 8.0)
	_draw_text({"rect": ad_tag_rect(r).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("광고"), "font": BODY, "size": 20, "color": Color(1.0, 1.0, 1.0, a), "align": CENTER})
	for d in ad_words(r, pic, a, r.end.y - 8.0): _draw_text(d)
	_base(keep)



func _draw_balloon(tint: Color, rad: float, a: float) -> void :
	var edge = Color(tint.darkened(0.5), a)
	var knob = PackedVector2Array([Vector2(0.0, rad - 2.0), Vector2(-7.0, rad + 8.0), Vector2(7.0, rad + 8.0)])
	draw_colored_polygon(knob, Color(tint.darkened(0.25), a))
	knob.append(knob[0])
	draw_polyline(knob, edge, 2.5, true)
	var pts = PackedVector2Array([Vector2( - rad * 0.15, - rad * 0.2)])
	var tints = PackedColorArray([Color(tint.lightened(0.3), a)])
	var tris = PackedInt32Array()
	var rim = PackedVector2Array()
	for i in range(FLY_RIM):
		var dir = Vector2.from_angle(TAU * i / FLY_RIM)
		var low = clampf(dir.dot(Vector2(0.55, 0.83)) * 0.5 + 0.5, 0.0, 1.0)
		rim.append(dir * rad)
		pts.append(dir * rad)
		tints.append(Color(tint.lightened(0.12 * (1.0 - low)).darkened(0.3 * low * low), a))
		tris.append_array([0, 1 + i, 1 + (i + 1) % FLY_RIM])
	RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), tris, pts, tints)
	rim.append(rim[0])
	draw_polyline(rim, edge, 3.2, true)
	var arc_r = rad * 0.62
	draw_arc(Vector2(0.0, - rad * 0.02), arc_r, PI * 1.08, PI * 1.42, 12, Color(1.0, 1.0, 1.0, 0.85 * a), maxf(3.0, rad * 0.14), true)
	draw_circle(Vector2( - arc_r * 0.28, - arc_r * 1.02), maxf(2.0, rad * 0.07), Color(1.0, 1.0, 1.0, 0.9 * a), true, -1.0, true)

const FLY_RIM = 64


const FLY_BALLOONS = [[Vector2(-50.0, -100.0), 33.0, "ff5f9e"], [Vector2(50.0, -96.0), 33.0, "3fb0ff"], [Vector2(0.0, -126.0), 36.0, "ffc23d"]]
const FLY_TOP = 166.0



func tower_ad_box() -> Rect2:
	var t: float = tower_ad.age
	if tower_ad.kind == "fly":
		var s = clampf(t / T.TOWER_FLY_TIME, 0.0, 1.0)
		var x: float
		if s < 0.5: x = lerpf(tower_ad.from, tower_ad.hover, 1.0 - pow(1.0 - s * 2.0, T.TOWER_FLY_EASE))
		else: x = lerpf(tower_ad.hover, tower_ad.to, pow(s * 2.0 - 1.0, T.TOWER_FLY_EASE))
		var size: Vector2 = tower_ad.size
		return Rect2(x - size.x * 0.5, tower_ad.low - size.y + sin(t * 2.4) * T.TOWER_FLY_BOB, size.x, size.y)
	var r: Rect2 = tower_ad.rect
	if tower_ad.kind == "notice":
		var land = clampf(t / 0.22, 0.0, 1.0)
		var g = clampf((t - T.TOWER_AD_STAY) / T.TOWER_AD_FADE, 0.0, 1.0)
		r.position.y -= (r.size.y + 40.0) * (1.0 - land) * (1.0 - land) + (r.size.y + 60.0) * g * g
		return r
	if t < T.AD_FALL: r.position.y -= T.AD_DROP * 0.5 * (1.0 - pow(t / T.AD_FALL, 2.0))
	return r


func _tower_choose(i: int) -> void :
	if tower == null: return
	if tower.choose(i) == "": return
	screen_guard = 0.2


func tower_picking() -> bool:
	return tower_on() and not tower.offer.is_empty()


func jar_picking() -> bool:
	return jar_on() and not jar.offer.is_empty()


func _jar_choose(i: int) -> void :
	if jar == null: return
	if jar.choose(i) == "": return
	screen_guard = 0.2


func mini_picking() -> bool:
	return tower_picking() or jar_picking() or dig_picking() or cling_picking()

func mini_offer() -> Array:
	if tower_picking(): return tower.offer
	if jar_picking(): return jar.offer
	if dig_picking(): return dig.offer
	if cling_picking(): return cling.offer
	return []

func mini_cards() -> Dictionary:
	if dig_picking(): return T.DIG_CARDS
	if cling_picking(): return T.CLING_CARDS
	return T.JAR_CARDS if jar_picking() else T.TOWER_CARDS


func mini_pick_rect() -> Rect2:
	var size = Vector2(660.0, 112.0 + mini_offer().size() * 168.0 + 70.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)

func mini_card_rect(i: int) -> Rect2:
	var p = mini_pick_rect()
	return Rect2(p.position.x + 30.0, p.position.y + 112.0 + i * 168.0, p.size.x - 60.0, 150.0)

func mini_card_icon(i: int) -> Rect2:
	var c = mini_card_rect(i)
	return Rect2(c.position.x + 20.0, c.position.y + 16.0, 112.0, 112.0)


func jar_badge_rect(i: int) -> Rect2:
	return Rect2(col_x() + 26.0 + i * 50.0, bed_rect().end.y + 22.0, 44.0, 44.0)


func tower_badge_rect(i: int) -> Rect2:
	return Rect2(col_x() + 26.0 + (i % 4) * 50.0, T.HUD_TOP + 70.0 + (i / 4) * 50.0, 44.0, 44.0)


func tower_tex(id: String) -> Texture2D:
	if art.has(id): return art[id]
	if not tower_pics.has(id): tower_pics[id] = load("res://assets/sprites/%s.png" % id)
	return tower_pics[id]


func tower_shape(id: String) -> float:
	var t = tower_tex(id)
	return float(t.get_height()) / t.get_width()



func tower_units() -> int:
	if tower == null: return 0
	var goal = 0 if tower.best < T.TOWER_GOAL else T.TOWER_GOAL_UNITS + (tower.best - T.TOWER_GOAL) / T.TOWER_EXTRA_EVERY * T.TOWER_EXTRA_UNITS
	return tower.best / T.TOWER_FLOOR_EVERY + goal + tower.bonus


func _tower_pay() -> void :
	if tower == null: return

	var best = tower.end >= 0.0 and _pass_best(tower_beat())
	var due = tower_units() - tower_paid
	if due <= 0:
		if best: _save_progress()
		return
	tower_paid += due
	_pass_add(due)
	tower_got = minf(tower_got + _give(due, T.MINI_FOOD_CUT), FOOD_MOST)
	_save_progress()


func _tower_record() -> void :
	if tower == null: return
	if tower.best >= 1: rank.offer("tower", {"floor": tower.best, "perfect": tower.perfects, "time": mini_seconds()})
	if tower.best <= tower_best: return
	tower_best = tower.best
	_save_progress()


func tower_beat(include_first: bool = false) -> bool:
	return tower != null and (include_first or tower_prev > 0) and tower.best > tower_prev

func tower_on() -> bool:
	return title and tower != null


func tower_base_y() -> float:
	return ground_y() + 26.0 - T.TOWER_BASE_H

func tower_mid() -> float:
	return col_x() + T.COLUMN_W * 0.5


func tower_spot(x: float, h: float) -> Vector2:
	var k = clampf(tower_in / T.TOWER_IN, 0.0, 1.0)
	return Vector2(tower_mid() + x, tower_base_y() - h + tower_cam + (1.0 - ease(k, 0.35)) * 400.0)


func tower_lift() -> float:
	return tower_cam if tower_on() else 0.0




const DIG_FLASH_TIME: = 1.6
const DIG_POP_TIME: = 0.75
const DIG_HOLE_DARK: = 0.56

const DIG_BORE: = 76.0
const DIG_LIP_DARK: = 0.78
const DIG_BORE_TOP: = 4.0
const DIG_SOIL_LIGHT: = 222.0 / 255.0

const DIG_GEM_HUES = [["ffd27a", "fff3c4"], ["e8eef5", "ffffff", "bfd0e0"], ["ffd75e", "fff3c4", "ffb84d"], ["ff9ec4", "9fd8ff", "fff3c4", "b8f0a8"]]
const DIG_TIP = "내려가! 루뺘! 보상 고구마 +%s"


func _dig_open() -> void :
	mini_pause = false
	games_open = false
	game_info_open = false
	dig = Dig.new(seed_value)
	dig.revives = dig_revives()
	dig_in = 0.0
	dig_prev = dig_best
	dig_prev_deep = dig_deep
	dig_paid = 0
	dig_got = 0.0
	dig_flash = {}
	dig_pops = []
	dig_bits = []
	dig_lean = 0.0
	dig_ad = {}
	dig_ad_wait = -1.0
	dig_view = {}
	dig_hop = 0.0
	dig_flies = []
	dig_glow = -1.0
	dig_poof = -1.0
	dig_roro_now = false
	pass_at = pass_points
	pass_best_got = false
	_mini_log_start("내려가")
	_picnic_start()
	_drop_drags()
	sound.play("jackpot", 1.15, -6.0)


func _dig_close() -> void :
	_dig_record()
	var midway = dig != null and dig.end < 0.0
	_dig_pay()
	if midway: _save_mini_log("그만둠")
	picnic_on = false
	if midway and dig_got > 0: tip = {"text": DIG_TIP % big_text(dig_got), "age": 0.0}
	dig = null
	dig_pops = []
	dig_bits = []
	dig_ad = {}
	dig_view = {}
	dig_flies = []
	screen_guard = 0.3
	_back_to_game(3)



func _dig_step(delta: float) -> void :
	if dig == null: return
	dig_in += delta
	if not dig_flash.is_empty():
		dig_flash.age += delta
		if dig_flash.age >= DIG_FLASH_TIME: dig_flash = {}
	for p in dig_pops: p.age += delta
	dig_pops = dig_pops.filter( func(p): return p.age < DIG_POP_TIME)
	for b in dig_bits:
		b.age += delta
		b.v.y += 900.0 * delta
		b.p += b.v * delta
	dig_bits = dig_bits.filter( func(b): return b.age < b.life)
	for f in dig_flies: f.age += delta
	dig_flies = dig_flies.filter( func(f): return f.age < (DIG_PULL_TIME if f.kind in ["gem", "pal"] else DIG_FLY_TIME))
	if dig_hop >= 0.0:
		dig_hop += delta
		if dig_hop >= DIG_HOP_TIME: dig_hop = -1.0
	if dig_glow >= 0.0:
		dig_glow += delta
		if dig_glow >= DIG_GLOW_TIME: dig_glow = -1.0
	if dig_poof >= 0.0:
		dig_poof += delta
		if dig_poof >= DIG_POOF_TIME: dig_poof = -1.0
	dig_lean = move_toward(dig_lean, float(dig.dir), delta * 9.0)
	if dig_in < T.DIG_IN: return

	if not dig_view.is_empty() and _ad_view_step(dig_view, delta):
		dig_view = {}
		dig.revive()
	var end_before = dig.end
	var playing_before = end_before < 0.0
	if playing_before and not dig.down() and not dig_picking() and not mini_log.is_empty(): mini_log["시간"] = float(mini_log["시간"]) + delta
	dig.step(delta)
	_dig_ad_step(delta)
	if not dig_roro_now and dig_roro_tells < DIG_RORO_TELLS and dig.end < 0.0 and dig_roro_ahead():
		dig_roro_now = true
		dig_roro_tells += 1
	for e in dig.news:
		var at = dig_spot(Dig.center(int(e.get("c", 0))), Dig.center(int(e.get("r", 0))))
		if e.kind == "dig": _dig_crumbs(e.r)
		elif e.kind == "gem":
			sound.play("sy_pop", 1.1 + 0.12 * e.tier, -5.0)

			if e.pull: dig_flies.append({"kind": "gem", "tier": e.tier, "x": Dig.center(e.c), "y": Dig.center(e.r), "age": 0.0})
			else: _dig_twinkle(at, 4 + 2 * int(e.tier), DIG_GEM_HUES[e.tier])
			dig_pops.append({"x": dig.x if e.pull else Dig.center(e.c), "y": dig.y if e.pull else Dig.center(e.r), "text": "+%d" % e.points, "age": 0.0, "tier": e.tier})
		elif e.kind == "layer":
			sound.play("prey", 1.1, -6.0)
			dig_flash = {"text": "%sm · %s" % [comma(e.depth), T.DIG_LAYERS[e.n].name], "age": 0.0}
		elif e.kind == "pal":

			sound.play("prey", 1.25, -4.0)
			_dig_twinkle(at, 8, ["fff3c4", "ffd27a", "ff9ec4"])
			dig_flies.append({"kind": "pal", "id": e.id, "x": Dig.center(e.c), "y": Dig.center(e.r), "age": 0.0})

			if not e.get("kept", false):
				dig_poof = 0.0
				dig_flash = {"text": DIG_FORM_FLASH % [T.DIG_PALS[e.id].name, T.DIG_PALS[e.id].line], "age": 0.0}
		elif e.kind == "unform":

			sound.play("pick", 1.4, -7.0)
			dig_poof = 0.0
			_dig_twinkle(dig_spot(dig.x, dig.y), 10, ["ffffff", "fff3c4", "ffe7f0"])
		elif e.kind == "rare":
			sound.play("jackpot", 1.25, -4.0)
			_dig_twinkle(at, 12, ["ffd75e", "fff3c4", "ffb84d"])
			dig_flies.append({"kind": "rare", "id": e.id, "x": Dig.center(e.c), "y": Dig.center(e.r), "age": 0.0})
			dig_flash = {"text": DIG_RARE_FLASH % big_text(unit_value(T.DIG_RARE_UNITS, T.MINI_FOOD_CUT)), "age": 0.0}
		elif e.kind == "guard":
			sound.play("hit", 1.1, -5.0)
			_buzz(40)
			dig_glow = 0.0
			dig_flash = {"text": DIG_GUARD_FLASH, "age": 0.0}
		elif e.kind == "crack":
			sound.play("sy_pop", 0.7, -7.0)
			_dig_rubble(e.c, e.r)
			if int(e.get("points", 0)) > 0: dig_pops.append({"x": Dig.center(e.c), "y": Dig.center(e.r), "text": dig_smash_text(e), "age": 0.0, "tier": 0})
		elif e.kind == "bounce": sound.play("pick", 0.8, -6.0)
		elif e.kind == "shoo":

			sound.play("pick", 1.3, -6.0)
			_dig_twinkle(dig_spot(e.x, Dig.center(e.r)), 6, ["ffffff", "fff3c4"])
			dig_flies.append({"kind": "roro", "x": e.x, "y": Dig.center(e.r), "dir": 1.0 if e.x >= dig.x else -1.0, "age": 0.0})
			if int(e.get("points", 0)) > 0: dig_pops.append({"x": e.x, "y": Dig.center(e.r), "text": dig_smash_text(e), "age": 0.0, "tier": 2})
			if dig_flash.is_empty(): dig_flash = {"text": DIG_SHOO_FLASH, "age": 0.0}
		elif e.kind == "fever":
			sound.play("jackpot", 1.3, -3.0)
			_buzz(40)
			_dig_twinkle(dig_spot(dig.x, dig.y), 14, ["ffd75e", "ff9ec4", "9fd8ff"])
			dig_flash = {"text": DIG_FEVER_FLASH, "age": 0.0}
		elif e.kind == "room":

			sound.play("jackpot", 1.2, -2.0)
			_buzz(30)
			dig_hop = 0.0
			dig_ad = {}
			_dig_twinkle(dig_king_spot() - Vector2(0.0, 250.0), 12, ["ffd75e", "ff9ec4", "9fd8ff"])
			dig_flash = {"text": DIG_ROOM_FLASH % big_text(unit_value(T.DIG_ROOM_UNITS, T.MINI_FOOD_CUT)), "age": 0.0}
		elif e.kind == "offer":

			screen_guard = T.AUG_GUARD
			_drop_drags()
			sound.play("prey", 0.9)
		elif e.kind == "card":
			sound.play("sy_pop", 1.2, -4.0)
			_dig_twinkle(dig_spot(dig.x, dig.y), 10, ["ffd75e", "fff3c4", "9fd8ff"])
			dig_flash = {"text": T.DIG_CARDS[e.id].name + "!", "age": 0.0}
		elif e.kind == "bonk":
			sound.play("hit", 0.8, -3.0)
			sound.play("lose", 1.0, -6.0)
			_buzz(120)
			_dig_twinkle(dig_spot(dig.x, dig.y) + Vector2(dig.dir * 26.0, 14.0), 6, ["fff3c4", "ffd27a", "ffffff"])

			if e.ask:
				screen_guard = maxf(screen_guard, T.DIG_ASK_TAP)
				_drop_drags()
			dig_ad = {}
		elif e.kind == "revive":
			sound.play("jackpot", 1.15, -6.0)
			_dig_twinkle(dig_spot(dig.x, dig.y), 10, ["ffd75e", "fff3c4", "ffffff"])
			dig_flash = {"text": DIG_REVIVE_FLASH, "age": 0.0}
	dig.news.clear()
	if dig.end >= 0.0:
		var at = end_last_spot(dig_end_rect(), dig_end_lines())
		_mini_result_fx(end_before, dig.end, delta, dig_got, at, dig_beat(true) or dig_beat_deep(true))
	if playing_before and dig.end >= 0.0: _dig_over()

const DIG_FLY_TIME: = 0.5
const DIG_PULL_TIME: = 0.22
const DIG_HOP_TIME: = 0.5
const DIG_GLOW_TIME: = 0.45
const DIG_POOF_TIME: = 0.35

const DIG_FORM_WHITE: = 0.3
const DIG_FORM_FLASH = "%s로 변신! %s"
const DIG_RARE_FLASH = "레어 루뺘! 덤 +%s"
const DIG_ROOM_FLASH = "왕의 방! 덤 +%s"
const DIG_GUARD_FLASH = "방패가 막았어요!"
const DIG_FEVER_FLASH = "피버! 점수 2배"
const DIG_REVIVE_FLASH = "다시 내려가요!"
const DIG_SHOO_FLASH = "플로로를 쫓아냈어요!"


func _dig_over() -> void :
	_dig_record()
	_dig_pay()
	_save_mini_log("부딪힘")



func _dig_watch(pic: String = "", twist: int = -1) -> void :
	if dig == null or not dig.down() or not dig_view.is_empty(): return
	if pic == "": pic = ad_pick()
	dig_view = ad_view_new(pic, twist)
	screen_guard = 0.2
	if not mini_log.is_empty(): mini_log["이어하기"] = int(mini_log.get("이어하기", 0)) + 1


func _dig_giveup() -> void :
	if dig == null or not dig.give_up(): return
	dig.news.clear()
	screen_guard = 0.3
	_dig_over()


func dig_asking() -> bool:
	return dig_on() and dig.down() and dig_view.is_empty()

func dig_viewing() -> bool:
	return dig_on() and not dig_view.is_empty()


func dig_picking() -> bool:
	return dig_on() and not dig.offer.is_empty()

func _dig_choose(i: int) -> void :
	if dig == null: return
	if dig.choose(i) == "": return
	screen_guard = 0.2



func _dig_ad_step(delta: float) -> void :
	if dig == null or dig.end >= 0.0 or dig.down() or dig_picking() or not dig.room.is_empty() or dig.wake > 0.0 or dig.count > 0.0: return
	if not dig_ad.is_empty():
		dig_ad.age += delta
		if dig_ad.age >= T.DIG_AD_STAY + T.TOWER_AD_FADE:
			dig_ad = {}
			dig_ad_wait = rng.randf_range(T.DIG_AD_GAP[0], T.DIG_AD_GAP[1])
		return
	if dig_ad_wait < 0.0:
		if dig.rooms >= 1: dig_ad_wait = rng.randf_range(T.DIG_AD_FIRST[0], T.DIG_AD_FIRST[1])
		return
	dig_ad_wait -= delta
	if dig_ad_wait > 0.0 or dig.room_next - dig.depth <= T.DIG_AD_HUSH: return
	if rng.randf() < T.DIG_NOTICE: _dig_notice_spawn()
	else: _dig_ad_spawn()


func dig_ad_top() -> float:
	return T.DIG_TOP_Y + (T.DIG_AD_ROWS + 0.5) * T.DIG_CELL


func _dig_ad_spawn(pic: String = "", side: float = 0.0) -> void :
	if pic == "": pic = ad_pick()
	if side == 0.0: side = -1.0 if rng.randf() < 0.5 else 1.0
	var top = dig_ad_top() + AD_RIM
	var low = view().y - 18.0
	var ratio = ad_ratio(pic)

	var half = T.COLUMN_W * 0.5 - T.DIG_CELL
	var h = minf(minf(T.DIG_AD_W, half) * ratio, low - top)
	if h < 140.0:
		dig_ad_wait = rng.randf_range(T.DIG_AD_GAP[0], T.DIG_AD_GAP[1])
		return
	var w = h / ratio
	if ad_is_tip(pic) and minf(w, h) < T.AD_TIP_LEAST:
		_dig_ad_spawn(ad_plain(pic), side)
		return
	var x0 = col_x() + T.DIG_CELL + (0.0 if side < 0.0 else half)
	var x = x0 + rng.randf_range(0.0, maxf(0.0, half - w))
	dig_ad = {"kind": "ad", "pic": pic, "rect": Rect2(x, rng.randf_range(top, low - h), w, h), "age": 0.0, "side": side}
	sound.play("ui", 0.6, -6.0)


func _dig_notice_spawn(line: int = -1) -> void :
	if line < 0: line = rng.randi() % T.NOTICES.size()
	var r = Rect2(col_x() + 16.0, view().y - T.NOTICE_H - 22.0, T.COLUMN_W - 32.0, T.NOTICE_H)
	if r.position.y < dig_ad_top():
		dig_ad_wait = rng.randf_range(T.DIG_AD_GAP[0], T.DIG_AD_GAP[1])
		return
	dig_ad = {"kind": "notice", "line": line, "rect": r, "age": 0.0}
	sound.play("ui", 1.25, -6.0)


func dig_ad_alpha() -> float:
	if dig_ad.is_empty(): return 0.0
	var a = clampf(dig_ad.age / (0.12 if dig_ad.kind == "notice" else T.AD_FADE), 0.0, 1.0)
	return a * (1.0 - clampf((dig_ad.age - T.DIG_AD_STAY) / T.TOWER_AD_FADE, 0.0, 1.0))



func dig_ad_box() -> Rect2:
	var t: float = dig_ad.age
	var r: Rect2 = dig_ad.rect
	if dig_ad.kind == "notice":
		var land = clampf(t / 0.22, 0.0, 1.0)
		var g = clampf((t - T.DIG_AD_STAY) / T.TOWER_AD_FADE, 0.0, 1.0)
		r.position.y += (r.size.y + 40.0) * (1.0 - land) * (1.0 - land) + (r.size.y + 60.0) * g * g
		return r
	if t < T.AD_FALL: r.position.y = maxf(dig_ad_top() + AD_RIM, r.position.y - T.AD_DROP * 0.5 * (1.0 - pow(t / T.AD_FALL, 2.0)))
	return r


func dig_room_row() -> int:
	if not dig.room.is_empty(): return int(dig.room.row)
	var before = Dig.room_above(dig.room_next - 1)
	return before if before >= 0 and dig.depth - before < T.DIG_ROOM_ROWS + 12 else dig.room_next


func dig_king_spot() -> Vector2:
	return dig_spot(Dig.center(T.DIG_COLS - 3) + 14.0, (dig_room_row() + T.DIG_ROOM_ROWS) * T.DIG_CELL)

func dig_fan_spot() -> Vector2:
	return dig_spot(Dig.center(2) - 14.0, (dig_room_row() + T.DIG_ROOM_ROWS) * T.DIG_CELL)


func _dig_rubble(c: int, r: int) -> void :
	for i in range(7):
		var dir = Vector2.from_angle(fx_rng.randf() * TAU)
		dig_bits.append({"p": Vector2(Dig.center(c), Dig.center(r)) + dir * fx_rng.randf_range(4.0, 26.0), 
			"v": dir * fx_rng.randf_range(90.0, 260.0) + Vector2(0.0, -120.0), "age": 0.0, "life": fx_rng.randf_range(0.35, 0.6), 
			"size": fx_rng.randf_range(6.0, 12.0), "tone": DIG_ROCK_TONE.darkened(fx_rng.randf_range(0.0, 0.25))})

const DIG_ROCK_TONE = Color("b9b6b0")


func _dig_twinkle(at: Vector2, count: int, hues: Array) -> void :
	for i in range(count):
		var dir = Vector2.from_angle(fx_rng.randf() * TAU)
		sparks.append({"p": at + dir * 10.0, "v": dir * fx_rng.randf_range(70.0, 190.0), "age": 0.0, "life": fx_rng.randf_range(0.28, 0.48), 
			"color": Color(hues[i % hues.size()]), "size": fx_rng.randf_range(13.0, 21.0), "shape": "star", "turn": fx_rng.randf_range(-0.4, 0.4), 
			"spin": fx_rng.randf_range(-3.0, 3.0)})


func _dig_crumbs(r: int) -> void :
	if dig_bits.size() > 70: return
	var tone = dig_tone(r)
	for i in range(2):
		var dir = Vector2.from_angle(fx_rng.randf_range( - PI, 0.0))
		dig_bits.append({"p": Vector2(dig.x, dig.y) + Vector2(fx_rng.randf_range(-26.0, 26.0), fx_rng.randf_range(-10.0, 26.0)), 
			"v": dir * fx_rng.randf_range(60.0, 190.0) + Vector2(0.0, dig.speed() * 0.6), "age": 0.0, "life": fx_rng.randf_range(0.3, 0.55), 
			"size": fx_rng.randf_range(4.0, 8.0), "tone": tone.darkened(fx_rng.randf_range(0.05, 0.3))})


func dig_units() -> int:
	return 0 if dig == null else dig.units()


func _dig_pay() -> void :
	if dig == null: return

	var best = dig.end >= 0.0 and _pass_best(dig_beat() or dig_beat_deep())
	var due = dig_units() - dig_paid
	if due <= 0:
		if best: _save_progress()
		return
	dig_paid += due
	_pass_add(due)
	dig_got = minf(dig_got + _give(due, T.MINI_FOOD_CUT), FOOD_MOST)
	_save_progress()


func _dig_record() -> void :
	if dig == null: return
	if dig.score >= 1: rank.offer("dig", {"score": dig.score, "depth": dig.depth, "time": mini_seconds()})
	if dig.score <= dig_best and dig.depth <= dig_deep: return
	dig_best = maxi(dig_best, dig.score)
	dig_deep = maxi(dig_deep, dig.depth)
	_save_progress()


func dig_beat(include_first: bool = false) -> bool:
	return dig != null and (include_first or dig_prev > 0) and dig.score > dig_prev

func dig_beat_deep(include_first: bool = false) -> bool:
	return dig != null and (include_first or dig_prev_deep > 0) and dig.depth > dig_prev_deep

func dig_on() -> bool:
	return title and dig != null


func dig_spot(x: float, y: float) -> Vector2:
	var k = clampf(dig_in / T.DIG_IN, 0.0, 1.0)
	return Vector2(col_x() + x, T.DIG_TOP_Y + y - dig.y + (1.0 - ease(k, 0.35)) * 400.0)


func dig_tone(r: int) -> Color:
	var n = T.DIG_LAYERS.size()
	var i = Dig.layer_of(r)
	var here = Color(T.DIG_LAYERS[i].color)
	var into = maxi(r, 0) % T.DIG_LAYER
	if r >= T.DIG_LAYER and into < 3: return Color(T.DIG_LAYERS[posmod(i - 1, n)].color).lerp(here, 0.5 + (into + 0.5) / 6.0)
	if T.DIG_LAYER - into <= 3: return here.lerp(Color(T.DIG_LAYERS[(i + 1) % n].color), 0.5 - (T.DIG_LAYER - into - 0.5) / 6.0)
	return here


func dig_soil_tint(r: int, mood: Color) -> Color:
	var t = dig_tone(r)
	var m = Color.WHITE.lerp(mood, clampf(1.0 - r / 6.0, 0.0, 1.0))
	return Color(t.r * m.r / DIG_SOIL_LIGHT, t.g * m.g / DIG_SOIL_LIGHT, t.b * m.b / DIG_SOIL_LIGHT)


func dig_end_rect() -> Rect2:
	var tall = end_tall(dig_end_lines()) + END_ROW
	var y = minf(maxf(T.DIG_TOP_Y + 150.0, view().y * 0.46), view().y - tall - 24.0)
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 260.0, y, 520.0, tall)


func dig_end_lines() -> Array:
	var d = dig

	var tally = ("최고 점수 %s점! · 보물 %s개" if dig_beat() else "점수 %s점 · 보물 %s개") % [comma(d.score), comma(d.gem_count())]
	var out = [[L(MINI_QUIT_HEAD) if d.why == "quit" else "쿵! 부딪혔어요!", JUA, 58, INK, 78.0], 
		[("가장 깊이 %sm!" if dig_beat_deep() else "%sm 내려갔어요") % comma(d.depth), JUA, 40, LOGO_PINK if dig_beat_deep() else INK, 54.0], 
		[tally, BODY, fit_size(BODY, tally, 28, 460.0), LOGO_PINK if dig_beat() else Color(INK, 0.8), 44.0]]
	if d.bonus > 0:

		var parts = []
		if d.rooms > 0: parts.append("왕의 방 %s번" % comma(d.rooms))
		if d.rares > 0: parts.append("레어 %s마리" % comma(d.rares))
		var extra = "%s · 덤 +%s" % [" · ".join(parts), big_text(unit_value(d.bonus, T.MINI_FOOD_CUT))]
		out.append([extra, BODY, fit_size(BODY, extra, 26, 460.0), INK, 42.0])
	out.append_array(_end_pass_lines())
	if dig_got > 0: out.append(["고구마 +%s" % big_text(dig_got * count_k(d.end)), JUA, 44, GOLD.darkened(0.25), 60.0])
	return out


const DIG_ASK_H: = 280.0
const DIG_ASK_HEAD = "광고 보고 이어하기"
const DIG_ASK_SUB = "부딪힌 자리에서 다시 내려가요 · 남은 %d번"

func dig_ask_rect() -> Rect2:
	var y = minf(maxf(T.DIG_TOP_Y + 150.0, view().y * 0.46), view().y - DIG_ASK_H - 24.0)
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 260.0, y, 520.0, DIG_ASK_H)

func dig_ask_buttons() -> Array:
	var e = dig_ask_rect()
	var y = e.end.y - END_PAD - END_BUTTON_H
	var w = (e.size.x - 60.0 - 20.0) * 0.5
	return [{"id": "dig_watch", "rect": Rect2(e.position.x + 30.0, y, w, END_BUTTON_H), "frame": "button_primary"}, 
		{"id": "dig_giveup", "rect": Rect2(e.position.x + 30.0 + w + 20.0, y, w, END_BUTTON_H), "frame": "button"}]


func ad_view_rect(pic: String) -> Rect2:
	var ratio = ad_ratio(pic)
	var room = view().y - 2.0 * DIG_VIEW_EDGE
	var h = minf(T.DIG_VIEW_W * ratio, room)
	var w = h / ratio
	return Rect2(col_x() + (T.COLUMN_W - w) * 0.5, DIG_VIEW_EDGE + (room - h) * 0.42, w, h)

func dig_view_rect() -> Rect2:
	return ad_view_rect(dig_view.pic)


const DIG_VIEW_EDGE: = 150.0
const DIG_VIEW_LINE = "광고가 끝나면 이어서 내려가요"


func ad_view_clock(r: Rect2) -> Rect2:
	return Rect2(r.end.x - 76.0, r.position.y + 10.0, 66.0, 32.0)

func dig_view_clock() -> Rect2:
	return ad_view_clock(dig_view_rect())



func ad_view_texts(seen: Dictionary, line: String) -> Array:
	var vr = ad_view_rect(seen.pic)
	var a = clampf(float(seen.age) / 0.25, 0.0, 1.0)
	var left = int(ceilf(maxf(0.0, T.DIG_VIEW_TIME - float(seen.shown) - 0.001)))
	var out = [{"rect": ad_tag_rect(vr).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("광고"), "font": BODY, "size": 20, "color": Color.WHITE, "align": CENTER}, 
		{"rect": ad_view_clock(vr).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": "%d초" % left, "font": BODY, "size": 20, "color": Color.WHITE, "align": CENTER}, 
		{"rect": Rect2(col_x() + 40.0, vr.end.y + 34.0, T.COLUMN_W - 80.0, 40.0), "text": line, "font": BODY, "size": 26, "color": PAPER, "align": CENTER}]
	out.append_array(ad_words(vr, seen.pic, a, ad_view_low(vr)))
	var go = ad_artist_rect(vr).grow_individual(-16.0, -8.0, -16.0, -12.0)
	out.append({"rect": go, "text": AD_ARTIST_GO, "font": JUA, "size": fit_size(JUA, AD_ARTIST_GO, 30, go.size.x), "color": INK, "align": CENTER, "alpha": a})
	return out



const AD_ARTIST_GO = "루뺘 작가님 보러 가기"

func ad_artist_rect(vr: Rect2) -> Rect2:
	return Rect2(col_x() + (T.COLUMN_W - 520.0) * 0.5, vr.end.y + 92.0, 520.0, 76.0)


func ad_view_low(vr: Rect2) -> float:
	return tower_ad_bar(vr).position.y - 4.0 - 30.0 - AD_VIEW_LUP_W * 1.05 - 6.0

const AD_VIEW_LUP_W: = 104.0




func ad_view_new(pic: String, twist: int = -1) -> Dictionary:
	if twist < 0:
		twist = 0
		if fx_rng.randf() < T.AD_BACK_SHARE: twist = 2 if fx_rng.randf() < T.AD_STALL_SHARE else 1
	var lup: String = T.CLING_LUPS[fx_rng.randi() % T.CLING_LUPS.size()]
	var back_at = fx_rng.randf_range(T.AD_BACK_AT[0], T.AD_BACK_AT[1]) if twist > 0 else -1.0
	return {"pic": pic, "age": 0.0, "shown": 0.0, "phase": "go", "t": 0.0, "lup": lup, "back_at": back_at, "stall": twist == 2, "twist": twist}




func _ad_view_step(seen: Dictionary, delta: float) -> bool:
	seen.age += delta
	var left = delta
	while left > 0.0:
		if seen.phase == "back":
			var use = minf(left, maxf(0.0, T.AD_BACK_TIME - seen.t))
			seen.t += use
			left -= use
			seen.shown = maxf(0.0, seen.back_from - T.AD_BACK * clampf(seen.t / T.AD_BACK_TIME, 0.0, 1.0))
			if seen.t >= T.AD_BACK_TIME - 1e-06:
				seen.phase = "go"
				seen.t = 0.0
		elif seen.phase == "stall":
			var use = minf(left, maxf(0.0, T.AD_STALL - seen.t))
			seen.t += use
			left -= use
			if seen.t >= T.AD_STALL - 1e-06:
				seen.phase = "go"
				seen.stall = false
				seen.t = 0.0
		else:
			var stop: float = T.DIG_VIEW_TIME
			var next = ""
			if seen.back_at >= 0.0:
				stop = seen.back_at
				next = "back"
			elif seen.stall and seen.has("back_from"):
				stop = T.AD_STALL_AT
				next = "stall"
			var use = minf(left, maxf(0.0, stop - seen.shown))
			seen.shown += use
			seen.t += use
			left -= use
			if seen.shown >= stop - 1e-06:
				seen.shown = stop
				if next == "": return true
				if next == "back":
					seen.back_from = stop
					seen.back_at = -1.0
				seen.phase = next
				seen.t = 0.0
	return false


func dig_badge_rect(i: int) -> Rect2:
	return Rect2(col_x() + 26.0 + (i % 4) * 50.0, T.HUD_TOP + 14.0 + (i / 4) * 50.0, 44.0, 44.0)

func dig_boost_rect(i: int, n: int) -> Rect2:
	var wide = n * 44.0 + (n - 1) * 8.0
	var x = clampf(dig_spot(dig.x, dig.y).x - wide * 0.5, col_x() + T.DIG_CELL, col_x() + T.COLUMN_W - T.DIG_CELL - wide)
	return Rect2(x + i * 52.0, T.DIG_TOP_Y - 122.0, 44.0, 44.0)


const DIG_PAL_HINT = "묻힌 루뺘를 파면 그 루뺘로 변신해요"

const DIG_RORO_HINT = "플로로 — 닿으면 끝 · 튼튼 · 방패 땐 쫓아내요"


func dig_smash_text(e: Dictionary) -> String:
	var n = int(e.get("chain", 1))
	return "+%d" % int(e.points) if n < 2 else "%d연속 +%d" % [n, int(e.points)]
const DIG_RORO_TELLS: = 3

func dig_roro_ahead() -> bool:
	return dig.roros.any( func(o): return o.row > dig.depth and o.row <= dig.depth + 8)

func dig_pal_hint() -> bool:
	if dig.saved + dig.rares > 0: return false
	return dig.pals.keys().any( func(k): return k / 16 > dig.depth and k / 16 <= dig.depth + 8)


func dig_fever_bar() -> Rect2:
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 90.0, T.HUD_TOP + 100.0, 180.0, 8.0)


func dig_texts() -> Array:
	var out = []
	if dig_in < T.DIG_IN: return out
	var d = dig
	var cx = col_x()

	if dig_picking():
		out.append_array(mini_card_texts("능력 고르기 · %sm" % comma(d.depth), "고른 능력은 이번 판에서만 들어요"))
		return out

	if dig_viewing():
		out.append_array(ad_view_texts(dig_view, DIG_VIEW_LINE))
		return out
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP - 4.0, 340.0, 60.0), "text": "%sm" % comma(d.depth), "font": JUA, "size": 44, "color": INK, 
		"align": CENTER, "outline": 8, "edge": PAPER})

	if not dig_ad.is_empty():
		var ad_r = dig_ad_box()
		if dig_ad.kind == "notice": out.append_array(notice_texts(ad_r, dig_ad.line, dig_ad_alpha(), {}))
		else:
			out.append({"rect": ad_tag_rect(ad_r).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("광고"), "font": BODY, "size": 20, "color": Color(1.0, 1.0, 1.0, dig_ad_alpha()), "align": CENTER})
			out.append_array(ad_words(ad_r, dig_ad.pic, dig_ad_alpha(), tower_ad_bar(ad_r).position.y - 6.0))

	if d.end < 0.0 and not d.down():
		var marks = d.boosts()
		for i in range(marks.size()):
			var b = dig_boost_rect(i, marks.size())
			out.append({"rect": Rect2(b.end.x - 26.0, b.end.y - 26.0, 30.0, 30.0), "text": str(marks[i][1]), "font": JUA, "size": 24, "color": INK, "align": CENTER, 
				"outline": 6, "edge": PAPER})

	if dig_asking():
		var e = dig_ask_rect()
		var fade = clampf(d.stun / 0.25, 0.0, 1.0)
		out.append({"rect": Rect2(e.position.x + 30.0, e.position.y + END_PAD + 4.0, e.size.x - 60.0, 64.0), "text": DIG_ASK_HEAD, "font": JUA, "size": 46, "color": Color(INK, fade), "align": CENTER})
		var ask_sub = DIG_ASK_SUB % (dig.revives - dig.revived)
		out.append({"rect": Rect2(e.position.x + 30.0, e.position.y + END_PAD + 78.0, e.size.x - 60.0, 40.0), "text": ask_sub, "font": BODY, 
			"size": fit_size(BODY, ask_sub, 24, e.size.x - 60.0), "color": Color(INK, 0.8 * fade), "align": CENTER})
		for b in buttons():
			if b.id == "dig_watch": out.append({"rect": b.rect.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": "보기", "font": JUA, "size": 38, "color": INK, "align": CENTER})
			elif b.id == "dig_giveup": out.append({"rect": b.rect.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": "그만", "font": JUA, "size": 38, "color": INK, "align": CENTER})


	if d.count > 0.0 and d.end < 0.0 and not d.down():
		var t = 1.0 - (d.count - floorf(d.count - 0.0001))
		var g = clampf(t / 0.3, 0.0, 1.0) - 1.0
		var back = 1.0 + 2.70158 * g * g * g + 1.70158 * g * g
		var pop = lerpf(0.55, 1.0, back) * lerpf(1.0, 0.88, smoothstep(0.3, 1.0, t))
		var alpha = clampf(t / 0.12, 0.0, 1.0) * (1.0 - smoothstep(0.8, 1.0, t))
		out.append({"rect": Rect2(cx, view().y * 0.36, T.COLUMN_W, 190.0), "text": str(ceili(d.count)), "font": JUA, "size": 150, "color": INK, 
			"align": CENTER, "outline": 14, "edge": PAPER, "pop": pop, "alpha": alpha})
	var sub = "%s점 · 최고 %s점" % [comma(d.score), comma(maxi(dig_best, d.score))]
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP + 56.0, 340.0, 38.0), "text": sub, "font": BODY, "size": fit_size(BODY, sub, 27, 340.0), "color": Color(INK, 0.8), 
		"align": CENTER, "outline": 7, "edge": PAPER})
	if d.end < 0.0 and d.flips < 2:
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 130.0, T.COLUMN_W - 80.0, 40.0), "text": "누를 때마다 방향을 바꿔요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 174.0, T.COLUMN_W - 80.0, 40.0), "text": "바위와 벽에 닿으면 끝나요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
	elif d.end < 0.0 and not d.down() and dig_flash.is_empty() and dig_roro_now and dig_roro_ahead():
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 130.0, T.COLUMN_W - 80.0, 40.0), "text": DIG_RORO_HINT, "font": BODY, "size": fit_size(BODY, DIG_RORO_HINT, 27, T.COLUMN_W - 96.0), 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
	elif d.end < 0.0 and not d.down() and dig_flash.is_empty() and dig_pal_hint():

		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 130.0, T.COLUMN_W - 80.0, 40.0), "text": DIG_PAL_HINT, "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
	if not dig_flash.is_empty() and d.end < 0.0:

		var age: float = dig_flash.age
		var fade = clampf(age / 0.15, 0.0, 1.0) * (1.0 - clampf((age - (DIG_FLASH_TIME - 0.4)) / 0.4, 0.0, 1.0))
		var wide = T.COLUMN_W - 140.0
		out.append({"rect": Rect2(cx + 70.0, T.HUD_TOP + 126.0 - age * 14.0, wide, 64.0), "text": dig_flash.text, "font": JUA, "size": fit_size(JUA, dig_flash.text, 42, wide - 16.0), 
			"color": Color(GOLD.darkened(0.15), fade), "align": CENTER, "outline": 8, "edge": Color(PAPER, fade)})
	for p in dig_pops:

		var at = dig_spot(p.x, p.y)

		var pop_y: float = at.y - 60.0 - p.age * 60.0
		var fade = (1.0 - clampf((p.age - (DIG_POP_TIME - 0.3)) / 0.3, 0.0, 1.0)) * clampf((pop_y - (T.HUD_TOP + 196.0)) / 50.0, 0.0, 1.0)
		out.append({"rect": Rect2(at.x - 70.0, pop_y, 140.0, 40.0), "text": p.text, "font": JUA, "size": 30 + 2 * int(p.tier), 
			"color": Color(GOLD.darkened(0.15), fade), "align": CENTER, "outline": 7, "edge": Color(PAPER, fade)})
	if d.end >= 0.0: out.append_array(_end_texts(dig_end_rect(), dig_end_lines()))
	return out



func _draw_dig_ground(size: Vector2) -> void :
	var cx = col_x()
	var cell = T.DIG_CELL
	var top = dig_spot(0.0, 0.0).y
	var mood = field_tint(Color.WHITE)
	var soil: Texture2D = art.dig_soil
	var tile = float(soil.get_width())
	var wrap = int(tile / cell)
	for r in range(maxi(0, int(floorf( - top / cell))), int(floorf((size.y - top) / cell)) + 1):
		var y = top + r * cell
		var tone = dig_soil_tint(r, mood)
		var src_y = (r % wrap) * cell
		var x = fposmod(cx, tile) - tile
		while x < size.x:
			draw_texture_rect_region(soil, Rect2(x, y, tile, cell), Rect2(0.0, src_y, tile, cell), tone)
			x += tile
		if not T.DIG_LAYERS[Dig.layer_of(r)].has("roro"): continue
		for c in range(1, T.DIG_COLS - 1):
			if dig.cell(c, r) == Dig.SOIL and (c * 31 + r * 17) % 5 == 0:
				draw_texture_rect(art["dig_root_%d" % ((c + r) % 3)], Rect2(cx + c * cell, y, cell, cell), false, Color(dig_tone(r).lightened(0.35), 0.5))

	var pts: Array = dig.trail + [Vector2(dig.x, dig.y)]
	for lip in [true, false]:
		var wide = DIG_BORE + 12.0 if lip else DIG_BORE
		var dark = DIG_LIP_DARK if lip else DIG_HOLE_DARK
		for o in dig.roros: _draw_dig_bore(Vector2(o.lo - 2.0, Dig.center(o.row)), Vector2(o.hi + 2.0, Dig.center(o.row)), wide, dark, mood, size)
		for i in range(pts.size() - 1): _draw_dig_bore(pts[i], pts[i + 1], wide, dark, mood, size)

		var row_top = int(floorf( - top / cell))
		var row_low = int(floorf((size.y - top) / cell))
		for room_row in Dig.room_tops():
			if room_row > row_low: break
			if room_row + T.DIG_ROOM_ROWS < row_top: continue
			var t = dig_soil_tint(room_row + 2, mood)
			var hue = Color(t.r * DIG_SOIL_LIGHT * dark, t.g * DIG_SOIL_LIGHT * dark, t.b * DIG_SOIL_LIGHT * dark)
			var at = dig_spot(cell, room_row * cell)
			_draw_flat(Rect2(at, Vector2(T.COLUMN_W - 2.0 * cell, T.DIG_ROOM_ROWS * cell)).grow(6.0 if lip else 0.0), hue, 40.0 if lip else 34.0)

	var gy = top - 30.0
	if gy < -140.0: return
	var gx = fposmod(cx + 180.0, 512.0) - 512.0
	while gx < size.x:
		draw_texture_rect(art.field_grass, Rect2(gx, gy - 22.0, 512.0, 110.0), false, mood)
		gx += 512.0
	var clump: Texture2D = art.field_clump
	for k in range(-2, 3):
		for c in [[18.0, 0.62, 6.0], [292.0, 0.42, 16.0], [566.0, 0.52, 2.0]]:
			var w = clump.get_width() * c[1]
			var h = clump.get_height() * c[1]
			var x = cx + c[0] + k * T.COLUMN_W
			if x + w < 0.0 or x > size.x: continue
			draw_texture_rect(clump, Rect2(x, gy + c[2] - h * 0.85, w, h), false, mood)


func _draw_dig_bore(a: Vector2, b: Vector2, wide: float, dark: float, mood: Color, size: Vector2) -> void :
	var cut = wide * 0.5 + DIG_BORE_TOP
	if a.y < cut:
		if b.y <= cut: return
		a = a.lerp(b, (cut - a.y) / (b.y - a.y))
	var n = maxi(1, int(ceilf(a.distance_to(b) / 40.0)))
	for i in range(n):
		var p = a.lerp(b, float(i) / n)
		var q = a.lerp(b, float(i + 1) / n)
		var sp = dig_spot(p.x, p.y)
		var sq = dig_spot(q.x, q.y)
		if maxf(sp.y, sq.y) < - wide or minf(sp.y, sq.y) > size.y + wide: continue
		var t = dig_soil_tint(int(floorf(q.y / T.DIG_CELL)), mood)
		var hue = Color(t.r * DIG_SOIL_LIGHT * dark, t.g * DIG_SOIL_LIGHT * dark, t.b * DIG_SOIL_LIGHT * dark)
		if i == 0: draw_circle(sp, wide * 0.5, hue)
		draw_line(sp, sq, hue, wide)
		draw_circle(sq, wide * 0.5, hue)


func _draw_dig_gem(at: Vector2, tier: int, t: float) -> void :
	var tex: Texture2D = art.potato if tier == 0 else art["dig_potato_%d" % tier]
	var w = 50.0
	var h = w * tex.get_height() / tex.get_width()
	_dst(at + Vector2(0.0, 4.0), 0.0, Vector2(1.0, 0.86))
	draw_circle(Vector2.ZERO, 35.0, Color(0.0, 0.0, 0.0, 0.13))
	_dst(Vector2.ZERO)
	draw_texture_rect(tex, Rect2(at.x - w * 0.5, at.y - h * 0.5 + sin(t * 2.4) * 2.0, w, h), false)
	if tier > 0:
		var k = 0.5 + 0.5 * sin(t * 3.1)
		var s = 14.0 + 12.0 * k
		draw_texture_rect(art.sky_twinkle, Rect2(at.x + 15.0 - s * 0.5, at.y - 22.0 - s * 0.5, s, s), false, Color(1.0, 1.0, 1.0, 0.35 + 0.6 * k))


func _draw_dig_pal(at: Vector2, p: Dictionary, t: float) -> void :
	var tex = tower_tex(p.id)
	var w = T.DIG_PAL_W
	var h = w * tex.get_height() / tex.get_width()
	if h > w * 1.1:
		h = w * 1.1
		w = h * tex.get_width() / tex.get_height()
	_dst(at + Vector2(0.0, 4.0), 0.0, Vector2(1.0, 0.86))
	draw_circle(Vector2.ZERO, 39.0, Color(0.0, 0.0, 0.0, 0.13))
	_dst(Vector2.ZERO)
	if p.rare: draw_circle(at, 34.0 + 3.0 * sin(t * 5.0), Color(PAIR_GLOW, 0.34))
	else: draw_circle(at, 33.0, Color(PAPER, 0.2))
	_dst(at, sin(t * 6.0) * 0.07)
	draw_texture_rect(tex, Rect2( - w * 0.5, - h * 0.5, w, h), false)
	_dst(Vector2.ZERO)
	if p.rare:
		var k = 0.5 + 0.5 * sin(t * 3.1)
		var s = 16.0 + 12.0 * k
		draw_texture_rect(art.sky_twinkle, Rect2(at.x + 20.0 - s * 0.5, at.y - 26.0 - s * 0.5, s, s), false, Color(1.0, 1.0, 1.0, 0.4 + 0.6 * k))


func _draw_dig_stand(tex: Texture2D, foot: Vector2, w: float, hop: float, flip_x: bool = false) -> void :
	var h = w * tex.get_height() / tex.get_width()
	_dst(foot - Vector2(0.0, hop), 0.0, Vector2(-1.0 if flip_x else 1.0, 1.0))
	draw_texture_rect(tex, Rect2( - w * 0.5, - h, w, h), false)
	_dst(Vector2.ZERO)


func dig_hop_k() -> float:
	return sin(dig_hop / DIG_HOP_TIME * PI) if dig_hop >= 0.0 else 0.0



func _draw_dig() -> void :
	var now = Time.get_ticks_msec() / 1000.0
	var d = dig
	var cx = col_x()
	var cell = T.DIG_CELL
	var size = view()
	var top = dig_spot(0.0, 0.0).y
	var r0 = maxi(0, int(floorf( - top / cell)) - 1)
	var r1 = int(floorf((size.y - top) / cell))

	var mine = look_art(my_look())
	if top > -260.0: _draw_dig_stand(mine, dig_spot(Dig.center(1) + 24.0, -8.0), T.DIG_FAN_W, dig_hop_k() * 40.0 if d.rooms == 0 else 0.0)
	var room_row = dig_room_row()
	var room_at = dig_spot(0.0, room_row * cell).y
	if room_at < size.y + 40.0 and room_at + T.DIG_ROOM_ROWS * cell > -40.0:
		var hop = dig_hop_k() if d.rooms > 0 else 0.0
		_draw_dig_stand(mine, dig_fan_spot(), T.DIG_FAN_W, hop * 44.0 + absf(sin(now * 2.2)) * 4.0)
		_draw_dig_stand(tower_tex(T.DIG_KING), dig_king_spot(), T.DIG_KING_W, hop * 30.0 + absf(sin(now * 1.7 + 1.0)) * 4.0, true)
	for r in range(r0, r1 + 1):
		for c in range(1, T.DIG_COLS - 1):
			var kind = d.cell(c, r)
			if kind == Dig.GEM: _draw_dig_gem(dig_spot(Dig.center(c), Dig.center(r)), int(d.gems.get(Dig.key(c, r), 0)), now + c * 1.7 + r * 0.9)
			elif kind == Dig.PAL and d.pals.has(Dig.key(c, r)): _draw_dig_pal(dig_spot(Dig.center(c), Dig.center(r)), d.pals[Dig.key(c, r)], now + c * 1.3 + r * 0.7)

	for r in range(r0, r1 + 1):
		for c in range(1, T.DIG_COLS - 1):
			if d.cell(c, r) != Dig.ROCK: continue
			var look = d.rock_look(c, r)
			if look < 0: continue
			var at = dig_spot(c * cell, r * cell) - Vector2(12.0, 12.0)
			if look == 3: draw_texture_rect(art.dig_rock_big, Rect2(at, Vector2(cell * 2.0 + 24.0, cell * 2.0 + 24.0)), false)
			else: draw_texture_rect(art["dig_rock_%d" % look], Rect2(at, Vector2(cell + 24.0, cell + 24.0)), false)

	var wall: Texture2D = art.dig_wall
	var wrap = int(wall.get_height() / cell)
	for r in range(r0, r1 + 1):
		var y = top + r * cell
		var src = Rect2(0.0, (r % wrap) * cell, wall.get_width(), cell)
		draw_texture_rect_region(wall, Rect2(cx, y, wall.get_width(), cell), src)
		_dst(Vector2(cx + T.COLUMN_W, y), 0.0, Vector2(-1.0, 1.0))
		draw_texture_rect_region(wall, Rect2(0.0, 0.0, wall.get_width(), cell), src)
		_dst(Vector2.ZERO)
	for b in dig_bits:
		var k: float = b.age / b.life
		draw_circle(dig_spot(b.p.x, b.p.y), b.size * (1.0 - 0.5 * k), Color(b.tone, 1.0 - k))

	var roro: Texture2D = art.roro
	var rw = T.DIG_RORO_W
	var rh = rw * roro.get_height() / roro.get_width()

	var me = dig_spot(d.x, d.y)
	for o in d.roros:
		var at = dig_spot(o.x, Dig.center(o.row))
		if at.y < - rh or at.y > size.y + rh: continue
		var scared = d.tough() and d.end < 0.0 and at.distance_to(me) < 320.0
		var jit = Vector2(sin(now * 41.0 + o.row) * 2.5, 0.0) if scared else Vector2.ZERO
		_dst(at + jit - Vector2(0.0, 3.0 * absf(sin(now * 7.0 + o.row))), 0.0, Vector2(float(o.dir), 1.0))
		draw_texture_rect(roro, Rect2( - rw * 0.5, - rh * 0.6, rw, rh), false)
		_dst(Vector2.ZERO)
		if scared:
			var drop = at + Vector2(rw * 0.34 * - float(o.dir), - rh * 0.55 + 4.0 * fposmod(now * 1.6, 1.0))
			draw_circle(drop, 6.0, Color("9fd8ff"))
			draw_colored_polygon(PackedVector2Array([drop + Vector2(-5.5, -1.0), drop + Vector2(5.5, -1.0), drop + Vector2(0.0, -12.0)]), Color("9fd8ff"))

	var at = dig_spot(d.x, d.y)
	for f in dig_flies:
		var from = dig_spot(f.x, f.y)
		if f.kind == "pal":
			var dive = ease(f.age / DIG_PULL_TIME, 2.0)
			var tex_p = tower_tex(f.id)
			var wp = T.DIG_PAL_W * (1.0 - 0.45 * dive)
			var hp = minf(wp * tex_p.get_height() / tex_p.get_width(), wp * 1.1)
			var p = from.lerp(at, dive) - Vector2(0.0, 40.0 * sin(dive * PI))
			draw_texture_rect(tex_p, Rect2(p.x - wp * 0.5, p.y - hp * 0.5, wp, hp), false)
			continue
		if f.kind == "roro":

			var kr = f.age / DIG_FLY_TIME
			var run = from + Vector2(float(f.dir) * 160.0 * kr, -70.0 * sin(kr * PI))
			_dst(run, float(f.dir) * 0.4 * kr, Vector2(float(f.dir), 1.0))
			draw_texture_rect(roro, Rect2( - rw * 0.5, - rh * 0.6, rw, rh), false, Color(1.0, 1.0, 1.0, 1.0 - kr))
			_dst(Vector2.ZERO)
			continue
		if f.kind == "gem":
			var gem: Texture2D = art.potato if f.tier == 0 else art["dig_potato_%d" % f.tier]
			var pull = ease(f.age / DIG_PULL_TIME, 2.0)
			var gs = Vector2(1.0, float(gem.get_height()) / gem.get_width()) * 50.0 * (1.0 - 0.4 * pull)
			draw_texture_rect(gem, Rect2(from.lerp(at, pull) - gs * 0.5, gs), false)
			continue
		var k = f.age / DIG_FLY_TIME
		var tex_f = tower_tex(f.id)
		var wf = T.DIG_PAL_W * (1.0 + 0.25 * sin(minf(k * 2.0, 1.0) * PI))
		var hf = minf(wf * tex_f.get_height() / tex_f.get_width(), wf * 1.1)
		var up = from - Vector2(0.0, 110.0 * ease(k, 0.4))
		var fade = 1.0 - clampf((k - 0.6) / 0.4, 0.0, 1.0)
		if f.kind == "rare": draw_circle(up, wf * 0.6, Color(PAIR_GLOW, 0.4 * fade))
		draw_texture_rect(tex_f, Rect2(up.x - wf * 0.5, up.y - hf * 0.5, wf, hf), false, Color(1.0, 1.0, 1.0, fade))





	var look = d.form()
	var warn = 0.0
	var white = 0.0
	if look != "" and d.form_left() < T.DIG_FORM_WARN:
		warn = 1.0 - d.form_left() / T.DIG_FORM_WARN
		white = 1.0 - clampf(d.form_left() / DIG_FORM_WHITE, 0.0, 1.0)
	var tex = tower_tex(look if look != "" else T.DIG_LUP)
	var slim = 0.82 if d.taken.has("slim") else 1.0
	var fit = T.DIG_LUP_W / tex.get_width() if look == "" else minf(T.DIG_FORM_W / tex.get_width(), T.DIG_FORM_H / tex.get_height())
	var w = tex.get_width() * fit * slim
	var h = tex.get_height() * fit * slim
	var ang = dig_lean * 0.3
	var hurt = d.end if d.end >= 0.0 else d.stun
	if hurt >= 0.0:
		var k = clampf(hurt / 0.4, 0.0, 1.0)
		at += Vector2( - float(d.dir) * 16.0, -14.0) * sin(k * PI)
		ang += sin(hurt * 34.0) * 0.3 * (1.0 - k) + (sin(now * 5.0) * 0.12 if d.down() else 0.0)
	elif dig_in >= T.DIG_IN and d.room.is_empty() and d.wake <= 0.0 and d.count <= 0.0: ang += sin(now * 16.0) * 0.045
	var playing = hurt < 0.0 and dig_in >= T.DIG_IN
	if playing and d.fever_left > 0.0:
		draw_circle(at, 62.0 + 5.0 * sin(now * 9.0), Color(FEVER_GLOW, 0.28))
		draw_circle(at, 46.0, Color(PAIR_GLOW, 0.3))
	elif playing and (d.smash > 0.0 or d.star > 0.0): draw_circle(at, 58.0 + 4.0 * sin(now * 9.0), Color(1.0, 0.96, 0.86, 0.3))
	if playing and d.shield > 0: draw_arc(at, 54.0, 0.0, TAU, 48, Color(SHIELD, 0.55 + 0.15 * sin(now * 3.0)), 4.0, true)

	if playing and d.tough(): draw_arc(at, 66.0 + 3.0 * sin(now * 6.0), 0.0, TAU, 56, Color(GOLD, 0.5 + 0.2 * sin(now * 6.0)), 3.0, true)
	if dig_glow >= 0.0:
		var g = dig_glow / DIG_GLOW_TIME
		draw_arc(at, 54.0 + 46.0 * g, 0.0, TAU, 48, Color(SHIELD, 0.8 * (1.0 - g)), 6.0 * (1.0 - g) + 1.0, true)
	var blink = 0.55 + 0.45 * absf(sin(now * 14.0)) if playing and (d.wake > 0.0 or d.count > 0.0 or (d.safe > 0.0 and d.smash <= 0.0 and d.star <= 0.0)) else 1.0
	var puff = 1.0
	if dig_poof >= 0.0:
		var pk = dig_poof / DIG_POOF_TIME
		puff += 0.2 * sin(clampf(pk, 0.0, 1.0) * PI)
		for i in range(8):
			var out = Vector2.from_angle(i * TAU / 8.0 + 0.3) * (36.0 + 44.0 * ease(pk, 0.5))
			draw_circle(at + out, 14.0 * (1.0 - 0.5 * pk), Color(1.0, 1.0, 1.0, 0.85 * (1.0 - pk)))
	if playing and warn > 0.0:
		at.y -= 7.0 * absf(sin(now * 17.0)) * warn
		ang += sin(now * 23.0) * 0.09 * warn
	_dst(at, ang, Vector2(puff, puff))
	var lift = 1.0 + 1.6 * white
	draw_texture_rect(tex, Rect2( - w * 0.5, - h * 0.5, w, h), false, Color(lift, lift, lift, blink))
	_dst(Vector2.ZERO)
	if white > 0.0: draw_circle(at, maxf(w, h) * 0.55, Color(1.0, 1.0, 1.0, 0.35 * white))

	if playing:
		var marks = d.boosts()
		for i in range(marks.size()):
			var r = dig_boost_rect(i, marks.size())
			draw_circle(r.get_center(), r.size.x * 0.5 + 3.0, Color(PAPER, 0.85))
			draw_arc(r.get_center(), r.size.x * 0.5 + 3.0, 0.0, TAU, 32, Color(GOLD, 0.8), 2.0, true)
			_draw_fit(tower_tex(marks[i][0]), r.grow(-4.0))

	if not dig_ad.is_empty():
		var a = dig_ad_alpha()
		var r = dig_ad_box()
		var left = clampf(1.0 - dig_ad.age / T.DIG_AD_STAY, 0.0, 1.0)
		if dig_ad.kind == "notice":
			_draw_notice_card(r, a, false)
			var bar = notice_bar(r)
			_draw_flat(bar, Color(INK, 0.1 * a), 3.0)
			if left > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * left, bar.size.y)), Color(NOTICE_BAR, a), 3.0)
		else:
			_draw_ad_board(r, dig_ad.pic, a, false, tower_ad_bar(r).position.y - 6.0)
			var bar = tower_ad_bar(r)
			_draw_flat(bar.grow(2.0), Color(AD_GLASS, 0.5 * a), 5.0)
			if left > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * left, bar.size.y)), Color(1.0, 1.0, 1.0, 0.95 * a), 3.0)

	if d.end < 0.0 and dig_in >= T.DIG_IN and not shot_clean:
		var cards = d.badges()
		for i in range(cards.size()):
			var r = dig_badge_rect(i)
			draw_circle(r.get_center(), r.size.x * 0.5 + 3.0, Color(PAPER, 0.85))
			draw_arc(r.get_center(), r.size.x * 0.5 + 3.0, 0.0, TAU, 32, Color(GOLD, 0.8), 2.0, true)
			_draw_fit(tower_tex(T.DIG_CARDS[cards[i]].pic), r.grow(-5.0))
		var fill = d.fever_left / d.fever_time() if d.fever_left > 0.0 else float(d.fever_n) / T.DIG_FEVER_NEED
		if fill > 0.0:
			var bar = dig_fever_bar()
			_draw_flat(bar.grow(2.0), Color(PAPER, 0.8), 6.0)
			_draw_flat(bar, Color(INK, 0.18), 4.0)
			_draw_flat(Rect2(bar.position, Vector2(maxf(8.0, bar.size.x * fill), bar.size.y)), FEVER_GLOW if d.fever_left > 0.0 else GOLD, 4.0)
	if dig_asking():
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, clampf(d.stun / 0.25, 0.0, 1.0))
		draw_style_box(boxes.popup, dig_ask_rect())
		boxes.popup.modulate_color = Color.WHITE
	if dig_viewing(): _draw_dig_view()
	if d.end >= 0.0:
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, clampf(d.end / 0.25, 0.0, 1.0))
		draw_style_box(boxes.popup, dig_end_rect())
		boxes.popup.modulate_color = Color.WHITE



func _draw_dig_view() -> void :
	_draw_ad_view(dig_view)

func _draw_ad_view(seen: Dictionary) -> void :
	var age: float = seen.age
	var a = clampf(age / 0.25, 0.0, 1.0)
	var size = view()
	draw_rect(Rect2(Vector2(-40.0, -40.0), size + Vector2(80.0, 80.0)), Color(INK, 0.78 * a))
	var r = ad_view_rect(seen.pic)
	_draw_ad_board(r, seen.pic, a, false, ad_view_low(r))
	_draw_glass(ad_view_clock(r), a)
	var bar = tower_ad_bar(r)
	_draw_flat(bar.grow(2.0), Color(AD_GLASS, 0.5 * a), 5.0)
	var done = clampf(float(seen.shown) / T.DIG_VIEW_TIME, 0.0, 1.0)
	if done > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * done, bar.size.y)), Color(1.0, 1.0, 1.0, 0.95 * a), 3.0)

	var tex = tower_tex(seen.get("lup", T.CLING_LUPS[0]))
	var w = AD_VIEW_LUP_W
	var h = w * tex.get_height() / tex.get_width()
	var phase: String = seen.get("phase", "go")
	var beat = age * (9.0 if phase == "back" else 5.2)
	var hop = 0.0 if phase == "stall" else absf(sin(beat))
	var face = 1.0
	var tilt = sin(beat) * 0.08
	if phase == "back": face = -1.0
	elif phase == "stall":
		face = 1.0 if fmod(float(seen.t), 0.8) < 0.4 else -1.0
		tilt = 0.06 * face
	var foot = Vector2(clampf(bar.position.x + bar.size.x * done, r.position.x + w * 0.5 + 6.0, r.end.x - w * 0.5 - 6.0), bar.position.y - 4.0 - hop * 30.0)
	_dst(foot, tilt, Vector2(face * (1.0 + 0.07 * (1.0 - hop)), 1.0 - 0.07 * (1.0 - hop)))
	draw_texture_rect(tex, Rect2( - w * 0.5, - h, w, h), false, Color(1.0, 1.0, 1.0, a))
	_dst(Vector2.ZERO)




func _say(b: Dictionary, now: bool = false) -> void :
	b["age"] = 0.0
	b["fresh"] = 0.0
	if now:



		b["urgent"] = true
		var plain = func(q): return not q.get("shout", false) and not q.get("urgent", false)
		var keep = banners.filter(plain)
		if not banner.is_empty() and plain.call(banner): keep.push_front(banner)
		banners = keep
		banner = b
	elif banner.is_empty(): banner = b
	elif b.get("shout", false):
		if banner.get("shout", false):
			var at = 0
			while at < banners.size() and banners[at].get("shout", false): at += 1
			banners.insert(at, b)
		else:
			banners.push_front(banner)
			banner = b
	else: banners.append(b)


func _shout(text: String, big: bool = false) -> void :
	_say({"title": text, "shout": true, "big": big, "time": T.SHOUT_TIME})


func _next_banner() -> void :
	banner = {} if banners.is_empty() else banners.pop_front()
	if not banner.is_empty(): banner["fresh"] = 0.0

func banner_time(b: Dictionary) -> float:
	return b.get("time", T.BANNER_TIME)



func telling() -> bool:
	return ([banner] + banners).any( func(b): return not b.is_empty() and b.get("title", "") != "" and not b.get("shout", false))



const GAZUA_PAGE: = 5

static func gazua_none() -> Dictionary:
	return {"r": -1, "a": [0.0, 0.0, 0.0, 0.0]}


static func gazua_pick_none() -> Dictionary:
	return {"r": -1, "o": [], "a": 0.0}


static func gazua_replay_none() -> Dictionary:
	return {"r": -1, "a": [0.0, 0.0, 0.0, 0.0], "row": [], "po": [], "pa": 0.0}

func gazua_on() -> bool:
	return title and gazua != null




func gazua_staked() -> float:
	if gazua_bet.r < 0: return 0.0
	var sum = 0.0
	for v in gazua_bet.a: sum += v
	return sum


func _gazua_open() -> void :
	game_info_open = false
	page_swipes.clear()
	_drop_drags()
	gazua = Gazua.new(self)
	screen_guard = maxf(screen_guard, 0.3)

func _gazua_close() -> void :
	if gazua != null: gazua.close()
	gazua = null
	screen_guard = 0.3
	_page_rest()


func _gazua_load(file: ConfigFile) -> void :
	gazua_bet = gazua_none()
	var raw = file.get_value("gazua", "bet", [])
	if raw is Array and raw.size() == 5:
		var r = int(minf(_count(raw[0]), 9000000000000.0))
		for i in range(4): gazua_bet.a[i] = minf(_count(raw[i + 1]), FOOD_MOST)
		gazua_bet.r = r if r > 0 else -1
		if gazua_staked() <= 0.0: gazua_bet = gazua_none()

	gazua_pick = gazua_pick_none()
	var pk = file.get_value("gazua", "pick", [])
	if pk is Array and pk.size() == 6:
		var o = []
		for k in range(4): o.append(int(clampf(_count(pk[k + 2]), 0.0, 9.0)))
		var pr0 = int(minf(_count(pk[0]), 9000000000000.0))
		var pa = minf(_count(pk[1]), FOOD_MOST)
		if pr0 > 0 and pa > 0.0 and o.all( func(v): return v <= 3 and o.count(v) == 1): gazua_pick = {"r": pr0, "o": o, "a": pa}

	gazua_replay = gazua_replay_none()
	var rp = file.get_value("gazua", "replay", [])
	if rp is Array and (rp.size() == 11 or rp.size() == 15):
		var rr = int(minf(_count(rp[0]), 9000000000000.0))
		var row = []
		for k in range(5): row.append(int(minf(_count(rp[k + 5]), 9000000000000.0)))
		var ra = []
		for k in range(4): ra.append(minf(_count(rp[k + 1]), FOOD_MOST))
		var po = []
		for k in range(rp.size() - 11): po.append(int(clampf(_count(rp[k + 11]), 0.0, 9.0)))
		var ok_o = po.is_empty() or po.all( func(v): return v <= 3 and po.count(v) == 1)
		if rr > 0 and row[0] == rr and row.slice(1).all( func(v): return v <= Gazua.TOP) and ok_o:
			gazua_replay = {"r": rr, "a": ra, "row": row, "po": po, "pa": minf(_count(rp[10]), FOOD_MOST)}
	var pr = file.get_value("gazua", "profit", 0.0)
	gazua_profit = clampf(float(pr), - FOOD_MOST, FOOD_MOST) if (pr is float or pr is int) and is_finite(float(pr)) else 0.0
	var gd = file.get_value("gazua", "day", "")
	var td = file.get_value("gazua", "today", 0.0)
	gazua_day = gd if gd is String else ""
	gazua_today = clampf(float(td), - FOOD_MOST, FOOD_MOST) if (td is float or td is int) and is_finite(float(td)) else 0.0
	gazua_won = minf(_count(file.get_value("gazua", "won", 0.0)), FOOD_MOST)
	gazua_lost = minf(_count(file.get_value("gazua", "lost", 0.0)), FOOD_MOST)

	if file.get_value("guide", "gazua", false) == true: guide["gazua"] = true

func _gazua_save(file: ConfigFile) -> void :
	file.set_value("gazua", "bet", [gazua_bet.r] + gazua_bet.a)
	file.set_value("gazua", "pick", [gazua_pick.r, gazua_pick.a] + gazua_pick.o if gazua_pick.r >= 0 else [])
	file.set_value("gazua", "replay", [gazua_replay.r] + gazua_replay.a + gazua_replay.row + [gazua_replay.pa] + gazua_replay.po if gazua_replay.r >= 0 else [])
	file.set_value("gazua", "profit", gazua_profit)
	file.set_value("gazua", "day", gazua_day)
	file.set_value("gazua", "today", gazua_today)
	file.set_value("gazua", "won", gazua_won)
	file.set_value("gazua", "lost", gazua_lost)




const CLING_FLASH_TIME: = 1.6
const CLING_POP_TIME: = 0.75
const CLING_FALL_TIME: = 1.3
const CLING_FALL_G: = 2200.0


const CLING_PIC_RIM: = 330.0 / 720.0
const CLING_BITE_CORE = [1.0, 1.0, 0.93, 0.6]
const CLING_EAT_SMALL: = 0.5
const CLING_KING_PIC = [860.0, 580.0, 412.5]
const CLING_TIP = "먹어라! 루뺘! 보상 고구마 +%s"

const CLING_SLEEP_FLASH = "잠든 루뺘를 피해요"
const CLING_STAR_FLASH = "별을 맞히면 점수 · 피버 눈금"
const CLING_KING_FLASH = "%s단계 · 왕 고구마! 길쭉해요"

const CLING_STAGE_TEXT = "%d단계"
const CLING_KING_DONE = "왕 고구마! 덤 +%s"
const CLING_CANDY_FLASH = "덤 단계! 마구 던져요"
const CLING_RARE_FLASH = "레어 루뺘! 덤 +%s"
const CLING_FEVER_FLASH = "피버! 점수 2배"
const CLING_GLUE_FLASH = "꾹 붙기!"
const CLING_PUSH_FLASH = "튼튼 루뺘가 밀어냈어요!"
const CLING_REVIVE_FLASH = "다시 던져요!"

const CLING_ASK_SUB = "튕긴 루뺘만 떨어지고 이어서 던져요 · 남은 %d번"
const CLING_VIEW_LINE = "광고가 끝나면 이어서 던져요"
const CLING_TWIN_TAG = "쌍둥 던지기 · 둘이 잇달아 날아가요"
const CLING_RARE_TAG = "레어 루뺘 · 붙이면 덤"

const CLING_CLOCK_R: = 28.0
const CLING_HOP_TIME: = 0.45
const CLING_SAD_TIME: = 0.8
const CLING_GLOW_TIME: = 0.45


func _cling_open() -> void :
	mini_pause = false
	games_open = false
	game_info_open = false
	cling = Cling.new(seed_value)
	cling.revives = cling_revives()
	if cling_start_stage() == CLING_QUICK_FROM:

		cling.start_quick(cling_quick_score())
		screen_guard = maxf(screen_guard, T.CLING_IN)
	else: cling.start_at(cling_start_stage())
	cling_quick_new = false
	cling_in = 0.0
	cling_prev = cling_best
	cling_prev_top = cling_top
	cling_paid = 0
	cling_got = 0.0
	cling_flash = {}
	cling_pops = []
	cling_falls = []
	cling_bit = 0
	cling_ad = {}
	cling_ad_wait = -1.0
	cling_view = {}
	cling_hop = -1.0
	cling_hop_big = false
	cling_sad = -1.0
	cling_glow = -1.0

	for id in T.CLING_LUPS: tower_tex(id)
	for id in T.CLING_PALS: tower_tex(id)
	for id in Cling.rare_looks(): tower_tex(id)
	tower_tex(T.CLING_SLEEPER)
	pass_at = pass_points
	pass_best_got = false
	_mini_log_start("먹어라")
	_picnic_start()
	_drop_drags()
	sound.play("jackpot", 1.15, -6.0)


func _cling_close() -> void :
	_cling_record()
	var midway = cling != null and cling.end < 0.0
	_cling_pay()
	if midway: _save_mini_log("그만둠")
	picnic_on = false
	if midway and cling_got > 0: tip = {"text": CLING_TIP % big_text(cling_got), "age": 0.0}
	cling = null
	cling_flash = {}
	cling_pops = []
	cling_falls = []
	cling_ad = {}
	cling_view = {}
	screen_guard = 0.3
	_back_to_game(4)




func _cling_step(delta: float) -> void :
	if cling == null: return
	cling_in += delta
	if not cling_flash.is_empty():
		cling_flash.age += delta
		if cling_flash.age >= CLING_FLASH_TIME: cling_flash = {}
	for p in cling_pops: p.age += delta
	cling_pops = cling_pops.filter( func(p): return p.age < CLING_POP_TIME)
	for f in cling_falls:
		f.age += delta
		f.v.y += CLING_FALL_G * delta
		f.p += f.v * delta
		f.ang += f.spin * delta
	cling_falls = cling_falls.filter( func(f): return f.age < CLING_FALL_TIME)
	if cling_hop >= 0.0:
		cling_hop += delta
		if cling_hop >= CLING_HOP_TIME: cling_hop = -1.0
	if cling_sad >= 0.0:
		cling_sad += delta
		if cling_sad >= CLING_SAD_TIME: cling_sad = -1.0
	if cling_glow >= 0.0:
		cling_glow += delta
		if cling_glow >= CLING_GLOW_TIME: cling_glow = -1.0
	if cling_in < T.CLING_IN: return
	var c = cling

	if not cling_view.is_empty() and _ad_view_step(cling_view, delta):
		cling_view = {}
		c.revive()
	var end_before = c.end
	var playing_before = end_before < 0.0
	if playing_before and not c.paused() and not mini_log.is_empty(): mini_log["시간"] = float(mini_log["시간"]) + delta
	c.step(delta)
	_cling_ad_step(delta)
	var rest = cling_rest()
	var low = cling_mid() + Vector2(0.0, c.surf(Cling.DOWN - c.rot))
	for e in c.news:
		if e.kind == "throw": sound.play("pick", 1.4 if e.twin else 1.25, -9.0)
		elif e.kind == "stick":
			sound.play("sy_pop", 1.0 + 0.05 * mini(int(e.n), 14), -5.0)
			_dig_twinkle(low + Vector2(0.0, 6.0), 4, ["fff3c4", "ffd27a"])

			cling_pops = [{"text": "+%d" % e.points, "age": 0.0, "big": false}]
			if cling_hop < 0.0 or not cling_hop_big:
				cling_hop = 0.0
				cling_hop_big = false
		elif e.kind == "star":
			sound.play("sy_pop", 1.6, -4.0)
			_dig_twinkle(low + Vector2(0.0, 10.0), 10, ["ffd75e", "fff3c4", "ffb84d"])
		elif e.kind == "rare":
			sound.play("jackpot", 1.25, -4.0)
			_dig_twinkle(low + Vector2(0.0, 20.0), 12, ["ffd75e", "fff3c4", "ffb84d"])
			cling_flash = {"text": CLING_RARE_FLASH % big_text(unit_value(T.CLING_RARE_UNITS, T.CLING_FOOD_CUT)), "age": 0.0}
		elif e.kind == "bounce":

			var side = -1.0 if fx_rng.randf() < 0.5 else 1.0
			var at = rest + Vector2(0.0, float(e.r) + 30.0)
			cling_falls.append({"art": e.art, "p": at, "v": Vector2(side * fx_rng.randf_range(150.0, 240.0), 260.0), "ang": PI * 0.6, "spin": side * 8.0, "age": 0.0, 
				"w": cling_w(e.art), "front": true})
			if e.soft:
				sound.play("hit", 1.2, -9.0)
				continue
			sound.play("hit", 0.8, -3.0)
			sound.play("lose", 1.0, -6.0)
			_buzz(120)
			_dig_twinkle(at - Vector2(0.0, 26.0), 6, ["fff3c4", "ffd27a", "ffffff"])
			cling_sad = 0.0
			cling_hop = -1.0
			cling_ad = {}

			if e.ask:
				screen_guard = maxf(screen_guard, T.DIG_ASK_TAP)
				_drop_drags()
		elif e.kind == "push":

			sound.play("hit", 1.3, -5.0)
			var dir = Vector2.from_angle(float(e.a) + c.rot)
			cling_falls.append({"art": e.art, "p": cling_mid() + dir * (c.surf(float(e.a)) + 34.0), "v": dir * 260.0 + Vector2(0.0, -220.0), "ang": dir.angle() + PI * 0.5, 
				"spin": fx_rng.randf_range(-6.0, 6.0), "age": 0.0, "w": T.CLING_SLEEP_W if e.sleep else cling_w(e.art), "front": true})
			cling_flash = {"text": CLING_PUSH_FLASH, "age": 0.0}
		elif e.kind == "glue":
			sound.play("hit", 1.1, -5.0)
			_buzz(40)
			cling_glow = 0.0
			cling_flash = {"text": CLING_GLUE_FLASH, "age": 0.0}
		elif e.kind == "fever":
			sound.play("jackpot", 1.3, -3.0)
			_buzz(40)
			_dig_twinkle(cling_mid(), 14, ["ffd75e", "ff9ec4", "9fd8ff"])
			cling_flash = {"text": CLING_FEVER_FLASH, "age": 0.0}
		elif e.kind == "clear":

			sound.play("jackpot", 1.25, -4.0)
			_buzz(30)
			cling_pops = [{"text": "+%d" % e.points, "age": 0.0, "big": true}]

			if int(e.fast) > 0: cling_pops.append({"text": CLING_FAST_POP % comma(int(e.fast)), "age": 0.0, "big": false, "low": true})
			cling_hop = 0.0
			cling_hop_big = true
			if e.king: cling_flash = {"text": CLING_KING_DONE % big_text(unit_value(T.CLING_KING_UNITS, T.CLING_FOOD_CUT)), "age": 0.0}
		elif e.kind == "candy_end":
			sound.play("paid", 1.1, -6.0)
			cling_hop = 0.0
			cling_hop_big = true


			if c.stage == T.CLING_QUICK_AT and c.from == 1:
				var was = cling_quick_on()
				cling_fives.append(c.score)
				if not was and cling_quick_on(): cling_quick_new = true
				if cling_fives.size() > T.CLING_QUICK_KEEP: cling_fives = cling_fives.slice(cling_fives.size() - T.CLING_QUICK_KEEP)
				_save_progress()
		elif e.kind == "eaten":

			sound.play("sy_pop", 0.8, -5.0)
			_dig_twinkle(rest, 10, ["ffd75e", "fff3c4", "f4c515"])
			var shrink = CLING_BITE_CORE[3] * CLING_EAT_SMALL
			for cl in e.clung:
				var dir = Vector2.from_angle(float(cl.a) + float(e.rot))
				var rim = (Cling.king_r(float(cl.a)) if e.king else T.CLING_R) * shrink
				cling_falls.append({"art": cl.art, "p": rest + dir * (rim + 30.0), "v": dir * 170.0 + Vector2(0.0, -300.0), "ang": dir.angle() + PI * 0.5, 
					"spin": fx_rng.randf_range(-4.0, 4.0), "age": 0.0, "w": T.CLING_SLEEP_W if cl.sleep else cling_w(cl.art), "front": false})
		elif e.kind == "stage":

			sound.play("prey", 1.1, -6.0)
			var word = Cling.kind_name(e.kind_id)
			if e.king: cling_flash = {"text": CLING_KING_FLASH % comma(int(e.n)), "age": 0.0}
			elif int(e.n) == T.CLING_SLEEP_FROM and int(e.sleep) > 0: cling_flash = {"text": CLING_SLEEP_FLASH, "age": 0.0}
			elif int(e.n) == T.CLING_STAR_FROM and int(e.stars) > 0: cling_flash = {"text": CLING_STAR_FLASH, "age": 0.0}
			elif word != "": cling_flash = {"text": "%s단계 · %s" % [comma(int(e.n)), word], "age": 0.0}
		elif e.kind == "candy":
			sound.play("paid", 1.4, -5.0)
			cling_flash = {"text": CLING_CANDY_FLASH, "age": 0.0}
		elif e.kind == "offer":

			screen_guard = T.AUG_GUARD
			_drop_drags()
			sound.play("prey", 0.9)
		elif e.kind == "card":
			sound.play("sy_pop", 1.2, -4.0)
			cling_flash = {"text": T.CLING_CARDS[e.id].name + "!", "age": 0.0}
		elif e.kind == "revive":
			sound.play("jackpot", 1.15, -6.0)
			cling_flash = {"text": CLING_REVIVE_FLASH, "age": 0.0}
		elif e.kind == "done":


			sound.play("jackpot", 1.0, -1.0)
			_buzz(60)
			cling_hop = 0.0
			cling_hop_big = true
		elif e.kind == "tick":

			sound.play("ui", 1.5 + 0.12 * (T.CLING_HOLD_WARN - float(e.n)), -9.0)

	c.news.clear()

	var bite = cling_bite()
	if bite != cling_bit:
		if bite > 0:
			sound.play("pick", 0.7 + 0.12 * bite, -8.0)
			for i in range(3): _dig_twinkle(rest + Vector2.from_angle(fx_rng.randf() * TAU) * T.CLING_R * 0.8, 2, ["f4c515", "fff3c4"])
		cling_bit = bite
	if c.end >= 0.0:
		var at = end_last_spot(cling_end_rect(), cling_end_lines())
		var record_db = -1.0 if c.why == "clear" else -4.0
		_mini_result_fx(end_before, c.end, delta, cling_got, at, cling_beat(true) or cling_beat_top(true), record_db)
	if playing_before and c.end >= 0.0: _cling_over()


const CLING_CLEAR_HEAD = "고구마를 다 먹었어요!"

const CLING_CLEAR_W: = 600.0

func _cling_over() -> void :
	_cling_record()
	_cling_pay()
	_save_mini_log("다 깸" if cling.why == "clear" else "부딪힘")


func _cling_watch(pic: String = "", twist: int = -1) -> void :
	if cling == null or not cling.down() or not cling_view.is_empty(): return
	if pic == "": pic = ad_pick()
	cling_view = ad_view_new(pic, twist)
	screen_guard = 0.2
	if not mini_log.is_empty(): mini_log["이어하기"] = int(mini_log.get("이어하기", 0)) + 1


func _cling_giveup() -> void :
	if cling == null or not cling.give_up(): return
	cling.news.clear()
	screen_guard = 0.3
	_cling_over()


func cling_asking() -> bool:
	return cling_on() and cling.down() and cling_view.is_empty()

func cling_viewing() -> bool:
	return cling_on() and not cling_view.is_empty()

func cling_picking() -> bool:
	return cling_on() and not cling.offer.is_empty()


func _cling_choose(i: int) -> void :
	if cling == null: return
	if cling.choose(i) == "": return
	screen_guard = 0.2



func _cling_ad_step(delta: float) -> void :
	var c = cling
	if c == null or c.end >= 0.0 or c.paused(): return
	if not cling_ad.is_empty():
		cling_ad.age += delta
		if cling_ad.age >= (T.CLING_FLY_TIME if cling_ad.kind == "fly" else T.CLING_AD_STAY + T.TOWER_AD_FADE):
			cling_ad = {}
			cling_ad_wait = rng.randf_range(T.CLING_AD_GAP[0], T.CLING_AD_GAP[1])
		return
	if cling_ad_wait < 0.0:
		if c.stage >= T.CLING_AD_FROM: cling_ad_wait = rng.randf_range(T.CLING_AD_FIRST[0], T.CLING_AD_FIRST[1])
		return
	if c.candy: return
	cling_ad_wait -= delta
	if cling_ad_wait > 0.0: return
	if rng.randf() < T.CLING_NOTICE: _cling_notice_spawn()
	elif rng.randf() < T.CLING_FLY: _cling_fly_spawn()
	else: _cling_ad_spawn()



const CLING_AD_TOP: = 160.0

func cling_ad_low() -> float:
	return cling_rest().y - T.CLING_AD_ABOVE


func _cling_ad_spawn(pic: String = "", side: float = 0.0) -> void :
	if pic == "": pic = ad_pick()
	if side == 0.0: side = -1.0 if rng.randf() < 0.5 else 1.0
	var ratio = ad_ratio(pic)
	var low = cling_ad_low() - AD_RIM
	var top = T.HUD_TOP + CLING_AD_TOP + AD_RIM
	var h = minf(T.CLING_AD_W * ratio, low - top)
	if h < 140.0:
		cling_ad_wait = rng.randf_range(T.CLING_AD_GAP[0], T.CLING_AD_GAP[1])
		return
	var w = h / ratio
	if ad_is_tip(pic) and minf(w, h) < T.AD_TIP_LEAST:
		_cling_ad_spawn(ad_plain(pic), side)
		return
	var mid = cling_rest().x + side * rng.randf_range(70.0, 150.0)
	var x = clampf(mid - w * 0.5, col_x() + 12.0 + AD_RIM, col_x() + T.COLUMN_W - 12.0 - AD_RIM - w)
	var bottom = rng.randf_range(maxf(top + h, low - 70.0), low)
	cling_ad = {"kind": "ad", "pic": pic, "rect": Rect2(x, bottom - h, w, h), "age": 0.0, "side": side}
	sound.play("ui", 0.6, -6.0)


func _cling_notice_spawn(line: int = -1) -> void :
	if line < 0: line = rng.randi() % T.NOTICES.size()
	var y = cling_ad_low() - T.NOTICE_H - rng.randf_range(0.0, 30.0)
	if y < T.HUD_TOP + CLING_AD_TOP:
		cling_ad_wait = rng.randf_range(T.CLING_AD_GAP[0], T.CLING_AD_GAP[1])
		return
	cling_ad = {"kind": "notice", "line": line, "rect": Rect2(col_x() + 16.0, y, T.COLUMN_W - 32.0, T.NOTICE_H), "age": 0.0}
	sound.play("ui", 1.25, -6.0)



func _cling_fly_spawn(pic: String = "", dir: float = 0.0) -> void :
	if pic == "": pic = ad_pick()
	if dir == 0.0: dir = -1.0 if rng.randf() < 0.5 else 1.0
	var ratio = ad_ratio(pic)
	var low = cling_ad_low() - T.TOWER_FLY_BOB - AD_RIM
	var h = minf(T.CLING_FLY_W * ratio, low - (T.HUD_TOP + CLING_AD_TOP + CLING_FLY_ROOM))
	if h < 110.0:
		cling_ad_wait = rng.randf_range(T.CLING_AD_GAP[0], T.CLING_AD_GAP[1])
		return
	var w = h / ratio
	if ad_is_tip(pic) and minf(w, h) < T.AD_TIP_LEAST:
		_cling_fly_spawn(ad_plain(pic), dir)
		return
	var left = col_x() - w * 0.5 - T.TOWER_FLY_OUT
	var right = col_x() + T.COLUMN_W + w * 0.5 + T.TOWER_FLY_OUT
	cling_ad = {"kind": "fly", "pic": pic, "size": Vector2(w, h), "from": left if dir > 0.0 else right, "hover": cling_rest().x, "to": right if dir > 0.0 else left, 
		"low": low, "age": 0.0}
	sound.play("ui", 0.8, -8.0)


const CLING_FLY_ROOM: = 200.0


func cling_ad_alpha() -> float:
	if cling_ad.is_empty(): return 0.0
	if cling_ad.kind == "fly": return 1.0
	var a = clampf(cling_ad.age / (0.12 if cling_ad.kind == "notice" else T.AD_FADE), 0.0, 1.0)
	return a * (1.0 - clampf((cling_ad.age - T.CLING_AD_STAY) / T.TOWER_AD_FADE, 0.0, 1.0))



func cling_ad_box() -> Rect2:
	var t: float = cling_ad.age
	if cling_ad.kind == "fly":
		var s = clampf(t / T.CLING_FLY_TIME, 0.0, 1.0)
		var x: float
		if s < 0.5: x = lerpf(cling_ad.from, cling_ad.hover, 1.0 - pow(1.0 - s * 2.0, T.TOWER_FLY_EASE))
		else: x = lerpf(cling_ad.hover, cling_ad.to, pow(s * 2.0 - 1.0, T.TOWER_FLY_EASE))
		var size: Vector2 = cling_ad.size
		return Rect2(x - size.x * 0.5, cling_ad.low - size.y + sin(t * 2.4) * T.TOWER_FLY_BOB, size.x, size.y)
	var r: Rect2 = cling_ad.rect
	if cling_ad.kind == "notice":
		var land = clampf(t / 0.22, 0.0, 1.0)
		var g = clampf((t - T.CLING_AD_STAY) / T.TOWER_AD_FADE, 0.0, 1.0)
		r.position.y -= (r.size.y + 40.0) * (1.0 - land) * (1.0 - land) + (r.size.y + 60.0) * g * g
		return r
	if t < T.AD_FALL: r.position.y -= T.AD_DROP * 0.5 * (1.0 - pow(t / T.AD_FALL, 2.0))
	return r


func cling_units() -> int:
	return 0 if cling == null else cling.units()


func _cling_pay() -> void :
	if cling == null: return

	var best = cling.end >= 0.0 and _pass_best(cling_beat() or cling_beat_top())
	var due = cling_units() - cling_paid
	if due <= 0:
		if best: _save_progress()
		return
	cling_paid += due
	_pass_add(due)
	cling_got = minf(cling_got + _give(due, T.CLING_FOOD_CUT), FOOD_MOST)
	_save_progress()


func _cling_record() -> void :
	if cling == null: return


	if cling.score >= 1:
		var info = {"score": cling.score, "stage": cling.stage, "time": mini_seconds()}
		if cling.from > 1: info["from"] = cling.from

		if cling.start > 0: info["start"] = cling.start
		rank.offer("cling", info)
	if cling.score <= cling_best and cling.stage <= cling_top: return
	cling_best = maxi(cling_best, cling.score)
	cling_top = maxi(cling_top, cling.stage)
	_save_progress()


func cling_beat(include_first: bool = false) -> bool:
	return cling != null and (include_first or cling_prev > 0) and cling.score > cling_prev

func cling_beat_top(include_first: bool = false) -> bool:
	return cling != null and (include_first or cling_prev_top > 0) and cling.stage > cling_prev_top

func cling_on() -> bool:
	return title and cling != null


func cling_rest() -> Vector2:
	return Vector2(col_x() + T.COLUMN_W * 0.5, ground_y() - T.CLING_DROP)


func cling_mid() -> Vector2:
	var k = clampf(cling_in / T.CLING_IN, 0.0, 1.0)
	if cling.phase == "next": k = minf(k, clampf(cling.phase_t / T.CLING_NEXT, 0.0, 1.0))
	elif cling.phase == "card": k = 0.0
	var rest = cling_rest()
	return rest - Vector2(0.0, (1.0 - ease(k, 0.35)) * (rest.y + T.CLING_KING_AXES[0] + T.CLING_BODY + 40.0))


func cling_feet_y() -> float:
	return cling_rest().y + T.CLING_FROM + T.CLING_BODY


func cling_slot(s: float) -> Array:
	var x = cling_rest().x
	var back = maxf(s, 0.0)
	var wait = [Vector2(x - 125.0 - back * 78.0, cling_feet_y()), T.CLING_W * (0.66 - 0.07 * back)]
	if s >= 0.0: return wait
	var k = clampf( - s, 0.0, 1.0)
	return [wait[0].lerp(Vector2(x, cling_feet_y()), k), lerpf(wait[1], T.CLING_W, k)]


func cling_lup_h(id: String, w: float) -> float:
	var tex = tower_tex(id)
	return w * tex.get_height() / tex.get_width()


func cling_w(id: String) -> float:
	return T.CLING_W * (T.CLING_GUARD_W if id == Cling.GUARD else 1.0)


func cling_shiver() -> float:
	if not cling_on() or cling_in < T.CLING_IN or not cling.ready() or cling.candy: return 0.0
	return clampf(1.0 - cling.hold_left() / T.CLING_HOLD_WARN, 0.0, 1.0)


func cling_clock_spot() -> Vector2:
	return Vector2(cling_rest().x + T.CLING_W * 0.5 + 24.0 + CLING_CLOCK_R, cling_feet_y() - 43.0)


func cling_fan_spot() -> Vector2:
	return Vector2(cling_rest().x + T.CLING_FAN_X, cling_feet_y())


func cling_bite() -> int:
	if cling == null or cling.phase != "eat": return 0
	return clampi(int(cling.phase_t / T.CLING_EAT * 4.0), 0, 3)

func cling_eat_size() -> float:
	if cling == null or cling.phase != "eat": return 1.0
	return lerpf(1.0, CLING_EAT_SMALL, smoothstep(0.75, 1.0, cling.phase_t / T.CLING_EAT))


func cling_end_rect() -> Rect2:
	var tall = end_tall(cling_end_lines()) + END_ROW
	if cling.why == "clear": return Rect2(col_x() + (T.COLUMN_W - CLING_CLEAR_W) * 0.5, roundf((view().y - tall) * 0.5), CLING_CLEAR_W, tall)
	var y = minf(cling_rest().y + T.CLING_R + T.CLING_BODY + 24.0, view().y - tall - 24.0)
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 260.0, y, 520.0, tall)


func cling_ask_rect() -> Rect2:
	var y = minf(cling_rest().y + T.CLING_R + T.CLING_BODY + 24.0, view().y - DIG_ASK_H - 24.0)
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 260.0, y, 520.0, DIG_ASK_H)

func cling_ask_buttons() -> Array:
	var e = cling_ask_rect()
	var y = e.end.y - END_PAD - END_BUTTON_H
	var w = (e.size.x - 60.0 - 20.0) * 0.5
	return [{"id": "cling_watch", "rect": Rect2(e.position.x + 30.0, y, w, END_BUTTON_H), "frame": "button_primary"}, 
		{"id": "cling_giveup", "rect": Rect2(e.position.x + 30.0 + w + 20.0, y, w, END_BUTTON_H), "frame": "button"}]


func cling_end_lines() -> Array:
	var c = cling

	var tally = ("최고 점수 %s점! · 루뺘 %s마리" if cling_beat() else "점수 %s점 · 루뺘 %s마리") % [comma(c.score), comma(c.sticks)]
	var head = L(MINI_QUIT_HEAD) if c.why == "quit" else (CLING_CLEAR_HEAD if c.why == "clear" else "쿵! 부딪혔어요!")
	var reach = ("가장 높이 %s단계!" if cling_beat_top() else "%s단계까지 갔어요") % comma(c.stage)
	var out = []

	if c.why == "clear": out.append([head, JUA, fit_size(JUA, head, 58, CLING_CLEAR_W - 60.0), LOGO_PINK, 78.0])
	else:
		out.append([head, JUA, 58, INK, 78.0])
		out.append([reach, JUA, 40, LOGO_PINK if cling_beat_top() else INK, 54.0])
	out.append([tally, BODY, fit_size(BODY, tally, 28, 460.0), LOGO_PINK if cling_beat() else Color(INK, 0.8), 44.0])


	var parts = cling_bonus_parts()
	if not parts.is_empty():

		var sum = 0.0
		var flying = false
		for i in range(parts.size()):
			var k = (c.end - cling_bonus_at(i)) / CLING_BONUS_STEP
			if k >= CLING_BONUS_RISE: sum += float(parts[i][1])
			elif k >= 0.0: flying = true
		var dum = "" if flying else CLING_BONUS_LINE % big_text(sum)
		out.append([dum, JUA, fit_size(JUA, dum, 34, 460.0), GOLD.darkened(0.3), 48.0])
	out.append_array(_end_pass_lines())

	if cling_quick_new: out.append([CLING_QUICK_LINE, BODY, fit_size(BODY, CLING_QUICK_LINE, 26, 460.0), GOLD.darkened(0.3), 40.0])
	if cling_got > 0: out.append(["고구마 +%s" % big_text(cling_got * count_k(c.end)), JUA, 44, GOLD.darkened(0.25), 60.0])
	return out


const CLING_BONUS_LINE = "덤 +%s"
const CLING_BONUS_PIECE = "%s +%s"

const CLING_BONUS_FROM: = 0.35
const CLING_BONUS_STEP: = 0.4

const CLING_BONUS_RISE: = 0.6
func cling_bonus_parts() -> Array:
	var c = cling
	var out = []
	var quick = unit_value(c.fast / T.CLING_UNIT_POINTS, T.CLING_FOOD_CUT)
	if quick > 0.0: out.append(["시간 덤", quick])
	if c.kings > 0: out.append(["왕 고구마", unit_value(c.kings * T.CLING_KING_UNITS, T.CLING_FOOD_CUT)])
	if c.rares > 0: out.append(["레어", unit_value(c.rares * T.CLING_RARE_UNITS, T.CLING_FOOD_CUT)])
	return out


func cling_bonus_at(i: int) -> float:
	return CLING_BONUS_FROM + i * CLING_BONUS_STEP


func cling_tag() -> String:
	if cling == null or cling.hand == "": return ""
	if cling.pair != "": return CLING_TWIN_TAG
	if Cling.is_rare(cling.hand): return CLING_RARE_TAG
	var k: Dictionary = T.CLING_PALS.get(cling.hand, {})
	return "" if k.is_empty() else "%s · %s" % [k.name, k.line]


func cling_tag_rect() -> Rect2:
	return Rect2(col_x() + 60.0, cling_feet_y() + 16.0, T.COLUMN_W - 120.0, 44.0)


func cling_badge_rect(i: int) -> Rect2:
	return Rect2(col_x() + 26.0 + (i % 3) * 50.0, T.HUD_TOP + 14.0 + (i / 3) * 50.0, 44.0, 44.0)


func cling_fever_bar() -> Rect2:
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 90.0, T.HUD_TOP + 130.0, 180.0, 8.0)


func cling_badges() -> Array:
	var out = []
	for id in cling.badges(): out.append([T.CLING_CARDS[id].pic, 0])
	if cling.glue > 0: out.append([T.CLING_CARDS.glue.pic, cling.glue])
	return out



func cling_texts() -> Array:
	var out = []
	if cling_in < T.CLING_IN: return out
	var c = cling
	var cx = col_x()
	var rest = cling_rest()

	if cling_picking():
		out.append_array(mini_card_texts("능력 고르기 · %s단계" % comma(c.stage), "고른 능력은 이번 판에서만 들어요"))
		return out
	if cling_viewing():
		out.append_array(ad_view_texts(cling_view, CLING_VIEW_LINE))
		return out
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP - 4.0, 340.0, 60.0), "text": "덤 단계" if c.candy else CLING_STAGE_TEXT % c.stage, "font": JUA, "size": 44, 
		"color": GOLD.darkened(0.15) if c.candy else INK, "align": CENTER, "outline": 8, "edge": PAPER})
	var sub = "%s점 · 최고 %s점" % [comma(c.score), comma(maxi(cling_best, c.score))]
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP + 56.0, 340.0, 38.0), "text": sub, "font": BODY, "size": fit_size(BODY, sub, 27, 340.0), "color": Color(INK, 0.8), 
		"align": CENTER, "outline": 7, "edge": PAPER})
	if c.end < 0.0 and c.throws < 2:
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 150.0, T.COLUMN_W - 80.0, 40.0), "text": "눌러서 루뺘를 던져요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 194.0, T.COLUMN_W - 80.0, 40.0), "text": "붙은 루뺘에 닿으면 끝나요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})

	if cling_left_shown():
		var quick = c.stage_t < c.par_time()
		out.append({"rect": cling_clock_rect(), "text": CLING_CLOCK_TEXT % c.stage_t, "font": JUA, "size": 26, "color": GOLD.darkened(0.25) if quick else Color(INK, 0.5), 
			"align": CENTER, "outline": 6, "edge": PAPER})

	if cling_left_shown():
		var lr = cling_left_rect()
		out.append({"rect": lr, "text": str(c.left()), "font": JUA, "size": 76, "color": PAPER, "align": CENTER, "outline": 12, "edge": Color(INK, 0.85)})
		out.append({"rect": Rect2(lr.position.x - 30.0, lr.end.y - 6.0, lr.size.x + 60.0, 34.0), "text": CLING_LEFT_CAPTION, "font": BODY, "size": 24, "color": PAPER, 
			"align": CENTER, "outline": 7, "edge": Color(INK, 0.8)})

	if c.end < 0.0 and c.phase != "eat":
		var now = Time.get_ticks_msec() / 1000.0
		var mid = cling_mid()
		var tall = cling_lup_h(T.CLING_SLEEPER, T.CLING_SLEEP_W)
		for i in range(c.clung.size()):
			if not c.clung[i].sleep: continue
			var t = fposmod(now * 0.7 + i * 0.37, 1.0)
			var a = float(c.clung[i].a)
			var at = mid + Vector2.from_angle(a + c.rot) * (c.surf(a) + tall + 8.0 + t * 12.0) - Vector2(0.0, t * 8.0)
			out.append({"rect": Rect2(at.x - 16.0, at.y - 16.0, 32.0, 32.0), "text": "z", "font": JUA, "size": 22, "color": Color(INK, 0.75 * sin(t * PI)), "align": CENTER, 
				"outline": 5, "edge": Color(PAPER, 0.9 * sin(t * PI)), "back": true})

	if cling_shiver() > 0.0:
		var k = cling_clock_spot()
		out.append({"rect": Rect2(k.x - CLING_CLOCK_R, k.y - CLING_CLOCK_R + 2.0, CLING_CLOCK_R * 2.0, CLING_CLOCK_R * 2.0), "text": str(int(ceilf(c.hold_left()))), 
			"font": JUA, "size": 34, "color": WARN, "align": CENTER})

	var tag = cling_tag()
	if tag != "" and c.end < 0.0 and not c.down():
		var tr = cling_tag_rect()
		out.append({"rect": tr, "text": tag, "font": BODY, "size": fit_size(BODY, tag, 27, tr.size.x), "color": INK, "align": CENTER, "outline": 7, "edge": PAPER})

	if not cling_ad.is_empty() and c.end < 0.0:
		var ad_r = cling_ad_box()
		if cling_ad.kind == "notice": out.append_array(notice_texts(ad_r, cling_ad.line, cling_ad_alpha(), {}))
		elif cling_ad.kind == "ad":
			out.append({"rect": ad_tag_rect(ad_r).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("광고"), "font": BODY, "size": 20, 
				"color": Color(1.0, 1.0, 1.0, cling_ad_alpha()), "align": CENTER})
			out.append_array(ad_words(ad_r, cling_ad.pic, cling_ad_alpha(), tower_ad_bar(ad_r).position.y - 6.0))

	if c.end < 0.0 and not shot_clean:
		var marks = cling_badges()
		for i in range(marks.size()):
			if int(marks[i][1]) <= 0: continue
			var b = cling_badge_rect(i)
			out.append({"rect": Rect2(b.end.x - 26.0, b.end.y - 26.0, 30.0, 30.0), "text": str(marks[i][1]), "font": JUA, "size": 24, "color": INK, "align": CENTER, 
				"outline": 6, "edge": PAPER})

	if cling_asking():
		var e = cling_ask_rect()
		var fade = clampf(c.stun / 0.25, 0.0, 1.0)
		out.append({"rect": Rect2(e.position.x + 30.0, e.position.y + END_PAD + 4.0, e.size.x - 60.0, 64.0), "text": DIG_ASK_HEAD, "font": JUA, "size": 46, "color": Color(INK, fade), "align": CENTER})
		var ask_sub = CLING_ASK_SUB % (cling.revives - cling.revived)
		out.append({"rect": Rect2(e.position.x + 30.0, e.position.y + END_PAD + 78.0, e.size.x - 60.0, 40.0), "text": ask_sub, "font": BODY, 
			"size": fit_size(BODY, ask_sub, 24, e.size.x - 60.0), "color": Color(INK, 0.8 * fade), "align": CENTER})
		for b in buttons():
			if b.id == "cling_watch": out.append({"rect": b.rect.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": "보기", "font": JUA, "size": 38, "color": INK, "align": CENTER})
			elif b.id == "cling_giveup": out.append({"rect": b.rect.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": "그만", "font": JUA, "size": 38, "color": INK, "align": CENTER})
	if not cling_flash.is_empty() and c.end < 0.0:

		var age: float = cling_flash.age
		var fade = clampf(age / 0.15, 0.0, 1.0) * (1.0 - clampf((age - (CLING_FLASH_TIME - 0.4)) / 0.4, 0.0, 1.0))
		var wide = T.COLUMN_W - 140.0
		out.append({"rect": Rect2(cx + 70.0, T.HUD_TOP + 146.0 - age * 14.0, wide, 64.0), "text": cling_flash.text, "font": JUA, "size": fit_size(JUA, cling_flash.text, 42, wide - 16.0), 
			"color": Color(GOLD.darkened(0.15), fade), "align": CENTER, "outline": 8, "edge": Color(PAPER, fade)})
	for p in cling_pops:

		var fade = 1.0 - clampf((p.age - (CLING_POP_TIME - 0.3)) / 0.3, 0.0, 1.0)
		var tall = 60.0 if p.big else 40.0

		var low = 52.0 if p.get("low", false) else 0.0
		out.append({"rect": Rect2(rest.x - 150.0, rest.y - tall * 0.5 + low - p.age * (50.0 if p.big or low > 0.0 else 36.0), 300.0, tall), "text": p.text, "font": JUA, 
			"size": 46 if p.big else 30, "color": Color(GOLD.darkened(0.15), fade), "align": CENTER, "outline": 8 if p.big else 7, "edge": Color(PAPER, fade)})
	if c.end >= 0.0:
		var ends = _end_texts(cling_end_rect(), cling_end_lines())
		out.append_array(ends)

		var parts = cling_bonus_parts()
		var lines = cling_end_lines()
		var y = cling_end_rect().position.y + END_PAD
		var slot = Rect2()
		for l in lines:
			if l[0] == "" or String(l[0]).begins_with("덤 +"):
				slot = Rect2(cling_end_rect().position.x + 30.0, y, cling_end_rect().size.x - 60.0, l[4])
				break
			y += l[4]
		if slot.has_area():
			for i in range(parts.size()):
				var k = (c.end - cling_bonus_at(i)) / CLING_BONUS_STEP / CLING_BONUS_RISE
				if k < 0.0 or k >= 1.0: continue
				var piece = CLING_BONUS_PIECE % [parts[i][0], big_text(parts[i][1])]
				var a = clampf(k * 3.0, 0.0, 1.0)
				out.append({"rect": Rect2(slot.position.x, slot.position.y + 26.0 * (1.0 - ease(k, 0.4)), slot.size.x, slot.size.y), "text": piece, "font": JUA, 
					"size": fit_size(JUA, piece, 32, slot.size.x), "color": Color(GOLD.darkened(0.15), a), "align": CENTER, "outline": 7, "edge": Color(PAPER, a)})
	return out


func _draw_cling_lup(id: String, at: Vector2, w: float, ang: float, squash: float = 1.0, tint: Color = Color.WHITE) -> void :
	var h = cling_lup_h(id, w)
	_dst(at, ang, Vector2(2.0 - squash, squash))
	draw_texture_rect(tower_tex(id), Rect2( - w * 0.5, - h * 0.5, w, h), false, tint)
	_dst(Vector2.ZERO)


func _draw_cling_falls(front: bool, feet: float) -> void :
	for f in cling_falls:
		if f.front != front: continue
		var fade = clampf((feet - f.p.y) / 150.0, 0.0, 1.0) * (1.0 - clampf((f.age - (CLING_FALL_TIME - 0.3)) / 0.3, 0.0, 1.0))
		if fade > 0.0: _draw_cling_lup(f.art, f.p, f.w, f.ang, 1.0, Color(1.0, 1.0, 1.0, fade))


func _draw_cling_glow(at: Vector2, w: float, now: float) -> void :
	draw_circle(at, w * 0.62 + 3.0 * sin(now * 5.0), Color(PAIR_GLOW, 0.34))




func _draw_cling() -> void :
	var now = Time.get_ticks_msec() / 1000.0
	var c = cling
	var rest = cling_rest()
	var mid = cling_mid()
	var bite = cling_bite()
	var eating = c.phase == "eat"
	var grow = cling_eat_size()
	var core = CLING_BITE_CORE[bite] * grow
	var feet = cling_feet_y()



	var grip = cling_grip()

	_draw_cling_falls(false, feet)

	if c.phase != "card" and c.why != "clear":

		var shake = Vector2(sin(now * 41.0), cos(now * 37.0)) * 2.0 if eating else Vector2.ZERO
		if c.fever_left > 0.0 and not eating:
			var glow = (T.CLING_KING_AXES[0] if c.king else T.CLING_R) + 40.0 + 5.0 * sin(now * 9.0)
			draw_circle(mid, glow, Color(FEVER_GLOW, 0.22))
		var stem = "cling_king" if c.king else ("cling_candy" if c.candy else "cling_potato")
		var pic: Texture2D = art[stem if bite == 0 else "%s_bite_%d" % [stem, bite]]
		var size = Vector2(CLING_KING_PIC[0], CLING_KING_PIC[1]) * (T.CLING_KING_AXES[0] / CLING_KING_PIC[2]) if c.king else Vector2.ONE * T.CLING_R / CLING_PIC_RIM
		size *= grow
		_dst(mid + shake, c.rot)
		draw_texture_rect(pic, Rect2( - size * 0.5, size), false)
		_dst(Vector2.ZERO)

		var star: Texture2D = art.star
		for s in c.stars:
			var a = float(s)
			var k = 0.5 + 0.5 * sin(now * 3.1 + a * 3.0)
			var sw = T.CLING_STAR_W * (0.92 + 0.12 * k)
			_dst(mid + shake + Vector2.from_angle(a + c.rot) * (c.surf(a) * core + 6.0), a + c.rot + PI * 0.5 + sin(now * 1.7 + a) * 0.2)
			draw_texture_rect(star, Rect2( - sw * 0.5, - sw * 0.5, sw, sw), false, Color(1.0, 1.0, 1.0, 0.85 + 0.15 * k))
			_dst(Vector2.ZERO)
	var hurt = c.end if c.end >= 0.0 else c.stun
	for i in range(c.clung.size()):

		var cl: Dictionary = c.clung[i]
		var a = float(cl.a)
		var ang = a + c.rot
		var w: float = T.CLING_SLEEP_W if cl.sleep else cling_w(cl.art)
		var squash = 1.0 - 0.18 * sin(float(cl.pop) * PI)
		var foot = c.surf(a) * core - T.CLING_SINK
		var lean = 0.0
		if eating: foot -= absf(sin(now * 21.0 + i * 1.7)) * 6.0
		elif cl.sleep: squash += 0.03 * sin(now * 2.0 + i)
		if hurt >= 0.0 and i == c.hit: lean = sin(hurt * 38.0) * 0.22 * maxf(0.0, 1.0 - hurt / 0.5)

		if grip > 0.0:
			squash -= 0.14 * grip
			foot -= 3.0 * grip
			lean += sin(now * 44.0 + i * 2.3) * 0.05 * grip
		var body = mid + Vector2.from_angle(ang) * (foot + cling_lup_h(cl.art, w) * squash * 0.5)
		if cl.get("rare", false): _draw_cling_glow(body, w, now)
		_draw_cling_lup(cl.art, body, w, ang + PI * 0.5 + lean, squash)
		if grip > 0.0: _draw_cling_sweat(body, ang, w, cling_lup_h(cl.art, w) * squash, grip, now, i)

	if grip > 0.0 and c.clung.is_empty() and c.hand != "":
		var hh = cling_lup_h(c.hand, cling_w(c.hand))
		_draw_cling_sweat(Vector2(rest.x, feet - hh * 0.5), - PI * 0.5, cling_w(c.hand), hh, grip, now, 0)

	if not cling_ad.is_empty() and c.end < 0.0:
		var r = cling_ad_box()
		var ad_a = cling_ad_alpha()
		if cling_ad.kind == "fly": _draw_fly_ad(r, cling_ad.pic, cling_ad.age, ad_a)
		elif cling_ad.kind == "notice":
			_draw_notice_card(r, ad_a, false)
			var bar = notice_bar(r)
			var left = clampf(1.0 - cling_ad.age / T.CLING_AD_STAY, 0.0, 1.0)
			_draw_flat(bar, Color(INK, 0.1 * ad_a), 3.0)
			if left > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * left, bar.size.y)), Color(NOTICE_BAR, ad_a), 3.0)
		else:
			_draw_ad_board(r, cling_ad.pic, ad_a, false, tower_ad_bar(r).position.y - 6.0)
			var bar = tower_ad_bar(r)
			var left = clampf(1.0 - cling_ad.age / T.CLING_AD_STAY, 0.0, 1.0)
			_draw_flat(bar.grow(2.0), Color(AD_GLASS, 0.5 * ad_a), 5.0)
			if left > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * left, bar.size.y)), Color(1.0, 1.0, 1.0, 0.95 * ad_a), 3.0)
	for f in c.fly:

		var land: float = f.land
		var u = clampf((T.CLING_FROM - float(f.r)) / (T.CLING_FROM - land), 0.0, 1.0)
		var fw = cling_w(f.art)
		var h = cling_lup_h(f.art, fw)
		var at = mid + Vector2(0.0, lerpf(T.CLING_FROM + T.CLING_BODY - h * 0.5, land - T.CLING_SINK + h * 0.5, u))
		if Cling.is_rare(f.art): _draw_cling_glow(at, fw, now)
		_draw_cling_lup(f.art, at, fw, PI * smoothstep(0.0, 1.0, u), 1.08)

	var pull = clampf(1.0 - c.cool / T.CLING_GAP, 0.0, 1.0) if c.hand == "" else 0.0
	for i in range(mini(T.CLING_QUEUE + (1 if pull > 0.0 else 0), c.queue.size()) - 1, -1, -1):
		var slot = cling_slot(i - pull)
		var h = cling_lup_h(c.queue[i], slot[1])
		var fade = clampf(T.CLING_QUEUE - (i - pull), 0.0, 1.0)
		if Cling.is_rare(c.queue[i]) and fade > 0.5: _draw_cling_glow(slot[0] - Vector2(0.0, h * 0.5), slot[1], now)
		_draw_cling_lup(c.queue[i], slot[0] - Vector2(0.0, h * 0.5), slot[1], 0.0, 1.0, Color(1.0, 1.0, 1.0, fade))
	if c.hand != "":
		var hw = cling_w(c.hand)
		var h = cling_lup_h(c.hand, hw)
		var aiming = c.ready() and cling_in >= T.CLING_IN

		if aiming: draw_dashed_line(Vector2(rest.x, feet - h - 12.0), rest + Vector2(0.0, T.CLING_R + T.CLING_BODY + 8.0), Color(1.0, 1.0, 1.0, 0.5), 3.0, 10.0)
		var bob = Vector2(0.0, - absf(sin(now * 3.0)) * 4.0) if aiming else Vector2.ZERO

		var shiver = cling_shiver()
		if shiver > 0.0: bob.x += sin(now * 47.0) * (1.5 + 5.0 * shiver)
		var blink = 0.55 + 0.45 * absf(sin(now * 14.0)) if c.wake > 0.0 else 1.0

		if c.pair != "":
			var pw = T.CLING_W * 0.9
			_draw_cling_lup(c.pair, Vector2(rest.x - 50.0, feet - cling_lup_h(c.pair, pw) * 0.5) + bob * 0.6, pw, -0.12)
		var body = Vector2(rest.x, feet - h * 0.5) + bob
		if Cling.is_rare(c.hand): _draw_cling_glow(body, hw, now)
		_draw_cling_lup(c.hand, body, hw, 0.0, 1.0, Color(1.0, 1.0, 1.0, blink))

		if shiver > 0.0:
			var k = cling_clock_spot()
			draw_circle(k + Vector2(0.0, 3.0), CLING_CLOCK_R, Color(INK, 0.2))
			draw_circle(k, CLING_CLOCK_R, Color(PAPER, 0.95))
			draw_arc(k, CLING_CLOCK_R - 3.0, 0.0, TAU, 40, Color(WARN, 0.18), 5.0, true)
			draw_arc(k, CLING_CLOCK_R - 3.0, - PI * 0.5, - PI * 0.5 + TAU * (1.0 - shiver), 40, WARN, 5.0, true)

	if cling_glow >= 0.0:
		var g = cling_glow / CLING_GLOW_TIME
		draw_arc(rest + Vector2(0.0, T.CLING_R + 30.0), 40.0 + 50.0 * g, 0.0, TAU, 48, Color(SHIELD, 0.8 * (1.0 - g)), 6.0 * (1.0 - g) + 1.0, true)
	_draw_cling_fan()

	_draw_cling_falls(true, feet)
	if c.end < 0.0 and cling_in >= T.CLING_IN and not shot_clean:
		if c.candy:

			var tb = cling_fever_bar()
			tb.position.y = T.HUD_TOP + 108.0
			tb.size.y = 10.0
			_draw_flat(tb.grow(2.0), Color(PAPER, 0.85), 6.0)
			_draw_flat(tb, Color(INK, 0.16), 5.0)
			var keep = c.candy_left / T.CLING_BONUS_TIME
			if keep > 0.0: _draw_flat(Rect2(tb.position, Vector2(maxf(10.0, tb.size.x * keep), tb.size.y)), GOLD, 5.0)


		var fill = c.fever_left / c.fever_time() if c.fever_left > 0.0 else float(c.fever_n) / T.CLING_FEVER_NEED
		if fill > 0.0 and not c.candy:
			var bar = cling_fever_bar()
			var stale = 1.0 if c.fever_left > 0.0 or c.since <= T.CLING_FEVER_LINK else 0.4
			_draw_flat(bar.grow(2.0), Color(PAPER, 0.8 * stale), 6.0)
			_draw_flat(bar, Color(INK, 0.18 * stale), 4.0)
			_draw_flat(Rect2(bar.position, Vector2(maxf(8.0, bar.size.x * fill), bar.size.y)), Color(FEVER_GLOW if c.fever_left > 0.0 else GOLD, stale), 4.0)

		var marks = cling_badges()
		for i in range(marks.size()):
			var r = cling_badge_rect(i)
			draw_circle(r.get_center(), r.size.x * 0.5 + 3.0, Color(PAPER, 0.85))
			draw_arc(r.get_center(), r.size.x * 0.5 + 3.0, 0.0, TAU, 32, Color(GOLD, 0.8), 2.0, true)
			_draw_fit(tower_tex(marks[i][0]), r.grow(-5.0))
	if cling_asking():
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, clampf(c.stun / 0.25, 0.0, 1.0))
		draw_style_box(boxes.popup, cling_ask_rect())
		boxes.popup.modulate_color = Color.WHITE
	if cling_viewing(): _draw_ad_view(cling_view)
	if c.end >= 0.0:
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, clampf(c.end / 0.25, 0.0, 1.0))
		draw_style_box(boxes.popup, cling_end_rect())
		boxes.popup.modulate_color = Color.WHITE


const CLING_SWEAT = Color("8fd0ff")
const CLING_ALERT = Color("ff8a2a")


func cling_grip() -> float:
	var cue = cling_cue()
	return maxf(cling_warn(), sin(cue * PI) if cue >= 0.0 else 0.0)


func _draw_cling_sweat(body: Vector2, ang: float, w: float, h: float, grip: float, now: float, i: int) -> void :
	var up = Vector2.from_angle(ang)
	var side = up.orthogonal()
	for s in [-1.0, 1.0]:
		var t = fmod(now * 1.8 + i * 0.37 + (0.5 if s > 0.0 else 0.0), 1.0)
		var go = (side * s + up * 0.6).normalized()
		var at = body + up * (h * 0.28) + side * s * (w * 0.42) + go * (t * 26.0)
		var a = grip * (1.0 - t)
		if a <= 0.02: continue

		var r = 5.5
		draw_colored_polygon(PackedVector2Array([at - go * (r * 2.1), at + go.orthogonal() * r, at - go.orthogonal() * r]), Color(CLING_SWEAT, a))
		draw_circle(at, r, Color(CLING_SWEAT, a))
		draw_circle(at + go.orthogonal() * 1.6 - go * 1.4, 1.8, Color(1.0, 1.0, 1.0, 0.8 * a))
	if grip < 0.25: return
	var k = clampf((grip - 0.25) / 0.35, 0.0, 1.0)
	var top = body + up * (h * 0.5 + 18.0 + absf(sin(now * 9.0 + i)) * 4.0)
	_dst(top, ang + PI * 0.5, Vector2.ONE * (0.6 + 0.4 * k))

	var bar = PackedVector2Array([Vector2(-5.5, -15.0), Vector2(5.5, -15.0), Vector2(3.0, 3.0), Vector2(-3.0, 3.0)])
	var edge = PackedVector2Array([Vector2(-8.0, -18.0), Vector2(8.0, -18.0), Vector2(5.0, 6.0), Vector2(-5.0, 6.0)])
	draw_colored_polygon(edge, Color(INK, k))
	draw_circle(Vector2(0.0, 11.5), 6.5, Color(INK, k))
	draw_colored_polygon(bar, Color(CLING_ALERT, k))
	draw_circle(Vector2(0.0, 11.5), 4.0, Color(CLING_ALERT, k))
	_dst(Vector2.ZERO)


func cling_warn() -> float:
	if not cling_on() or cling_in < T.CLING_IN or cling.end >= 0.0 or cling.paused() or cling.phase != "play": return 0.0
	return cling.stop_warn()

func cling_cue() -> float:
	if not cling_on() or cling_in < T.CLING_IN or cling.end >= 0.0 or cling.paused() or cling.phase != "play": return -1.0
	return cling.go_cue()





const CLING_FROM_TEXT = "%s단계부터"
func cling_from_shown() -> bool:
	return games_shown() and game_page == 4 and cling_from_choices().size() > 1



const CLING_QUICK_FROM: = 0
const CLING_QUICK_TEXT = "빠른 시작 · %s점"
const CLING_QUICK_LINE = "빠른 시작이 열렸어요! [시작] 옆 화살표로 골라요"
func cling_quick_on() -> bool:
	return seed_n("cling_quick") > 0 and not cling_fives.is_empty()

func cling_quick_score() -> int:
	if cling_fives.is_empty(): return 0
	var sum: = 0.0
	for s in cling_fives: sum += float(s)
	return int(roundf(sum / cling_fives.size() * T.CLING_QUICK_RATE))

func cling_from_choices() -> Array:
	var out = [1]
	if cling_quick_on(): out.append(CLING_QUICK_FROM)
	return out

func cling_start_stage() -> int:
	return cling_from if cling_from_choices().has(cling_from) else 1

func _pick_cling_from(step: int) -> void :
	var list = cling_from_choices()
	var at = list.find(cling_start_stage()) + step
	if at < 0 or at >= list.size():
		sound.play("hit", 1.8, -6.0)
		return
	cling_from = list[at]
	_save_progress()


const CLING_CLOCK_TEXT = "%.1f초"
const CLING_FAST_POP = "빨리 깸 +%s"
func cling_clock_rect() -> Rect2:
	return Rect2(col_x() + T.COLUMN_W * 0.5 - 60.0, T.HUD_TOP + 94.0, 120.0, 34.0)

const CLING_LEFT_DOWN: = 52.0
const CLING_LEFT_CAPTION = "남은 루뺘"

func cling_left_shown() -> bool:
	return cling_on() and cling.end < 0.0 and not cling.down() and not cling.candy and (cling.phase == "play" or cling.phase == "next") and not cling_viewing()

func cling_left_rect() -> Rect2:
	var mid = cling_mid()
	return Rect2(mid.x - 90.0, mid.y + CLING_LEFT_DOWN, 180.0, 84.0)


func _draw_cling_fan() -> void :
	var tex = look_art(my_look())
	var w = T.CLING_FAN_W
	var h = w * tex.get_height() / tex.get_width()
	var foot = cling_fan_spot()
	var ang = 0.0
	if cling_hop >= 0.0: foot.y -= sin(cling_hop / CLING_HOP_TIME * PI) * T.CLING_FAN_HOP[1 if cling_hop_big else 0]
	if cling_sad >= 0.0: ang = sin(cling_sad / CLING_SAD_TIME * TAU * 2.0) * 0.18 * (1.0 - cling_sad / CLING_SAD_TIME)

	_draw_aura(foot - Vector2(0.0, h * 0.5), w, h, Time.get_ticks_msec() / 1000.0, w / maxf(1.0, my_rect().size.x))
	_dst(foot, ang)
	draw_texture_rect(tex, Rect2( - w * 0.5, - h, w, h), false)
	_dst(Vector2.ZERO)




static func _ratio(value, fallback: float) -> float:
	if not (value is float or value is int) or is_nan(value): return fallback
	return clampf(float(value), 0.0, 1.0)


static func _count(value) -> float:
	if not (value is float or value is int) or is_nan(value) or is_inf(value): return 0.0
	return maxf(0.0, float(value))

func _load_options() -> void :
	if options_path == "": return
	var file = ConfigFile.new()
	if file.load(options_path) != OK: return
	var code = file.get_value("ui", "lang", "")
	lang_saved = code is String and code in Lang.CODES
	if lang_saved: set_lang(code)
	sound.set_music(_ratio(file.get_value("sound", "music", T.MUSIC_DEFAULT), T.MUSIC_DEFAULT))
	sound.set_sfx(_ratio(file.get_value("sound", "sfx", T.SFX_DEFAULT), T.SFX_DEFAULT))
	buzz_on = file.get_value("feel", "buzz", true) != false
	goguma_played = file.get_value("goguma", "played", false) == true
	rank_asked = file.get_value("rank", "asked", false) == true
	var cap = file.get_value("screen", "fps", T.FPS_DEFAULT)
	fps = int(cap) if (cap is int or cap is float) and int(cap) in T.FPS_CHOICES else T.FPS_DEFAULT

	var page = file.get_value("ui", "game", 0)
	game_page = clampi(page, 0, GAME_TABS.size() - 1) if page is int else 0


func _save_options() -> void :
	if options_path == "" or sound == null: return
	var file = ConfigFile.new()
	file.set_value("sound", "music", sound.music_volume)
	file.set_value("sound", "sfx", sound.sfx_volume)
	file.set_value("feel", "buzz", buzz_on)
	file.set_value("screen", "fps", fps)
	if goguma_played: file.set_value("goguma", "played", true)
	if rank_asked: file.set_value("rank", "asked", true)
	file.set_value("ui", "game", game_page)

	if not lang_first:
		file.set_value("ui", "lang", Lang.now)
		lang_saved = true
	file.save(options_path)


func _load_progress() -> void :
	_clear_progress()
	if progress_path == "": return
	var file = ConfigFile.new()
	if file.load(progress_path) != OK and file.load(progress_path + ".tmp") != OK: return
	_read_progress(file)


func _clear_progress() -> void :
	unsaved = false
	if gazua != null: gazua.close()
	gazua = null
	gazua_bet = gazua_none()
	gazua_pick = gazua_pick_none()
	gazua_replay = gazua_replay_none()
	gazua_profit = 0.0
	gazua_day = ""
	gazua_today = 0.0
	gazua_won = 0.0
	gazua_lost = 0.0
	food = 0.0
	shards = 0
	lv = 1
	feed_steps = 0
	crew = {}
	boosts = {}
	hub_stats = {}
	trophy_paid = {}
	trophy_told = {}
	food_bit = 0.0
	work_tick = -1.0
	wall_seen = 0.0
	away_food = 0.0
	away_nap = false
	naps = 0
	picnics = 0
	picnic_on = false
	rare_met = {}
	seeds = 0
	seeds_all = 0
	rebirths = 0
	life_start = int(Time.get_unix_time_from_system())
	life_taps0 = 0.0
	life_games0 = 0.0
	seed_ups = {}
	seed_back = 0
	jar_kings = 0
	jar_kings_paid = 0
	pass_points = 0
	pass_old = 0
	pass_paid = 0
	pass_tail = 0
	pass_hidden = false
	pass_claim = {}
	pass_page = 0
	pass_at = 0
	pass_run = 0
	pass_best_got = false
	pass_band_val = 0.0
	pass_band_from = 0.0
	pass_band_age = -1.0
	pass_band_pop = -1.0
	pass_open = false
	attend_tickets = 0
	attend_day = 0
	attend_streak = 0
	attend_best = 0
	attend_base = 0
	attend_slice = -1
	attend_first = false
	attend_win = {}
	boons = {}
	meteors = []
	auto_bit = 0.0
	hub_fever_left = 0.0
	hub_fever_age = 99.0
	moved = 0.0
	spicy_open = 0
	spicy_pick = 0
	looks = {"sparkle": true}
	look = "sparkle"
	look_hub = true
	boost_ten = false
	crew_ten = false
	ups = {}
	best_candy = 0
	best_time = 0.0
	jar_best = 0
	tower_best = 0
	dig_best = 0
	dig_deep = 0
	dig_roro_tells = 0
	cling_best = 0
	cling_top = 0
	cling_from = 1
	cling_fives = []
	dex = {}
	met = {}
	guide = {}
	artist_seen = false
	code_tip_seen = false
	code_tip_due = false
	code_tip_feeds = 0
	code_tip_hub = 0.0
	games_tipped = false
	paid = {}
	seen = {}
	stats = {}
	goal_paid = {}
	goal_told = {}
	dot_seen = {}

func _read_progress(file: ConfigFile) -> void :

	for id in T.AUGMENTS:
		var n = int(minf(_count(file.get_value("augs", id, 0)), 999999999.0))
		if n > 0: seen[id] = n
	for id in STATS:
		var n = int(minf(_count(file.get_value("stats", id, 0)), 999999999.0))
		if n > 0: stats[id] = n
	for id in T.GOALS:
		var got = int(minf(_count(file.get_value("goals", id, 0)), goal_reached(id)))
		if got > 0: goal_paid[id] = got

		goal_told[id] = goal_reached(id)
	food = floorf(minf(_count(file.get_value("hub", "food", 0)), FOOD_MOST))

	shards = int(minf(_count(file.get_value("catch", "shards", 0)), float(SHARD_MOST)))
	lv = maxi(1, int(minf(_count(file.get_value("hub", "level", 1)), float(T.LV_END))))
	feed_steps = clampi(int(_count(file.get_value("hub", "feed_steps", 0))), 0, feed_presses() - 1)

	for id in T.WORKERS:
		var n = int(minf(_count(file.get_value("crew", id, 0)), 9999.0))
		if n > 0: crew[id] = n
	wall_seen = minf(_count(file.get_value("hub", "seen", 0.0)), 100000000000.0)

	artist_seen = file.get_value("hub", "artist_once", false) == true
	code_tip_seen = file.get_value("hub", "code_tip_once", false) == true
	games_tipped = file.get_value("hub", "games_tip", false) == true

	naps = int(minf(_count(file.get_value("hub", "naps", 0)), float(T.RARE_STORE_MOST)))
	picnics = int(minf(_count(file.get_value("hub", "picnics", 0)), float(T.RARE_STORE_MOST)))

	for id in T.RARE_LOOKS:
		var n = int(minf(_count(file.get_value("rare_met", id, 0)), float(RARE_MET_MOST)))
		if n > 0: rare_met[id] = n

	for id in boost_ids():
		var k = int(minf(_count(file.get_value("boost", id, 0)), float(boost_most(id))))
		if k > 0: boosts[id] = k


	for id in TROPHY_STATS:
		var n = minf(_count(file.get_value("hub_stats", id, 0)), STAT_MOST)
		if n > 0.0: hub_stats[id] = n
	for id in T.TROPHIES:
		var got = int(minf(_count(file.get_value("trophies", id, 0)), trophy_reached(id)))
		if got > 0: trophy_paid[id] = got
		trophy_told[id] = trophy_reached(id)
	for id in T.UPGRADES:
		var level = int(minf(_count(file.get_value("upgrades", id, 0)), T.UPGRADES[id].most))
		if level > 0: ups[id] = level


	var old = minf(_count(file.get_value("progress", "bank", 0)), 999999999.0)
	for id in T.OLD_UPGRADES:
		var cost = T.OLD_UPGRADES[id]
		for level in range(int(minf(_count(file.get_value("upgrades", id, 0)), 20.0))): old += roundf(cost[0] * pow(cost[1], level) / 10.0) * 10.0
	var old_shards = minf(_count(file.get_value("progress", "shards", 0)), 999999999.0) + float(int(old) / T.CANDY_PER_SHARD)
	moved = minf(old_shards * T.OLD_SHARD_FOOD, FOOD_MOST)
	food = minf(food + moved, FOOD_MOST)
	best_candy = int(minf(_count(file.get_value("record", "candy", 0)), 999999999.0))
	best_time = minf(_count(file.get_value("record", "time", 0.0)), 359999.0)
	jar_best = int(minf(_count(file.get_value("record", "jar", 0)), 999999999.0))
	tower_best = int(minf(_count(file.get_value("record", "tower", 0)), 999999999.0))
	dig_best = int(minf(_count(file.get_value("record", "dig", 0)), 999999999.0))
	dig_deep = int(minf(_count(file.get_value("record", "dig_deep", 0)), 999999999.0))
	dig_roro_tells = int(minf(_count(file.get_value("record", "dig_roro_tells", 0)), 99.0))
	cling_best = int(minf(_count(file.get_value("record", "cling", 0)), 999999999.0))
	cling_top = int(minf(_count(file.get_value("record", "cling_top", 0)), 999999999.0))
	cling_from = int(minf(_count(file.get_value("record", "cling_from", 1)), 999999999.0))
	whack_best = int(minf(_count(file.get_value("record", "whack", 0)), 999999999.0))
	whack_gold = int(minf(_count(file.get_value("record", "whack_gold", 0)), 999999999.0))
	cling_fives = []
	var fives = file.get_value("record", "cling_fives", [])
	if fives is Array:
		for s in fives.slice(maxi(0, fives.size() - T.CLING_QUICK_KEEP)): cling_fives.append(int(minf(_count(s), 999999999.0)))
	jar_kings = int(minf(_count(file.get_value("record", "jar_kings", 0)), 999999999.0))
	for id in dex_ids():
		var n = int(minf(_count(file.get_value("dex", id, 0)), 999999999.0))
		if n > 0: dex[id] = n

		var got = int(minf(_count(file.get_value("stars", id, 0)), dex_stars(id)))
		if got > 0: paid[id] = got
		if file.get_value("met", id, false) == true: met[id] = true
	for id in T.GUIDES:
		if file.get_value("guide", id, false) == true: guide[id] = true
	spicy_open = int(minf(_count(file.get_value("spicy", "open", 0)), T.SPICY.size()))

	var pick_raw = file.get_value("spicy", "pick", 0)
	var pick_n: int = int(pick_raw) if (pick_raw is int or pick_raw is float) and is_finite(float(pick_raw)) else 0
	spicy_pick = clampi(pick_n, 0, T.SPICY.size())


	seeds_all = int(minf(_count(file.get_value("rebirth", "all", 0)), float(SEED_MOST)))
	seeds = int(minf(_count(file.get_value("rebirth", "seeds", 0)), float(seeds_all)))
	rebirths = int(minf(_count(file.get_value("rebirth", "count", 0)), float(T.REBIRTH_MOST)))
	life_start = int(minf(_count(file.get_value("rebirth", "life_start", 0)), 100000000000.0))
	var taps = float(hub_stats.get("taps", 0))
	var games = float(hub_stats.get("games", 0))

	life_taps0 = minf(_count(file.get_value("rebirth", "life_taps0", taps if rebirths > 0 else 0)), taps)
	life_games0 = minf(_count(file.get_value("rebirth", "life_games0", games if rebirths > 0 else 0)), games)
	for id in T.SEED_SHOP:
		var k = int(minf(_count(file.get_value("seed_shop", id, 0)), float(seed_most(id))))
		if k > 0: seed_ups[id] = k

	for id in T.SEED_REFUND:
		var cost: Array = T.SEED_REFUND[id]
		var k = int(minf(_count(file.get_value("seed_shop", id, 0)), float(cost.size())))
		var back = 0
		for i in range(k): back += int(cost[i])
		var had = seeds
		seeds = mini(seeds + back, seeds_all)
		seed_back += seeds - had

	for id in DOT_IDS:
		var got = file.get_value("dots", id, {})
		if not got is Dictionary: continue
		var keep = {}
		for k in got:
			var n = int(minf(_count(got[k]), DOT_SEEN_MOST))
			if k is String and n > 0: keep[k] = n
		if not keep.is_empty(): dot_seen[id] = keep

	var owned = file.get_value("looks", "owned", [])
	if owned is Array:
		for id in owned:
			if id is String and T.LOOKS.has(id): looks[id] = true
	var use = file.get_value("looks", "use", "sparkle")
	if use is String and looks.has(use): look = use
	look_hub = file.get_value("looks", "hub", true) == true
	boost_ten = file.get_value("hub", "boost_ten", false) == true
	crew_ten = file.get_value("hub", "crew_ten", false) == true


	var pass_new = not file.has_section("pass")
	pass_points = int(minf(_count(file.get_value("pass", "points", 0)), float(PASS_MOST)))
	pass_old = record_stars_all() if pass_new else int(minf(_count(file.get_value("pass", "old", 0)), 999999.0))
	pass_paid = int(minf(_count(file.get_value("pass", "paid", 0)), float(pass_tier(pass_points))))

	var pass_ver = _count(file.get_value("pass", "ver", 1))
	pass_tail = int(minf(_count(file.get_value("pass", "tail", 0)), float(pass_tails(pass_points)))) if pass_ver >= PASS_VER else 0
	pass_hidden = file.get_value("pass", "hidden", false) == true and pass_level(pass_points) >= T.PASS_HIDDEN_AT
	pass_at = pass_points
	pass_band_val = float(pass_points)
	attend_tickets = int(minf(_count(file.get_value("attend", "tickets", 0)), float(T.ATTEND_TICKETS_MOST)))

	attend_day = int(minf(_count(file.get_value("attend", "day", 0)), 99999999.0))
	attend_streak = int(minf(_count(file.get_value("attend", "streak", 0)), 99999999.0))
	attend_best = maxi(attend_streak, int(minf(_count(file.get_value("attend", "best", 0)), 99999999.0)))
	var base_raw = int(minf(_count(file.get_value("attend", "base", 0)), 999999.0))
	attend_base = base_raw if base_raw == T.ATTEND_UNITS or base_raw == int(roundf(T.ATTEND_UNITS * T.ATTEND_STREAK)) else 0
	var slice_raw = file.get_value("attend", "slice", -1)
	attend_slice = int(slice_raw) if (slice_raw is int or slice_raw is float) and is_finite(float(slice_raw)) and int(slice_raw) >= 0 and int(slice_raw) < T.ATTEND_SLICES.size() else -1
	attend_first = file.get_value("attend", "first", false) == true
	_gazua_load(file)
	if pass_new: _save_progress()
	if file.has_section_key("progress", "shards") or file.has_section_key("progress", "bank")\
	or T.OLD_UPGRADES.keys().any( func(id): return file.has_section_key("upgrades", id))\
	or T.SEED_REFUND.keys().any( func(id): return file.has_section_key("seed_shop", id)) or file.has_section_key("rebirth", "spicy"): _save_progress()


func _save_progress() -> void :
	unsaved = false
	if progress_path == "": return
	var file = ConfigFile.new()
	file.set_value("hub", "food", food)
	file.set_value("hub", "level", lv)
	if feed_steps > 0: file.set_value("hub", "feed_steps", feed_steps)
	file.set_value("hub", "seen", wall_seen)
	if artist_seen: file.set_value("hub", "artist_once", true)
	if code_tip_seen: file.set_value("hub", "code_tip_once", true)
	if games_tipped: file.set_value("hub", "games_tip", true)
	file.set_value("hub", "naps", naps)
	file.set_value("hub", "picnics", picnics)
	for id in rare_met: file.set_value("rare_met", id, rare_met[id])
	file.set_value("rebirth", "seeds", seeds)
	file.set_value("rebirth", "all", seeds_all)
	file.set_value("rebirth", "count", rebirths)
	file.set_value("rebirth", "life_start", life_start)
	file.set_value("rebirth", "life_taps0", life_taps0)
	file.set_value("rebirth", "life_games0", life_games0)
	for id in seed_ups: file.set_value("seed_shop", id, seed_ups[id])
	file.set_value("catch", "shards", shards)
	for id in crew: file.set_value("crew", id, crew[id])
	for id in boosts: file.set_value("boost", id, boosts[id])

	for id in TROPHY_STATS:
		if trophy_value(id) <= 0: continue
		hub_stats[id] = trophy_value(id)
		file.set_value("hub_stats", id, hub_stats[id])
	for id in trophy_paid: file.set_value("trophies", id, trophy_paid[id])
	for id in T.UPGRADES: file.set_value("upgrades", id, up(id))
	file.set_value("record", "candy", best_candy)
	file.set_value("record", "time", best_time)
	file.set_value("record", "jar", jar_best)
	file.set_value("record", "tower", tower_best)
	file.set_value("record", "dig", dig_best)
	file.set_value("record", "dig_deep", dig_deep)
	file.set_value("record", "dig_roro_tells", dig_roro_tells)
	file.set_value("record", "cling", cling_best)
	file.set_value("record", "cling_top", cling_top)
	file.set_value("record", "cling_from", cling_from)
	file.set_value("record", "cling_fives", cling_fives)
	file.set_value("record", "whack", int(whack_best))
	file.set_value("record", "whack_gold", int(whack_gold))
	file.set_value("record", "jar_kings", jar_kings)
	file.set_value("pass", "points", pass_points)
	file.set_value("pass", "old", pass_old)
	file.set_value("pass", "paid", pass_paid)
	file.set_value("pass", "tail", pass_tail)
	file.set_value("pass", "hidden", pass_hidden)
	file.set_value("pass", "ver", PASS_VER)
	file.set_value("attend", "tickets", attend_tickets)
	file.set_value("attend", "day", attend_day)
	file.set_value("attend", "streak", attend_streak)
	file.set_value("attend", "best", attend_best)
	file.set_value("attend", "base", attend_base)
	file.set_value("attend", "slice", attend_slice)
	file.set_value("attend", "first", attend_first)
	_gazua_save(file)
	for id in dex: file.set_value("dex", id, dex[id])
	for id in met: file.set_value("met", id, true)
	for id in paid: file.set_value("stars", id, paid[id])
	for id in guide: file.set_value("guide", id, true)
	file.set_value("spicy", "open", spicy_open)
	file.set_value("spicy", "pick", spicy_pick)
	file.set_value("looks", "owned", looks.keys())
	file.set_value("looks", "use", look)
	file.set_value("looks", "hub", look_hub)
	file.set_value("hub", "boost_ten", boost_ten)
	file.set_value("hub", "crew_ten", crew_ten)
	for id in seen: file.set_value("augs", id, seen[id])
	for id in stats: file.set_value("stats", id, stats[id])
	for id in goal_paid: file.set_value("goals", id, goal_paid[id])
	for id in dot_seen: file.set_value("dots", id, dot_seen[id])
	var temp = progress_path + ".tmp"
	if file.save(temp) != OK: return
	DirAccess.rename_absolute(ProjectSettings.globalize_path(temp), ProjectSettings.globalize_path(progress_path))



func wipe_all() -> void :
	var paths = [options_path] if options_path != "" else []
	if progress_path != "": paths += [progress_path, progress_path + ".tmp"]
	for path in paths:
		if FileAccess.file_exists(path): DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	_mini_drop()
	_mini_drop_parks()
	mini_resume = {}

	backup.forget()
	_clear_progress()
	sound.set_music(T.MUSIC_DEFAULT)
	sound.set_sfx(T.SFX_DEFAULT)
	buzz_on = true
	fps = T.FPS_DEFAULT
	_apply_fps()
	if pc_auto: pc = pc_device
	late_bonus = 0
	settings_open = false
	credits_open = false
	backup_open = false
	confirm = ""
	drags.clear()
	shop_open = false
	looks_tab = false
	dex_tier = "common"
	game_page = 0
	go_home()

	if progress_path != "" and FileAccess.file_exists(progress_path): _save_progress()
	if options_path != "" and FileAccess.file_exists(options_path): _save_options()
	tip = {"text": WIPE_TIP, "age": 0.0}

const WIPE_TIP = "모든 기록을 처음으로 돌렸어요"

const WIPE_LINE = "고구마 · 별의 소리 · 내 루뺘 · 도와줘 루뺘 · 강화"
const WIPE_LINE2 = "꾸미기 · 도감 · 업적 · 환생 · 기록 · 설정도 처음으로"
const QUIT_LINE = "지금 그만두면 고구마 +%s · 별의 소리 +%s"


func game_mult() -> float:
	return power_value("game") if picnic_on else 1.0



func clear_base() -> float:
	return minf(crew_rate() * T.CLEAR_SECONDS + tap_food(-1, false) * T.CLEAR_TAPS, FOOD_MOST)



func clear_food() -> float:
	if fake_clear >= 0.0: return fake_clear
	return minf(roundf(clear_base() * game_mult()), FOOD_MOST)


func spicy_food() -> float:
	return (1.0 + spicy_pick * T.SPICY_FOOD) * (T.SPICY_HELL_FOOD if spicy_pick >= T.SPICY.size() else 1.0)

func spicy_shards() -> float:
	return 1.0 + spicy_pick * T.SPICY_SHARDS



func run_food() -> float:
	var full = clear_food() * spicy_food() * T.MINI_FOOD_CUT
	if endless: full *= 1.0 + T.ENDLESS_FOOD * maxf(0.0, clock - endless_from) / T.RUN_TIME
	elif not cleared: full *= T.FAIL_SHARE * clampf(clock / T.RUN_TIME, 0.0, 1.0)
	return minf(roundf(full), FOOD_MOST)


func endless_minute_food() -> float:
	return minf(roundf(clear_food() * spicy_food() * T.MINI_FOOD_CUT * T.ENDLESS_FOOD * 60.0 / T.RUN_TIME), FOOD_MOST)


func catch_clear_food() -> float:
	return minf(roundf(clear_food() * spicy_food() * T.MINI_FOOD_CUT), FOOD_MOST)


func clear_shards() -> int:
	return int(roundf(T.CLEAR_SHARDS * spicy_shards())) if cleared or endless else 0


func unit_food(cut: float = 1.0) -> float:
	return minf(roundf(clear_food() / T.JAR_SHARE * cut), FOOD_MOST)


func unit_value(n: int, cut: float = 1.0) -> float:
	return clampf(n * unit_food(cut), 0.0, FOOD_MOST)


func _give(n: int, cut: float = 1.0) -> float:
	return _add_food(n * unit_food(cut))


func _add_food(amount: float) -> float:
	var before = food
	food = clampf(food + amount, 0.0, FOOD_MOST)
	if food != before: unsaved = true
	_hub_stat("earned", food - before)
	return food - before


func run_shards() -> int:
	return candy / T.CANDY_PER_SHARD + endless_shards + clear_shards()




func _bank(save: bool = true) -> int:
	var bonus = _pay_stars()
	var due = run_shards()
	var feed = run_food()
	if due == credited and bonus <= 0 and feed <= fed:

		if save and unsaved: _save_progress()
		return 0
	shards = clampi(shards + due - credited + bonus, 0, SHARD_MOST)
	credited = due
	star_bonus = mini(star_bonus + bonus, SHARD_MOST)
	if feed > fed:
		_add_food(feed - fed)
		fed = feed

		var pts = int(feed / maxf(1.0, unit_food(T.MINI_FOOD_CUT)))
		if pts > pass_run:
			_pass_add(pts - pass_run)
			pass_run = pts
	if save: _save_progress()
	return bonus


func _pay_stars() -> int:
	var bonus = 0
	for id in dex_ids():
		var have = dex_stars(id)
		for k in range(paid.get(id, 0), have): bonus += T.DEX_REWARD[k]
		if have > paid.get(id, 0): paid[id] = have
	return bonus


func _open_spicy() -> void :
	spicy_open = maxi(spicy_open, mini(spicy_pick + 1, T.SPICY.size()))


func _pick_spicy(step: int) -> void :
	var to = spicy_pick + step
	if to < 0 or to > T.SPICY.size():
		sound.play("hit", 1.8, -6.0)
		return
	spicy_pick = to
	_save_progress()
	if title:
		slots.clear()
		for i in range(potato_max()): slots.append(true)


func _record() -> void :
	new_best = earned > best_candy
	best_candy = maxi(best_candy, earned)
	best_time = maxf(best_time, clock)

	_goal_check(true)
	_bank(false)
	_save_progress()
	_rank_catch()
	_save_log()
	if new_best: sound.play("level", 1.0, -4.0)





func _rank_catch() -> void :
	if title or clock < T.RUN_TIME or not (cleared or endless or clear_wait >= 0.0): return
	rank.offer("catch", {"time": snappedf(clock, 0.1), "spicy": spicy_pick, "caught": caught})


func _rank_grow() -> void :
	var info = {"rebirths": rebirths, "level": lv}
	if ending_rank() and food >= 1.0: info["food"] = floorf(food)
	rank.offer("grow", info)


func mini_seconds() -> float:
	return snappedf(maxf(0.1, float(mini_log.get("시간", 0.0))), 0.1)


const STATS_CHECK: = 60.0
var stats_wait: = 0.0
func _send_stats() -> void :
	rank.send_stats({"taps": float(hub_stats.get("taps", 0)), "games": float(hub_stats.get("games", 0)), "won": gazua_won, "lost": gazua_lost})


func _rank_run(game: String, key: String, out: Dictionary, hold: bool) -> void :
	rank.submit_run({"key": key, "game": game, "time": float(out.get("시간", 0.0)), "log": out}, hold)









const RANK_GAMES = ["catch", "jar", "tower", "dig", "cling", "gazua"]
const RANK_ROW: = 58.0

const RANK_HEAD: = 148.0
const RANK_FIXED: = 394.0

const RANK_LIST_MOST: = 100

const RANK_ROLL_ALL: = 100000000

const RANK_WEEK: = "week"
const RANK_WEEK_NAME: = "이번 주"
const RANK_WEEK_ME: = "랭킹 참여와 상관없이 모두의 수예요 · 30분마다 새로 고쳐요"
const RANK_WEEK_NONE: = "아직 모은 통계가 없어요"
const RANK_ROW_WAIT: = "불러오는 중이에요"
const RANK_ROW_FAILED: = "받지 못했어요"
const RANK_TOP_ONLY: = "상위 100위"
const RANK_ALL: = "전체 순위"

var rank_top100: = false

static func rank_tabs() -> Array:
	return Rank.BOARDS + [RANK_WEEK]

static func rank_tab_name(kind: String) -> String:
	return L(RANK_WEEK_NAME) if kind == RANK_WEEK else L(Rank.BOARD_NAMES[kind])


func rank_total() -> int:
	if rank_board == RANK_WEEK: return 0
	var shown = rank.top(rank_board).size()
	return shown if rank_top100 else maxi(shown, rank.players(rank_board))


func rank_has_top100() -> bool:
	return rank_board != RANK_WEEK and rank.players(rank_board) > RANK_LIST_MOST


func _rank_want_pages() -> void :
	if rank_board == RANK_WEEK or rank_top100: return
	var shown = rank.top(rank_board).size()
	for i in range(rank_rows()):
		var at = rank_scroll + i
		if at >= rank_total(): break
		if at >= shown: rank.want_page(rank_board, at / Rank.PAGE)

const RANK_FETCH_GAP: = 20000

const RANK_ENDING_SUB = "엔딩 · 가진 고구마"
const RANK_RULES = {"grow": "환생 · 레벨 순 · 엔딩 뒤엔 고구마 순", "catch": "5분을 버틴 판 · 버틴 시간 순", "jar": "한 병 최고 점수 순", "tower": "한 탑 최고 층 순 · 같으면 딱 맞음 순", 
	"dig": "한 판 최고 점수 순", "cling": "한 판 최고 점수 순", "gazua": "오늘 번 고구마 순 · 자정에 새로 시작", "week": "모든 플레이어 · 월요일 0시에 새로 시작",
	"whack": "한 판 최고 점수 순 · 두드려라"}
const RANK_FAILED: = "순위표를 받지 못했어요 · 잠시 뒤에 다시 열어 주세요"
const RANK_STALE: = "서버에 닿지 못해 지난 순위표를 보여 줘요"
const NAME_RULE: = "2~10자 · 한글 · 영문 · 숫자 · 띄어쓰기 없이"
const NAME_ONCE: = "닉네임은 하루에 한 번 바꿀 수 있어요"
const NAME_LATER: = "미니게임 기록은 참여한 뒤의 판부터 올라가요"

var rank_moved: = false



func rank_shown() -> bool:
	return rank_board != "" and not rank_naming and ((title and not settings_open) or ( not title and settings_open))


func rank_over_game() -> bool:
	return rank_shown() and ( not title or jar_on() or tower_on() or cling_on())


func mini_rank_rect() -> Rect2:
	if jar_on(): return Rect2(col_x() + 20.0, T.HUD_TOP, 170.0, 74.0)
	return Rect2(col_x() + T.COLUMN_W - 190.0, T.HUD_TOP + 82.0, 170.0, 66.0)


func rank_rows() -> int:
	return clampi(int((view().y - 60.0 - RANK_FIXED) / RANK_ROW), 5, 14)

func rank_rect() -> Rect2:
	return _sky_panel(Vector2(680.0, RANK_FIXED + rank_rows() * RANK_ROW))

func rank_list_rect() -> Rect2:
	var r = rank_rect()
	return Rect2(r.position.x + 24.0, r.position.y + RANK_HEAD, r.size.x - 48.0, rank_rows() * RANK_ROW)


func rank_row_rect(i: int) -> Rect2:
	var l = rank_list_rect()
	return Rect2(l.position.x, l.position.y + i * RANK_ROW, l.size.x - 14.0, RANK_ROW - 6.0)

func rank_me_rect() -> Rect2:
	var l = rank_list_rect()
	return Rect2(l.position.x, l.end.y + 12.0, l.size.x - 14.0, 64.0)

func rank_note_rect() -> Rect2:
	var m = rank_me_rect()
	return Rect2(m.position.x, m.end.y + 8.0, m.size.x, 34.0)


func rank_scroll_most() -> int:
	return maxi(0, rank_total() - rank_rows())


func rank_action() -> String:
	if not rank.joined(): return "rank_join"
	if not rank.auto() and rank.waiting().has(rank_board): return "rank_send"
	return ""

func rank_buttons() -> Array:
	var r = rank_rect()
	var y = r.end.y - 112.0
	var act = rank_action()
	var out = []

	var tabs = rank_tabs()
	for i in range(tabs.size()):
		out.append({"id": "rank_tab_" + tabs[i], "rect": rank_tab_rect(i), "frame": "button_primary" if rank_board == tabs[i] else "button"})

	if rank_board != RANK_WEEK and rank.my_rank(rank_board) > 0: out.append({"id": "rank_me", "rect": rank_me_rect(), "frame": ""})

	var ids = []
	if act != "": ids.append(act)
	if rank_has_top100(): ids.append("rank_top100")
	ids.append("rank_close")
	if ids.size() == 1:
		out.append({"id": "rank_close", "rect": Rect2(r.get_center().x - 150.0, y, 300.0, 84.0), "frame": "button"})
		return out
	var gap = 16.0
	var w = 290.0 if ids.size() == 2 else (r.size.x - 72.0 - gap * (ids.size() - 1)) / ids.size()
	for i in range(ids.size()):
		var x = r.position.x + 36.0 + i * (w + gap) if ids.size() > 2 or i == 0 else r.end.x - 36.0 - w
		out.append({"id": ids[i], "rect": Rect2(x, y, w, 84.0), "frame": "button_primary" if ids[i] == act else "button"})
	return out


func rank_tab_rect(i: int) -> Rect2:
	var r = rank_rect()
	var n = rank_tabs().size()
	var w = (r.size.x - 56.0 - 8.0 * (n - 1)) / n
	return Rect2(r.position.x + 28.0 + i * (w + 8.0), r.position.y + 24.0, w, 72.0)




func rank_score(kind: String, score: float, info) -> Array:
	var data: Dictionary = info if info is Dictionary else {}
	match kind:
		"grow":
			if score >= Rank.ENDING_BASE:
				return [big_text(float(data.get("food", Rank.ending_food(score)))), L(RANK_ENDING_SUB)]
			var born = int(floorf(score / Rank.GROW_STEP))
			return ["Lv %s" % comma(int(score) - born * Rank.GROW_STEP), L("환생 %s") % comma(born) if born > 0 else ""]
		"catch":
			return [clock_text(score), spicy_name(clampi(int(data.get("spicy", 0)), -1, T.SPICY.size()))]
		"jar": return [L("%s점") % comma(int(score)), ""]
		"tower":
			var floors = int(data.get("floor", floorf(score / Rank.TOWER_STEP) if score >= Rank.TOWER_STEP else score))
			return [L("%s층") % comma(floors), L("딱 맞음 %s") % comma(int(data.perfect)) if data.has("perfect") else L("딱 맞음 —")]
		"dig": return [L("%s점") % comma(int(score)), L("깊이 %sm") % comma(int(data.get("depth", 0)))]
		"cling": return [L("%s점") % comma(int(score)), L("%s단계") % comma(int(data.stage)) if data.has("stage") else ""]
		"gazua": return [("-" if score < 0.0 else "") + big_text(absf(score)), ""]
		"whack": return [L("%s점") % comma(int(score)), L("두드림 %s") % comma(int(data.get("gold", 0))) if data.has("gold") else ""]
	return [comma(int(score)), ""]


func rank_name(row: Array, rows: Array) -> String:
	var name = str(row[0])
	var twins = 0
	for other in rows:
		if other is Array and other.size() >= 2 and str(other[0]) == name: twins += 1
	return "%s#%d" % [name, int(row[1])] if twins > 1 else name


func rank_me_line() -> String:
	if not rank.joined(): return L("참여하면 내 기록도 순위에 올라가요")
	if rank.waiting().has(rank_board): return L("올릴 기록이 기다리는 중이에요") if rank.auto() else L("[올리기]를 누르면 순위에 올라가요")
	if rank_board == "grow": return L("키우기 기록은 5분마다 올라가요")
	if rank_board == "catch": return L("5분을 버틴 판이 끝나면 올라가요")
	return L("판이 끝나면 기록이 올라가요")

func _rank_say(text: String, bad: = false) -> void :
	rank_note = text
	rank_note_bad = bad

func rank_texts() -> Array:
	var r = rank_rect()
	var kind = rank_board
	var out = []
	var x = r.position.x + 40.0
	var w = r.size.x - 80.0

	var tabs = rank_tabs()
	for i in range(tabs.size()):
		var tab = rank_tab_rect(i).grow_individual(-6.0, -8.0, -6.0, -12.0)
		var tab_name: String = rank_tab_name(tabs[i])
		out.append({"rect": tab, "text": tab_name, "font": JUA, "size": fit_size(JUA, tab_name, 30, tab.size.x), "color": INK, "align": CENTER})
	var sub: String = L(RANK_RULES.get(kind, ""))
	if kind != RANK_WEEK and rank.players(kind) > 0: sub += L(" · %s명") % comma(rank.players(kind))
	out.append({"rect": Rect2(x, r.position.y + 104.0, w, 32.0), "text": sub, "font": BODY, "size": fit_size(BODY, sub, 22, w), "color": Color(INK, 0.7), "align": CENTER})
	if kind == RANK_WEEK:
		_rank_week_texts(out)
	else:
		_rank_list_texts(out, kind)

	var m = rank_me_rect()
	if kind == RANK_WEEK:
		var room = m.grow_individual(-16.0, -8.0, -16.0, -8.0)
		out.append({"rect": room, "text": L(RANK_WEEK_ME), "font": BODY, "size": fit_size(BODY, L(RANK_WEEK_ME), 24, room.size.x), "color": INK, "align": CENTER})
	elif rank.my_rank(kind) > 0:
		var mine = rank.my_best(kind)
		var place = L("내 순위 %s위") % comma(rank.my_rank(kind))
		out.append({"rect": Rect2(m.position.x + 16.0, m.position.y + 8.0, 300.0, m.size.y - 16.0), "text": place, "font": JUA, "size": fit_size(JUA, place, 30, 300.0), 
			"color": INK, "align": LEFT})
		_rank_score_texts(out, m, kind, float(mine.get("score", 0.0)), mine.get("info", {}))
	else:
		var line = rank_me_line()
		var room = m.grow_individual(-16.0, -8.0, -16.0, -8.0)
		out.append({"rect": room, "text": line, "font": BODY, "size": fit_size(BODY, line, 24, room.size.x), "color": INK, "align": CENTER})
	if rank_note != "":
		var n = rank_note_rect()
		out.append({"rect": n, "text": rank_note, "font": BODY, "size": fit_size(BODY, rank_note, 22, n.size.x), "color": WARN if rank_note_bad else Color(INK, 0.75), 
			"align": CENTER})
	for b in rank_buttons():
		if b.id.begins_with("rank_tab_") or b.id == "rank_me": continue
		var word: String = {"rank_join": L("참여하기"), "rank_send": L("올리기"), "rank_close": L("닫기"), "rank_top100": L(RANK_ALL) if rank_top100 else L(RANK_TOP_ONLY)}[b.id]
		var room = b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0)
		out.append({"rect": room, "text": word, "font": JUA, "size": fit_size(JUA, word, 36, room.size.x), "color": INK, "align": CENTER})
	return out



func _rank_list_texts(out: Array, kind: String) -> void :
	var rows = rank.top(kind)
	if rank_total() == 0:
		var l = rank_list_rect()
		var empty = L(RANK_ROW_WAIT) if rank_loading else L("아직 올라온 기록이 없어요")
		out.append({"rect": Rect2(l.position.x, l.get_center().y - 24.0, l.size.x, 48.0), "text": empty, "font": BODY, "size": 26, "color": Color(INK, 0.6), "align": CENTER})
		return
	_rank_want_pages()
	var seen = []
	for i in range(rank_rows()):
		var got = rank.row_at(kind, rank_scroll + i)
		if got is Array: seen.append(got)

	var last_place = comma(mini(rank_scroll + rank_rows(), rank_total()))
	var place_w = maxf(66.0, ceilf(JUA.get_string_size(last_place, HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x) + 2.0)
	var shift = place_w - 66.0
	for i in range(rank_rows()):
		var at = rank_scroll + i
		if at >= rank_total(): break
		var row = rank.row_at(kind, at)
		var c = rank_row_rect(i)
		var place = comma(at + 1)
		out.append({"rect": Rect2(c.position.x + 6.0, c.position.y + 4.0, place_w, c.size.y - 8.0), "text": place, "font": JUA, "size": fit_size(JUA, place, 30, place_w), 
			"color": GOLD.darkened(0.15) if at < 3 else INK, "align": CENTER})
		if not row is Array or row.size() < 3:
			var wait = L(RANK_ROW_FAILED) if row is String else L(RANK_ROW_WAIT)
			out.append({"rect": Rect2(c.position.x + 80.0 + shift, c.position.y + 4.0, c.size.x - 90.0 - shift, c.size.y - 8.0), "text": wait, "font": BODY, "size": 22, "color": Color(INK, 0.5), "align": LEFT})
			continue

		var name = rank_name(row, rows if at < rows.size() else seen)
		var name_w = 250.0 - shift
		var d = {"rect": Rect2(c.position.x + 80.0 + shift, c.position.y + 4.0, name_w, c.size.y - 8.0), "text": name, "font": BODY, "size": fit_size(BODY, name, 26, name_w, 0.6), 
			"color": INK, "align": LEFT}
		if rank_rainbow_row(row): d["rainbow"] = true
		out.append(d)
		_rank_score_texts(out, c, kind, float(row[2]), row[3] if row.size() > 3 else {})


func rank_rainbow_row(row: Array) -> bool:
	if row.size() > 4 and (row[4] is float or row[4] is int) and int(row[4]) == 1: return true
	return rank.is_me(row) and rainbow_name()


const RANK_WEEK_ROWS = [["people", "함께한 사람", "%s명"], ["taps", "루뺘 누른 수", "%s번"], ["games", "미니게임", "%s판"], ["won", "가즈아로 번 고구마", ""], ["lost", "가즈아로 잃은 고구마", ""]]
func rank_week_row_rect(i: int) -> Rect2:
	var l = rank_list_rect()
	var h = minf(RANK_ROW, l.size.y / (RANK_WEEK_ROWS.size() + 1))
	return Rect2(l.position.x, l.position.y + i * h, l.size.x - 14.0, h - 6.0)

func _rank_week_texts(out: Array) -> void :
	var now = rank.week_stats()
	var last = rank.week_stats(true)
	if now.is_empty():
		var l = rank_list_rect()
		var empty = L(RANK_ROW_WAIT) if rank_loading else L(RANK_WEEK_NONE)
		out.append({"rect": Rect2(l.position.x, l.get_center().y - 24.0, l.size.x, 48.0), "text": empty, "font": BODY, "size": 26, "color": Color(INK, 0.6), "align": CENTER})
		return
	var cols = func(c: Rect2) -> Array: return [Rect2(c.position.x + 12.0, c.position.y, 250.0, c.size.y), Rect2(c.position.x + 270.0, c.position.y, 170.0, c.size.y), 
		Rect2(c.end.x - 172.0, c.position.y, 160.0, c.size.y)]
	var head = cols.call(rank_week_row_rect(0))
	var dated = func(word: String, one: Dictionary) -> String:
		var from = str(one.get("from", ""))
		return "%s (%s~)" % [word, from.substr(5).replace("-", "/")] if from.length() == 10 else word
	for k in range(2):
		var word: String = dated.call(L("이번 주") if k == 0 else L("지난 주"), now if k == 0 else last)
		out.append({"rect": head[k + 1], "text": word, "font": JUA, "size": fit_size(JUA, word, 26, head[k + 1].size.x), "color": GOLD.darkened(0.3) if k == 0 else Color(INK, 0.6), "align": RIGHT})
	for i in range(RANK_WEEK_ROWS.size()):
		var spec = RANK_WEEK_ROWS[i]
		var c = cols.call(rank_week_row_rect(i + 1))
		out.append({"rect": c[0], "text": L(spec[1]), "font": BODY, "size": fit_size(BODY, L(spec[1]), 24, c[0].size.x), "color": INK, "align": LEFT})
		for k in range(2):
			var n = maxf(0.0, float((now if k == 0 else last).get(spec[0], 0)))


			var form = "%s" if spec[0] == "people" and Lang.now == "en" else L(spec[2])
			var value = (form % (comma(int(n)) if n < 100000000.0 else big_text(n))) if spec[2] != "" else big_text(n)
			out.append({"rect": c[k + 1], "text": value, "font": JUA, "size": fit_size(JUA, value, 28 if k == 0 else 24, c[k + 1].size.x), "color": INK if k == 0 else Color(INK, 0.6), "align": RIGHT})


func _rank_score_texts(out: Array, c: Rect2, kind: String, score: float, info) -> void :
	var words = rank_score(kind, score, info)
	var big: String = words[0]
	out.append({"rect": Rect2(c.end.x - 156.0, c.position.y + 4.0, 146.0, c.size.y - 8.0), "text": big, "font": JUA, "size": fit_size(JUA, big, 28, 146.0), 
		"color": INK, "align": RIGHT})
	if words[1] != "":
		var small: String = words[1]
		out.append({"rect": Rect2(c.end.x - 280.0, c.position.y + 4.0, 116.0, c.size.y - 8.0), "text": small, "font": BODY, "size": fit_size(BODY, small, 20, 116.0), 
			"color": Color(INK, 0.7), "align": RIGHT})


func _draw_rank_back() -> void :
	_dim()
	draw_style_box(boxes.popup, rank_rect())
	var m = rank_me_rect()
	if rank_board == RANK_WEEK:
		if not rank.week_stats().is_empty():
			_draw_soft(rank_week_row_rect(0), SOFT_TILE, 12)
			for i in range(1, RANK_WEEK_ROWS.size()): _draw_row_line(rank_week_row_rect(i), rank_week_row_rect(i + 1))
		_draw_soft(m, SOFT_TILE, 14)
		return
	var total = rank_total()
	for i in range(rank_rows()):
		var at = rank_scroll + i
		if at >= total: break
		var c = rank_row_rect(i)
		var row = rank.row_at(rank_board, at)
		if row is Array and rank.is_me(row): _draw_soft(c, SOFT_GOLD, 12)
		if i < rank_rows() - 1 and at + 1 < total: _draw_row_line(c, rank_row_rect(i + 1))
	var most = rank_scroll_most()
	if most > 0:
		var l = rank_list_rect()
		var track = Rect2(l.end.x - 8.0, l.position.y, 6.0, l.size.y - 6.0)
		draw_rect(track, Color(INK, 0.08))
		var h = maxf(40.0, track.size.y * rank_rows() / total)
		draw_rect(Rect2(track.position.x, track.position.y + (track.size.y - h) * rank_scroll / most, track.size.x, h), Color(INK, 0.35))
	_draw_soft(m, SOFT_GOLD if rank.my_rank(rank_board) > 0 else SOFT_TILE, 14)



func _open_rank(kind: String) -> void :
	if not rank.enabled() or not kind in rank_tabs(): return
	if rank_board == "" and (jar_on() or tower_on()): _drop_drags()
	rank_board = kind
	rank_scroll = 0
	rank_moved = false
	rank_top100 = false
	rank_drags.clear()
	game_info_open = false
	_rank_say("")
	_rank_scroll_to_me()
	_rank_fetch()

func _close_rank() -> void :
	rank_board = ""
	rank_drags.clear()
	_rank_say("")


func _rank_fetch() -> void :
	var now = Time.get_ticks_msec()
	if rank_loading or (now - rank_fetched < RANK_FETCH_GAP and not rank.board.is_empty()): return
	rank_fetched = now
	rank_loading = true
	rank.fetch_board( func(ok: bool):
		rank_loading = false
		if rank_board == "": return
		if not ok: _rank_say(L(RANK_FAILED) if rank.top(rank_board).is_empty() else L(RANK_STALE), true)
		if rank_moved: rank_scroll = clampi(rank_scroll, 0, rank_scroll_most())
		else: _rank_scroll_to_me())
	if rank.joined(): rank.fetch_me()


func _rank_scroll_to_me() -> void :
	if rank_board == "": return
	var rows = rank.top(rank_board)
	for i in range(rows.size()):
		if rows[i] is Array and rank.is_me(rows[i]):
			rank_scroll = clampi(i - rank_rows() / 2, 0, rank_scroll_most())
			return
	var mine = rank.my_rank(rank_board) if rank_board != RANK_WEEK else 0
	if not rank_top100 and mine > rows.size():
		rank_scroll = clampi(mine - 1 - rank_rows() / 2, 0, rank_scroll_most())
		return
	rank_scroll = clampi(rank_scroll, 0, rank_scroll_most())


func _rank_roll(n: int) -> void :
	if not rank_shown(): return
	var was = rank_scroll
	rank_scroll = clampi(rank_scroll + n, 0, rank_scroll_most())
	if rank_scroll != was: rank_moved = true


func _rank_send() -> void :
	if rank_busy: return
	rank_busy = true
	_rank_say(L("올리는 중이에요"))
	rank.send_waiting( func(status: int, body: Dictionary):
		rank_busy = false
		rank_fetched = -1000000
		if status == 200: _rank_say(L("올렸어요"))
		else: _rank_say(L(rank.error_text(status, body)), true))




func name_rect() -> Rect2:
	return Rect2(col_x() + 40.0, 110.0, T.COLUMN_W - 80.0, 520.0)

func name_field_rect() -> Rect2:
	var r = name_rect()
	return Rect2(r.position.x + 40.0, r.position.y + 222.0, r.size.x - 80.0 - NAME_KEYS_W - 14.0, 84.0)


const NAME_KEYS_W: = 150.0
const KEY_H: = 84.0
const KEY_GAP: = 8.0


func name_keys_rect() -> Rect2:
	var h = 5.0 * KEY_H + 4.0 * KEY_GAP + 24.0
	return Rect2(col_x() + 8.0, view().y - h - 12.0, T.COLUMN_W - 16.0, h)


func name_key_buttons() -> Array:
	if not name_keys_open: return []
	var box = name_keys_rect()
	var unit = (box.size.x - 24.0 - 9.0 * KEY_GAP) / 10.0
	var out = []
	var rows = name_keys.rows()
	for i in range(rows.size()):
		var width = - KEY_GAP
		for k in rows[i]: width += k.wide * unit + (k.wide - 1.0) * KEY_GAP + KEY_GAP
		var x = box.get_center().x - width * 0.5
		var y = box.position.y + 12.0 + i * (KEY_H + KEY_GAP)
		for k in rows[i]:
			var w = k.wide * unit + (k.wide - 1.0) * KEY_GAP
			var lit = k.key == TouchKeys.SHIFT and name_keys.shift
			out.append({"id": "name_key:" + k.key, "rect": Rect2(x, y, w, KEY_H), "frame": "button_primary" if lit else "button", "label": k.label})
			x += w + KEY_GAP
	return out

func name_buttons() -> Array:
	var r = name_rect()
	var y = r.end.y - 112.0
	var f = name_field_rect()
	return [{"id": "name_cancel", "rect": Rect2(r.position.x + 36.0, y, 270.0, 84.0), "frame": "button"}, 
		{"id": "name_ok", "rect": Rect2(r.end.x - 306.0, y, 270.0, 84.0), "frame": "button_primary"}, 
		{"id": "name_keys", "rect": Rect2(f.end.x + 14.0, f.position.y, NAME_KEYS_W, f.size.y), "frame": "button"}] + name_key_buttons()

func name_texts() -> Array:
	var r = name_rect()
	var first = not rank.joined()
	var code = name_mode == "code"
	var x = r.position.x + 30.0
	var w = r.size.x - 60.0
	var out = []
	var head = L(CODE_HEAD) if code else (L("닉네임 정하기") if first else L("닉네임 바꾸기"))
	out.append({"rect": Rect2(x, r.position.y + 30.0, w, 58.0), "text": head, "font": JUA, "size": 42, "color": INK, "align": CENTER})
	var lines = [L(CODE_ASK), L(CODE_WARN)] if code else [L(NAME_RULE), L(NAME_ONCE)]
	if first and not code: lines.append(L(NAME_LATER))
	for i in range(lines.size()):
		var tint = WARN if code and i == 1 else (GOLD.darkened(0.3) if i == 2 else Color(INK, 0.8))
		out.append({"rect": Rect2(x, r.position.y + 100.0 + i * 36.0, w, 32.0), "text": lines[i], "font": BODY, "size": fit_size(BODY, lines[i], 22, w), 
			"color": tint, "align": CENTER})
	if name_note != "":
		var f = name_field_rect()
		var n = Rect2(x, f.end.y + 12.0, w, 34.0)
		out.append({"rect": n, "text": name_note, "font": BODY, "size": fit_size(BODY, name_note, 22, w), "color": Color(INK, 0.75) if rank_busy else WARN, "align": CENTER})
	var bs = name_buttons()
	out.append({"rect": bs[0].rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("취소"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	out.append({"rect": bs[1].rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("되찾기") if code else (L("정하기") if first else L("바꾸기")), "font": JUA, "size": 36, "color": INK, 
		"align": CENTER})
	var keys_label = L("숨기기") if name_keys_open else L("자판")
	out.append({"rect": bs[2].rect.grow_individual(-14.0, -10.0, -14.0, -14.0), "text": keys_label, "font": JUA, "size": fit_size(JUA, keys_label, 34, bs[2].rect.size.x - 28.0), "color": INK, "align": CENTER})
	for b in bs.slice(3):
		var key = b.id.substr(9)
		var face = BODY if key in TouchKeys.SYMBOLS else JUA
		var area = b.rect.grow_individual(-6.0, -10.0, -6.0, -14.0)
		out.append({"rect": area, "text": b.label, "font": face, "size": fit_size(face, b.label, 38, area.size.x), "color": INK, "align": CENTER})
	return out



func _open_name(mode: String = "nick") -> void :
	if rank_naming or not (backup.enabled() if mode == "code" else rank.enabled()): return
	name_mode = mode
	rank_naming = true
	rank_busy = false
	name_note = ""
	_drop_drags()
	if name_layer == null:
		name_layer = CanvasLayer.new()
		name_layer.layer = 5
		add_child(name_layer)
		name_field = LineEdit.new()
		name_field.max_length = Rank.NAME_MAX
		name_field.placeholder_text = L("닉네임")
		name_field.alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_field.add_theme_font_override("font", BODY)
		name_field.add_theme_font_size_override("font_size", 36)
		name_field.add_theme_color_override("font_color", INK)
		name_field.add_theme_color_override("font_placeholder_color", Color(INK, 0.4))
		name_field.add_theme_color_override("caret_color", INK)
		name_field.add_theme_color_override("selection_color", Color(GOLD, 0.35))
		for state in ["normal", "focus", "read_only"]:
			var box = StyleBoxFlat.new()
			box.bg_color = PAPER.darkened(0.04)
			box.border_color = GOLD if state == "focus" else Color(INK, 0.35)
			box.set_border_width_all(3)
			box.set_corner_radius_all(14)
			box.content_margin_left = 18.0
			box.content_margin_right = 18.0
			name_field.add_theme_stylebox_override(state, box)
		name_field.text_changed.connect(_name_typed)
		name_field.text_submitted.connect( func(_typed: String): _name_submit())
		name_layer.add_child(name_field)
	name_field.max_length = name_most()
	name_field.placeholder_text = L("복구 코드") if name_mode == "code" else L("닉네임")
	name_field.text = "" if name_mode == "code" else rank.shown()
	name_field.visible = false
	name_keys.reset()
	_place_name_field()


func name_most() -> int:
	return CODE_TYPED_MOST if name_mode == "code" else Rank.NAME_MAX


func _name_typed(typed: String) -> void :
	var kept = RegEx.create_from_string("\\s|\\x{3000}").sub(typed, "", true)
	if not rank_busy: name_note = ""
	if kept == typed: return
	var caret = name_field.caret_column - (typed.length() - kept.length())
	name_field.text = kept
	name_field.caret_column = clampi(caret, 0, kept.length())



func _place_name_field() -> void :
	if name_field == null: return
	var on = rank_naming and win_age >= T.WINDOW_TIME
	if on:
		var r = name_field_rect()
		name_field.position = r.position + Vector2(0.0, notch)
		name_field.size = r.size
	if name_field.visible == on: return
	name_field.visible = on

	if not name_field.is_inside_tree(): return
	if not on:
		name_field.release_focus()
		return
	name_field.caret_column = name_field.text.length()
	_name_keys_focus()
	if not DisplayServer.is_touchscreen_available(): name_field.grab_focus()



func _name_keys_focus() -> void :
	if name_field == null: return
	if name_keys_open and DisplayServer.is_touchscreen_available() and name_field.is_inside_tree() and name_field.has_focus():
		name_field.release_focus()
		if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD): DisplayServer.virtual_keyboard_hide()
	name_field.virtual_keyboard_enabled = not name_keys_open


func _toggle_name_keys() -> void :
	name_keys_open = not name_keys_open
	name_keys.shift = false
	_name_keys_focus()
	if name_field != null and name_field.is_inside_tree() and name_field.visible and not DisplayServer.is_touchscreen_available(): name_field.grab_focus()


func _name_key(key: String) -> void :
	if not rank_naming or name_field == null: return
	if key == TouchKeys.CLOSE:
		_toggle_name_keys()
		return

	if not DisplayServer.is_touchscreen_available() and name_field.is_inside_tree() and name_field.visible: name_field.grab_focus()
	var typed = name_keys.press(name_field.text, key, name_most())
	if typed == name_field.text: return
	name_field.text = typed
	name_field.caret_column = typed.length()
	if not rank_busy: name_note = ""




var rank_ask: = false
var rank_asked: = false
const RANK_ASK_HEAD = "랭킹에 참여할까요?"
const RANK_ASK_LINE = "닉네임을 정하면 기록이 순위에 올라가요"
const RANK_ASK_LINE2 = "나중에 설정 · 랭킹에서도 할 수 있어요"
const RANK_ASK_WORDS = {"join_yes": "참여하기", "join_no": "나중에"}

func rank_ask_shown() -> bool:
	return rank_ask and games_shown() and not rank_naming and not settings_open and not game_info_shown()


func _rank_ask_once() -> void :
	if rank_asked or not rank.enabled() or rank.joined(): return
	rank_ask = true
	rank_asked = true
	_save_options()

func rank_ask_rect() -> Rect2:
	return _sky_panel(Vector2(600.0, 430.0))

func rank_ask_buttons() -> Array:
	var a = rank_ask_rect()
	return [{"id": "join_yes", "rect": Rect2(a.position.x + 36.0, a.end.y - 136.0, 246.0, 88.0), "frame": "button_primary"}, 
		{"id": "join_no", "rect": Rect2(a.end.x - 282.0, a.end.y - 136.0, 246.0, 88.0), "frame": "button"}]

func rank_ask_texts() -> Array:
	var a = rank_ask_rect()
	var w = a.size.x - 60.0
	var out = [{"rect": Rect2(a.position.x + 30.0, a.position.y + 50.0, w, 64.0), "text": L(RANK_ASK_HEAD), "font": JUA, "size": fit_size(JUA, L(RANK_ASK_HEAD), 46, w), "color": INK, "align": CENTER}, 
		{"rect": Rect2(a.position.x + 30.0, a.position.y + 140.0, w, 40.0), "text": L(RANK_ASK_LINE), "font": BODY, "size": fit_size(BODY, L(RANK_ASK_LINE), 26, w), "color": INK, "align": CENTER}, 
		{"rect": Rect2(a.position.x + 30.0, a.position.y + 192.0, w, 34.0), "text": L(RANK_ASK_LINE2), "font": BODY, "size": fit_size(BODY, L(RANK_ASK_LINE2), 22, w), 
			"color": Color(INK, 0.7), "align": CENTER}]
	for b in rank_ask_buttons():
		out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L(RANK_ASK_WORDS[b.id]), "font": JUA, "size": 34, "color": INK, "align": CENTER})
	return out

func _close_name() -> void :
	if not rank_naming: return
	rank_naming = false
	name_note = ""
	_place_name_field()
	screen_guard = maxf(screen_guard, 0.2)


func _name_submit() -> void :
	if not rank_naming or rank_busy or name_field == null: return
	if name_mode == "code":
		_code_submit()
		return
	var nick = name_field.text.strip_edges()
	var problem = Rank.name_problem(nick)
	if problem != "":
		name_note = L(Rank.ERRORS[problem])
		return
	var first = not rank.joined()
	if not first and nick == rank.shown():
		_close_name()
		return
	if not first and rank.renamed_today():
		name_note = L(Rank.ERRORS.rename_today)
		return
	rank_busy = true
	name_note = L("보내는 중이에요")
	rank.set_nickname(nick, func(status: int, body: Dictionary):
		rank_busy = false
		if status != 200:
			var why = L(Rank.NAME_OFFLINE) if status == 0 else L(rank.error_text(status, body))
			if rank_naming: name_note = why
			else: _rank_say(why, true)
			return
		_close_name()
		_rank_say((L("참여했어요 · %s") if first else L("닉네임을 바꿨어요 · %s")) % rank.shown())
		if first: _rank_grow()
		rank_fetched = -1000000
		if rank_board != "": _rank_fetch()
		elif rank.joined(): rank.fetch_me())





func rank_setup_plan() -> Dictionary:
	var out = {"join": -1.0, "rename": -1.0, "auto": -1.0, "send": -1.0, "leave": -1.0}
	var y = 236.0
	if rank.joined():
		out.rename = y
		y += 96.0
		out.auto = y
		y += 96.0
		if not rank.waiting().is_empty():
			out.send = y
			y += 96.0
		out.leave = y
		y += 96.0
	else:
		out.join = y
		y += 96.0
	out["note"] = y
	y += 50.0
	out["close"] = y
	out["height"] = y + 84.0 + 44.0
	return out

func rank_setup_rect() -> Rect2:
	var size = Vector2(580.0, rank_setup_plan().height)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)

func rank_setup_buttons() -> Array:
	var s = rank_setup_rect()
	var plan = rank_setup_plan()
	var out = []
	var row = func(id: String, at: float, frame: String): out.append({"id": id, "rect": Rect2(s.position.x + 140.0, s.position.y + at, 300.0, 76.0), "frame": frame})
	if plan.join >= 0.0: row.call("rank_join", plan.join, "button_primary")
	if plan.rename >= 0.0: row.call("rank_rename", plan.rename, "button")

	if plan.auto >= 0.0: row.call("rank_auto", plan.auto, "button_primary" if rank.auto() else "button")
	if plan.send >= 0.0: row.call("rank_send", plan.send, "button_primary")
	if plan.leave >= 0.0: row.call("rank_leave", plan.leave, "button")
	out.append({"id": "rank_setup_close", "rect": Rect2(s.position.x + 140.0, s.position.y + plan.close, 300.0, 84.0), "frame": "button_primary"})
	return out

const RANK_AUTO_ON = "자동 올리기 · 켬"
const RANK_AUTO_OFF = "자동 올리기 · 끔"

func rank_setup_texts() -> Array:
	var out = []
	if confirm == "rank_leave":
		var c = settings_rect()
		out.append({"rect": Rect2(c.position.x + 30.0, c.position.y + 56.0, c.size.x - 60.0, 60.0), "text": L("랭킹을 그만둘까요?"), "font": JUA, "size": 42, "color": INK, "align": CENTER})
		out.append({"rect": Rect2(c.position.x + 30.0, c.position.y + 140.0, c.size.x - 60.0, 36.0), "text": L("올린 기록은 순위표에 남아요"), "font": BODY, "size": 24, 
			"color": Color(INK, 0.8), "align": CENTER})
		out.append({"rect": Rect2(c.position.x + 30.0, c.position.y + 180.0, c.size.x - 60.0, 36.0), "text": L("아직 안 올린 기록은 버려요"), "font": BODY, "size": 24, 
			"color": Color(INK, 0.8), "align": CENTER})
		out.append({"rect": button_rect("yes").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("그만두기"), "font": JUA, "size": 34, "color": WARN, "align": CENTER})
		out.append({"rect": button_rect("no").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("취소"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
		return out
	var s = rank_setup_rect()
	var plan = rank_setup_plan()
	var x = s.position.x + 40.0
	var w = s.size.x - 80.0
	out.append({"rect": Rect2(x, s.position.y + 40.0, w, 64.0), "text": L("랭킹"), "font": JUA, "size": 46, "color": INK, "align": CENTER})
	out.append({"rect": Rect2(x, s.position.y + 112.0, w, 36.0), "text": L("원하는 사람만 참여해요"), "font": BODY, "size": 24, "color": Color(INK, 0.75), "align": CENTER})
	if rank.joined():
		var who = L("닉네임 · %s") % rank.shown()
		out.append({"rect": Rect2(x, s.position.y + 158.0, w, 50.0), "text": who, "font": JUA, "size": fit_size(JUA, who, 32, w), "color": GOLD.darkened(0.3), "align": CENTER})
	else:
		out.append({"rect": Rect2(x, s.position.y + 160.0, w, 44.0), "text": L("참여하면 기록이 순위표에 올라가요"), "font": BODY, "size": 24, "color": INK, "align": CENTER})
	var words = {"rank_join": L("참여하기"), "rank_rename": L("닉네임 바꾸기"), "rank_auto": L(RANK_AUTO_ON) if rank.auto() else L(RANK_AUTO_OFF), "rank_send": L("올리기"), 
		"rank_leave": L("그만두기"), "rank_setup_close": L("닫기")}
	for b in rank_setup_buttons():
		var word: String = words[b.id]
		var room = b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0)
		out.append({"rect": room, "text": word, "font": JUA, "size": fit_size(JUA, word, 36 if b.id == "rank_setup_close" else 32, room.size.x), 
			"color": WARN if b.id == "rank_leave" else INK, "align": CENTER})
	var note = rank_note
	if note == "" and rank.joined() and not rank.auto(): note = L("자동 올리기를 끄면 [올리기]로 올려요")
	if note != "":
		out.append({"rect": Rect2(x, s.position.y + plan.note, w, 36.0), "text": note, "font": BODY, "size": fit_size(BODY, note, 22, w), 
			"color": WARN if rank_note_bad and note == rank_note else Color(INK, 0.75), "align": CENTER})
	return out

func _rank_press(id: String) -> void :
	if id.begins_with("name_key:"):
		_name_key(id.substr(9))
		return
	if id.begins_with("rank_tab_"):
		var kind = id.trim_prefix("rank_tab_")
		if kind != rank_board: _open_rank(kind)
		return
	match id:
		"rank_hub": _open_rank(rank_top_place()[1] if rank_top_place()[1] != "" else "grow")
		"rank_game": _open_rank(RANK_GAMES[clampi(game_page, 0, RANK_GAMES.size() - 1)])

		"rank_pause": _open_rank("catch")
		"rank_mini": _open_rank("jar" if jar_on() else ("cling" if cling_on() else "tower"))
		"rank_close": _close_rank()

		"rank_top100":
			rank_top100 = not rank_top100
			rank_moved = false
			rank_scroll = 0
			_rank_scroll_to_me()
		"rank_me":
			if rank_top100 and rank.my_rank(rank_board) > rank.top(rank_board).size(): rank_top100 = false
			rank_moved = false
			_rank_scroll_to_me()
		"rank_join": _open_name()
		"rank_send": _rank_send()
		"rank_setup":
			rank_setup = true
			_rank_say("")
		"rank_setup_close":
			rank_setup = false
			_rank_say("")
		"rank_rename":
			if rank.renamed_today(): _rank_say(L(Rank.ERRORS.rename_today), true)
			else: _open_name()
		"rank_auto":
			rank.set_auto( not rank.auto())
			_rank_say(L("자동 올리기를 켰어요") if rank.auto() else L("자동 올리기를 껐어요"))
		"rank_leave": confirm = "rank_leave"
		"name_ok": _name_submit()
		"name_cancel": _close_name()
		"name_keys": _toggle_name_keys()




const BACKUP_HEAD = "게임 코드"
const BACKUP_LINE = "저장이 날아가도 이 코드로 되찾을 수 있어요"
const BACKUP_WAIT = "코드를 받는 중이에요"
const BACKUP_NONE = "코드를 못 받았어요"
const BACKUP_COPIED = "복사했어요"
const CODE_HEAD = "코드로 되찾기"
const CODE_ASK = "적어 둔 복구 코드를 넣어 주세요"
const CODE_WARN = "지금 이 기기의 기록은 그 기록으로 바뀌어요"
const CODE_BAD = "없는 코드예요. 다시 확인해 주세요"
const CODE_BUSY = "찾는 중이에요"
const CODE_DONE = "되찾았어요! 새 복구 코드가 생겼어요"
const CODE_SAME = "되찾았어요!"

const CODE_TYPED_MOST: = 14


func _backup_push(force: bool = false, done: Callable = Callable()) -> void :
	if not backup.enabled() or progress_path == "":
		if done.is_valid(): done.call(0, {})
		return
	if unsaved or not FileAccess.file_exists(progress_path): _save_progress()
	backup.push(FileAccess.get_file_as_string(progress_path), rank.device() if rank.joined() else "", force, done)

func backup_plan() -> Dictionary:
	return {"code": 128.0, "line": 226.0, "restore": 290.0, "note": 384.0, "close": 438.0, "height": 438.0 + 84.0 + 44.0}

func backup_rect() -> Rect2:
	var size = Vector2(580.0, backup_plan().height)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)


func backup_code_rect() -> Rect2:
	var s = backup_rect()
	return Rect2(s.position.x + 36.0, s.position.y + backup_plan().code, s.size.x - 72.0 - 150.0 - 14.0, 84.0)

func backup_buttons() -> Array:
	var s = backup_rect()
	var plan = backup_plan()
	var out = []
	if backup.code() != "":
		var c = backup_code_rect()
		out.append({"id": "backup_copy", "rect": Rect2(c.end.x + 14.0, c.position.y, 150.0, c.size.y), "frame": "button"})

	out.append({"id": "backup_restore", "rect": Rect2(s.position.x + 36.0, s.position.y + plan.restore, 246.0, 76.0), "frame": "button"})
	out.append({"id": "ask_wipe", "rect": Rect2(s.end.x - 282.0, s.position.y + plan.restore, 246.0, 76.0), "frame": "button"})
	out.append({"id": "backup_close", "rect": Rect2(s.position.x + 140.0, s.position.y + plan.close, 300.0, 84.0), "frame": "button_primary"})
	return out

const BACKUP_WORDS = {"backup_copy": "복사", "backup_restore": "코드로 되찾기", "ask_wipe": "게임 초기화", "backup_close": "닫기"}

func backup_texts() -> Array:
	var s = backup_rect()
	var plan = backup_plan()
	var x = s.position.x + 40.0
	var w = s.size.x - 80.0
	var out = []
	out.append({"rect": Rect2(x, s.position.y + 40.0, w, 64.0), "text": L(BACKUP_HEAD), "font": JUA, "size": 46, "color": INK, "align": CENTER})
	var c = backup_code_rect()
	var room = c.grow_individual(-12.0, -8.0, -12.0, -12.0)
	if backup.code() != "":
		var shown = Backup.shown(backup.code())
		out.append({"rect": room, "text": shown, "font": JUA, "size": fit_size(JUA, shown, 40, room.size.x), "color": GOLD.darkened(0.3), "align": CENTER})
	else:
		var wait = L(BACKUP_WAIT) if backup_wait else L(BACKUP_NONE)
		out.append({"rect": room, "text": wait, "font": BODY, "size": fit_size(BODY, wait, 24, room.size.x), "color": Color(INK, 0.6), "align": CENTER})
	out.append({"rect": Rect2(x, s.position.y + plan.line, w, 36.0), "text": L(BACKUP_LINE), "font": BODY, "size": fit_size(BODY, L(BACKUP_LINE), 22, w), "color": Color(INK, 0.75), 
		"align": CENTER})
	for b in backup_buttons():
		var word: String = L(BACKUP_WORDS[b.id])
		var area = b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0)
		out.append({"rect": area, "text": word, "font": JUA, "size": fit_size(JUA, word, 36 if b.id == "backup_close" else 32, area.size.x), "color": WARN if b.id == "ask_wipe" else INK, "align": CENTER})
	if backup_note != "":
		out.append({"rect": Rect2(x, s.position.y + plan.note, w, 36.0), "text": backup_note, "font": BODY, "size": fit_size(BODY, backup_note, 22, w), 
			"color": WARN if backup_note_bad else GOLD.darkened(0.3), "align": CENTER})
	return out

func _backup_say(text: String, bad: bool = false) -> void :
	backup_note = text
	backup_note_bad = bad




func _copy_text(text: String) -> void :
	DisplayServer.clipboard_set(text)
	if not OS.has_feature("web"): return
	JavaScriptBridge.eval("(function(t){var done=false;var go=function(){if(done)return;done=true;off();var ok=false;var back=document.activeElement;" + 
		"try{var a=document.createElement('textarea');a.value=t;a.setAttribute('readonly','');a.style.cssText='position:fixed;top:0;left:0;opacity:0;font-size:16px;';" + 
		"document.body.appendChild(a);a.focus();a.select();a.setSelectionRange(0,t.length);ok=document.execCommand('copy');document.body.removeChild(a)}catch(e){}" + 
		"if(back&&back.focus)try{back.focus()}catch(e){}" + 
		"if(!ok&&navigator.clipboard)try{navigator.clipboard.writeText(t).catch(function(){})}catch(e){}};" + 
		"var ev=['touchend','pointerup','click'];var off=function(){ev.forEach(function(n){window.removeEventListener(n,go,true)})};" + 
		"ev.forEach(function(n){window.addEventListener(n,go,true)});setTimeout(off,5000)})(%s)" % JSON.stringify(text), true)


func _open_backup() -> void :
	backup_open = true
	_backup_say("")
	if backup.code() != "" or backup_wait: return
	backup_wait = true
	_backup_push(true, func(status: int, _body: Dictionary):
		backup_wait = false
		if backup.code() == "": _backup_say(L(Rank.NAME_OFFLINE) if status == 0 or status >= 500 else L(Rank.ERRORS.too_many) if status == 429 else L(Rank.REFUSED_TEXT), true))

func _backup_press(id: String) -> void :
	match id:
		"backup_open": _open_backup()
		"backup_close":
			backup_open = false
			_backup_say("")
		"backup_copy":
			_copy_text(Backup.shown(backup.code()))
			_backup_say(L(BACKUP_COPIED))
		"backup_restore":
			_backup_say("")
			_open_name("code")


func _code_submit() -> void :
	var c = Backup.typed_code(name_field.text)
	if c == "":
		name_note = L(CODE_BAD)
		return
	var had = backup.code()
	rank_busy = true
	name_note = L(CODE_BUSY)
	backup.restore(c, func(status: int, body: Dictionary):
		rank_busy = false
		if status != 200 or not _restore_progress(str(body.get("save", "")), body.get("rank", null)):
			var why = L(CODE_BAD) if status == 404 or status == 200 else (L(Rank.ERRORS.too_many) if status == 429 else L(Rank.NAME_OFFLINE))
			if rank_naming: name_note = why
			else: _backup_say(why, true)
			return
		_close_name()
		_backup_say(L(CODE_SAME) if backup.code() == had else L(CODE_DONE)))



func _restore_progress(save: String, rank_row) -> bool:
	var file = ConfigFile.new()
	if save == "" or file.parse(save) != OK: return false
	_mini_drop()
	_mini_drop_parks()
	mini_resume = {}
	if progress_path != "":
		var temp = progress_path + ".tmp"
		var out = FileAccess.open(temp, FileAccess.WRITE)
		if out != null:
			out.store_string(save)
			out.close()
			DirAccess.rename_absolute(ProjectSettings.globalize_path(temp), ProjectSettings.globalize_path(progress_path))
	_clear_progress()
	_read_progress(file)
	if rank.adopt(rank_row):
		rank_asked = true
		_save_options()
	go_home()
	settings_open = true
	backup_open = true
	return true




const RANK_HUB_TALL: = 124.0
func rank_hub_rect() -> Rect2:
	return Rect2(col_x() + 20.0, T.HUD_TOP, 124.0, RANK_HUB_TALL if rank_bonus_sum() > 0.0 else 84.0)

func rank_hub_texts() -> Array:
	var b = rank_hub_rect()
	var top = rank_top_place()
	var place: int = top[0]
	if place <= 0:
		return [{"rect": b.grow_individual(-12.0, -8.0, -12.0, -12.0), "text": L("랭킹"), "font": JUA, "size": 32, "color": INK, "align": CENTER}]
	var label: String = L(Rank.BOARD_NAMES[top[1]])
	var word = L("%s위") % comma(place)
	var out = [{"rect": Rect2(b.position.x + 10.0, b.position.y + 7.0, b.size.x - 20.0, 28.0), "text": label, "font": BODY, "size": 20, "color": Color(INK, 0.75), "align": CENTER}, 
		{"rect": Rect2(b.position.x + 8.0, b.position.y + 33.0, b.size.x - 16.0, 40.0), "text": word, "font": JUA, "size": fit_size(JUA, word, 32, b.size.x - 16.0, 0.6), "color": INK, 
			"align": CENTER}]

	if rainbow_name(): out[1]["rainbow"] = true
	var bonus = rank_bonus_sum()
	if bonus > 0.0:
		var gain = L("고구마 +%s%%") % num_text(bonus * 100.0)
		out.append({"rect": Rect2(b.position.x + 8.0, b.position.y + 78.0, b.size.x - 16.0, 32.0), "text": gain, "font": BODY, "size": fit_size(BODY, gain, 20, b.size.x - 16.0), 
			"color": GOLD.darkened(0.35), "align": CENTER})
	return out




func _log_add(key: String, entry: Dictionary) -> void :
	if not run_log.has(key): run_log[key] = []
	run_log[key].append(entry)


func _log_count(key: String, sub: String) -> void :
	if not run_log.has(key): run_log[key] = {}
	run_log[key][sub] = run_log[key].get(sub, 0) + 1


func log_result(closing: bool = false) -> String:
	if over or over_wait >= 0.0: return "무한 끝" if endless else "고구마 다 뺏김"
	if cleared or clear_wait >= 0.0: return "클리어"
	if closing: return "앱 닫음"
	return "무한 그만둠" if endless else "그만둠"



func _save_log(closing: bool = false) -> void :
	if title or not run_log.has("파일") or clock < 1.0: return
	if (progress_path == "" or log_dir == "") and not rank.joined(): return
	var out = run_log.duplicate(true)
	out.erase("파일")
	out.erase("열쇠")
	out["끝"] = Time.get_datetime_string_from_system(false, true)
	out["결과"] = log_result(closing)
	out["기기"] = "PC" if pc else "폰"
	out["매운맛"] = spicy_name(spicy_pick)
	out["시간"] = snappedf(clock, 0.1)
	out["무한 시간"] = snappedf(clock - endless_from, 0.1) if endless else 0.0
	out["고구마"] = {"칸": slots.size(), "남음": potatoes_left(), "뺏김": run_lost}
	out["뺏은 루뺘"] = stolen.duplicate()
	out["잡음"] = caught
	out["최고 콤보"] = best_combo
	out["별사탕"] = {"번 것": earned, "남음": candy}
	out["별의 소리"] = run_shards()
	out["먹이 보상"] = run_food()
	out["왕"] = {"나옴": kings, "잡음": kings_caught}
	out["대장"] = {"나옴": chiefs, "잡음": chiefs_caught}
	out["가진 단련"] = augs.duplicate()
	out["수레 산 것"] = buys.duplicate()
	out["친구"] = friends.duplicate()
	out["영구 강화"] = ups.duplicate()

	_rank_run("catch", str(run_log.get("열쇠", "")), out, closing or (cleared and not endless))
	if progress_path == "" or log_dir == "": return
	_write_log(run_log["파일"], out)

func _write_log(file_name: String, out: Dictionary) -> void :
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(log_dir))
	var file = FileAccess.open(log_dir + "/" + file_name, FileAccess.WRITE)
	if file == null: return
	file.store_string(JSON.stringify(out, "\t", false))
	file.close()



func _mini_log_start(game: String) -> void :
	var now = Time.get_datetime_string_from_system(false, true)
	mini_log = {"게임": game, "시작": now, "파일": now.replace(":", "-").replace(" ", "_") + "_" + game + ".json", "시간": 0.0, "미끄러짐": 0, "묶음": 0, "시간 초과": 0, 
		"열쇠": Rank.new_key()}

func _save_mini_log(result: String) -> void :
	if mini_log.is_empty() or (jar == null and tower == null and dig == null and cling == null): return
	if jar == null and tower == null and dig == null and cling == null and whack == null: return
	if (progress_path == "" or log_dir == "") and not rank.joined(): return
	var out = mini_log.duplicate(true)
	out.erase("파일")
	out.erase("열쇠")
	out["끝"] = Time.get_datetime_string_from_system(false, true)
	out["결과"] = result
	out["시간"] = snappedf(float(mini_log["시간"]), 0.1)
	if cling != null:

		out.erase("미끄러짐")
		out.erase("묶음")
		out["단계"] = cling.stage
		out["점수"] = cling.score
		out["붙인 수"] = cling.sticks
		out["던진 수"] = cling.throws
		out["시간 초과"] = cling.lates
		out["왕 고구마"] = cling.kings
		out["레어"] = cling.rares
		out["별"] = cling.stars_got
		out["피버"] = cling.fevers
		out["밀어냄"] = cling.pushes
		out["시간 덤"] = cling.fast
		out["시작 단계"] = cling.from
		if cling.start > 0: out["빠른 시작 점수"] = cling.start
		out["카드"] = cling.taken.duplicate()
		out["몫"] = cling_units()
		out["먹이"] = cling_got
		_rank_run("cling", str(mini_log.get("열쇠", "")), out, result == "앱 닫음")
		if progress_path != "" and log_dir != "": _write_log(mini_log["파일"], out)
		return
	if dig != null:

		out.erase("미끄러짐")
		out.erase("묶음")
		out.erase("시간 초과")
		out["깊이"] = dig.depth
		out["점수"] = dig.score
		out["보물"] = dig.gem_count()
		out["꺾음"] = dig.flips
		out["왕의 방"] = dig.rooms
		out["구출"] = dig.saved
		out["레어"] = dig.rares
		out["피버"] = dig.fevers
		out["부순 바위"] = dig.broke
		out["카드"] = dig.taken.duplicate()
		out["몫"] = dig_units()
		out["먹이"] = dig_got
		_rank_run("dig", str(mini_log.get("열쇠", "")), out, result == "앱 닫음")
		if progress_path != "" and log_dir != "": _write_log(mini_log["파일"], out)
		return
	if tower != null:
		out["층"] = tower.best
		out["딱 맞음"] = tower.perfects
		out["카드"] = tower.taken.duplicate()
		out["몫"] = tower_units()
		out["먹이"] = tower_got
	else:
		out.erase("미끄러짐")
		out.erase("묶음")
		out.erase("시간 초과")
		out["점수"] = jar.score
		out["왕"] = jar.kings
		out["바구니"] = jar.baskets
		out["떨어뜨림"] = jar.drops
		out["카드"] = jar.taken.duplicate()
		out["몫"] = jar_units()
		out["먹이"] = jar_got
	_rank_run("tower" if tower != null else "jar", str(mini_log.get("열쇠", "")), out, result == "앱 닫음")
	if progress_path == "" or log_dir == "": return
	_write_log(mini_log["파일"], out)


func log_lines() -> Array:
	if log_dir == "" or not DirAccess.dir_exists_absolute(log_dir): return []
	var names = Array(DirAccess.get_files_at(log_dir)).filter( func(n): return n.ends_with(".json"))
	names.sort()
	var out = []
	for n in names.slice(maxi(0, names.size() - 40)):
		var d = JSON.parse_string(FileAccess.get_file_as_string(log_dir + "/" + n))
		if d is Dictionary: out.append(log_line(d))
	return out


static func log_line(d: Dictionary) -> String:
	var at = str(d.get("시작", "")).substr(5, 11)
	var span = clock_text(float(d.get("시간", 0.0)))
	var game = str(d.get("게임", "잡아라"))
	var cards = ",".join(Dictionary(d.get("카드", {})).keys())
	if game == "쌓아라":
		return "%s 쌓아라 %s %s · %d층 · 미끄러짐 %d · 묶음 %d · 카드 %s · 몫 %d" % [at, d.get("결과", ""), span, int(d.get("층", 0)), int(d.get("미끄러짐", 0)), 
			int(d.get("묶음", 0)), cards if cards != "" else "-", int(d.get("몫", 0))]
	if game == "내려가":
		return "%s 내려가 %s %s · %dm · 점수 %d · 보물 %d · 꺾음 %d · 몫 %d" % [at, d.get("결과", ""), span, int(d.get("깊이", 0)), int(d.get("점수", 0)), 
			int(d.get("보물", 0)), int(d.get("꺾음", 0)), int(d.get("몫", 0))]
	if game == "먹어라":
		return "%s 먹어라 %s %s · %d단계 · 점수 %d · 붙인 수 %d · 왕 %d · 시간 초과 %d · 카드 %s · 몫 %d" % [at, d.get("결과", ""), span, int(d.get("단계", 0)), 
			int(d.get("점수", 0)), int(d.get("붙인 수", 0)), int(d.get("왕 고구마", 0)), int(d.get("시간 초과", 0)), cards if cards != "" else "-", int(d.get("몫", 0))]
	if game == "합쳐라":
		return "%s 합쳐라 %s %s · 점수 %d · 왕 %d · 떨어뜨림 %d · 몫 %d" % [at, d.get("결과", ""), span, int(d.get("점수", 0)), int(d.get("왕", 0)), 
			int(d.get("떨어뜨림", 0)), int(d.get("몫", 0))]
	var pot: Dictionary = d.get("고구마", {})
	var king: Dictionary = d.get("왕", {})
	var endless_t = float(d.get("무한 시간", 0.0))
	var augs = ",".join(Dictionary(d.get("가진 단련", {})).keys())
	return "%s 잡아라 %s %s %s %s%s · 잡음 %d · 고구마 %d/%d · 왕 %d/%d · 단련 %s" % [at, d.get("기기", ""), d.get("매운맛", ""), d.get("결과", ""), span, 
		" (무한 %s)" % clock_text(endless_t) if endless_t > 0.0 else "", int(d.get("잡음", 0)), int(pot.get("남음", 0)), int(pot.get("칸", 0)), 
		int(king.get("잡음", 0)), int(king.get("나옴", 0)), augs if augs != "" else "-"]




func up(id: String) -> int:
	return ups.get(id, 0)

func aug(id: String) -> int:
	return augs.get(id, 0)


func up_total(id: String) -> float:
	return up(id) * T.UPGRADES[id].value

func aug_total(id: String) -> float:
	return aug(id) * T.AUGMENTS[id].value


func bought(id: String) -> int:
	return buys.get(id, 0)

func buy_total(id: String) -> float:
	return bought(id) * ware(id).value


static func ware(id: String) -> Dictionary:
	if T.PHONE_WARE.has(id): return T.PHONE_WARE[id]
	return T.MARKET[id] if T.MARKET.has(id) else T.MARKET_MORE[id]


var phone_market: = {}


func market_first() -> Dictionary:
	if pc: return T.MARKET
	if phone_market.is_empty():
		for id in T.MARKET:
			if id != T.PHONE_SWAP: phone_market[id] = T.MARKET[id]
			else:
				for w in T.PHONE_WARE: phone_market[w] = T.PHONE_WARE[w]
	return phone_market


func market_sold_out() -> bool:
	var first = market_first()
	return first.keys().all( func(id): return not first[id].has("open") or bought(id) >= first[id].open or (id == "clover" and luck_full()))


func luck_full() -> bool:
	return luck() >= T.LUCK_MOST


func market_table() -> Dictionary:
	return T.MARKET_MORE if more_tab and market_sold_out() else market_first()


static func market_rows_most() -> int:
	return maxi(T.MARKET.size(), T.MARKET_MORE.size())


static func up_cost(id: String, level: int) -> int:
	var u = T.UPGRADES[id]
	return maxi(1, int(round(u.cost * pow(u.grow, level))))


static func market_cost(id: String, n: int) -> int:
	var u = ware(id)
	return maxi(10, int(round(u.cost * pow(u.grow, n) / 10.0)) * 10)

func potato_max() -> int:
	return maxi(1, T.POTATOES + int(up_total("potatoes")) - (T.SPICY_POTATOES if spicy_has(5) else 0))


func spicy_has(n: int) -> bool:
	return spicy_pick >= n


func spicy_name(n: int) -> String:
	return L("순한맛") if n == 0 else L(T.SPICY[n - 1].name)

func spicy_candy() -> float:
	return T.SPICY[spicy_pick - 1].candy if spicy_pick > 0 else 0.0



func spicy_tint(n: int) -> Color:
	var k = clampf(float(n) / T.SPICY.size(), 0.0, 1.0)
	return Color(1.0, lerpf(1.0, 0.4, k), lerpf(1.0, 0.36, k))


func spicy_reward_line() -> String:
	return L("%s · 5분 버티면 고구마 +%s · 별의 소리 +%s") % [spicy_name(spicy_pick), big_text(catch_clear_food()), comma(int(roundf(T.CLEAR_SHARDS * spicy_shards())))]

func spicy_tip_rect() -> Rect2:
	var go = game_go_rect()
	var line = spicy_reward_line()
	var wide = minf(BODY.get_string_size(line, LEFT, -1, 20).x + 36.0, T.COLUMN_W - 60.0)
	return Rect2(go.get_center().x - wide * 0.5, go.position.y - 38.0, wide, 32.0)

func spicy_line() -> String:
	if spicy_pick <= 0: return ""
	var what: String = L(T.SPICY[spicy_pick - 1].line)
	return what if spicy_pick == 1 else L("앞 단계 + ") + what


func kind_from(id: String) -> float:
	return T.KINDS[id].from * (T.SPICY_EARLY if spicy_has(1) else 1.0)


func king_roars() -> int:
	return T.KING_ROARS + (T.SPICY_ROARS if spicy_has(4) else 0)

func area_time() -> float:
	return T.AREA_TIME + aug_total("area_time") + buy_total("area_time")

func area_radius() -> float:
	return T.AREA_RADIUS * (1.0 + (aug_total("area_size") + buy_total("area_size")) / 100.0)


func tap_radius() -> float:
	if area_left > 0.0: return area_radius()
	return area_radius() * T.TAP_AREA + finger_slack() - T.FINGER_SLACK



func tap_most() -> int:
	if not pc: return T.TAP_ONE if aug("spread") <= 0 else T.SPREAD_MOST + int(up_total("grab"))
	return T.TAP_MOST + int(up_total("grab"))


func aug_cards() -> int:
	return T.AUG_CARDS + int(aug_total("cards"))


func cart_price(cost: int) -> int:
	var off = aug_total("regular") + up_total("deal")
	if off <= 0.0: return cost
	return maxi(10, int(round(cost * (1.0 - off / 100.0) / 10.0)) * 10)


func busy_mult() -> float:
	return maxf(0.1, 1.0 - (aug_total("busy") + buy_total("busy")) / 100.0)


func pal_gap(id: String) -> float:
	return pal_value(id, "gap") * busy_mult()


func pal_hits() -> int:
	return 1 + int(aug_total("strong"))


func fever_goal() -> int:
	return maxi(1, int(round(fever_need * maxf(0.1, 1.0 - aug_total("feverish") / 100.0) * fever_cut())))


func fever_cut() -> float:
	return pow(1.0 - T.MARKET_MORE.fever.value / 100.0, bought("fever"))


func item_time(kind: String) -> float:
	return T.ITEMS[kind].time * (1.0 + (aug_total("artisan") + buy_total("item")) / 100.0)


func fertile_slot() -> int:
	if aug("scare") <= 0: return -1
	var empty = range(slots.size()).filter( func(i): return not slots[i])
	if empty.is_empty(): return -1
	var free = empty.filter( func(i): return not sprouts.any( func(sp): return sp.slot == i))
	if not free.is_empty(): empty = free
	return _middle_first(empty)[0]


func _middle_first(list: Array) -> Array:
	var middle = (slots.size() - 1) * 0.5
	var out = list.duplicate()
	out.sort_custom( func(a, b): return absf(a - middle) < absf(b - middle) or (is_equal_approx(absf(a - middle), absf(b - middle)) and a < b))
	return out


func fertile_every() -> float:
	return T.AUGMENTS.scare.also


func potato_bonus() -> float:
	var n = potatoes_left()
	return 0.0 if n < T.POTATO_FULL else T.POTATO_FULL_BONUS + (n - T.POTATO_FULL) * T.POTATO_MORE_BONUS


func field_bonus() -> float:
	var k = 1.0 + potato_bonus() / 100.0
	if aug("scare") > 0 and potatoes_left() > 0 and potatoes_left() >= slots.size(): k *= aug_total("scare")
	return (k - 1.0) * 100.0


func potato_yield() -> int:
	var n = potatoes_left()
	var crop = maxi(n, int(round(n * T.POTATO_CANDY * candy_mult() * (1.0 + potato_bonus() / 100.0))))

	if aug("scare") > 0 and n > 0 and n >= slots.size(): crop = int(round(crop * aug_total("scare")))
	return crop


func ad_reward() -> int:
	return maxi(1, int(round(T.AD_REWARD * candy_mult())))

func drop_gain() -> int:
	return maxi(1, int(round(T.EVENTS.candy_rain.value * candy_mult())))


func perfect_bonus(n: int) -> int:
	return int(round(T.PERFECT_BONUS * n * candy_mult()))

func combo_gift(combo_now: int) -> int:
	return int(round(T.COMBO_GIFT * mini(T.COMBO_GIFT_TOP, combo_now / T.COMBO_GIFT_EVERY) * candy_mult()))


func event_line(id: String) -> String:
	var e = T.EVENTS[id]
	if not "%s" in e.line: return L(e.line)
	var n = ""
	match id:
		"candy_rain": n = comma(drop_gain())
		"gold_time": n = num_text(e.gold)
		"rush": n = num_text(e.value)
		"nap": n = num_text(e.time)
		_: n = str(e.taps)
	return L(e.line) % n


func run_lines() -> Array:
	var names = []
	for tier in ["legend", "rare", "common"]:
		for id in T.AUGMENTS:
			if aug(id) > 0 and T.AUGMENTS[id].tier == tier: names.append(L(T.AUGMENTS[id].name))
	var out = []
	var line = ""
	for n in names:
		var next = n if line == "" else line + " · " + n
		if line != "" and BODY.get_string_size(next, LEFT, -1, 21).x > 490.0:
			out.append(line)
			line = n
		else: line = next
	if line != "": out.append(line)
	return out


func potato_every() -> float:
	return T.POTATO_CANDY_EVERY / maxf(1.0, aug_total("harvest"))

func finger_slack() -> float:
	return T.FINGER_SLACK + aug_total("finger") + buy_total("finger")

func combo_window() -> float:
	return T.COMBO_WINDOW + aug_total("combo") + buy_total("combo")

func candy_mult() -> float:
	return 1.0 + (aug_total("candy") + buy_total("candy") + buy_total("sugar") + spicy_candy()) / 100.0


func power_on(l: Dictionary) -> int:

	var hit = T.POWER + int(aug_total("power"))
	if l.king and aug("king") > 0: hit *= int(T.AUGMENTS.king.value)
	return hit



func hard_hit(l: Dictionary) -> int:
	var tenths = int(round(buy_total("hard") * 10.0))
	if tenths <= 0 or l.hp <= 1: return 0
	hard_charge += tenths
	var extra = hard_charge / 10
	hard_charge %= 10
	if l.king and aug("king") > 0: extra *= int(T.AUGMENTS.king.value)
	return extra


func fall_time(id: String, gold: bool) -> float:
	return T.KINDS[id].fall * fall_mult(clock) * (T.GOLD_FALL if gold else 1.0) * (1.0 + (aug_total("slow") + buy_total("slow")) / 100.0) * (T.SPICY_FALL if spicy_has(2) else 1.0)


func star_gap() -> float:
	return rng.randf_range(T.STAR_GAP_MIN, T.STAR_GAP_MAX) * star_pace() / (1.0 + (aug_total("star") + up_total("starcall")) / 100.0) / item_pace() / range_pace()


func star_pace() -> float:
	return 1.0 if pc else T.PHONE_STAR_GAP

func gold_chance() -> float:
	return T.GOLD_CHANCE * pow(T.AUGMENTS.gold.value, aug("gold")) * (1.0 + buy_total("gold") / 100.0) * (T.EVENTS.gold_time.gold if event_is("gold_time") else 1.0)


func zest() -> int:
	return mini(T.ZEST_MOST, combo / T.ZEST_EVERY)


func buddy_gap() -> float:
	var level = up("buddy")
	if level <= 0: return 0.0
	return T.BUDDY_GAPS[mini(level, T.BUDDY_GAPS.size()) - 1] * busy_mult()


func buddy_count() -> int:
	return (2 if up("buddy") >= T.BUDDY_TWO else 1) + int(aug("strong") * T.AUGMENTS.strong.also)



func pal_can_hit(l: Dictionary) -> bool:
	return splash_can_hit(l)



func splash_can_hit(l: Dictionary) -> bool:
	return l.digging < 0.0


func buddy_reach(l: Dictionary) -> bool:
	var p = spot(l)
	return p.y >= T.BUDDY_TOP and p.x >= col_x() and p.x <= col_x() + T.COLUMN_W


func pal(id: String) -> int:
	return friends.get(id, 0)

func pal_value(id: String, key: String, level: int = -1) -> float:
	var steps: Array = T.FRIENDS[id][key]
	return steps[clampi((pal(id) if level < 0 else level) - 1, 0, steps.size() - 1)]


func pal_cost(id: String) -> int:
	return cart_price(maxi(10, int(round(T.FRIEND_COST * pow(T.FRIEND_GROW, pal(id)) / 10.0)) * 10))


func pal_block(id: String) -> String:
	if pal(id) >= T.FRIEND_TOP: return L("최대")
	return ""


func pal_now(id: String) -> String:
	if pal(id) == 0:

		var pair = pair_with(id)
		return L("짝꿍 · %s") % pair_line(pair) if pair != "" and pal_block(id) == "" else L("아직 없음")
	var every = L("쿨타임 %s초") % num_text(pal_gap(id))
	if id == "cannon": return L("%s · 반지름 %s") % [every, num_text(pal_value(id, "radius"))]
	if id == "ice": return L("%s · %s마리 %s초 얼림") % [every, num_text(pal_value(id, "count")), num_text(T.FRIENDS.ice.time)]
	if id == "pick": return L("%s · 아이템 +%s%%") % [every, num_text(pal_value(id, "more"))]
	return every


func pal_offer() -> String:
	var pool = T.FRIENDS.keys().filter( func(id): return pal_block(id) == "")
	var fresh = pool.filter( func(id): return pal(id) == 0)
	if not fresh.is_empty(): pool = fresh
	return "" if pool.is_empty() else pool[rng.randi() % pool.size()]


func pair_on(id: String) -> bool:
	return T.FRIEND_PAIRS[id].of.all( func(mate): return pal(mate) > 0)

func pairs_now() -> Array:
	return T.FRIEND_PAIRS.keys().filter( func(id): return pair_on(id))


func pair_with(id: String) -> String:
	for pair in T.FRIEND_PAIRS:
		var of: Array = T.FRIEND_PAIRS[pair].of
		if id in of and of.all( func(mate): return mate == id or pal(mate) > 0): return pair
	return ""


func pair_candy() -> int:
	return maxi(1, int(round(T.FRIEND_PAIRS.shake.value * candy_mult())))


func pair_line(id: String) -> String:
	var pair = T.FRIEND_PAIRS[id]
	if not pair.has("value"): return L(pair.line)
	return L(pair.line) % (comma(pair_candy()) if id == "shake" else num_text(pair.value))


func frozen_candy() -> float:
	return maxf(T.FROZEN_CANDY, T.FRIEND_PAIRS.frost.value) if pair_on("frost") else T.FROZEN_CANDY


func pal_cool(id: String) -> float:
	var gap = buddy_gap() if id == "buddy" else pal_gap(id)
	var left = buddy_left if id == "buddy" else friend_left.get(id, 0.0)
	return 1.0 if gap <= 0.0 else 1.0 - clampf(left / gap, 0.0, 1.0)


func pair_strip(worst: bool = false) -> float:
	var rows = T.FRIEND_PAIRS.size() if worst else pairs_now().size()
	return 10.0 + maxi(1, rows) * 36.0

func pair_row(i: int) -> Rect2:
	var s = store_rect()
	return Rect2(s.position.x + 24.0, s.position.y + 150.0 + T.FRIENDS.size() * 113.0 + 2.0 + i * 36.0, s.size.x - 48.0, 32.0)


func item_pace() -> float:
	return (1.0 + (pal_value("pick", "more") / 100.0 if pal("pick") > 0 else 0.0)) * (1.0 + T.LUCK_ITEM / 100.0 * luck_used())


func luck() -> int:
	return luck_got + int(buy_total("clover")) + int(aug_total("luck")) + int(up_total("charm"))

func luck_used() -> int:
	return mini(luck(), T.LUCK_MOST)


func tier_chance(t: String) -> float:
	return maxf(0.0, T.AUG_TIERS[t].chance + T.AUG_TIERS[t].luck * luck_used())


func luck_line() -> String:
	var parts = [L("행운 %d") % luck()]
	for t in T.AUG_TIERS: parts.append("%s %s%%" % [L(T.AUG_TIERS[t].name), num_text(snappedf(tier_chance(t), 0.1))])
	return " · ".join(parts)



func range_pace() -> float:
	if not endless: return 1.0
	var short = maxf(0.0, T.RANGE_NEED * (clock - endless_from) / 60.0 - luck_used())
	return clampf(1.0 - short * T.RANGE_SHORT / 100.0, T.RANGE_FLOOR / 100.0, 1.0)

func item_gap() -> float:
	return rng.randf_range(T.ITEM_GAP_MIN, T.ITEM_GAP_MAX) / item_pace()


func sneak_gap(at: float) -> float:
	var gap = lerpf(T.SNEAK_GAP_START, T.SNEAK_GAP_END, pace_at(at))
	if at > T.HEAT_AT: gap = maxf(T.SNEAK_GAP_FLOOR, T.SNEAK_GAP_END * endless_gap_mult(at))
	return gap / T.KING_CROWD if king() != null else gap


static func dex_steps(id: String) -> Array:
	if id == GOLD_ID or T.KINDS[id].get("rare", false) or T.KINDS[id].get("king", false): return T.DEX_STARS_RARE
	return T.DEX_STARS


func dex_stars(id: String) -> int:
	var n = dex.get(id, 0)
	var out = 0
	for need in dex_steps(id):
		if n >= need: out += 1
	return out


func dex_next(id: String) -> String:
	var have = dex_stars(id)
	if have >= dex_steps(id).size(): return L("별을 다 모았어요")
	if have == 0: return L("처음 잡으면 별의 소리 %s") % comma(T.DEX_REWARD[0])
	return L("다음 별까지 %s마리 · 별의 소리 %s") % [comma(dex_steps(id)[have] - dex.get(id, 0)), comma(T.DEX_REWARD[have])]





const STATS = ["catch", "king", "clear", "flawless", "perfect", "fever", "combo", "candy", "spicy", "endless"]


func _stat(id: String, n: int = 1) -> void :
	stats[id] = mini(stats.get(id, 0) + n, 999999999)
	unsaved = true

func _stat_max(id: String, value: int) -> void :
	if value <= stats.get(id, 0): return
	stats[id] = mini(value, 999999999)
	unsaved = true


func goal_value(id: String) -> int:
	if id == "legend": return T.AUGMENTS.keys().filter( func(a): return is_legend(a) and seen.get(a, 0) > 0).size()
	if id == "pair": return T.AUGMENTS.keys().filter( func(a): return T.AUGMENTS[a].has("need") and seen.get(a, 0) > 0).size()
	return stats.get(id, 0)


func goal_reached(id: String) -> int:
	var value = goal_value(id)
	return T.GOALS[id].steps.filter( func(step): return value >= step).size()


func goal_due(id: String) -> int:
	var sum = 0
	for k in range(goal_paid.get(id, 0), goal_reached(id)): sum += T.GOALS[id].reward[k]
	return sum


func goals_ready() -> int:
	return T.GOALS.keys().filter( func(id): return goal_due(id) > 0).size()


func goal_step(id: String) -> int:
	return mini(goal_paid.get(id, 0), T.GOALS[id].steps.size() - 1)


func goal_done(id: String) -> bool:
	return goal_paid.get(id, 0) >= T.GOALS[id].steps.size()


static func goal_num(id: String, n: int) -> String:
	return span_text(n) if T.GOALS[id].get("time", false) else comma(n)

func goal_line(id: String) -> String:
	return L(T.GOALS[id].line) % goal_num(id, T.GOALS[id].steps[goal_step(id)])


func goal_progress(id: String) -> String:
	var target: int = T.GOALS[id].steps[goal_step(id)]
	return "%s / %s" % [goal_num(id, mini(goal_value(id), target)), goal_num(id, target)]


static func goal_toast(ids: Array) -> String:
	var names = ids.map( func(id): return L(T.GOALS[id].name))
	return " · ".join(names) if names.size() <= 2 else L("%s 외 %d개") % [names[0], names.size() - 1]


func _claim(id: String) -> void :
	var due = goal_due(id) if T.GOALS.has(id) else 0
	if due <= 0:
		sound.play("hit", 1.8, -6.0)
		return
	shards = mini(shards + due, SHARD_MOST)
	goal_paid[id] = goal_reached(id)
	goal_pop = 1.0
	_save_progress()
	sound.play("buy")



func _goal_check(quiet: bool = false) -> void :
	var ids = []
	for id in T.GOALS:
		var reached = goal_reached(id)
		if reached <= goal_told.get(id, 0): continue
		goal_told[id] = reached
		if not goals_on or quiet: continue
		ids.append(id)
	if ids.is_empty(): return
	_say({"title": L("업적 달성!"), "line": goal_toast(ids), "tone": "good"})
	_glitter(slot_center(), 14, ["ffe08a", "ffd75e", "fff3c4"])
	sound.play("buy")

func event_is(id: String) -> bool:
	return event.get("id", "") == id



func area_slow() -> float:
	return maxf(0.1, 1.0 - aug_total("starlit") / 100.0) if area_left > 0.0 else 1.0


func breath_mult() -> float:
	return aug_total("sturdy") if aug("sturdy") > 0 else 1.0

func sky_speed() -> float:
	return T.EVENTS.nap.speed if event_is("nap") else 1.0


func cheapest_up() -> int:
	var low = -1
	for id in T.UPGRADES:
		if up(id) >= T.UPGRADES[id].most: continue
		var cost = up_cost(id, up(id))
		if low < 0 or cost < low: low = cost
	return low


static func dex_ids() -> Array:
	var out = T.KINDS.keys()
	out.append(GOLD_ID)
	return out

static func dex_name(id: String) -> String:
	return L("황금 루뺘") if id == GOLD_ID else L(T.KINDS[id].name)

static func dex_line(id: String) -> String:
	if id == GOLD_ID: return L(T.GOLD_DEX)
	return L(T.KINDS[id].get("dex", T.KINDS[id].get("tip", "")))


static func dex_hint(id: String) -> String:
	if id == GOLD_ID or T.KINDS[id].get("rare", false): return L("드물게 나와요")
	var kind = T.KINDS[id]
	if kind.has("chief"): return L("웨이브 %d부터 와요") % (int(chief_at(0) / T.WAVE_LEN) + 1)
	if id == "king": return L("마지막 웨이브에 와요")
	if kind.get("king", false): return L("무한 모드에서 와요")
	if kind.has("sneak"): return L("웨이브 %d부터 옆에서 와요") % (int(kind.from / T.WAVE_LEN) + 1)
	if kind.weight <= 0.0: return L("다른 루뺘에게서 나와요")
	return L("웨이브 %d부터 나와요") % (int(kind.from / T.WAVE_LEN) + 1)


static func num_text(v: float) -> String:
	if is_equal_approx(v, roundf(v)): return str(int(roundf(v)))
	return str(snappedf(v, 0.01))

func aug_desc(id: String) -> String:
	var a = T.AUGMENTS[id]

	if id == "spread": return L(a.desc) % (T.SPREAD_MOST + int(up_total("grab")))

	if a.has("also"): return L(a.desc) % [num_text(a.value), num_text(a.also)]
	return L(a.desc) % num_text(a.value)




func store_table() -> Dictionary:
	return market_table() if market_open else T.UPGRADES


func store_shown() -> bool:
	return market_open or shop_open

func store_money() -> int:
	return candy if market_open else shards


func store_level(id: String) -> int:
	return bought(id) if market_open else up(id)

func store_cost(id: String) -> int:
	return cart_price(market_cost(id, bought(id))) if market_open else up_cost(id, up(id))


func store_block(id: String) -> String:
	var most: int = ware(id).most if market_open else T.UPGRADES[id].most
	if most > 0 and store_level(id) >= most: return L("최대")
	if market_open and id == "clover" and luck_full(): return L("최대")
	if market_open and id == "potato" and potatoes_left() >= slots.size(): return L("가득")
	return ""


func store_now(id: String) -> String:
	var u = store_table()[id]
	var level = store_level(id)
	if market_open and id == "potato":
		return L("이번 판에 %d번 심음") % level if level > 0 else L("빈 칸 %d개") % (slots.size() - potatoes_left())

	if market_open and id == "clover":
		return L("지금 행운 %d") % luck() + (L(" (%d까지 셈)") % T.LUCK_MOST if luck() > T.LUCK_MOST else "")

	if market_open and id == "fever" and level > 0: return L("지금 −%s%%") % num_text(snappedf((1.0 - fever_cut()) * 100.0, 0.1))
	if level == 0: return L("아직 없음")
	if not market_open and id == "buddy": return L("쿨타임 %s초 · %s") % [num_text(buddy_gap()), [L("한 마리"), L("두 마리"), L("세 마리")][clampi(buddy_count(), 1, 3) - 1]]
	return L("지금 %s%s%s") % [u.get("sign", "+"), num_text(level * u.value), Lang.unit(u.unit)]


func store_desc(table: Dictionary, id: String) -> String:
	var desc: String = L(table[id].phone_desc) if not pc and table[id].has("phone_desc") else L(table[id].desc)
	if not table[id].has("value"): return desc
	return desc % num_text(table[id].value)




func aug_pool() -> Array:
	var out = []
	for id in T.AUGMENTS:
		if aug(id) > 0: continue

		if is_legend(id) and not legends_on: continue
		if T.AUGMENTS[id].get("phone", false) and pc: continue

		if id == "replant" and potatoes_left() >= slots.size(): continue
		if id == "king" and not king_near(): continue

		if id == "busy" and friends.is_empty() and up("buddy") <= 0: continue
		if id == "strong" and pal("cannon") <= 0 and up("buddy") <= 0: continue

		if T.AUGMENTS[id].has("need") and not pair_ready(id): continue
		out.append(id)
	return out


func tier_pool(tier: String) -> Array:
	return aug_pool().filter( func(id): return T.AUGMENTS[id].tier == tier and not T.AUGMENTS[id].has("need"))


func king_near() -> bool:
	return endless or clock >= T.WAVE_LEN * (T.WAVES - 1) - T.WAVE_REST


func pair_ready(id: String) -> bool:
	var need: Array = T.AUGMENTS[id].get("need", [])
	return not need.is_empty() and need.all( func(n): return aug(n) > 0)


func pair_maker(id: String) -> bool:
	if aug(id) > 0 or T.AUGMENTS[id].has("need"): return false
	for p in T.AUGMENTS:
		var need: Array = T.AUGMENTS[p].get("need", [])
		if id in need and aug(p) == 0 and need.all( func(n): return n == id or aug(n) > 0): return true
	return false

static func is_legend(id: String) -> bool:
	return T.AUGMENTS[id].tier == "legend"


func _tier_roll() -> String:
	var total = 0.0
	for t in T.AUG_TIERS:
		if t != "legend" or legends_on: total += tier_chance(t)
	var roll = rng.randf() * total
	for t in T.AUG_TIERS:
		if t == "legend" and not legends_on: continue
		roll -= tier_chance(t)
		if roll < 0.0: return t
	return "common"


func tier_or_near(tier: String) -> String:
	for t in [tier] + T.AUG_TIERS[tier].near:
		if not tier_pool(t).is_empty(): return t
	return ""


func card_tag(id: String) -> String:
	if T.AUGMENTS[id].has("need"): return L("짝 단련")
	if pair_maker(id): return L("짝이 생겨요")
	return L("새 단련") if seen.get(id, 0) == 0 else ""



func _deal(keep_out: Array = [], tier: String = "") -> Array:
	var pairs = aug_pool().filter( func(id): return T.AUGMENTS[id].has("need"))
	var pair = ""
	var at = -1
	for i in range(keep_out.size()):
		if keep_out[i] in pairs:
			pair = keep_out[i]
			at = i
	if pair == "" and not pairs.is_empty(): pair = pairs[rng.randi() % pairs.size()]
	var pool = tier_pool(tier) if tier != "" else []
	var want = aug_cards() - (0 if pair == "" else 1)
	var fresh = pool.filter( func(id): return not id in keep_out)
	if fresh.size() >= mini(want, pool.size()): pool = fresh
	var out = []
	while out.size() < want and not pool.is_empty():
		out.append(pool.pop_at(_weighted(pool)))
	if pair != "":
		var where = at if at >= 0 and at <= out.size() else rng.randi() % (out.size() + 1)
		out.insert(where, pair)
	return out


func _weighted(pool: Array) -> int:
	var total = 0.0
	for id in pool: total += T.PAIR_WEIGHT if pair_maker(id) else 1.0
	var roll = rng.randf() * total
	for i in range(pool.size()):
		roll -= T.PAIR_WEIGHT if pair_maker(pool[i]) else 1.0
		if roll < 0.0: return i
	return pool.size() - 1


func _open_pick() -> void :

	if not offer.is_empty():
		picks_queued += 1
		return
	offer_tier = tier_or_near(_tier_roll())
	offer = _deal([], offer_tier)
	if offer.is_empty():
		_shout(L("단련을 다 모았어요!"))
		return

	if offer_tier == "": offer_tier = T.AUGMENTS[offer[0]].tier
	screen_guard = T.AUG_GUARD
	_drop_drags()
	sound.play("prey", 0.9)

	if offer_tier == "legend": sound.play("jackpot", 1.25, -3.0)

func _choose(i: int) -> void :
	if i < 0 or i >= offer.size(): return
	var id: String = offer[i]
	_log_add("단련", {"시각": snappedf(clock, 0.1), "등급": offer_tier, "후보": offer.duplicate(), "고름": id})
	augs[id] = aug(id) + 1
	seen[id] = mini(seen.get(id, 0) + 1, 999999999)
	unsaved = true
	offer = []
	screen_guard = 0.2
	if id == "replant": _replant(int(T.AUGMENTS.replant.value))

	if id == "harvest": potato_left = minf(potato_left, potato_every())

	if id == "busy":
		if buddy_gap() > 0.0: buddy_left = minf(buddy_left, buddy_gap())
		for p in friends: friend_left[p] = minf(friend_left.get(p, 0.0), pal_gap(p))
	if id == "scare": fertile_left = 0.0
	var pair = T.AUGMENTS[id].has("need")
	var mid = slot_center()
	if is_legend(id):

		_shout(L("전설! ") + L(T.AUGMENTS[id].name), true)
		_glitter(mid, 34, LEGEND_HUES)
		rings.append({"p": mid, "age": 0.0, "r": 300.0, "hit": true, "wide": true, "tint": "ffd75e"})
		rings.append({"p": mid, "age": -0.1, "r": 460.0, "hit": true, "wide": true, "tint": "ff9ad5"})
		sound.play("crit", 0.7, -2.0)
		_buzz(T.BUZZ_KING)
	else:
		_shout((L("짝 단련! ") if pair else "") + L(T.AUGMENTS[id].name))
	if pair: _sparkle(mid, 16, Color("ffe08a"))
	sound.play("jackpot")
	if picks_queued > 0:
		picks_queued -= 1
		_open_pick()
	if offer.is_empty(): _ease()


func _replant(n: int) -> int:
	var empty = _middle_first(range(slots.size()).filter( func(i): return not slots[i]))
	var done = 0
	for slot in empty:
		if done >= n: break
		_plant(slot)
		done += 1
	return done


func _plant(slot: int) -> void :
	slots[slot] = true
	floats.append({"p": slot_spot(slot) - Vector2(0.0, 50.0), "text": "+1", "age": 0.0, "gold": true})
	_sparkle(slot_spot(slot), 6, Color("ffe08a"))

func _reroll() -> void :
	if rerolls <= 0 or offer.is_empty(): return
	rerolls -= 1

	offer = _deal(offer, offer_tier)
	screen_guard = 0.25


func _buy(id: String) -> void :
	if market_open:
		_market_buy(id)
		return
	var level = up(id)
	if level >= T.UPGRADES[id].most or shards < up_cost(id, level):
		sound.play("hit", 1.8, -6.0)
		return
	shards -= up_cost(id, level)
	ups[id] = level + 1
	_save_progress()
	sound.play("buy")

	if id == "potatoes" and title:
		slots.clear()
		for i in range(potato_max()): slots.append(true)


func _pick_look(id: String) -> void :
	if not T.LOOKS.has(id) or id == look: return
	if not looks.has(id):
		if shards < T.LOOKS[id].cost:
			sound.play("hit", 1.8, -6.0)
			return
		shards -= T.LOOKS[id].cost
		looks[id] = true
		sound.play("buy")
	look = id
	_save_progress()


func _market_buy(id: String) -> void :
	if not (market_first().has(id) or (market_sold_out() and T.MARKET_MORE.has(id))) or store_block(id) != "" or candy < store_cost(id):
		sound.play("hit", 1.8, -6.0)
		return
	var fresh = market_sold_out()
	candy -= store_cost(id)
	_log_add("수레 삼", {"시각": snappedf(clock, 0.1), "것": id, "값": store_cost(id)})
	buys[id] = bought(id) + 1
	sound.play("buy")
	if id == "potato": _replant(int(T.MARKET.potato.value))

	if not fresh and market_sold_out():
		screen_guard = maxf(screen_guard, 0.6)
		sound.play("prey", 1.1)


func _cart_in() -> void :
	if not cart.is_empty() and not cart.has("gone"):
		cart.left = T.CART_STAY
		return
	cart = {"age": 0.0, "left": T.CART_STAY}
	_log_add("수레 옴", {"시각": snappedf(clock, 0.1), "별사탕": candy})


func cart_here() -> bool:
	return not cart.is_empty() and not cart.has("gone")


func cart_touch() -> Rect2:
	return cart_rect().grow_individual(T.CART_SIZE * 0.55, 56.0, 6.0, 0.0)


func cart_rect() -> Rect2:
	var w = T.CART_SIZE
	var foot = Vector2(col_x() + T.COLUMN_W - 26.0 - w * 0.5, ground_y() + 46.0)
	var drop = 0.0
	if not cart.is_empty():
		var k = clampf(cart.age / T.CART_DROP, 0.0, 1.0)
		drop = - (1.0 - k * k) * (foot.y + 60.0)
		if cart.has("gone"): drop = - ease(clampf(cart.gone / 0.45, 0.0, 1.0), 2.2) * (foot.y + 60.0)
	return Rect2(foot.x - w * 0.5, foot.y - w + drop, w, w)


func _pal_buy(id: String) -> void :
	if not T.FRIENDS.has(id) or pal_block(id) != "" or candy < pal_cost(id):
		sound.play("hit", 1.8, -6.0)
		return
	candy -= pal_cost(id)
	_log_add("수레 삼", {"시각": snappedf(clock, 0.1), "것": "친구 " + id, "값": pal_cost(id)})
	_pal_gain(id)
	sound.play("buy")


func _pal_gain(id: String) -> void :
	var fresh = pal(id) == 0
	var had = pairs_now()
	friends[id] = mini(T.FRIEND_TOP, pal(id) + 1)
	if fresh:
		friend_left[id] = pal_gap(id) * 0.5
	friend_pop[id] = 1.0

	for pair in pairs_now():
		if pair in had: continue
		_say({"title": L("짝꿍! %s") % L(T.FRIEND_PAIRS[pair].name), "line": pair_line(pair), "tone": "good"})
		for mate in T.FRIEND_PAIRS[pair].of: friend_pop[mate] = 1.0
	var at = pal_spot(id)
	floats.append({"p": at - Vector2(0.0, T.FRIEND_SIZE + 20.0), "text": L("새 친구! %s") % L(T.FRIENDS[id].name) if fresh else L("%s %d단계!") % [L(T.FRIENDS[id].name), pal(id)], 
		"age": 0.0, "gold": true})
	_sparkle(at - Vector2(0.0, T.FRIEND_SIZE * 0.5), 12, Color(T.FRIENDS[id].color).lightened(0.3))

func _open_market() -> void :
	friends_tab = false
	more_tab = false
	market_open = true
	screen_guard = 0.3
	_drop_drags()
	sound.play("prey", 1.1)


func _close_market() -> void :
	if not market_open: return
	market_open = false
	screen_guard = 0.2
	if cart_here(): cart["gone"] = 0.0
	_ease()


func _back() -> void :
	if license_layer != null: _close_license()
	elif rank_naming: _close_name()

	elif rank_ask_shown():
		rank_ask = false
		screen_guard = 0.3

	elif pass_shown():
		if pass_claim_card(): _pass_claim_done()
		elif not pass_claim.is_empty(): _pass_claim_skip()
		else:
			pass_open = false
			pass_claim = {}
		screen_guard = 0.3
	elif game_info_shown(): _set_game_info(false)

	elif rank_over_game():
		_close_rank()
		screen_guard = 0.3

	elif tower_looking(): _tower_look_close()

	elif mini_paused(): _mini_pause_close()
	elif mini_live() and not settings_open: _mini_pause_open()
	elif jar_on() and not settings_open: _jar_close()
	elif tower_on() and not settings_open: _tower_close()
	elif whack_on() and not settings_open: _whack_close()
	elif dig_on() and not settings_open: _dig_close()
	elif cling_on() and not settings_open: _cling_close()
	elif settings_open and lang_open: _lang_done()
	elif settings_open and confirm != "":
		confirm = ""
		screen_guard = 0.3
	elif credits_open: _close_credits()
	elif rank_setup and settings_open:
		rank_setup = false
		_rank_say("")
	elif backup_open and settings_open: _backup_press("backup_close")
	elif market_open and not settings_open: _close_market()
	elif rank_board != "" and not settings_open:
		_close_rank()
		screen_guard = 0.3
	elif (shop_open or dex_open or goals_open) and not settings_open:

		shop_open = false
		dex_open = false
		dex_hub = false
		dex_pics = {}
		goals_open = false
		screen_guard = 0.3
	elif rebirth_ask and not settings_open:
		rebirth_ask = false
		screen_guard = 0.3

	elif gazua_on() and not settings_open:
		gazua.back()
		screen_guard = 0.3
	elif (games_open or crew_open or boost_open or trophy_open or rebirth_open) and not settings_open:
		if games_open: _close_games()
		crew_open = false
		boost_open = false
		trophy_open = false
		rebirth_open = false
		screen_guard = 0.3

	elif mini_resume_shown(): pass

	elif attend_shown(): _attend_press()
	elif meet_shown(): _close_meet()
	elif artist_shown(): _press("artist_ok")
	elif code_tip_shown(): _press("code_tip_ok")

	else: _open_settings( not settings_open)


func _close_games() -> void :
	games_open = false
	game_info_open = false
	page_swipes.clear()


func _close_credits() -> void :
	credits_open = false

func _open_settings(on: bool) -> void :
	if settings_open == on: return
	settings_open = on
	fps_menu = false
	credits_open = false
	lang_open = false
	rank_setup = false
	backup_open = false
	confirm = ""

	if not title and rank_board != "": _close_rank()
	_drop_drags()

	if on and catch_live(): _mini_write()
	if not on:
		_save_options()
		_ease()


func _drop_drags() -> void :
	holds.clear()
	rank_drags.clear()
	page_swipes.clear()
	jar_aim = null
	jar_fingers.clear()
	jar_pinch = {}
	if jar != null: jar.help_lift()
	swipes.clear()
	grabs.clear()
	if not tower_look.is_empty(): tower_look.drags.clear()
	if gazua != null: gazua.pk_let_go()
	if drags.is_empty(): return
	drags.clear()
	_save_options()



func view() -> Vector2:
	if view_override != Vector2.ZERO: return view_override - Vector2(0.0, notch)

	return (get_viewport_rect().size if is_inside_tree() else Vector2(T.COLUMN_W, 1280.0)) - Vector2(0.0, notch)



func _fit_notch(delta: float) -> void :
	if notch_auto and is_inside_tree():
		notch_left -= delta
		if notch_left <= 0.0:
			notch_left = 0.5
			var px = DisplayServer.window_get_size()
			var safe = DisplayServer.get_display_safe_area()
			var vp = get_viewport_rect().size
			if px.y > 0 and vp.y > 0.0 and safe.size.y > 0:
				notch = clampf(safe.position.y * vp.y / px.y, 0.0, T.NOTCH_MOST)
	if position.y != notch: position.y = notch

func col_x() -> float:
	return (view().x - T.COLUMN_W) * 0.5

func ground_y() -> float:
	return view().y - lerpf(T.GROUND_H, HUB_GROUND_H, hub_up if title else 0.0)


func land_y() -> float:
	return ground_y() + 62.0

func bed_rect() -> Rect2:
	return Rect2(col_x() + 20.0, ground_y() + 52.0, T.COLUMN_W - 40.0, 120.0)

func slot_spot(i: int) -> Vector2:
	var bed = bed_rect()
	return Vector2(bed.position.x + bed.size.x * (i + 0.5) / maxi(1, slots.size()), bed.get_center().y)

func counter_spot() -> Vector2:
	return Vector2(col_x() + 48.0, T.HUD_TOP + 30.0)


func spot(l: Dictionary) -> Vector2:
	if l.state == "caught": return l.at
	if l.state == "run": return Vector2(col_x() + l.x, land_y() - l.size * 0.32 - absf(sin(l.age * 11.0)) * 16.0)
	if l.state == "leave": return l.at - Vector2(0.0, l.age * l.age * 900.0)

	if l.digging >= 0.0:
		var k = dig_k(l)
		return Vector2(col_x() + l.x, land_y() - l.size * 0.32 + l.size * 0.42 * (1.0 - k) + sin(l.digging * 30.0) * 3.0 * (1.0 - k))
	var side = col_x() + l.x + sin(l.phase + l.t * l.turns * TAU) * l.sway

	if l.king:
		var enter = 1.0 - ease(clampf(l.life / T.KING_ENTER, 0.0, 1.0), 0.35)
		var high = lerpf(T.KING_TOP, land_y() - l.size * 0.32, l.t) - enter * (T.KING_TOP + l.size)

		if l.leap >= T.CHIEF_LEAP_TELL:
			var k = leap_k(l)
			side += (l.leap_to - l.leap_from) * ease(k, -1.6)
			high -= sin(k * PI) * T.CHIEF_LEAP_HIGH
		return Vector2(side, high)
	var p = Vector2(side, lerpf( - l.size * 0.6, land_y() - l.size * 0.32, l.t))

	if l.state == "fall" and l.mashing >= 0.0: p.y -= absf(sin(l.mashing * 2.6)) * 10.0

	if l.slide > 0.0:
		var edge = col_x() - l.size * 0.6 if l.side < 0.0 else col_x() + T.COLUMN_W + l.size * 0.6
		p.x = lerpf(edge, p.x, ease(1.0 - l.slide / l.slide_time, 0.4))

	if l.hop >= 0.0:
		var k = clampf(l.hop / T.SPLIT_TIME, 0.0, 1.0)
		p = l.from.lerp(p, ease(k, 0.5)) - Vector2(0.0, sin(k * PI) * 36.0)
	return p


func leap_k(l: Dictionary) -> float:
	return clampf((l.leap - T.CHIEF_LEAP_TELL) / T.CHIEF_LEAP_TIME, 0.0, 1.0)


func leap_spot(l: Dictionary) -> Vector2:
	var at = spot(l)
	if l.leap < 0.0: return at
	if l.leap >= T.CHIEF_LEAP_TELL: at += Vector2(0.0, sin(leap_k(l) * PI) * T.CHIEF_LEAP_HIGH) - Vector2((l.leap_to - l.leap_from) * ease(leap_k(l), -1.6), 0.0)
	return at + Vector2(l.leap_to - l.leap_from, 0.0)


func dig_k(l: Dictionary) -> float:
	return clampf(l.digging / T.KINDS[l.kind].dig, 0.0, 1.0)

func dig_out_k(l: Dictionary) -> float:
	return clampf((l.digging - T.KINDS[l.kind].dig) / T.KINDS[l.kind].out, 0.0, 1.0)


func buddy_spot() -> Vector2:
	return Vector2(col_x() + 62.0, ground_y() + 40.0)


func pal_spot(id: String) -> Vector2:
	var seat = maxi(0, friends.keys().find(id)) + (1 if up("buddy") > 0 else 0)
	return buddy_spot() + Vector2(seat * T.FRIEND_STEP, 0.0)


func lost_spot() -> Vector2:
	if lost.state != "fall": return lost.at
	var size: float = T.EVENTS.friend.size
	return Vector2(col_x() + lost.x + sin(lost.t * TAU * 1.5) * 26.0, lerpf( - size, land_y() - size * 0.6, lost.t))


func signal_spot(s: Dictionary) -> Vector2:
	var size: float = T.KINDS.sneak.size
	return Vector2(col_x() + (40.0 if s.side < 0.0 else T.COLUMN_W - 40.0), lerpf( - size * 0.6, land_y() - size * 0.32, s.t))


func title_shift() -> float:
	return maxf(0.0, (ground_y() - 1020.0) * 0.5)


func star_spot(s: Dictionary) -> Vector2:
	if s.state != "fall": return s.at
	var y = lerpf( - T.STAR_SIZE * 0.6, land_y() - T.STAR_SIZE * 0.4, s.t)
	return Vector2(col_x() + s.x + sin(s.phase + s.t * TAU * 1.5) * s.sway, y)

func potatoes_left() -> int:
	return slots.count(true)

func playing() -> bool:
	return on_board() and over_wait < 0.0 and clear_wait < 0.0 and offer.is_empty() and not market_open and meet.is_empty()


func on_board() -> bool:
	return not title and not over and not cleared

func combo_mult() -> float:
	return 1.0 + minf(maxi(combo - 1, 0), T.COMBO_CAP) * T.COMBO_STEP


func wave() -> int:
	if endless: return -1
	return mini(int(clock / T.WAVE_LEN), T.WAVES - 1)


func resting() -> bool:
	return not endless and wave() < T.WAVES - 1 and fposmod(clock, T.WAVE_LEN) > T.WAVE_LEN - T.WAVE_REST


static func time_rush() -> float:
	return (T.RUN_TIME - T.RUSH_FROM) / (T.HEAT_AT - T.RUSH_FROM)



static func heat(at: float) -> float:
	return maxf(0.0, at - T.HEAT_AT) * time_rush()



static func fall_mult(at: float) -> float:
	if at >= T.HEAT_AT: return maxf(T.FALL_FLOOR, T.FALL_END * pow(T.ENDLESS_FALL, heat(at) / 60.0))
	var old = at if at <= T.RUSH_FROM else T.RUSH_FROM + (at - T.RUSH_FROM) * time_rush()
	return lerpf(1.0, T.FALL_END, old / T.RUN_TIME)


static func pace_at(at: float) -> float:
	var early = pow(clampf(at / T.RUN_TIME, 0.0, 1.0), T.GROUP_CURVE)
	if at <= T.RUSH_FROM: return early
	var start = pow(T.RUSH_FROM / T.RUN_TIME, T.GROUP_CURVE)
	return lerpf(start, 1.0, pow(clampf((at - T.RUSH_FROM) / (T.HEAT_AT - T.RUSH_FROM), 0.0, 1.0), T.GROUP_BEND))



func hp_extra(at: float) -> int:
	if pc: return 0
	return int(maxf(0.0, at - T.RUN_TIME) / T.PHONE_HP_GROW)



func spawn_hp(id: String, at: float) -> int:
	var kind = T.KINDS[id]
	if kind.get("king", false) or kind.has("mash") or kind.has("soothe") or kind.get("one", false): return kind.hp
	if at <= T.RUN_TIME: return kind.hp
	return endless_hp(kind.hp + hp_extra(at), at)


static func endless_hp(hp: int, at: float) -> int:
	if at <= T.RUN_TIME: return hp
	return maxi(hp, roundi(hp * pow(T.ENDLESS_HP_RISE, (at - T.RUN_TIME) / 60.0)))


static func endless_gap_mult(at: float) -> float:
	var h5 = heat(T.RUN_TIME)
	return pow(T.ENDLESS_GAP, minf(heat(at), h5) / 60.0) * pow(T.ENDLESS_GAP_LATE, maxf(0.0, heat(at) - h5) / 60.0)

func heat_on() -> bool:
	return endless or clock >= T.HEAT_AT


func group_gap(at: float) -> float:

	var gap = lerpf(T.GROUP_GAP_START, T.GROUP_GAP_END, pace_at(at)) if at <= T.HEAT_AT else T.GROUP_GAP_END * endless_gap_mult(at)
	if spicy_has(6): gap *= T.SPICY_HELL_GAP
	if event_is("rush"): gap *= T.EVENTS.rush.gap

	gap /= 1.0 + T.ZEST_PACE * zest()
	return gap / T.KING_CROWD if king() != null else gap


func group_range(at: float) -> Array:
	var k = pace_at(at)
	var low = roundi(lerpf(T.GROUP_MIN_START, T.GROUP_MIN_END, k))
	var high = roundi(lerpf(T.GROUP_MAX_START, T.GROUP_MAX_END, k))
	var h5 = heat(T.RUN_TIME)
	high += int(minf(heat(at), h5) / T.ENDLESS_GROW + maxf(0.0, heat(at) - h5) / T.ENDLESS_GROW_LATE)
	if spicy_has(3): high += T.SPICY_GROUP
	if spicy_has(6): high += T.SPICY_HELL_GROUP
	high = mini(T.GROUP_CAP, high)
	return [mini(low, high), high]


func king():
	for l in luppyas:
		if l.king and l.state == "fall": return l
	return null


func shielded(l: Dictionary) -> bool:
	if l.state != "fall": return false
	if l.roar > 0.0: return true

	if l.frozen > 0.0: return false
	var shield = T.KINDS[l.kind].get("shield", [])
	if shield.is_empty(): return false
	return fposmod(l.life + l.offset, shield[0] + shield[1]) < shield[0]


func shield_left(l: Dictionary) -> float:
	var shield = T.KINDS[l.kind].get("shield", [])
	if shield.is_empty(): return 0.0
	var at = fposmod(l.life + l.offset, shield[0] + shield[1])
	return shield[0] - at if at < shield[0] else shield[0] + shield[1] - at


func entering(l: Dictionary) -> bool:
	return l.king and l.state == "fall" and l.life < T.KING_ENTER


func warded(l: Dictionary) -> bool:
	if l.king or l.kind == "ward": return false

	if not spared.is_empty() and spared.any( func(o): return is_same(o, l)): return true
	for h in luppyas:
		if h.kind == "ward" and h.state == "fall" and h.t >= 0.0 and not out_of_reach(h) and spot(h).distance_to(spot(l)) <= T.KINDS.ward.ward: return true
	return false


func hittable(l: Dictionary) -> bool:
	return l.state == "fall" and l.t >= 0.0 and not shielded(l) and not warded(l) and not entering(l) and not out_of_reach(l)


func safe_y() -> float:
	return T.HUD_TOP + T.SAFE_LINE



func out_of_reach(l: Dictionary) -> bool:
	if l.state != "fall" or l.king: return false
	return l.digging < 0.0 and spot(l).y < safe_y()


func touch_gap(l: Dictionary, p: Vector2) -> float:
	var gap = spot(l).distance_to(p)
	if l.state == "fall" and l.tell > 0.0: gap = minf(gap, tell_mark(l).distance_to(p))
	return gap


func tell_mark(l: Dictionary) -> Vector2:
	return Vector2(col_x() + l.x, land_y() - T.DIG_MARK_UP)


func band_rush(l: Dictionary) -> float:
	if l.king or l.t < 0.0: return 1.0
	var bottom = t_at(safe_y(), l.size)
	if bottom <= 0.0 or l.t >= bottom: return 1.0
	return lerpf(T.SAFE_RUSH, 1.0, l.t / bottom)


func safe_alpha(l: Dictionary) -> float:
	if l.state != "fall" or l.king or l.digging >= 0.0: return 1.0
	return lerpf(T.SAFE_ALPHA, 1.0, clampf(spot(l).y / safe_y(), 0.0, 1.0))

static func comma(n: int) -> String:
	var s = str(absi(n))
	var out = ""
	while s.length() > 3:
		out = "," + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if n < 0 else "") + s + out

static func clock_text(seconds: float) -> String:
	var whole = int(seconds)
	return "%02d:%02d" % [whole / 60, whole % 60]


static func span_text(seconds: float) -> String:
	var whole = int(round(seconds))
	if whole < 60: return L("%d초") % whole
	return L("%d분") % (whole / 60) if whole % 60 == 0 else L("%d분 %d초") % [whole / 60, whole % 60]






var _drawing_at: = -1
var _buttons_at: = -1
var _buttons_held: Array = []

func buttons() -> Array:
	if _drawing_at < 0 or _drawing_at != Engine.get_process_frames(): return _buttons_now()
	if _buttons_at != _drawing_at:
		_buttons_held = _buttons_now()
		_buttons_at = _drawing_at
	return _buttons_held

func _buttons_now() -> Array:

	if rank_naming: return name_buttons()
	if settings_open and lang_open: return lang_buttons()

	if rank_shown() and settings_open: return rank_buttons()
	if settings_open and credits_open:
		var c = credits_rect()
		return [{"id": "license", "rect": Rect2(c.position.x + 40.0, c.end.y - 128.0, 250.0, 84.0), "frame": "button"}, 
			{"id": "close_credits", "rect": Rect2(c.end.x - 290.0, c.end.y - 128.0, 250.0, 84.0), "frame": "button_primary"}]
	if settings_open and rank_setup and confirm == "": return rank_setup_buttons()
	if settings_open and backup_open and confirm == "": return backup_buttons()
	if settings_open:
		var s = settings_rect()

		if confirm != "":
			return [{"id": "yes", "rect": Rect2(s.position.x + 36.0, s.end.y - 136.0, 246.0, 88.0), "frame": "button"}, 
				{"id": "no", "rect": Rect2(s.end.x - 282.0, s.end.y - 136.0, 246.0, 88.0), "frame": "button_primary"}]
		var plan = settings_plan()
		var rows = []
		if plan.lang >= 0.0:
			rows.append({"id": "lang_open", "rect": Rect2(s.position.x + 330.0, s.position.y + plan.lang, 210.0, 72.0), "frame": "button"})
		if plan.fps >= 0.0:
			rows.append({"id": "fps_open", "rect": Rect2(s.position.x + 330.0, s.position.y + plan.fps, 210.0, 72.0), "frame": "button"})
		if plan.buzz >= 0.0:
			rows.append({"id": "buzz", "rect": Rect2(s.position.x + 330.0, s.position.y + plan.buzz, 210.0, 72.0), "frame": "button_primary" if buzz_on else "button"})

		var pair = plan.rank >= 0.0 and (plan.backup == plan.rank or plan.wipe == plan.rank)
		if pair:
			rows.append({"id": "rank_setup", "rect": Rect2(s.position.x + 36.0, s.position.y + plan.rank, 246.0, 76.0), "frame": "button"})
			rows.append({"id": "backup_open" if plan.backup >= 0.0 else "ask_wipe", "rect": Rect2(s.end.x - 282.0, s.position.y + plan.rank, 246.0, 76.0), "frame": "button"})
		elif plan.rank >= 0.0:
			rows.append({"id": "rank_setup", "rect": Rect2(s.position.x + 140.0, s.position.y + plan.rank, 300.0, 76.0), "frame": "button"})

		if not title and rank.enabled():
			rows.append({"id": "rank_pause", "rect": Rect2(s.position.x + 36.0, s.position.y + plan.credits, 246.0, 76.0), "frame": "button"})
			rows.append({"id": "credits", "rect": Rect2(s.end.x - 282.0, s.position.y + plan.credits, 246.0, 76.0), "frame": "button"})

		elif title:
			rows.append({"id": "artist", "rect": Rect2(s.position.x + 36.0, s.position.y + plan.credits, 246.0, 76.0), "frame": "button"})
			rows.append({"id": "credits", "rect": Rect2(s.end.x - 282.0, s.position.y + plan.credits, 246.0, 76.0), "frame": "button"})
		else: rows.append({"id": "credits", "rect": Rect2(s.position.x + 140.0, s.position.y + plan.credits, 300.0, 76.0), "frame": "button"})
		if plan.backup >= 0.0 and not pair:
			rows.append({"id": "backup_open", "rect": Rect2(s.position.x + 140.0, s.position.y + plan.backup, 300.0, 76.0), "frame": "button"})
		if plan.wipe >= 0.0 and not pair:
			rows.append({"id": "ask_wipe", "rect": Rect2(s.position.x + 140.0, s.position.y + plan.wipe, 300.0, 76.0), "frame": "button"})
		if plan.run >= 0.0:
			rows.append({"id": "ask_again", "rect": Rect2(s.position.x + 36.0, s.position.y + plan.run, 246.0, 84.0), "frame": "button"})
			rows.append({"id": "ask_home", "rect": Rect2(s.end.x - 282.0, s.position.y + plan.run, 246.0, 84.0), "frame": "button"})
			rows.append({"id": "ask_main", "rect": Rect2(s.position.x + 36.0, s.position.y + plan.main, 246.0, 84.0), "frame": "button"})
		var close_r = Rect2(s.position.x + 140.0, s.position.y + plan.close, 300.0, 84.0)
		if plan.main >= 0.0: close_r = Rect2(s.end.x - 282.0, s.position.y + plan.close, 246.0, 84.0)
		rows.append({"id": "close", "rect": close_r, "frame": "button_primary"})

		if fps_menu and plan.fps >= 0.0:
			for i in range(T.FPS_CHOICES.size()):
				var cap: int = T.FPS_CHOICES[i]
				rows.append({"id": "fps_%d" % cap, "rect": fps_item_rect(i), "frame": "button_primary" if fps == cap else "button"})
		return rows
	if game_info_shown():
		return [{"id": "game_info_close", "rect": game_info_close_rect(), "frame": "button_primary"}]

	if mini_resume_shown(): return mini_resume_buttons()

	if attend_shown(): return attend_buttons()

	if rank_ask_shown(): return rank_ask_buttons()

	if pass_shown(): return pass_buttons()
	var out = []
	if store_shown():
		if shop_open:
			out.append({"id": "tab_up", "rect": tab_rect(false), "frame": "button" if looks_tab else "button_primary"})
			out.append({"id": "tab_looks", "rect": tab_rect(true), "frame": "button_primary" if looks_tab else "button"})
		if shop_open and looks_tab:
			for i in range(T.LOOKS.size()):
				var id = T.LOOKS.keys()[i]
				if id == look: continue
				out.append({"id": "look_" + id, "rect": buy_rect(i), "frame": "button_primary" if look_can_buy(id) else "button"})
			out.append({"id": "hub_look", "rect": look_hub_rect(store_rect()), "frame": "button_primary" if look_hub else "button"})
			out.append({"id": "back", "rect": store_back(), "frame": "button"})
			return out
		if market_open:
			for tab in market_tabs():
				out.append({"id": tab, "rect": market_tab_rect(tab), "frame": "button_primary" if market_tab() == tab else "button"})
		if market_open and friends_tab:
			for i in range(T.FRIENDS.size()):
				var id = T.FRIENDS.keys()[i]
				if pal_block(id) != "": continue
				out.append({"id": "pal_" + id, "rect": buy_rect(i), "frame": "button_primary" if candy >= pal_cost(id) else "button"})
			out.append({"id": "market_close", "rect": store_back(), "frame": "button"})
			return out
		var table = store_table()
		for i in range(table.size()):
			var id = table.keys()[i]
			if store_block(id) != "": continue
			out.append({"id": "buy_" + id, "rect": buy_rect(i), "frame": "button_primary" if store_money() >= store_cost(id) else "button"})
		out.append({"id": "market_close" if market_open else "back", "rect": store_back(), "frame": "button"})
		return out
	if meet_shown(): out.append({"id": "meet_ok", "rect": meet_ok_rect(), "frame": "button_primary"})
	elif artist_shown():

		return [{"id": "artist_go", "rect": artist_go_rect(), "frame": "button_primary"}, {"id": "artist_ok", "rect": artist_ok_rect(), "frame": "button"}]
	elif code_tip_shown():
		return [{"id": "code_tip_copy", "rect": code_tip_copy_rect(), "frame": "button_primary"}, {"id": "code_tip_ok", "rect": code_tip_ok_rect(), "frame": "button"}]
	elif not offer.is_empty():
		for i in range(offer.size()): out.append({"id": "card%d" % i, "rect": card_rect(i), "frame": "button"})
		if rerolls > 0: out.append({"id": "reroll", "rect": reroll_rect(), "frame": "button_primary"})
	elif dex_open and dex_hub:

		out.append_array(book_buttons())
		for i in range(HUB_DEX_PAGES.size()):
			var page: String = HUB_DEX_PAGES[i]
			out.append({"id": "hdex_" + page, "rect": hub_dex_tab(i), "frame": "button_primary" if dex_page == page else "button"})
		for i in range(hub_dex_ids().size()):
			if book_seen(hub_dex_cell(i)): out.append({"id": "dex_%d" % i, "rect": hub_dex_cell(i), "frame": "button_primary" if i == dex_pick else "button", "clip": true})
		out.append({"id": "back", "rect": Rect2(shop_rect().position.x + 190.0, shop_rect().end.y - 112.0, 300.0, 84.0), "frame": "button"})
		return out
	elif dex_open:
		out.append_array(book_buttons())
		out.append({"id": "tab_kinds", "rect": dex_tab(false), "frame": "button" if dex_augs else "button_primary"})
		out.append({"id": "tab_augs", "rect": dex_tab(true), "frame": "button_primary" if dex_augs else "button"})
		if dex_augs:
			for i in range(T.AUG_TIERS.size()):
				var t: String = T.AUG_TIERS.keys()[i]
				out.append({"id": "tier_" + t, "rect": tier_tab(i), "frame": "button_primary" if dex_tier == t else "button"})
		var ids = [] if dex_augs else dex_ids()
		for i in range(ids.size()):
			if book_seen(dex_cell(i)): out.append({"id": "dex_%d" % i, "rect": dex_cell(i), "frame": "button_primary" if i == dex_pick else "button", "clip": true})
		out.append({"id": "back", "rect": Rect2(shop_rect().position.x + 190.0, shop_rect().end.y - 112.0, 300.0, 84.0), "frame": "button"})
		return out
	elif goals_open:

		out.append_array(book_buttons())
		for i in range(T.GOALS.size()):
			if goal_due(T.GOALS.keys()[i]) > 0 and book_seen(claim_rect(i)):
				out.append({"id": "claim_" + T.GOALS.keys()[i], "rect": claim_rect(i), "frame": "button_primary", "clip": true})
		out.append({"id": "back", "rect": Rect2(goal_rect().position.x + 190.0, goal_rect().end.y - 112.0, 300.0, 84.0), "frame": "button"})
		return out
	elif crew_open and title:

		for i in range(T.WORKERS.size()):
			var id: String = T.WORKERS.keys()[i]
			out.append({"id": "hire_" + id, "rect": crew_buy(i), "frame": "button_primary" if food >= crew_cost(id) else "button"})
		for ten in [false, true]:
			out.append({"id": "crew_x10" if ten else "crew_x1", "rect": ten_rect(crew_rect(), ten), "frame": "button_primary" if crew_ten == ten else "button"})
		out.append({"id": "crew_close", "rect": crew_close_rect(), "frame": "button"})
		return out
	elif boost_open and title:


		out.append({"id": "btab_up", "rect": boost_tab_rect(false), "frame": "button" if boost_looks else "button_primary"})
		out.append({"id": "btab_looks", "rect": boost_tab_rect(true), "frame": "button_primary" if boost_looks else "button"})
		if boost_looks:
			for i in range(T.LOOKS.size()):
				var id: String = T.LOOKS.keys()[i]
				if id == look: continue
				out.append({"id": "look_" + id, "rect": boost_buy(i), "frame": "button_primary" if look_can_buy(id) else "button"})
			out.append({"id": "hub_look", "rect": look_hub_rect(boost_rect()), "frame": "button_primary" if look_hub else "button"})
			out.append({"id": "boost_close", "rect": boost_close_rect(), "frame": "button"})
			return out
		var ids = boost_ids()
		for i in range(ids.size()):
			if boost_n(ids[i]) >= boost_most(ids[i]): continue
			out.append({"id": "boost_buy_" + ids[i], "rect": boost_buy(i), "frame": "button_primary" if boost_ready(ids[i]) else "button"})
		for ten in [false, true]:
			out.append({"id": "boost_x10" if ten else "boost_x1", "rect": ten_rect(boost_rect(), ten), "frame": "button_primary" if boost_ten == ten else "button"})
		out.append({"id": "boost_close", "rect": boost_close_rect(), "frame": "button"})
		return out
	elif trophy_open and title:

		out.append_array(book_buttons())
		var ids = T.TROPHIES.keys()
		for i in range(ids.size()):
			if trophy_due(ids[i]) > 0 and book_seen(trophy_claim_rect(i)):
				out.append({"id": "trophy_claim_" + ids[i], "rect": trophy_claim_rect(i), "frame": "button_primary", "clip": true})
		out.append({"id": "trophy_close", "rect": trophy_close_rect(), "frame": "button"})
		return out
	elif rebirth_open and title:


		if rebirth_ask:
			return [{"id": "rebirth_yes", "rect": rebirth_yes_rect(), "frame": "button"}, {"id": "rebirth_no", "rect": rebirth_no_rect(), "frame": "button_primary"}]
		out.append({"id": "rebirth_go", "rect": rebirth_go_rect(), "frame": "button_primary" if can_rebirth() else "button"})
		var ids = T.SEED_SHOP.keys()
		for i in range(ids.size()): out.append({"id": "seed_pick_" + ids[i], "rect": seed_row(i), "frame": ""})
		var pick = seed_picked()
		if seed_n(pick) < seed_most(pick):
			out.append({"id": "seed_buy_" + pick, "rect": seed_buy_rect(), "frame": "button_primary" if seed_ready(pick) else "button"})
		out.append({"id": "rebirth_close", "rect": rebirth_close_rect(), "frame": "button"})
		return out
	elif rank_board != "" and title:

		return rank_buttons()
	elif gazua_on():
		return gazua.buttons()
	elif games_open and title:
		return game_buttons()
	elif launch and title:

		out.append({"id": "launch_go", "rect": launch_luppya_rect(), "frame": ""})

		out.append({"id": "launch_lang", "rect": gear_rect(), "frame": "button"})
		return out
	elif mini_paused():
		return mini_pause_buttons()
	elif jar_on():

		if jar_picking():
			for i in range(jar.offer.size()): out.append({"id": "jcard%d" % i, "rect": mini_card_rect(i), "frame": "button"})
			return out

		if jar.end >= 0.0: return end_buttons("jar", jar_end_rect()) if jar.end >= T.JAR_END_TAP else []


		out.append(mini_pause_button())
		if rank.enabled(): out.append({"id": "rank_mini", "rect": mini_rank_rect(), "frame": "button"})
		if jar.hand == Jar.HELP and jar.help_pick != null and not jar.help_drag: out.append({"id": "jar_help", "rect": jar_help_rect(), "frame": "button_primary"})
		return out
	elif tower_on():

		if tower_picking():
			for i in range(tower.offer.size()): out.append({"id": "tcard%d" % i, "rect": mini_card_rect(i), "frame": "button"})
			return out

		if not tower_look.is_empty(): return [{"id": "tower_look_back", "rect": mini_pause_button().rect, "frame": "button"}]

		if tower.end >= 0.0:
			if tower_end_age() < T.TOWER_END_TAP: return []
			var e = tower_end_rect()
			var row = end_buttons("tower", e)
			if tower_look_row() > 0.0:
				row.push_front({"id": "tower_look", "rect": Rect2(e.position.x + 30.0, row[0].rect.position.y - tower_look_row(), e.size.x - 60.0, TOWER_LOOK_H), "frame": "button"})
			return row

		out.append(mini_pause_button())
		if rank.enabled(): out.append({"id": "rank_mini", "rect": mini_rank_rect(), "frame": "button"})
		return out
	elif dig_on():



		if dig_picking():
			for i in range(dig.offer.size()): out.append({"id": "dcard%d" % i, "rect": mini_card_rect(i), "frame": "button"})
			return out
		if dig_viewing(): return [ad_artist_button(dig_view)]
		if dig_asking(): return dig_ask_buttons() if dig.stun >= T.DIG_ASK_TAP else []
		if dig.end >= 0.0: return end_buttons("dig", dig_end_rect()) if dig.end >= T.DIG_END_TAP else []
		out.append(mini_pause_button())
		return out
	elif cling_on():


		if cling_picking():
			for i in range(cling.offer.size()): out.append({"id": "ccard%d" % i, "rect": mini_card_rect(i), "frame": "button"})
			return out
		if cling_viewing(): return [ad_artist_button(cling_view)]
		if cling_asking(): return cling_ask_buttons() if cling.stun >= T.DIG_ASK_TAP else []

		if cling.end >= 0.0: return end_buttons("cling", cling_end_rect(), cling.why == "clear") if cling.end >= T.CLING_END_TAP else []
		out.append(mini_pause_button())
		return out
	elif whack_on():
		if whack.end >= 0.0:
			if whack_in < 0.6: return []
			var br: Array = whack_end_btn_rects()
			return [{"id": "whack_again", "rect": br[0], "frame": ""}, {"id": "whack_close", "rect": br[1], "frame": ""}]
		out.append({"id": "mini_pause", "rect": mini_pause_button().rect, "frame": ""})
		for i in range(9): out.append({"id": "whack_hole_%d" % i, "rect": whack_hole_rect(i), "frame": ""})
		for d in range(3): out.append({"id": "whack_diff_%d" % d, "rect": whack_diff_rect(d), "frame": ""})
		return out
	elif title and not hub_ad_view.is_empty():

		return [ad_artist_button(hub_ad_view)]
	elif title:


		var y = hub_act_y()
		out.append({"id": "feed", "rect": Rect2(col_x() + 40.0, y, 310.0, HUB_ACT_H), "frame": "button_primary" if food >= press_cost() else "button"})
		out.append({"id": "crew", "rect": Rect2(col_x() + 370.0, y, 310.0, HUB_ACT_H), "frame": "button_primary" if food >= crew_cheapest() else "button"})


		var row = hub_row()
		var w = (T.COLUMN_W - 80.0 - 20.0 * (row.size() - 1)) / row.size()
		for i in range(row.size()):
			out.append({"id": row[i], "rect": Rect2(col_x() + 40.0 + i * (w + 20.0), ground_y() + HUB_ROW_DOWN, w, HUB_ROW_H), "frame": "button"})

		if rank.enabled(): out.append({"id": "rank_hub", "rect": rank_hub_rect(), "frame": "button"})

		out.append({"id": "hub_home", "rect": home_rect(), "frame": "button"})
	elif over or cleared:
		var p = panel_rect()

		if shop_ready(): out.append({"id": "to_shop", "rect": Rect2(p.position.x + 36.0, p.end.y - 232.0, p.size.x - 72.0, 80.0), "frame": "button"})
		out.append({"id": "endless" if cleared else "again", "rect": Rect2(p.position.x + 36.0, p.end.y - 136.0, 246.0, 88.0), "frame": "button_primary"})
		out.append({"id": "home", "rect": Rect2(p.end.x - 282.0, p.end.y - 136.0, 246.0, 88.0), "frame": "button"})


	if title: out.append({"id": "settings", "rect": gear_rect(), "frame": "button"})
	else: out.append({"id": "settings", "rect": Rect2(col_x() + 530.0, ground_y() + 180.0, 170.0, 74.0), "frame": "button"})
	return out


func shop_ready() -> bool:
	return over and not cleared and cheapest_up() >= 0 and shards >= cheapest_up()



func result_rows() -> Array:
	var rows = [["잡은 루뺘", comma(caught)], ["번 별사탕", comma(earned)], ["최고 콤보", comma(best_combo)]]
	if cleared:
		rows.append(["남은 고구마", "%d / %d" % [potatoes_left(), slots.size()]])
		rows.append(["왕 루뺘", L("잡았어요") if kings_caught > 0 else L("놓쳤어요")])
	else:
		rows.append(["버틴 시간", clock_text(clock)])
		rows.append(["잡은 왕 루뺘", comma(kings_caught)])
	if spicy_pick != 0: rows.append(["매운맛", spicy_name(spicy_pick)])


	if pass_points > pass_at and not endless:
		rows.append(["루뺘패스", L("+%s점") % comma(pass_points - pass_at)])
		if pass_level(pass_points) > pass_level(pass_at): rows.append(["패스 달성", L("%s칸") % comma(pass_level(pass_points))])
	if run_food() > 0: rows.append(["고구마 보상", "+%s" % big_text(run_food())])
	rows.append(["별의 소리로 바꿈", "+%s" % comma(candy / T.CANDY_PER_SHARD)])
	if clear_shards() > 0: rows.append(["클리어 보상", "+%s" % comma(clear_shards())])
	if endless_shards > 0: rows.append(["무한 보상", "+%s" % comma(endless_shards)])
	if star_bonus > 0: rows.append(["도감 보상", "+%s" % comma(star_bonus)])
	rows.append(["가진 별의 소리", comma(shards)])
	return rows



func row_h() -> float:
	var n = result_rows().size()
	var step = 58.0 if n <= 8 else (50.0 if n <= 11 else 44.0)

	var fit = floorf((panel_floor() - PANEL_TOP_LOW - _panel_fixed()) / maxi(1, n))
	return clampf(minf(step, fit), 40.0, 58.0)


func panel_floor() -> float:
	return ground_y() + 170.0


const PANEL_TOP_LOW: = 120.0


func _panel_fixed() -> float:
	return 156.0 + result_extras().size() * 68.0 + (96.0 if shop_ready() else 0.0) + 160.0

const GAIN_ROWS = ["고구마 보상", "별의 소리로 바꿈", "클리어 보상", "무한 보상", "도감 보상", "새로 열림", "루뺘패스", "패스 달성", "패스 덤"]



func result_extras() -> Array:
	var out = []
	var thief = ""
	for id in stolen:
		if thief == "" or stolen[id] > stolen[thief]: thief = id
	if thief != "": out.append({"label": L("고구마 도둑"), "ids": [thief], "note": "%s ×%d" % [L(T.KINDS[thief].name), stolen[thief]]})
	if not found.is_empty():
		var more = found.size() > 5
		out.append({"label": L("새로 만난 루뺘"), "ids": found.slice(0, 4 if more else 5), "note": "+%d" % (found.size() - 4) if more else ""})
	return out


func result_food_spot() -> Vector2:
	var p = panel_rect()
	var rows = result_rows()
	for i in range(rows.size()):
		if rows[i][0] == "고구마 보상": return Vector2(p.position.x + 440.0, p.position.y + 156.0 + (i + 0.5) * row_h() - 5.0)
	return p.get_center()


func extra_rect(i: int) -> Rect2:
	var p = panel_rect()
	return Rect2(p.position.x + 50.0, p.position.y + 156.0 + result_rows().size() * row_h() + i * 68.0, p.size.x - 100.0, 62.0)

func button_rect(id: String) -> Rect2:
	for b in buttons():
		if b.id == id: return b.rect
	return Rect2()

func panel_rect() -> Rect2:

	var tall = result_rows().size() * row_h() + _panel_fixed()
	var size = Vector2(580.0, tall)

	var top = maxf(150.0, (view().y - size.y) * 0.5 + 40.0)
	top = maxf(PANEL_TOP_LOW, minf(top, panel_floor() - size.y))
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, top), size)


func pick_rect() -> Rect2:
	var size = Vector2(660.0, 112.0 + aug_cards() * 168.0 + 50.0 + 144.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)


func luck_rect() -> Rect2:
	var p = pick_rect()
	return Rect2(p.position.x + 30.0, p.position.y + 112.0 + aug_cards() * 168.0 - 6.0, p.size.x - 60.0, 40.0)

func card_rect(i: int) -> Rect2:
	var p = pick_rect()
	return Rect2(p.position.x + 30.0, p.position.y + 112.0 + i * 168.0, p.size.x - 60.0, 150.0)

func reroll_rect() -> Rect2:
	var p = pick_rect()
	return Rect2(p.position.x + 170.0, p.end.y - 122.0, 320.0, 84.0)


func pick_alpha() -> float:
	return clampf(1.0 - screen_guard / T.AUG_GUARD, 0.0, 1.0) * 0.65 + 0.35


func shop_rect() -> Rect2:
	return _book_panel(BOOK_H)


func book_top() -> float:
	return maxf(0.0, (view().y - BOOK_H) * 0.5)

func _book_panel(tall: float) -> Rect2:
	return Rect2(col_x() + (T.COLUMN_W - 680.0) * 0.5, book_top(), 680.0, tall)


func book_tab(i: int) -> Rect2:
	var s = _book_panel(0.0)
	return Rect2(s.position.x + 28.0 + i * (BOOK_TAB_W + 8.0), s.position.y + BOOK_ROW_Y, BOOK_TAB_W, BOOK_ROW_H)


func book_note(x: float, tall: float = 50.0) -> Rect2:
	var s = _book_panel(0.0)
	return Rect2(s.position.x + x, s.position.y + BOOK_ROW_Y + (BOOK_ROW_H - tall) * 0.5, 650.0 - x, tall)


func _sky_panel(size: Vector2) -> Rect2:
	var room = ground_y() if size.y + 48.0 <= ground_y() else view().y
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, maxf(0.0, (room - size.y) * 0.5)), size)


func store_rect() -> Rect2:
	var under = (pair_strip() if friends_tab else MARKET_NOTE) if market_open else 0.0
	var size = Vector2(680.0, 150.0 + store_rows() * 113.0 + 140.0 + under)

	var most = maxf(market_rows_most() * 113.0 + MARKET_NOTE, T.FRIENDS.size() * 113.0 + pair_strip(true)) if market_open else maxi(T.UPGRADES.size(), T.LOOKS.size()) * 113.0
	var big = _sky_panel(Vector2(680.0, 150.0 + most + 140.0))
	return Rect2(big.position, size)


const MARKET_NOTE: = 36.0

func store_rows() -> int:
	if market_open: return T.FRIENDS.size() if friends_tab else market_table().size()
	return T.LOOKS.size() if looks_tab else T.UPGRADES.size()


func tab_rect(for_looks: bool) -> Rect2:
	var s = store_rect()
	return Rect2(s.position.x + (172.0 if for_looks else 28.0), s.position.y + 30.0, 168.0 if for_looks else 136.0, 82.0)


func market_tabs() -> Array:
	return ["tab_buy", "tab_more", "tab_friends"] if market_sold_out() else ["tab_buy", "tab_friends"]

func market_tab() -> String:
	if friends_tab: return "tab_friends"
	return "tab_more" if more_tab and market_sold_out() else "tab_buy"


func market_tab_rect(tab: String) -> Rect2:
	if not market_sold_out(): return tab_rect(tab == "tab_friends")
	var s = store_rect()
	var at = {"tab_buy": [24.0, 120.0], "tab_more": [152.0, 156.0], "tab_friends": [316.0, 120.0]}[tab]
	return Rect2(s.position.x + at[0], s.position.y + 30.0, at[1], 82.0)


func store_money_size() -> int:
	return 32 if market_open and market_sold_out() else 40


func look_box(i: int) -> Rect2:
	var row = shop_row(i)
	return Rect2(row.position.x + 10.0, row.position.y + 10.0, 86.0, 86.0)

func shop_row(i: int) -> Rect2:
	var s = store_rect()
	return Rect2(s.position.x + 24.0, s.position.y + 150.0 + i * 113.0, s.size.x - 48.0, 106.0)

func store_back() -> Rect2:
	var s = store_rect()

	if shop_open and looks_tab and not market_open: return Rect2(s.end.x - 282.0, s.end.y - 112.0, 246.0, 84.0)
	return Rect2(s.position.x + 190.0, s.end.y - 112.0, 300.0, 84.0)

func buy_rect(i: int) -> Rect2:
	var row = shop_row(i)
	return Rect2(row.end.x - 196.0, row.position.y + 11.0, 190.0, 84.0)


func card_icon(i: int) -> Rect2:
	var c = card_rect(i)
	return Rect2(c.position.x + 20.0, c.position.y + 16.0, 112.0, 112.0)

const CARD_TEXT_X: = 146.0


func card_desc_lines(id: String, width: float) -> Array:
	return desc_lines(aug_desc(id), width)


func desc_lines(line: String, width: float) -> Array:
	if BODY.get_string_size(line, LEFT, -1, 26).x <= width: return [line]
	for mark in [" · ", " "]:
		var best = -1
		var k = line.find(mark)
		while k >= 0:
			if best < 0 or absf(k - line.length() * 0.5) < absf(best - line.length() * 0.5): best = k
			k = line.find(mark, k + 1)
		if best >= 0: return [line.substr(0, best).strip_edges(), line.substr(best + mark.length()).strip_edges()]
	return [line]


func tag_rect(i: int) -> Rect2:
	var c = card_rect(i)
	return Rect2(c.position.x + 424.0, c.position.y + 24.0, c.size.x - 464.0, 40.0)


func dex_cell(i: int) -> Rect2:
	var s = shop_rect()
	var w = (s.size.x - BOOK_PAD_L - BOOK_PAD_R - (DEX_COLS - 1) * 10.0) / DEX_COLS
	return Rect2(s.position.x + BOOK_PAD_L + (i % DEX_COLS) * (w + 10.0), s.position.y + DEX_TOP + (i / DEX_COLS) * 124.0 - book_scroll, w, 114.0)


func dex_info() -> Rect2:
	var s = shop_rect()
	return Rect2(s.position.x + BOOK_PAD_L, s.end.y - 128.0 - DEX_INFO_H, s.size.x - BOOK_PAD_L - BOOK_PAD_R, DEX_INFO_H)


const HUB_DEX_PAGES = ["looks", "rare", "catch"]
const HUB_DEX_NAMES = {"looks": "모습", "rare": "레어", "catch": "잡아라"}

const HUB_DEX_COLS = {"looks": 6, "rare": 4}
const HUB_DEX_CELL_H = {"looks": 100.0, "rare": 150.0}
const RARE_MET_MOST: = 999999

func hub_dex_tab(i: int) -> Rect2:
	var s = shop_rect()
	return Rect2(s.position.x + 28.0 + i * 138.0, s.position.y + BOOK_SUB_Y, 130.0, BOOK_SUB_H)


func hub_dex_ids() -> Array:
	if dex_page == "looks": return T.MY_LOOKS
	if dex_page == "rare": return T.RARE_LOOKS
	return dex_ids()

func hub_dex_cell(i: int) -> Rect2:
	if dex_page == "catch": return dex_cell(i)
	var s = shop_rect()
	var cols: int = HUB_DEX_COLS[dex_page]
	var h: float = HUB_DEX_CELL_H[dex_page]
	var w = (s.size.x - BOOK_PAD_L - BOOK_PAD_R - (cols - 1) * 10.0) / cols
	return Rect2(s.position.x + BOOK_PAD_L + (i % cols) * (w + 10.0), s.position.y + DEX_TOP + (i / cols) * (h + 8.0) - book_scroll, w, h)

func hub_dex_info() -> Rect2:
	return dex_info()



func look_level(i: int) -> int:
	var top = final_look()
	if i < top: return maxi(0, i) * T.LOOK_EVERY + 1
	return T.LOOK_FINAL_LV + (i - top) * T.LOOK_LATE_EVERY

func looks_reached() -> int:
	return my_look(maxi(lv, int(trophy_value("level"))))


func hub_dex_known(i: int) -> bool:
	var id: String = hub_dex_ids()[i]
	if dex_page == "looks": return i <= looks_reached()
	if dex_page == "rare": return int(rare_met.get(id, 0)) > 0
	return dex.get(id, 0) > 0


func hub_dex_tex(id: String) -> Texture2D:
	if art.has(id): return art[id]
	if not dex_pics.has(id): dex_pics[id] = load("res://assets/sprites/%s.png" % id)
	return dex_pics[id]


func hub_dex_texts() -> Array:
	var out = []
	var s = shop_rect()
	for i in range(HUB_DEX_PAGES.size()):
		out.append({"rect": hub_dex_tab(i).grow_individual(-12.0, -10.0, -12.0, -16.0), "text": L(HUB_DEX_NAMES[HUB_DEX_PAGES[i]]), "font": JUA, "size": 36, 
			"color": INK, "align": CENTER})
	var ids = hub_dex_ids()
	var known = range(ids.size()).filter( func(i): return hub_dex_known(i)).size()
	var count = "%d / %d" % [known, ids.size()] + {"looks": "", "rare": L(" 만남"), "catch": L(" 잡음")}[dex_page]
	out.append({"rect": book_note(450.0), "text": count, "font": JUA, "size": 30, "color": INK, "align": RIGHT})
	if dex_page == "catch":
		for d in dex_kind_texts(): out.append(d)
		return out
	for i in range(ids.size()):
		var c = hub_dex_cell(i)
		if not book_seen(c): continue
		var line = ""
		if dex_page == "looks": line = "Lv %s" % comma(look_level(i))
		else: line = "%d/%d" % [rare_own(ids[i]), T.RARE_OWN_MOST] if hub_dex_known(i) else "?"
		var fs = 20 if dex_page == "looks" else 24
		out.append({"rect": Rect2(c.position.x + 4.0, c.end.y - 34.0, c.size.x - 8.0, 32.0), "text": line, "font": JUA, "size": fit_size(JUA, line, fs, c.size.x - 8.0), 
			"color": INK if hub_dex_known(i) else Color(INK, 0.55), "align": CENTER, "clip": true})
	if dex_pick >= 0 and dex_pick < ids.size():
		var info = hub_dex_info()
		var tx = info.position.x + 240.0
		var tw = info.end.x - tx - 20.0
		var lines = hub_dex_lines(dex_pick)
		var y = info.position.y + 20.0
		for k in range(lines.size()):
			var big = k == 0
			var t: String = lines[k]
			var fs = fit_size(JUA if big else BODY, t, 38 if big else 25, tw)
			out.append({"rect": Rect2(tx, y, tw, 50.0 if big else 36.0), "text": t, "font": JUA if big else BODY, "size": fs, 
				"color": INK if k < 2 else GOLD.darkened(0.3), "align": LEFT})

			y += 60.0 if big else (42.0 if lines.size() <= 4 else 36.0)
	else:
		var info = hub_dex_info()
		var hint = L("칸을 누르면 자세히 봐요")
		out.append({"rect": Rect2(info.position.x + 20.0, info.get_center().y - 20.0, info.size.x - 40.0, 40.0), "text": hint, "font": BODY, "size": 26, 
			"color": Color(INK, 0.6), "align": CENTER})
	return out


func hub_dex_lines(i: int) -> Array:
	var id: String = hub_dex_ids()[i]
	if dex_page == "looks":
		var now = my_look()
		var state = L("지금 내 루뺘") if i == now else (L("지나온 모습") if hub_dex_known(i) else L("아직 못 만남"))
		var out = [L("%d단계") % (i + 1), L("Lv %s 부터") % comma(look_level(i)), state]
		if T.RARE_LOOKS.has(id): out.append(L("레어 루뺘로도 나타나요"))
		return out

	var odds = L("나올 확률 레어 중 %s%%") % num_text(snappedf(rare_share(id) * 100.0, 0.1))
	var often = L("레어는 평균 %s분마다 (행운 반영)") % num_text(snappedf(rare_avg_wait() / 60.0, 0.1))
	if not hub_dex_known(i): return ["???", L("눌러 보면 능력을 알 수 있어요"), odds, often]
	var p: Dictionary = T.RARE_POWERS[id]
	var line = power_line(id)
	if line == "": line = L("다른 능력이 하나 (가끔 둘)")
	var own = rare_own(id)
	var kept = L("모은 수 %d/%d%s · 효과 +%d%%") % [own, T.RARE_OWN_MOST, L(" (다 모음)") if own >= T.RARE_OWN_MOST else "", roundi(T.RARE_OWN_STEP * own * 100.0)]
	return [L(p.name), line, kept, odds + L(" · 누른 수 %s번") % comma(rare_met.get(id, 0)), often]


static func rare_share(id: String) -> float:
	var sum = 0.0
	for other in T.RARE_LOOKS: sum += T.RARE_POWERS[other].weight
	return T.RARE_POWERS[id].weight / sum if sum > 0.0 else 0.0


func rare_avg_wait() -> float:
	var p = rare_sec_chance()
	var span = T.RARE_CEIL - T.RARE_QUIET
	if p <= 0.0: return T.RARE_CEIL
	return T.RARE_QUIET + (1.0 - pow(1.0 - p, span)) / p


func _draw_hub_dex() -> void :
	if dex_page == "catch":
		_draw_dex()
		return
	var ids = hub_dex_ids()
	var shade = Color(0.15, 0.1, 0.08, 0.55)
	_clip(true)
	for i in range(ids.size()):
		var c = hub_dex_cell(i)
		if not book_seen(c): continue
		var box = Rect2(c.position.x + 8.0, c.position.y + 6.0, c.size.x - 16.0, c.size.y - 38.0)
		_draw_fit_tint(hub_dex_tex(ids[i]), box, Color.WHITE if hub_dex_known(i) else shade)
		if dex_page == "looks" and i == my_look(): draw_rect(c.grow(-3.0), Color(GOLD, 0.9), false, 4.0)
	_clip(false)
	if dex_pick >= 0 and dex_pick < ids.size():
		var info = hub_dex_info()
		_draw_fit_tint(hub_dex_tex(ids[dex_pick]), Rect2(info.position.x + 20.0, info.position.y + 20.0, 200.0, minf(info.size.y - 40.0, 230.0)), 
			Color.WHITE if hub_dex_known(dex_pick) else shade)


func dex_kind_texts() -> Array:
	var out = []
	var ids = dex_ids()
	for i in range(ids.size()):
		var c = dex_cell(i)
		if not book_seen(c): continue
		var n = dex.get(ids[i], 0)
		out.append({"rect": Rect2(c.position.x + 8.0, c.end.y - 34.0, c.size.x - 16.0, 28.0), "text": ("99,999+" if n > 99999 else comma(n)) if n > 0 else "?", "font": JUA, "size": 22, 
			"color": INK if n > 0 else Color(INK, 0.5), "align": CENTER, "clip": true})
	var info = dex_info()
	if dex_pick < 0:
		out.append({"rect": Rect2(info.position.x + 20.0, info.get_center().y - 22.0, info.size.x - 40.0, 44.0), "text": L("칸을 누르면 설명이 나와요"), 
			"font": BODY, "size": 26, "color": Color(INK, 0.7), "align": CENTER})
	else:
		var id = ids[dex_pick]
		var known = dex.get(id, 0) > 0
		var x = info.position.x + 230.0
		var w = info.size.x - 250.0
		out.append({"rect": Rect2(x, info.position.y + 14.0, w, 54.0), "text": dex_name(id) if known else "???", "font": JUA, "size": 40, "color": INK, 
			"align": LEFT})
		out.append({"rect": Rect2(x, info.position.y + 70.0, w, 38.0), "text": dex_line(id) if known else L("아직 못 잡았어요"), "font": BODY, "size": fit_size(BODY, dex_line(id) if known else L("아직 못 잡았어요"), 23, w), 
			"color": INK, "align": LEFT})
		out.append({"rect": Rect2(x, info.position.y + 108.0, w, 38.0), "text": L("잡은 수 %s") % comma(dex.get(id, 0)) if known else dex_hint(id), "font": BODY, 
			"size": 23, "color": Color(INK, 0.7), "align": LEFT})
		out.append({"rect": Rect2(x, info.position.y + 184.0, w, 38.0), "text": dex_next(id), "font": BODY, "size": 22, "color": GOLD.darkened(0.25), 
			"align": LEFT})
	return out


func dex_tab(for_augs: bool) -> Rect2:
	var s = shop_rect()
	return Rect2(s.position.x + (166.0 if for_augs else 28.0), s.position.y + BOOK_SUB_Y, 134.0, BOOK_SUB_H)

func tier_tab(i: int) -> Rect2:
	var s = shop_rect()
	var w = (s.size.x - 48.0 - 2 * 10.0) / 3.0
	return Rect2(s.position.x + 24.0 + i * (w + 10.0), s.position.y + DEX_TOP - 6.0, w, 74.0)

func aug_row(i: int) -> Rect2:
	var s = shop_rect()
	return Rect2(s.position.x + BOOK_PAD_L, s.position.y + DEX_TOP + 82.0 + i * DEX_AUG_ROW - book_scroll, s.size.x - BOOK_PAD_L - BOOK_PAD_R, DEX_AUG_ROW - 4.0)





var book_scroll: = 0.0
var book_drags: Dictionary = {}
var book_key: = ""
var book_clip: = false
const BOOK_WHEEL: = 90.0
const BOOK_DRAG: = 12.0


func book_page() -> String:
	if settings_open: return ""
	if dex_open:
		if dex_hub: return "hub_" + dex_page
		return "aug_" + dex_tier if dex_augs else "kinds"
	if goals_open: return "goals"
	if trophy_open and title: return "trophy"
	return ""


func book_list_top() -> float:
	var page = book_page()
	if page == "trophy" or page == "goals": return BOOK_LIST_Y
	if page.begins_with("aug_"): return DEX_TOP + 82.0
	return DEX_TOP

func book_content_h() -> float:
	var page = book_page()
	if page == "trophy": return T.TROPHIES.size() * TROPHY_ROW - FEAT_GAP
	if page == "goals": return T.GOALS.size() * GOAL_ROW - FEAT_GAP
	if page.begins_with("aug_"): return tier_ids(dex_tier).size() * DEX_AUG_ROW - 4.0
	if page == "kinds" or page == "hub_catch": return ceili(dex_ids().size() / float(DEX_COLS)) * 124.0 - 10.0
	if page.begins_with("hub_"): return ceili(hub_dex_ids().size() / float(HUB_DEX_COLS[dex_page])) * (HUB_DEX_CELL_H[dex_page] + 8.0) - 8.0
	return 0.0


func book_list_rect() -> Rect2:
	var page = book_page()
	if page == "": return Rect2()
	var s = _book_panel(BOOK_H)
	var top = s.position.y + book_list_top() - 8.0
	var bottom = s.end.y - 128.0
	if page == "trophy": bottom = s.end.y - TROPHY_FOOT + 8.0
	elif page == "goals": bottom = s.end.y - GOAL_FOOT + 4.0
	elif not page.begins_with("aug_"): bottom = dex_info().position.y - 10.0
	return Rect2(s.position.x + 12.0, top, s.size.x - 24.0, bottom - top)


func book_scroll_most() -> float:
	var r = book_list_rect()
	if not r.has_area(): return 0.0
	var room = r.end.y - 8.0 - (_book_panel(BOOK_H).position.y + book_list_top())
	return maxf(0.0, book_content_h() - room)


func book_seen(r: Rect2) -> bool:
	var list = book_list_rect()
	return not list.has_area() or list.intersects(r)


func _book_scroll_step() -> void :
	var page = book_page()
	if page != book_key:
		book_key = page
		book_scroll = 0.0
		book_drags.clear()
	book_scroll = clampf(book_scroll, 0.0, book_scroll_most())



func _clip_setup() -> void :
	var ci = get_canvas_item()
	var r = book_list_rect()
	var xf = win_xf()
	if not r.has_area() and jar_on() and jar_zoomed():
		r = jar_view()
		xf = Transform2D.IDENTITY
	book_clip = r.has_area()
	RenderingServer.canvas_item_set_clip(ci, book_clip)
	if not book_clip:
		RenderingServer.canvas_item_set_custom_rect(ci, false)
		return
	RenderingServer.canvas_item_set_custom_rect(ci, true, xf * r)
	RenderingServer.canvas_item_add_clip_ignore(ci, true)

func _clip(on: bool) -> void :
	if book_clip: RenderingServer.canvas_item_add_clip_ignore(get_canvas_item(), not on)


func _draw_book_bar() -> void :
	var most = book_scroll_most()
	if most <= 0.0: return
	var r = book_list_rect()
	var s = _book_panel(BOOK_H)
	var track = Rect2(s.end.x - BOOK_PAD_R + 6.0, r.position.y + 12.0, 6.0, r.size.y - 24.0)
	var h = maxf(40.0, track.size.y * (track.size.y / (track.size.y + most)))
	draw_style_box(boxes.book_track, track)
	draw_style_box(boxes.book_thumb, Rect2(track.position.x, track.position.y + (track.size.y - h) * book_scroll / most, track.size.x, h))


func tier_ids(tier: String) -> Array:
	var listed = T.AUGMENTS.keys().filter( func(a): return T.AUGMENTS[a].tier == tier and ( not pc or not T.AUGMENTS[a].get("phone", false) or seen.get(a, 0) > 0))
	return listed.filter( func(a): return not T.AUGMENTS[a].has("need")) + listed.filter( func(a): return T.AUGMENTS[a].has("need"))


func aug_hidden(id: String) -> bool:
	return seen.get(id, 0) == 0 and (T.AUGMENTS[id].has("need") or is_legend(id))


static func aug_secret(id: String) -> String:
	if is_legend(id): return L("아직 못 만난 전설 단련")
	return L("짝 단련 · %s") % " + ".join(T.AUGMENTS[id].need.map( func(n): return L(T.AUGMENTS[n].name)))







const GAME_TABS = ["잡아라", "합쳐라", "쌓아라", "내려가", "먹어라", "가즈아", "때려라"]
const GAME_LOGO = [["잡아라!", "루뺘!"], ["합쳐라!", "루뺘!"], ["쌓아라!", "루뺘!"], ["내려가!", "루뺘!"], ["먹어라!", "루뺘!"], ["가즈아!", "루뺘!"], ["때려라!", "루뺘!"]]
const GAME_STARTS = ["start", "jar_start", "tower_start", "dig_start", "cling_start", "gazua_start", "whack_start"]
const GAME_SWIPE: = 90.0
const GAME_SLIDE: = 0.32
const PAGE_FAR: = 2.0
const CARD_RIM: = 0.95
const CARD_RIM_BACK: = 0.55
const CARD_SHADE: = 0.2


const PAGE_POP_TIME: = 0.28
const PAGE_TITLE_POP: = 0.03
const PAGE_POP_BACK: = 0.5


func _page_rest() -> void :
	page_shift = 0.0
	page_from = 0.0
	page_t = GAME_SLIDE
	page_who = -1
	page_pop = -1.0


func _page_let_go(back: bool = true) -> void :
	page_who = -1
	page_from = page_shift
	page_t = 0.0
	page_back = back
	page_pop = -1.0


func _page_step(delta: float) -> void :
	if page_who != -1 and not page_swipes.has(page_who): _page_let_go()
	if page_who == -1 and page_t < GAME_SLIDE:
		page_t = minf(GAME_SLIDE, page_t + delta)
		page_shift = page_from * pow(1.0 - page_t / GAME_SLIDE, 3.0)
		if page_t >= GAME_SLIDE and page_from != 0.0: page_pop = 0.0
	elif page_pop >= 0.0:
		page_pop += delta
		if page_pop >= PAGE_POP_TIME: page_pop = -1.0
	_preview_step(delta)


func page_title_pop() -> float:
	if page_pop < 0.0: return 1.0
	return 1.0 + PAGE_TITLE_POP * punch(page_pop / PAGE_POP_TIME) * (PAGE_POP_BACK if page_back else 1.0)


func page_reach() -> float:
	return preview_side_rect(1).get_center().x - preview_pic_rect().get_center().x


func game_near(g: int) -> float:
	var best = 0.0
	for k in range(-2, 3):
		if posmod(game_page + k, GAME_TABS.size()) == g: best = maxf(best, 1.0 - absf(k + page_shift))
	return clampf(best, 0.0, 1.0)


func game_word_alpha(g: int) -> float:
	return smoothstep(0.5, 1.0, game_near(g))


func game_tools_k() -> float:
	return smoothstep(0.0, 1.0, game_near(0))


func games_rect() -> Rect2:
	return Rect2(col_x(), 0.0, T.COLUMN_W, view().y)


func game_new(i: int) -> bool:
	if i == 0: return best_candy <= 0 and best_time <= 0.0
	if i == 1: return jar_best <= 0
	if i == 3: return dig_best <= 0
	if i == 4: return cling_best <= 0
	return tower_best <= 0

func games_new() -> bool:
	return game_new(0) or game_new(1) or game_new(2) or game_new(3) or game_new(4)









const DOT_IDS = ["games", "boost", "trophy", "rebirth", "shop", "goals", "page_0", "hub_dex", "dex"]
const DOT_SEEN_MOST: = 999999.0

func dot_reasons(id: String) -> Dictionary:
	var out = {}
	if id in ["games", "shop", "page_0"]:
		for u in T.UPGRADES:
			if up(u) < T.UPGRADES[u].most and shards >= up_cost(u, up(u)): out["up_" + u] = up(u) + 1
	if id in ["games", "goals", "page_0"]:
		for g in T.GOALS:
			if goal_due(g) > 0: out["goal_" + g] = goal_reached(g)
	if id in ["dex", "page_0"]:
		var kinds = dex_ids().filter( func(k): return dex.get(k, 0) > 0).size()
		if kinds > 0: out["kinds"] = kinds
	if id == "games":
		for i in range(GAME_TABS.size()):
			if game_new(i): out["new_%d" % i] = 1

		if pass_due() > 0: out["pass"] = pass_level(pass_points)
	elif id == "boost":
		for b in boost_ids():
			if boost_ready(b): out[b] = boost_n(b) + 1
	elif id == "trophy":
		for t in T.TROPHIES:
			if trophy_due(t) > 0: out[t] = trophy_reached(t)
	elif id == "hub_dex":
		if looks_reached() > 0: out["looks"] = looks_reached()
		var met = T.RARE_LOOKS.filter( func(r): return int(rare_met.get(r, 0)) > 0).size()
		if met > 0: out["rare"] = met
	elif id == "rebirth":

		if can_rebirth(): out["life"] = rebirths + 1 if not rebirth_done() else T.REBIRTH_MOST + seeds_all
		for k in T.SEED_SHOP:
			if seed_ready(k): out["seed_" + k] = seed_n(k) + 1
	return out


func dot_on(id: String) -> bool:
	var seen_now: Dictionary = dot_seen.get(id, {})
	var why = dot_reasons(id)
	for k in why:
		if why[k] > seen_now.get(k, 0): return true
	return false


func dot_lit(id: String) -> bool:
	if id == "trophy": return dot_on("trophy") or dot_on("hub_dex")
	if id == "goals": return dot_on("goals") or dot_on("dex")
	if id == "book_goals": return dot_on(book_dot(book_hub(), false))
	if id == "book_dex": return dot_on(book_dot(book_hub(), true))
	return dot_on(id)



func red_dots() -> Array:
	var out = []
	var ids = []
	if hub_shown(): ids = ["games", "boost", "trophy", "rebirth"]
	elif games_shown(): ids = ["shop", "goals", "page_0"]
	elif title and not settings_open and book_open(): ids = ["book_goals", "book_dex"]
	for id in ids:
		if dot_lit(id) and button_rect(id).has_area(): out.append(id)
	return out


func dot_spot(id: String) -> Vector2:
	var r = button_rect(id)
	if id.begins_with("page_") and r.get_center().x < col_x() + T.COLUMN_W * 0.5: return r.position + Vector2(14.0, 12.0)
	return r.position + Vector2(r.size.x - 14.0, 12.0)


func _see_dot(id: String) -> void :
	var why = dot_reasons(id)
	var seen_now: Dictionary = dot_seen.get(id, {})
	var fresh = false
	for k in why:
		if why[k] > seen_now.get(k, 0):
			seen_now[k] = why[k]
			fresh = true
	if not fresh: return
	dot_seen[id] = seen_now
	_save_progress()


func _see_dots() -> void :
	if not title or settings_open: return
	if games_shown():
		_see_dot("games")
		if game_page == 0: _see_dot("page_0")
	if boost_open: _see_dot("boost")
	if trophy_open: _see_dot("trophy")
	if dex_open: _see_dot("hub_dex" if dex_hub else "dex")
	if rebirth_open: _see_dot("rebirth")
	if shop_open: _see_dot("shop")
	if goals_open: _see_dot("goals")





func book_hub() -> bool:
	return trophy_open or (dex_open and dex_hub)

func book_open() -> bool:
	return trophy_open or goals_open or dex_open


func book_dot(hub: bool, dex_side: bool) -> String:
	if hub: return "hub_dex" if dex_side else "trophy"
	return "dex" if dex_side else "goals"


func _open_book(hub: bool) -> void :
	_show_book(hub, dot_on(book_dot(hub, true)) and not dot_on(book_dot(hub, false)))


func _show_book(hub: bool, dex_side: bool) -> void :
	if book_open() and book_hub() == hub and dex_open == dex_side: return
	if hub: trophy_open = not dex_side
	else: goals_open = not dex_side
	dex_open = dex_side
	dex_hub = hub and dex_side
	dex_pick = -1
	dex_augs = false
	dex_tier = "common"
	if dex_hub: dex_page = hub_dex_new_page()
	else: dex_pics = {}


func hub_dex_new_page() -> String:
	var why = dot_reasons("hub_dex")
	var seen_now: Dictionary = dot_seen.get("hub_dex", {})
	if why.get("looks", 0) <= seen_now.get("looks", 0) and why.get("rare", 0) > seen_now.get("rare", 0): return "rare"
	return "looks"


func book_buttons() -> Array:
	return [{"id": "book_goals", "rect": book_tab(0), "frame": "button" if dex_open else "button_primary"}, 
		{"id": "book_dex", "rect": book_tab(1), "frame": "button_primary" if dex_open else "button"}]

func book_texts() -> Array:
	var out = []
	for i in range(2):
		out.append({"rect": book_tab(i).grow_individual(-12.0, -8.0, -12.0, -14.0), "text": [L("업적"), L("도감")][i], "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out





const NUDGE_AT: = [60.0, 240.0, 540.0]
const NUDGE_TIME: = 0.9

func _nudge_step(delta: float) -> void :
	if nudge_age >= 0.0:
		nudge_age += delta
		if nudge_age >= NUDGE_TIME: nudge_age = -1.0
	if not title or launch or jar != null or tower != null or dig != null or cling != null or games_open: return
	var before = nudge_time
	nudge_time += delta
	for at in NUDGE_AT:
		if before < at and nudge_time >= at and not dot_reasons("games").is_empty(): nudge_due = true
	if nudge_due and hub_shown() and button_rect("games").has_area():
		nudge_due = false
		nudge_age = 0.0


func nudge_turn() -> float:
	var k = clampf(nudge_age / NUDGE_TIME, 0.0, 1.0)
	return 0.14 * sin(k * TAU * 3.0) * (1.0 - k)

func nudge_size() -> float:
	return 1.0 + 0.08 * sin(clampf(nudge_age / NUDGE_TIME, 0.0, 1.0) * PI)




const GAMES_TIP_AT: = 3.0
const GAMES_TIP_POP: = 0.45
const GAMES_TIP_DIM: = 0.22
const GAMES_TIP_FONT: = 28
const SHINE_GOLD = Color("ffd75e")

func games_tip_text() -> String:
	return L("여기서 미니게임 %d개를 할 수 있어요") % GAME_TABS.size()


func games_tip_wanted() -> bool:
	if not games_tip_on or games_tipped: return false
	for i in range(5):
		if not game_new(i): return false
	return true

func _games_tip_step(delta: float) -> void :
	if games_tip_wanted() and hub_shown() and not launch_busy() and button_rect("games").has_area(): games_tip_age += delta
	else: games_tip_age = 0.0

func games_tip_shown() -> bool:
	return games_tip_age >= GAMES_TIP_AT and games_tip_wanted() and hub_shown() and not launch_busy() and button_rect("games").has_area()


func games_tip_rect() -> Rect2:
	var wide = minf(JUA.get_string_size(games_tip_text(), LEFT, -1, GAMES_TIP_FONT).x + 56.0, T.COLUMN_W - 40.0)
	var y = button_rect("crew").position.y - 36.0 - 76.0
	return Rect2(col_x() + T.COLUMN_W - 20.0 - wide, y, wide, 76.0)

func games_tip_arrow_x() -> float:
	return button_rect("games").end.x - 44.0


func games_tip_scale() -> float:
	var k = clampf((games_tip_age - GAMES_TIP_AT) / GAMES_TIP_POP, 0.0, 1.0)
	var c = 1.9
	return maxf(0.001, 1.0 + (c + 1.0) * pow(k - 1.0, 3.0) + c * pow(k - 1.0, 2.0))

func games_tip_bob() -> float:
	return 4.0 * sin((games_tip_age - GAMES_TIP_AT) * 3.0)

func games_tip_texts() -> Array:
	var r = games_tip_rect()
	return [{"rect": r.grow_individual(-24.0, -14.0, -24.0, -14.0), "text": games_tip_text(), "font": JUA, 
		"size": fit_size(JUA, games_tip_text(), GAMES_TIP_FONT, r.size.x - 48.0), "color": INK, "align": CENTER}]

func _draw_games_tip() -> void :
	var g = button_rect("games")
	var t = games_tip_age - GAMES_TIP_AT
	var fade = clampf(t / 0.3, 0.0, 1.0)
	_base(win_base)

	if not games_tip_dim_off:
		var hole = g.grow(12.0)
		var size = view()
		var far = Rect2( - size.x, - size.y, size.x * 3.0, size.y * 3.0)
		var dim = Color(0.0, 0.0, 0.0, GAMES_TIP_DIM * fade)
		draw_rect(Rect2(far.position, Vector2(far.size.x, hole.position.y - far.position.y)), dim)
		draw_rect(Rect2(far.position.x, hole.end.y, far.size.x, far.end.y - hole.end.y), dim)
		draw_rect(Rect2(far.position.x, hole.position.y, hole.position.x - far.position.x, hole.size.y), dim)
		draw_rect(Rect2(hole.end.x, hole.position.y, far.end.x - hole.end.x, hole.size.y), dim)

	_press_base(g.get_center())
	var shine = 0.55 + 0.45 * sin(t * 5.0)
	games_tip_box.border_color = Color(SHINE_GOLD, 0.35 * shine * fade)
	games_tip_box.set_border_width_all(12)
	draw_style_box(games_tip_box, g.grow(10.0))
	games_tip_box.border_color = Color(SHINE_GOLD, (0.6 + 0.4 * shine) * fade)
	games_tip_box.set_border_width_all(5)
	draw_style_box(games_tip_box, g.grow(5.0))
	_base(win_base)

	var r = games_tip_rect()
	var s = games_tip_scale()
	var bob = games_tip_bob()
	var ax = games_tip_arrow_x()
	var wag = 8.0 * absf(sin(t * 5.5))
	var head_y = g.position.y - 4.0 - wag
	var from_y = r.end.y + bob + 6.0
	if s >= 0.99:
		draw_line(Vector2(ax, from_y), Vector2(ax, head_y - 22.0), Color(PAPER, fade), 17.0)
		draw_line(Vector2(ax, from_y), Vector2(ax, head_y - 22.0), Color(GOLD, fade), 9.0)
		var head = PackedVector2Array([Vector2(ax - 22.0, head_y - 26.0), Vector2(ax + 22.0, head_y - 26.0), Vector2(ax, head_y)])
		var rim = PackedVector2Array([Vector2(ax - 29.0, head_y - 30.0), Vector2(ax + 29.0, head_y - 30.0), Vector2(ax, head_y + 7.0)])
		draw_colored_polygon(rim, Color(PAPER, fade))
		draw_colored_polygon(head, Color(GOLD, fade))

	var pivot = Vector2(ax, r.end.y + bob)
	_base(win_base * Transform2D(0.0, Vector2(s, s), 0.0, pivot * (1.0 - s)) * Transform2D(0.0, Vector2(0.0, bob)))
	var tail = clampf(ax, r.position.x + 30.0, r.end.x - 30.0)
	draw_colored_polygon(PackedVector2Array([Vector2(tail - 16.0, r.end.y - 4.0), Vector2(tail + 16.0, r.end.y - 4.0), Vector2(tail, r.end.y + 16.0)]), GOLD)
	boxes.pill.bg_color = PAPER
	boxes.pill.border_color = GOLD
	draw_style_box(boxes.pill, r)
	draw_colored_polygon(PackedVector2Array([Vector2(tail - 11.0, r.end.y - 6.0), Vector2(tail + 11.0, r.end.y - 6.0), Vector2(tail, r.end.y + 8.0)]), PAPER)
	for d in games_tip_texts(): _draw_text(d)
	_base(win_base)



const GAME_LOGO_UP: = 58.0

func game_logo_rect(line: int) -> Rect2:
	var y = maxf(preview_pic_rect().position.y - GAME_LOGO_UP, game_back_rect().end.y + 6.0)
	if line == 0: return Rect2(col_x() + 104.0, y, T.COLUMN_W - 208.0, 84.0)
	return Rect2(col_x() + 60.0, y + 84.0, T.COLUMN_W - 120.0, 154.0)



func game_back_rect() -> Rect2:
	return Rect2(col_x() + T.COLUMN_W - 100.0, T.HUD_TOP + 8.0, 64.0, 64.0)

func game_info_button_rect() -> Rect2:
	var close = game_back_rect()
	return Rect2(close.position.x - 76.0, close.position.y, 64.0, 64.0)

func game_rank_rect() -> Rect2:
	return Rect2(col_x() + 36.0, T.HUD_TOP + 8.0, 140.0, 64.0)



const GAME_GO_UP: = 226.0
func game_go_rect() -> Rect2:
	return Rect2(col_x() + 180.0, view().y - GAME_GO_UP, 360.0, 104.0)

func game_card_rect() -> Rect2:
	var top = game_go_rect().position.y - game_card_up()
	return Rect2(col_x() + 24.0, top, T.COLUMN_W - 48.0, view().y - 64.0 - top)


const GAME_CARD_UP: = 76.0
const GAME_TOOLS_UP: = 100.0

func game_card_up() -> float:
	return GAME_CARD_UP + GAME_TOOLS_UP * game_tools_k()




func game_scene_rect() -> Rect2:
	var top = game_back_rect().end.y + 10.0
	return Rect2(col_x() + 10.0, top, T.COLUMN_W - 20.0, game_go_rect().position.y - GAME_CARD_UP - 14.0 - top)


func game_arrow_rect(dir: int) -> Rect2:
	var cx = col_x() + (40.0 if dir < 0 else T.COLUMN_W - 40.0)
	var cy = preview_pic_rect().get_center().y
	return Rect2(cx - 38.0, cy - 60.0, 76.0, 120.0)



const PREVIEW_CARD_K: = 0.78
const PREVIEW_CARD_H: = Vector2(600.0, 680.0)

const PREVIEW_SIDE: = 0.9

const PASS_BAND_ROOM: = 54.0



func preview_pic_rect() -> Rect2:
	var s = game_scene_rect()
	var h = minf(s.size.y, clampf(s.size.y * PREVIEW_CARD_K, PREVIEW_CARD_H.x, PREVIEW_CARD_H.y))
	var w = h * 720.0 / 1280.0

	var room = game_go_rect().position.y - GAME_CARD_UP - GAME_TOOLS_UP - 12.0 - PASS_BAND_ROOM - s.position.y
	return Rect2(s.get_center().x - w * 0.5, s.position.y + maxf(0.0, (room - h) * 0.5), w, h)


func preview_side_rect(dir: int) -> Rect2:
	var pic = preview_pic_rect()
	var size = pic.size * PREVIEW_SIDE
	var x = col_x() + 10.0 if dir < 0 else col_x() + T.COLUMN_W - 10.0 - size.x
	return Rect2(x, pic.get_center().y - size.y * 0.5, size.x, size.y)


func preview_side_seen(dir: int) -> Rect2:
	var r = preview_side_rect(dir)
	var pic = preview_pic_rect()
	if dir < 0: return Rect2(r.position.x, r.position.y, pic.position.x - r.position.x, r.size.y)
	return Rect2(pic.end.x, r.position.y, r.end.x - pic.end.x, r.size.y)


func game_how_rect() -> Rect2:
	var c = game_card_rect()
	return Rect2(c.position.x + 20.0, c.position.y + 14.0, c.size.x - 40.0, 36.0)



const GAME_TOOLS = ["shop", "goals"]
const GAME_TOOL_NAMES = ["강화", "업적"]

func game_tool_rect(i: int) -> Rect2:
	var c = game_card_rect()
	return Rect2(c.get_center().x - 175.0 + i * 180.0, game_go_rect().position.y - 112.0 + GAME_TOOLS_SINK * (1.0 - game_tools_k()), 170.0, 74.0)


const GAME_TOOLS_SINK: = 34.0


func game_tool_buttons() -> Array:
	var k = game_tools_k()
	var out = [{"id": "spicy_down", "rect": game_spicy_rect(-1), "frame": "button"}, {"id": "spicy_up", "rect": game_spicy_rect(1), "frame": "button"}]
	for i in range(GAME_TOOLS.size()): out.append({"id": GAME_TOOLS[i], "rect": game_tool_rect(i), "frame": "button"})
	if k < 1.0:
		for b in out: b["alpha"] = k
	return out


func game_ghost_buttons() -> Array:
	if game_page == 0 or game_tools_k() <= 0.01: return []
	return game_tool_buttons()

func game_spicy_rect(dir: int) -> Rect2:
	var go = game_go_rect()
	return Rect2(go.position.x - 110.0 if dir < 0 else go.end.x + 14.0, go.position.y + 5.0, 96.0, 96.0)


func game_buttons() -> Array:
	var out = []

	for dir in [-1, 1]:
		out.append({"id": "page_%d" % posmod(game_page + dir, GAME_TABS.size()), "rect": preview_side_seen(dir), "frame": ""})
	out.append({"id": "page_prev", "rect": game_arrow_rect(-1), "frame": ""})
	out.append({"id": "page_next", "rect": game_arrow_rect(1), "frame": ""})
	out.append({"id": "game_info", "rect": game_info_button_rect(), "frame": "button"})

	out.append({"id": "pass_open", "rect": pass_band_rect(), "frame": ""})
	var go_button = {"id": GAME_STARTS[game_page], "rect": game_go_rect(), "frame": "button_primary"}
	if game_page == 0: go_button["tint"] = spicy_tint(spicy_pick)
	out.append(go_button)
	if game_page == 0: out.append_array(game_tool_buttons())

	if cling_from_shown(): out.append_array([{"id": "cfrom_down", "rect": game_spicy_rect(-1), "frame": "button"}, {"id": "cfrom_up", "rect": game_spicy_rect(1), "frame": "button"}])
	out.append({"id": "games_close", "rect": game_back_rect(), "frame": "button"})

	if rank.enabled() and game_page < RANK_GAMES.size(): out.append({"id": "rank_game", "rect": game_rank_rect(), "frame": "button"})
	return out


func games_shown() -> bool:
	return games_open and title and not settings_open and not shop_open and not dex_open and not goals_open and rank_board == "" and gazua == null

func game_info_shown() -> bool:
	return game_info_open and games_shown()

func _set_game_info(on: bool) -> void :
	game_info_open = on
	_drop_drags()
	screen_guard = maxf(screen_guard, 0.2)

func game_info_rect() -> Rect2:
	var h = 572.0 + (36.0 if picnics > 0 else 0.0) + (44.0 if game_page == 0 and spicy_pick != 0 else 0.0)
	return Rect2(col_x() + 40.0, (view().y - h) * 0.5, T.COLUMN_W - 80.0, h)

func game_info_close_rect() -> Rect2:
	var r = game_info_rect()
	return Rect2(r.get_center().x - 140.0, r.end.y - 108.0, 280.0, 80.0)


func game_reward_rect() -> Rect2:
	var r = game_info_rect()
	return Rect2(r.position.x + 28.0, r.position.y + 148.0, r.size.x - 56.0, 144.0)


func game_how(i: int) -> String:
	if i == 0: return L("떨어지는 루뺘를 눌러 밭의 고구마를 지켜요")
	if i == 1: return L("같은 루뺘끼리 닿으면 한 단계 큰 루뺘로")
	if i == 3: return L("눌러서 방향을 바꾸며 바위를 피해 내려가요")
	if i == 4: return L("눌러서 루뺘를 던져 도는 고구마에 붙여요")
	if i == GAZUA_PAGE: return L("판마다 걸고 로켓이 오르면 늘어요 · 다 잃을 수도 있어요")
	if i == 6: return L("구멍에서 솟는 루뺘를 눌러요 · 금빛은 +50 · 검은 루뺘은 -30")
	return L("흔들리는 루뺘를 눌러 떨어뜨려 쌓아요")




func game_reward(i: int) -> Array:
	if i == 0:
		return [L("5분 버티면 고구마 +%s") % big_text(catch_clear_food()), 
			L("무한 모드 1분마다 고구마 +%s · 클리어 별의 소리 +%s") % [big_text(endless_minute_food()), comma(int(roundf(T.CLEAR_SHARDS * spicy_shards())))]]
	if i == 1:
		return [L("%d점마다 고구마 +%s") % [T.JAR_UNIT_POINTS, big_text(unit_value(1, T.MINI_FOOD_CUT))], L("왕 · 바구니 하나 +%s · 고비마다 덤") % big_text(unit_value(T.JAR_KING_UNITS, T.MINI_FOOD_CUT))]
	if i == 3: return [L("%d점마다 고구마 +%s · 1분에 %d번까지") % [T.DIG_UNIT_POINTS, big_text(unit_value(1, T.MINI_FOOD_CUT)), int(T.DIG_UNIT_RATE)], 
		L("%dm 부터 왕의 방 +%s · 레어 루뺘 +%s") % [T.DIG_ROOMS[0], big_text(unit_value(T.DIG_ROOM_UNITS, T.MINI_FOOD_CUT)), big_text(unit_value(T.DIG_RARE_UNITS, T.MINI_FOOD_CUT))]]
	if i == GAZUA_PAGE: return [L("종목에 걸면 다음 발사 %% 만큼 늘거나 줄어요 · %d초마다") % (Gazua.ROUND_MS / 1000), 
		L("−100%% 면 건 것이 다 사라져요 · 랑쨔코인은 한 판에 최고 +%s%%") % comma(int(roundf((Gazua.mult(3, Gazua.TOP) - 1.0) * 100.0)))]
	if i == 4: return [L("%d점마다 고구마 +%s · 1분에 %d번까지") % [T.CLING_UNIT_POINTS, big_text(unit_value(1, T.CLING_FOOD_CUT)), int(T.CLING_UNIT_RATE)], 
		L("%d단계마다 왕 고구마 +%s · 레어 루뺘 +%s") % [T.CLING_KING_EVERY, big_text(unit_value(T.CLING_KING_UNITS, T.CLING_FOOD_CUT)), big_text(unit_value(T.CLING_RARE_UNITS, T.CLING_FOOD_CUT))]]
	if i == 6: return [L("40점마다 고구마 +%s · 금빛 루뺘 +50점") % big_text(unit_value(1, T.MINI_FOOD_CUT)), 
		L("연속으로 잡으면 점수가 올라가요 · 검은 루뺘은 피하세요")]
	return [L("%d층마다 고구마 +%s · %d층 쌓으면 +%s") % [T.TOWER_FLOOR_EVERY, big_text(unit_value(1, T.MINI_FOOD_CUT)), T.TOWER_GOAL, big_text(unit_value(T.TOWER_GOAL_UNITS, T.MINI_FOOD_CUT))], 
		L("그 뒤 왕을 얹을 때마다 +%s") % big_text(unit_value(T.TOWER_EXTRA_UNITS, T.MINI_FOOD_CUT))]


func game_picnic_text() -> String:
	if picnics <= 0: return ""
	var word = L("소풍 ×%s · 위 고구마 보상에 적용") % num_text(power_value("game"))
	return word if picnics == 1 else L("%s · %d번 남음") % [word, picnics]

func game_picnic_rect() -> Rect2:
	var r = game_reward_rect()
	return Rect2(r.position.x, r.end.y + 12.0, r.size.x, 36.0)


func game_record(i: int) -> String:
	if i == 0: return L("첫 판을 시작해요") if best_candy <= 0 and best_time <= 0.0 else L("최고 별사탕 %s · 가장 오래 %s") % [comma(best_candy), clock_text(best_time)]
	if i == 1: return L("처음 해 봐요") if jar_best <= 0 else L("최고 점수 %s · 만든 왕 %s마리") % [comma(jar_best), comma(jar_kings)]
	if i == 3: return L("처음 해 봐요") if dig_best <= 0 else L("최고 점수 %s · 가장 깊이 %sm") % [comma(dig_best), comma(dig_deep)]
	if i == 4: return L("처음 해 봐요") if cling_best <= 0 else L("최고 점수 %s · 가장 높이 %s단계") % [comma(cling_best), comma(cling_top)]
	if i == 6: return L("처음 해 봐요") if whack_best <= 0 else L("최고 점수 %s · 금빛 %s마리") % [comma(whack_best), comma(whack_gold)]
	if i == GAZUA_PAGE:
		if gazua_profit == 0.0: return L("처음 해 봐요") if gazua_staked() <= 0.0 else L("첫 판을 기다려요")
		return L("지금까지 번 고구마 %s%s") % ["" if gazua_profit >= 0.0 else "-", big_text(absf(gazua_profit))]
	return L("처음 해 봐요") if tower_best <= 0 else L("최고 %s층") % comma(tower_best)


func _open_games() -> void :
	games_open = true
	if not games_tipped:
		games_tipped = true
		_save_progress()
	game_info_open = false
	page_swipes.clear()
	_page_rest()



func _show_game(i: int, dir: float) -> void :
	i = posmod(i, GAME_TABS.size())
	if i == game_page: return
	game_info_open = false
	game_page = i
	page_shift = clampf(page_shift + dir, - PAGE_FAR, PAGE_FAR)
	page_swipes.clear()
	_page_let_go(false)
	_save_options()



func game_texts() -> Array:
	var out = []
	var hr2 = game_how_rect()
	for g in range(GAME_TABS.size()):
		var a = game_word_alpha(g)
		if a <= 0.0: continue

		var logo: Array = GAME_LOGO[g]
		var slide = Vector2(_game_card_dx(g), 0.0)
		var l0 = game_logo_rect(0)
		var l1 = game_logo_rect(1)
		var pop = page_title_pop() if g == game_page else 1.0
		out.append({"rect": Rect2(l0.position + slide, l0.size), "text": logo[0], "font": logo_font, "size": 76, "color": INK, "align": CENTER, "outline": 15, "edge": PAPER, 
			"wave": 0, "alpha": a, "pop": pop})
		out.append({"rect": Rect2(l1.position + slide, l1.size), "text": logo[1], "font": logo_font, "size": 144, "color": LOGO_PINK, "align": CENTER, "outline": 19, 
			"edge": PAPER, "wave": logo[0].length(), "alpha": a, "pop": pop})

		var how = game_how(g)
		out.append({"rect": hr2, "text": how, "font": BODY, "size": fit_size(BODY, how, GAME_HOW_SIZE, hr2.size.x - 2.0 * GAME_HOW_EDGE), "color": INK, "align": CENTER, 
			"outline": GAME_HOW_EDGE, "edge": PAPER, "alpha": a})
	out.append({"rect": game_info_button_rect().grow_individual(-8.0, -4.0, -8.0, -8.0), "text": "?", "font": JUA, "size": 38, "color": INK, "align": CENTER})
	out.append_array(pass_band_texts())
	var go = game_go_rect()
	var k = game_tools_k()
	if k > 0.01:

		for n in range(GAME_TOOLS.size()):
			out.append({"rect": game_tool_rect(n).grow_individual(-12.0, -8.0, -12.0, -12.0), "text": L(GAME_TOOL_NAMES[n]), "font": JUA, "size": 32, "color": INK, 
				"align": CENTER, "alpha": k})
		out.append({"rect": Rect2(go.position.x + 24.0, go.position.y + 60.0, go.size.x - 48.0, 30.0), "text": spicy_name(spicy_pick), "font": BODY, "size": 22, 
			"color": Color(INK, 0.85), "align": CENTER, "alpha": k})
		var st = spicy_tip_rect()
		var tip_line = spicy_reward_line()
		out.append({"rect": st.grow_individual(-16.0, -2.0, -16.0, -4.0), "text": tip_line, "font": BODY, "size": fit_size(BODY, tip_line, 20, st.size.x - 32.0), 
			"color": INK, "align": CENTER, "alpha": k})

	if cling_from_shown():
		k = 1.0
		var from_word = CLING_QUICK_TEXT % comma(cling_quick_score()) if cling_start_stage() == CLING_QUICK_FROM else CLING_FROM_TEXT % comma(cling_start_stage())
		out.append({"rect": Rect2(go.position.x + 24.0, go.position.y + 60.0, go.size.x - 48.0, 30.0), "text": from_word, "font": BODY, 
			"size": fit_size(BODY, from_word, 22, go.size.x - 48.0), "color": Color(INK, 0.85), "align": CENTER})

	var word = go.grow_individual(-24.0, -10.0, -24.0, -16.0)
	var word_catch = Rect2(go.position.x + 24.0, go.position.y + 6.0, go.size.x - 48.0, 54.0)
	out.append({"rect": Rect2(word.position.lerp(word_catch.position, k), word.size.lerp(word_catch.size, k)), "text": L("들어가기") if game_page == GAZUA_PAGE else L("시작"), 
		"font": JUA, "size": int(round(lerpf(48.0, 42.0, k))), "color": INK, "align": CENTER})

	if rank.enabled() and game_page < RANK_GAMES.size():
		out.append({"rect": game_rank_rect().grow_individual(-14.0, -6.0, -14.0, -10.0), "text": L("랭킹"), "font": JUA, "size": 32, "color": INK, "align": CENTER})
	return out


const GAME_HOW_SIZE: = 28
const GAME_HOW_EDGE: = 10


func _game_card_dx(g: int) -> float:
	var near = 9.0
	for k in range(-2, 3):
		if posmod(game_page + k, GAME_TABS.size()) == g and absf(k + page_shift) < absf(near): near = k + page_shift
	return preview_slot_rect(near).get_center().x - preview_pic_rect().get_center().x


func game_info_texts() -> Array:
	var r = game_info_rect()
	var out = []
	var x = r.position.x + 28.0
	var w = r.size.x - 56.0
	out.append({"rect": Rect2(x, r.position.y + 28.0, w, 56.0), "text": L("%s · 보상과 기록") % L(GAME_TABS[game_page]), "font": JUA, "size": 40, 
		"color": INK, "align": CENTER})
	var how = game_how(game_page)
	out.append({"rect": Rect2(x, r.position.y + 94.0, w, 36.0), "text": how, "font": BODY, "size": fit_size(BODY, how, 24, w), "color": INK, "align": CENTER})
	var box = game_reward_rect()
	var pay = game_reward(game_page)
	var heading = L("보상 · %s") % spicy_name(spicy_pick) if game_page == 0 else L("보상")
	out.append({"rect": Rect2(box.position.x + 16.0, box.position.y + 12.0, box.size.x - 32.0, 30.0), "text": heading, 
		"font": BODY, "size": 24, "color": INK, "align": CENTER})
	var l1 = Rect2(box.position.x + 16.0, box.position.y + 48.0, box.size.x - 32.0, 42.0)
	var l2 = Rect2(box.position.x + 16.0, box.position.y + 94.0, box.size.x - 32.0, 34.0)
	out.append({"rect": l1, "text": pay[0], "font": JUA, "size": fit_size(JUA, pay[0], 32, l1.size.x), "color": GOLD.darkened(0.35), "align": CENTER})
	out.append({"rect": l2, "text": pay[1], "font": BODY, "size": fit_size(BODY, pay[1], 22, l2.size.x), "color": INK, "align": CENTER})
	var picnic = game_picnic_text()
	if picnic != "":
		var pr = game_picnic_rect().grow_individual(-12.0, -2.0, -12.0, -2.0)
		out.append({"rect": pr, "text": picnic, "font": BODY, "size": fit_size(BODY, picnic, 22, pr.size.x), "color": INK, "align": CENTER})
	var record_y = r.position.y + (360.0 if picnics > 0 else 324.0)
	out.append({"rect": Rect2(x, record_y, w, 36.0), "text": L("기록"), "font": JUA, "size": 28, "color": INK, "align": CENTER})
	var lines = [game_record(game_page), pass_info_line()]
	for i in range(lines.size()):
		out.append({"rect": Rect2(x, record_y + 42.0 + i * 40.0, w, 34.0), "text": lines[i], "font": BODY, 
			"size": fit_size(BODY, lines[i], 24, w), "color": INK if i == 0 else GOLD.darkened(0.3), "align": CENTER})
	if game_page == 0 and spicy_pick > 0:
		var detail = spicy_line()
		if spicy_pick > 0: detail += L(" · 별사탕 +%s%%") % num_text(spicy_candy())
		out.append({"rect": Rect2(x, record_y + 126.0, w, 34.0), "text": detail, "font": BODY, "size": fit_size(BODY, detail, 22, w), 
			"color": WARN.darkened(0.2), "align": CENTER})
	out.append({"rect": game_info_close_rect().grow_individual(-16.0, -8.0, -16.0, -12.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	for d in out: d["game_info"] = true
	return out


const GOAL_MONEY_W: = 150.0

func goal_money_size() -> int:
	return fit_size(JUA, comma(shards), 40, GOAL_MONEY_W, 0.6)



const GOAL_ROW: = 88.0
const GOAL_FOOT: = 128.0

func goal_rect() -> Rect2:
	return _book_panel(BOOK_H)

func goal_row(i: int) -> Rect2:
	var s = goal_rect()
	return Rect2(s.position.x + BOOK_PAD_L, s.position.y + BOOK_LIST_Y + i * GOAL_ROW - book_scroll, s.size.x - BOOK_PAD_L - BOOK_PAD_R, GOAL_ROW - FEAT_GAP)

func claim_rect(i: int) -> Rect2:
	return feat_claim(goal_row(i))


func goal_state(id: String) -> int:
	return 1 if goal_due(id) > 0 else 2 if goal_done(id) else 0



func tip_rect() -> Rect2:
	var y = gear_rect().end.y + TIP_DOWN
	var tags = boon_tags()
	if not tags.is_empty(): y = maxf(y, tags[-1].rect.end.y + 8.0)
	return Rect2(col_x() + 60.0, y, T.COLUMN_W - 120.0, 80.0)

func credits_rect() -> Rect2:

	var size = Vector2(620.0, 128.0 + CREDITS.size() * 72.0 + 156.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)


func settings_plan() -> Dictionary:
	var out = {"buzz": -1.0, "run": -1.0}
	var y = 336.0 + luck_room()

	out["fps"] = -1.0
	out["lang"] = -1.0
	if not on_board():

		out.lang = y
		y += 88.0
		out.fps = y
		y += 88.0
	if can_buzz:
		out.buzz = y
		y += 88.0


	var lines = run_lines() if on_board() else []
	out["list"] = -1.0
	if not lines.is_empty():
		out.list = y
		y += 40.0 + lines.size() * 30.0 + 16.0

	out["rank"] = -1.0
	if title and rank.enabled():
		out.rank = y
		y += 96.0
	out["credits"] = y
	y += 96.0

	out["wipe"] = -1.0
	out["backup"] = -1.0
	if title:


		var rec = "backup" if backup.enabled() else "wipe"
		if out.rank >= 0.0: out[rec] = out.rank
		else:
			out[rec] = y
			y += 96.0
	out["main"] = -1.0
	if on_board():
		out.run = y
		y += 104.0

		out.main = y
	out["close"] = y
	out["height"] = y + 84.0 + 44.0
	return out


func luck_room() -> float:
	return 44.0 if on_board() else 0.0


func fps_item_rect(i: int) -> Rect2:
	var s = settings_rect()
	return Rect2(s.position.x + 330.0, s.position.y + settings_plan().fps + 78.0 + i * 64.0, 210.0, 60.0)


func fps_list_rect() -> Rect2:
	return fps_item_rect(0).merge(fps_item_rect(T.FPS_CHOICES.size() - 1))

func settings_rect() -> Rect2:
	var size = Vector2(580.0, 400.0 if confirm != "" else settings_plan().height)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)


func lang_rect() -> Rect2:
	var size = Vector2(580.0, 176.0 + Lang.CODES.size() * 100.0 + 156.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)

func lang_buttons() -> Array:
	var r = lang_rect()
	var out = []
	for i in range(Lang.CODES.size()):
		var code: String = Lang.CODES[i]
		out.append({"id": "lang_set_" + code, "rect": Rect2(r.position.x + 90.0, r.position.y + 160.0 + i * 100.0, 400.0, 84.0), 
			"frame": "button_primary" if Lang.now == code else "button"})
	out.append({"id": "lang_ok", "rect": Rect2(r.position.x + 140.0, r.end.y - 136.0, 300.0, 88.0), "frame": "button_primary"})
	return out

func lang_texts() -> Array:
	var r = lang_rect()
	var head = L("언어 (Language)")
	var out = [{"rect": Rect2(r.position.x + 30.0, r.position.y + 44.0, r.size.x - 60.0, 64.0), "text": head, "font": JUA, 
		"size": fit_size(JUA, head, 46, r.size.x - 60.0), "color": INK, "align": CENTER}]
	for b in lang_buttons():
		var word: String = L("확인") if b.id == "lang_ok" else Lang.NAMES[b.id.trim_prefix("lang_set_")]
		out.append({"rect": b.rect.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": word, "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out


func set_lang(code: String) -> void :
	if not code in Lang.CODES: code = "ko"
	Lang.now = code
	queue_redraw()


func _ask_lang() -> void :
	lang_tip = false
	_open_settings(true)
	lang_open = true
	lang_first = true


func _lang_done() -> void :
	lang_open = false
	screen_guard = 0.3
	if lang_first:
		lang_first = false
		_open_settings(false)
	else: _save_options()




func slot_center() -> Vector2:
	return Vector2(col_x() + T.COLUMN_W * 0.5, (T.HUD_TOP + T.SAFE_LINE + ground_y()) * 0.5)


func banner_rect() -> Rect2:
	var rows = banner.get("rows", []).size()
	var h = 76.0 + rows * 86.0 + 8.0
	if rows == 0: h = 84.0 if banner.get("title", "") == "" or banner.get("line", "") == "" else 128.0
	h += banner_lift()
	return Rect2(col_x() + 60.0, slot_center().y - h * 0.5, T.COLUMN_W - 120.0, h)


func banner_lift() -> float:
	return 38.0 if banner.has("bonus") else 0.0


func banner_shown() -> bool:
	return not banner.is_empty() and on_board() and offer.is_empty() and not settings_open and not market_open and clear_age() < 0.0


func banner_alpha() -> float:
	if banner.is_empty(): return 0.0
	return clampf(minf(banner.get("fresh", banner.age) / 0.2, (banner_time(banner) - banner.age) / 0.4), 0.0, 1.0)


func fever_bar() -> Rect2:
	return Rect2(col_x() + 300.0, T.HUD_TOP + 92.0, 120.0, 5.0)


func king_bar() -> Rect2:
	return Rect2(col_x() + 186.0, T.HUD_TOP + 113.0, 370.0, 18.0)


func sliders() -> Array:
	var p = settings_rect()
	var values = {"music": sound.music_volume, "sfx": sound.sfx_volume}
	var out = []
	if confirm != "" or rank_setup or rank_naming or backup_open or lang_open: return out
	for id in SLIDER_NAMES:
		var track = Rect2(p.position.x + 190.0, p.position.y + 168.0 + luck_room() + out.size() * 100.0, 250.0, 20.0)
		out.append({"id": id, "track": track, "touch": track.grow_individual(24.0, 30.0, 24.0, 30.0), "value": values[id]})
	return out




func texts() -> Array:
	return _grown(shown_words(_texts_now()))


func shown_words(words: Array) -> Array:
	if Lang.now == "ko": return words
	var out = []
	for d in words:
		var t = Lang.shown(d.text) if d.text is String else d.text
		if t != d.text:
			d = d.duplicate()
			d.text = t
		out.append(d)
	return out



func _grown(words: Array) -> Array:
	if T.TEXT_GROW <= 1.0: return words
	var sizes = []
	var olds = []
	var news = []
	for d in words:
		var s = shown_size(d)
		sizes.append(s)
		olds.append(_ink_rect(d, d.size))
		news.append(olds[-1] if s == d.size else _ink_rect(d, s))
	for i in range(words.size()):
		if sizes[i] == words[i].size: continue
		for j in range(words.size()):
			if i == j or not news[i].intersects(news[j]) or olds[i].intersects(olds[j]): continue
			sizes[i] = words[i].size
			news[i] = olds[i]
			if sizes[j] != words[j].size:
				sizes[j] = words[j].size
				news[j] = olds[j]
			break
	var out = []
	for i in range(words.size()):
		var d: Dictionary = words[i]
		if sizes[i] != d.size or not d.has("keep") and shown_size(d) != d.size:
			d = d.duplicate()
			d.size = sizes[i]
			d.keep = true
		out.append(d)
	return out


func _ink_rect(d: Dictionary, size: int) -> Rect2:
	var wide = d.font.get_string_size(d.text, LEFT, -1, size)
	var rect: Rect2 = d.rect
	var x = rect.position.x
	if d.align == CENTER: x += (rect.size.x - wide.x) * 0.5
	elif d.align == RIGHT: x += rect.size.x - wide.x
	return Rect2(x, rect.get_center().y - wide.y * 0.5, wide.x, wide.y)

func _texts_now() -> Array:
	if rank_naming: return name_texts()
	if settings_open and lang_open: return lang_texts()

	if rank_over_game(): return rank_texts()

	if mini_paused(): return mini_pause_texts()
	var cx = col_x()
	var top = T.HUD_TOP
	var out = []
	if jar_on() and not settings_open: out.append_array(jar_texts())
	elif tower_on() and not settings_open: out.append_array(tower_texts())
	elif dig_on() and not settings_open: out.append_array(dig_texts())
	elif cling_on() and not settings_open: out.append_array(cling_texts())
	elif whack_on() and not settings_open: pass

	elif rank_shown(): out.append_array(rank_texts())
	elif rank_ask_shown(): out.append_array(rank_ask_texts())
	elif pass_shown(): out.append_array(pass_texts())

	elif gazua_on(): pass
	elif games_shown():
		out.append_array(game_texts())
		if game_info_shown(): out.append_array(game_info_texts())
	elif crew_open and title and not settings_open: out.append_array(crew_texts())
	elif boost_open and title and not settings_open: out.append_array(boost_texts())
	elif trophy_open and title and not settings_open: out.append_array(trophy_texts())
	elif rebirth_open and title and not settings_open: out.append_array(rebirth_texts())
	elif mini_resume_shown(): out.append_array(mini_resume_texts())
	elif attend_shown(): out.append_array(attend_texts())
	elif artist_shown(): out.append_array(artist_texts())
	elif code_tip_shown(): out.append_array(code_tip_texts())
	elif launch_shown(): out.append_array(launch_texts())
	elif launch: pass
	elif title and not hub_ad_view.is_empty() and not settings_open: out.append_array(ad_view_texts(hub_ad_view, hub_ad_line()))
	elif title and not settings_open and not shop_open and not dex_open and not goals_open:

		out.append({"rect": food_rect(), "text": big_text(food), "font": JUA, "size": 58, "color": INK, "align": CENTER, "outline": 10, "edge": PAPER, "pop": food_scale()})
		out.append({"rect": rate_rect(), "text": L("초당 +%s") % rate_text(work_rate()), "font": BODY, "size": 26, "color": Color(INK, 0.8), "align": CENTER, 
			"outline": 7, "edge": PAPER})

		if hub_record_rect().has_area():
			var rec = hub_record_word()
			out.append({"rect": hub_record_rect(), "text": rec, "font": BODY, "size": fit_size(BODY, rec, HUB_RECORD_FONT, hub_record_rect().size.x), "color": GOLD.darkened(0.3), 
				"align": CENTER, "outline": 6, "edge": PAPER})

		var hot = hub_fever_left > 0.0
		if hot:
			out.append({"rect": hub_fever_word_rect(), "text": hub_fever_word(), "font": JUA, "size": HUB_FEVER_FONT, 
				"color": FEVER_INK, "align": LEFT, "outline": 0, "edge": PAPER, 
				"pop": 1.0 + 0.08 * (0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * 9.0))})

		if hot and hub_fever_age < HUB_FEVER_CRY + 0.3:
			var cry = hub_fever_cry_look(hub_fever_age)
			var sub = hub_fever_cry_look(hub_fever_age - 0.12)
			out.append({"rect": hub_fever_cry_rect(), "text": L("피버 타임!"), "font": JUA, "size": HUB_FEVER_CRY_FONT, "color": Color(FEVER_CRY, cry[1]), 
				"align": CENTER, "outline": 16, "edge": Color(FEVER_INK, cry[1]), "pop": cry[0]})
			if sub[1] > 0.0:
				out.append({"rect": hub_fever_sub_rect(), "text": L("고구마 ×%s") % num_text(hub_fever_mult()), "font": JUA, "size": HUB_FEVER_SUB_FONT, 
					"color": Color(FEVER_INK, sub[1]), "align": CENTER, "outline": 8, "edge": Color(PAPER, sub[1]), "pop": sub[0]})
		out.append({"rect": lv_rect().grow_individual(-14.0, -2.0, -14.0, -4.0), "text": "Lv.%s" % comma(lv), "font": JUA, "size": 30, "color": INK, "align": CENTER, "pop": lv_scale()})

		for tag in boon_tags():
			out.append({"rect": tag.rect.grow_individual( - BOON_PAD + 4.0, -2.0, - BOON_PAD + 4.0, -4.0), "text": tag.text, "font": BODY, "size": BOON_FONT, 
				"color": INK, "align": CENTER})

		for id in ["feed", "crew"]:
			var b = button_rect(id)
			out.append({"rect": Rect2(b.position.x + 16.0, b.position.y + 12.0 * HUB_K, b.size.x - 32.0, 52.0 * HUB_K), "text": L("고구마 주기") if id == "feed" else L("도와줘 루뺘"), 
				"font": JUA, "size": HUB_ACT_FONT, "color": INK, "align": CENTER})
			out.append({"rect": cost_rect(id), "text": feed_cost_text() if id == "feed" else big_text(crew_cheapest()), "font": BODY, "size": HUB_COST_FONT, "color": INK, "keep": true, 
				"align": CENTER})

		var seats = crew_seats()
		for i in range(seats.size()):
			if crew_n(seats[i]) < 2: continue
			var foot = seat_spot(i)
			out.append({"rect": Rect2(foot.x - 40.0, foot.y - 3.0, 80.0, 26.0), "text": "×%s" % comma(crew_n(seats[i])), "font": BODY, "size": HUB_COUNT_FONT, 
				"color": PAPER, "align": CENTER, "outline": 5, "edge": INK})

		var names = {"boost": L("강화"), "trophy": L("업적"), "rebirth": L("환생"), "games": L("미니게임")}
		var room = button_rect("games").grow_individual(-12.0, -6.0, -12.0, -8.0)
		var size_all = fit_size(JUA, names.games, HUB_ROW_FONT, room.size.x)
		for id in hub_row():
			out.append({"rect": button_rect(id).grow_individual(-12.0, -6.0, -12.0, -8.0), "text": names[id], "font": JUA, "size": size_all, "color": INK, "align": CENTER})
		if rank.enabled(): out.append_array(rank_hub_texts())
	elif not title and not (shop_open or dex_open or goals_open or market_open):
		out.append({"rect": Rect2(cx + 84.0, top, 192.0, 60.0), "text": comma(int(round(shown))), "font": JUA, "size": 40, "color": INK, 
			"align": LEFT, "outline": 8, "edge": PAPER, "pop": 1.0 + 0.16 * counter_pop, "hud": true})
		if on_board():
			out.append({"rect": Rect2(cx + 292.0, top + 2.0, 136.0, 54.0), "text": clock_text(clock), "font": JUA, "size": 34, "color": INK, "align": CENTER, "hud": true, 
				"clock": true})

			if fever_left > 0.0:
				out.append({"rect": Rect2(cx + 280.0, top + 64.0, 160.0, 30.0), "text": L("피버 ×%s") % num_text(T.FEVER_CANDY), "font": BODY, "size": 22, 
					"color": FEVER_GLOW.darkened(0.35), "align": CENTER, "outline": 6, "edge": PAPER, "hud": true, 
					"pop": 1.0 + 0.08 * absf(sin(Time.get_ticks_msec() / 1000.0 * 7.0))})
			else:
				out.append({"rect": Rect2(cx + 280.0, top + 64.0, 160.0, 30.0), "text": L("무한 모드") if endless else L("웨이브 %d / %d") % [wave() + 1, T.WAVES], 
					"font": BODY, "size": 21, "color": INK, "align": CENTER, "outline": 6, "edge": PAPER, "hud": true})
		out.append({"rect": Rect2(cx + 34.0, ground_y() + 196.0, 260.0, 42.0), "text": L("고구마 %d / %d") % [potatoes_left(), slots.size()], 
			"font": BODY, "size": 27, "color": PAPER, "align": LEFT, "outline": 7, "edge": INK, "hud": true})

		if field_bonus() > 0.0 and on_board():
			out.append({"rect": Rect2(cx + 296.0, ground_y() + 198.0, 226.0, 40.0), "text": L("밭 별사탕 +%s%%") % num_text(field_bonus()), 
				"font": BODY, "size": 24, "color": Color("ffd75e"), "align": LEFT, "outline": 7, "edge": INK, "hud": true})

		if not event.is_empty() and on_board():
			out.append({"rect": Rect2(cx + 30.0, top + 64.0, 236.0, 32.0), "text": L("%s %d초") % [L(T.EVENTS[event.id].name), ceili(event.left)], "font": BODY, 
				"size": 21, "color": GOLD.darkened(0.25), "align": LEFT, "outline": 6, "edge": PAPER, "hud": true})

		if endless and on_board():
			out.append({"rect": Rect2(cx + 560.0, top + 66.0, 140.0, 34.0), "text": "+%s" % comma(endless_shards), "font": JUA, "size": 26, 
				"color": GOLD.darkened(0.2), "align": LEFT, "outline": 7, "edge": PAPER, "pop": 1.0 + 0.25 * shard_pop, "hud": true})
	var boss = king()

	var live = on_board() and not market_open
	if area_left > 0.0 and live:

		var fade = 1.0 if area_left >= T.AREA_ENDING else 0.6 + 0.4 * sin(Time.get_ticks_msec() / 1000.0 * 14.0)
		out.append({"rect": Rect2(cx + 516.0, top, 184.0, 50.0), "text": L("범위 %d초") % ceili(area_left), "font": JUA, "size": 32, "color": Color(INK, fade), 
			"align": LEFT, "outline": 8, "edge": Color(PAPER, fade), "pop": 1.0 + 0.2 * area_pop, "hud": true})
	if boss != null and live:
		out.append({"rect": Rect2(cx + 34.0, top + 100.0, 140.0, 44.0), "text": L(T.KINDS.chief.name) if boss.chief else L("왕 루뺘"), "font": JUA, "size": 32, "color": WARN, "align": LEFT, 
			"outline": 8, "edge": PAPER, "hud": true})
		out.append({"rect": Rect2(cx + 566.0, top + 100.0, 124.0, 44.0), "text": L("%d초") % ceili((1.0 - boss.t) * boss.fall), "font": JUA, "size": 32, 
			"color": INK, "align": RIGHT, "outline": 8, "edge": PAPER, "hud": true})
	var drop = 64.0 if boss != null else 0.0
	if combo >= 2 and live and clear_age() < 0.0:
		out.append({"rect": Rect2(cx + 140.0, top + 100.0 + drop, 440.0, 66.0), "text": L("콤보 %d") % combo, "font": JUA, "size": 50, "color": GOLD, 
			"align": CENTER, "outline": 10, "edge": PAPER, "pop": 1.0 + 0.22 * combo_pop, "back": true})
		out.append({"rect": Rect2(cx + 140.0, top + 166.0 + drop, 440.0, 32.0), "text": (L("별사탕 ×%.2f") % combo_mult()) + (L(" · 신바람 %d단") % zest() if zest() > 0 else ""), "font": BODY, "size": 22, "color": INK, 
			"align": CENTER, "outline": 6, "edge": PAPER, "back": true})

	if clear_age() >= 0.0:
		var u = clear_age()
		var a = minf(1.0, u / 0.2) * minf(1.0, clear_wait / 0.3)
		var mid = slot_center()
		out.append({"rect": Rect2(cx + 20.0, mid.y - 110.0, T.COLUMN_W - 40.0, 130.0), "text": clear_title(), "font": JUA, "size": 96, "color": Color(GOLD.darkened(0.15), a), 
			"align": CENTER, "outline": 14, "edge": Color(PAPER, a), "pop": 0.55 + 0.45 * boing(minf(1.0, u / 0.45)), "hud": true})
		var b2 = minf(1.0, maxf(0.0, u - 0.45) / 0.25) * minf(1.0, clear_wait / 0.3)
		out.append({"rect": Rect2(cx + 30.0, mid.y + 30.0, T.COLUMN_W - 60.0, 54.0), "text": clear_line(), "font": BODY, "size": 34, "color": Color(INK, b2), 
			"align": CENTER, "outline": 9, "edge": Color(PAPER, b2), "hud": true})
	if banner_shown():
		var b = banner_rect()
		var a = banner_alpha()
		var tone = banner.get("tone", "")
		var head = WARN if tone == "bad" else (GOLD.darkened(0.2) if tone == "good" else INK)

		var lift = banner_lift()
		if banner.get("shout", false):

			var size = 64 if banner.get("big", false) else 50
			var mid_y = slot_center().y
			out.append({"rect": Rect2(cx + 30.0, mid_y - size * 0.75, T.COLUMN_W - 60.0, size * 1.5), "text": banner.title, "font": JUA, "size": size, 
				"color": Color(GOLD, a), "align": CENTER, "outline": 10, "edge": Color(PAPER, a), "pop": 1.0 + 0.25 * maxf(0.0, 1.0 - banner.get("fresh", 0.0) * 6.0), 
				"back": true})
		elif banner.get("title", "") == "":

			out.append({"rect": b.grow_individual(-30.0, -14.0, -30.0, -16.0), "text": banner.line, "font": BODY, "size": 27, "color": Color(INK, a), 
				"align": CENTER, "back": true})
		elif banner.has("bonus"):
			out.append({"rect": Rect2(b.position.x + 30.0, b.position.y + 14.0, b.size.x - 60.0, 38.0), "text": banner.bonus, "font": JUA, "size": 29, 
				"color": Color(GOLD.darkened(0.2), a), "align": CENTER, "back": true})
		if not banner.get("shout", false) and banner.get("title", "") != "":
			out.append({"rect": Rect2(b.position.x + 30.0, b.position.y + 14.0 + lift, b.size.x - 60.0, 54.0), "text": banner.title, "font": JUA, "size": 42, 
				"color": Color(head, a), "align": CENTER, "back": true})
		var rows = banner.get("rows", [])
		for i in range(rows.size()):
			var kind = T.KINDS[rows[i]]
			var y = b.position.y + 72.0 + i * 86.0
			out.append({"rect": Rect2(b.position.x + 124.0, y, b.size.x - 150.0, 40.0), "text": L(kind.name), "font": JUA, "size": 32, 
				"color": Color(INK, a), "align": LEFT, "back": true})
			out.append({"rect": Rect2(b.position.x + 124.0, y + 40.0, b.size.x - 150.0, 32.0), "text": L(kind.tip), "font": BODY, "size": 22, 
				"color": Color(INK, a * 0.85), "align": LEFT, "back": true})
		if rows.is_empty() and banner.get("title", "") != "" and banner.get("line", "") != "" and not banner.get("shout", false):
			out.append({"rect": Rect2(b.position.x + 30.0, b.position.y + 72.0 + lift, b.size.x - 60.0, 36.0), "text": banner.line, "font": BODY, "size": 25, 
				"color": Color(INK, a * 0.85), "align": CENTER, "back": true})

	if on_board():
		for ad in ads:
			var a = ad_alpha(ad)
			var r = ad_rect(ad)
			out.append({"rect": ad_tag_rect(r).grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("광고"), "font": BODY, "size": 20, "color": Color(1.0, 1.0, 1.0, a), 
				"align": CENTER, "ad": ad})
			if ad.skip:
				var b = skip_rect(ad)
				var ready = ad.age >= T.AD_SKIP_AFTER
				out.append({"rect": Rect2(b.position.x + 12.0, b.position.y + 8.0, b.size.x - (54.0 if ready else 24.0), b.size.y - 16.0), 
					"text": L("건너뛰기") if ready else L("%d초 뒤 건너뛰기") % ceili(T.AD_SKIP_AFTER - ad.age), "font": BODY, "size": 21, 
					"color": Color(1.0, 1.0, 1.0, a), "align": CENTER, "ad": ad})
			else:

				var cap = ad_cap(ad)
				out.append({"rect": Rect2(cap.position.x + 16.0, cap.position.y, ad_arrow_lane(ad).position.x - 14.0 - (cap.position.x + 16.0), cap.size.y), "text": L("밀면 별사탕 +%s") % comma(ad_reward()), 
					"font": BODY, "size": 22, "color": Color(ad_cap_ink(ad), ad_cap_ink(ad).a * a), "align": LEFT, "ad": ad})

			if ad.get("form", "pop") != "strip":
				for w in ad_words(r, ad.pic, a, ad_band(ad).position.y - 2.0, pc):
					w["ad"] = ad
					out.append(w)
			else:
				var copy = {"line": L(T.AD_PICS[ad.pic].line), "sub": L(T.AD_PICS[ad.pic].sub)} if not ad_is_tip(ad.pic) else {"line": ad_tip(ad.pic)[0], "sub": ad_tip(ad.pic)[1]}
				var left = r.position.x + r.size.y + 18.0

				var line_w = r.end.x - left - 14.0 - (T.PC_AD_X if pc else 0.0)
				out.append({"rect": Rect2(left, r.position.y + 14.0, line_w, 44.0), "text": copy.line, "font": JUA, "size": fit_size(JUA, copy.line, 32, line_w), 
					"color": Color(INK, a), "align": LEFT, "ad": ad})
				out.append({"rect": Rect2(left, r.position.y + 64.0, r.end.x - left - 14.0, 34.0), "text": copy.sub, "font": BODY, "size": 23, "color": Color(INK, 0.75 * a), 
					"align": LEFT, "ad": ad})


	if on_board():
		for q in pests:
			if q.age < 0.0: continue
			var a = pest_alpha(q)
			var r = pest_rect(q)
			if q.kind == "notice":
				out.append_array(notice_texts(r, q.line, a, {"pest": q}))
				var left = r.position.x + 104.0
				out.append({"rect": Rect2(left, r.position.y + 124.0, r.end.x - left - 24.0, 28.0), "text": L("위로 밀면 별사탕 +%s") % comma(ad_reward()), "font": BODY, "size": 19, 
					"color": Color(INK, 0.5 * a), "align": LEFT, "pest": q})
			elif q.kind == "update":
				out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 40.0, r.size.x - 60.0, 48.0), "text": L("새 버전이 나왔어요"), "font": JUA, "size": 36, 
					"color": Color(INK, a), "align": CENTER, "pest": q})
				var line = L("지금 업데이트할까요?")
				if q.state == "busy":
					line = (L("받는 중 %d%%") % mini(100, int(q.busy / T.UPDATE_TIME * 100.0))) if q.busy < T.UPDATE_TIME else L("끝! 달라진 게 없어요")
				out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 100.0, r.size.x - 60.0, 36.0), "text": line, "font": BODY, "size": 25, 
					"color": Color(INK, 0.8 * a), "align": CENTER, "pest": q})
				if q.state == "ask":
					out.append({"rect": update_later_rect(q).grow(-10.0), "text": L("나중에"), "font": BODY, "size": 27, "color": Color(INK, 0.7 * a), "align": CENTER, "pest": q})
					out.append({"rect": update_go_rect(q).grow(-10.0), "text": L("업데이트"), "font": JUA, "size": 30, "color": Color(INK, a), "align": CENTER, "pest": q})
			elif q.kind == "sticker":
				out.append({"rect": Rect2(r.position + Vector2(24.0, 20.0), r.size - Vector2(48.0, 40.0)), "text": L("바부"), "font": JUA, "size": 72, 
					"color": Color(STICKER_INK, a), "align": CENTER, "pest": q, "spin": true})
	if store_shown():
		var s = store_rect()
		var table = store_table()

		if market_open:
			var tab_names = {"tab_buy": L("강화"), "tab_more": L("새 물건"), "tab_friends": L("친구")}
			for tab in market_tabs():
				out.append({"rect": market_tab_rect(tab).grow_individual(-10.0, -10.0, -10.0, -16.0), "text": tab_names[tab], "font": JUA, 
					"size": 34 if market_sold_out() else 38, "color": INK, "align": CENTER})
		else:
			out.append({"rect": tab_rect(false).grow_individual(-14.0, -10.0, -14.0, -16.0), "text": L("강화"), "font": JUA, "size": 38, "color": INK, "align": CENTER})
			out.append({"rect": tab_rect(true).grow_individual(-14.0, -10.0, -14.0, -16.0), "text": L("꾸미기"), "font": JUA, "size": 38, "color": INK, "align": CENTER})
		var money_left = 500.0 if store_money_size() < 40 else 396.0
		out.append({"rect": Rect2(s.position.x + money_left, s.position.y + 44.0, 650.0 - money_left, 54.0), "text": comma(store_money()), "font": JUA, 
			"size": store_money_size(), "color": INK, "align": RIGHT})
		if market_open and friends_tab:
			for i in range(T.FRIENDS.size()):
				var id = T.FRIENDS.keys()[i]
				var mate = T.FRIENDS[id]
				var row = shop_row(i)
				out.append({"rect": Rect2(row.position.x + 112.0, row.position.y + 4.0, 180.0, 42.0), "text": L(mate.name), "font": JUA, "size": 32, "color": INK, 
					"align": LEFT})
				out.append({"rect": Rect2(row.position.x + 296.0, row.position.y + 8.0, 126.0, 34.0), "text": L("%d / %d단계") % [pal(id), T.FRIEND_TOP], "font": BODY, 
					"size": 21, "color": Color(INK, 0.7), "align": RIGHT})
				out.append({"rect": Rect2(row.position.x + 112.0, row.position.y + 46.0, 310.0, 30.0), "text": L(mate.desc), "font": BODY, "size": 21, 
					"color": INK, "align": LEFT})
				out.append({"rect": Rect2(row.position.x + 112.0, row.position.y + 76.0, 310.0, 26.0), "text": pal_now(id), "font": BODY, "size": 19, 
					"color": Color(INK, 0.65), "align": LEFT})
				var buy = buy_rect(i)
				if pal_block(id) != "":
					out.append({"rect": buy.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": pal_block(id), "font": JUA, "size": 32, "color": GOLD, "align": CENTER})
				else:
					out.append({"rect": Rect2(buy.position.x + 62.0, buy.position.y + 10.0, buy.size.x - 78.0, buy.size.y - 26.0), "text": comma(pal_cost(id)), 
						"font": JUA, "size": 32, "color": INK, "align": CENTER})

			var on = pairs_now()
			for i in range(maxi(1, on.size())):
				out.append({"rect": pair_row(i).grow_individual(-10.0, 0.0, -10.0, 0.0), 
					"text": L("친구 둘이 모이면 짝꿍 효과가 생겨요") if on.is_empty() else L("짝꿍 %s · %s") % [L(T.FRIEND_PAIRS[on[i]].name), pair_line(on[i])], 
					"font": BODY, "size": 21, "color": Color(INK, 0.6 if on.is_empty() else 1.0), "align": CENTER})
			out.append({"rect": store_back().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
			return out
		if shop_open and looks_tab:
			for i in range(T.LOOKS.size()):
				var id = T.LOOKS.keys()[i]
				var lk = T.LOOKS[id]
				var row = shop_row(i)
				out.append({"rect": Rect2(row.position.x + 112.0, row.position.y + 10.0, 310.0, 42.0), "text": L(lk.name), "font": JUA, "size": 32, "color": INK, 
					"align": LEFT})
				out.append({"rect": Rect2(row.position.x + 112.0, row.position.y + 56.0, 310.0, 32.0), "text": L(lk.line), "font": BODY, "size": 21, 
					"color": Color(INK, 0.8), "align": LEFT})
				out.append(look_buy_text(id, buy_rect(i)))
			out.append(look_hub_text(s))
			out.append({"rect": store_back().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("뒤로"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
			return out
		for i in range(table.size()):
			var id = table.keys()[i]
			var u = table[id]
			var row = shop_row(i)
			var level = store_level(id)
			out.append({"rect": Rect2(row.position.x + 18.0, row.position.y + 4.0, 250.0, 42.0), "text": L(u.name), "font": JUA, "size": 32, "color": INK, 
				"align": LEFT})

			var tag = ""
			if not market_open and u.most > 0: tag = L("%d / %d단계") % [level, u.most]
			elif market_open and u.has("open") and not market_sold_out() and store_block(id) != L("최대"): tag = L("%d / %d단계") % [level, u.open]
			elif market_open and id != "potato" and level > 0: tag = L("%d단계") % level
			if tag != "":
				out.append({"rect": Rect2(row.position.x + 276.0, row.position.y + 8.0, 140.0, 34.0), "text": tag, "font": BODY, 
					"size": 21, "color": Color(INK, 0.7), "align": RIGHT})
			out.append({"rect": Rect2(row.position.x + 18.0, row.position.y + 46.0, 410.0, 30.0), "text": store_desc(table, id), "font": BODY, "size": 21, 
				"color": INK, "align": LEFT})
			out.append({"rect": Rect2(row.position.x + 18.0, row.position.y + 76.0, 410.0, 26.0), "text": store_now(id), "font": BODY, "size": 19, 
				"color": Color(INK, 0.65), "align": LEFT})
			var buy = buy_rect(i)
			var block = store_block(id)
			if block != "":
				out.append({"rect": buy.grow_individual(-16.0, -10.0, -16.0, -14.0), "text": block, "font": JUA, "size": 32, "color": GOLD, "align": CENTER})
			else:
				out.append({"rect": Rect2(buy.position.x + 62.0, buy.position.y + 10.0, buy.size.x - 78.0, buy.size.y - 26.0), "text": big_text(store_cost(id)) if market_open else comma(store_cost(id)), 
					"font": JUA, "size": 32, "color": INK, "align": CENTER})

		if market_open:
			var more = market_sold_out()
			var note = L("살 때마다 값이 올라요") if market_tab() == "tab_more" else (L("새 물건 탭이 열렸어요!") if more else L("모든 줄을 채우면 새 물건이 들어와요"))
			out.append({"rect": Rect2(s.position.x + 24.0, s.position.y + 150.0 + table.size() * 113.0 - 4.0, s.size.x - 48.0, 32.0), 
				"text": note, "font": BODY, "size": 21, 
				"color": GOLD.darkened(0.2) if more and market_tab() == "tab_buy" else Color(INK, 0.6), "align": CENTER})
		out.append({"rect": store_back().grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기") if market_open else L("뒤로"), "font": JUA, "size": 36, 
			"color": INK, "align": CENTER})
		return out
	if dex_open and dex_hub:

		out.append_array(book_texts())
		out.append_array(hub_dex_texts())
		out.append({"rect": button_rect("back").grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
		return out
	if dex_open:
		out.append_array(book_texts())
		var s = shop_rect()
		var ids = dex_ids()
		var found = ids.filter( func(id): return dex.get(id, 0) > 0).size()
		out.append({"rect": dex_tab(false).grow_individual(-14.0, -10.0, -14.0, -16.0), "text": L("루뺘"), "font": JUA, "size": 38, "color": INK, "align": CENTER})
		out.append({"rect": dex_tab(true).grow_individual(-14.0, -10.0, -14.0, -16.0), "text": L("단련"), "font": JUA, "size": 38, "color": INK, "align": CENTER})
		if dex_augs:

			var augs_all = T.AUGMENTS.keys()
			out.append({"rect": book_note(440.0), "text": L("%d / %d 고름") % [augs_all.filter( func(a): return seen.get(a, 0) > 0).size(), augs_all.size()], 
				"font": JUA, "size": 30, "color": INK, "align": RIGHT})
			for i in range(T.AUG_TIERS.size()):
				var t: String = T.AUG_TIERS.keys()[i]
				out.append({"rect": tier_tab(i).grow_individual(-14.0, -8.0, -14.0, -14.0), "text": L(T.AUG_TIERS[t].name), "font": JUA, "size": 34, "color": INK, "align": CENTER})
			var shown = tier_ids(dex_tier)
			for i in range(shown.size()):
				var a: String = shown[i]
				var r = aug_row(i)
				if not book_seen(r): continue
				var n: int = seen.get(a, 0)
				var dim = 1.0 if n > 0 else 0.55
				var mid_y = r.get_center().y
				var title = "???" if aug_hidden(a) else L(T.AUGMENTS[a].name)
				out.append({"rect": Rect2(r.position.x + 58.0, mid_y - 16.0, 142.0, 32.0), "text": title, "font": JUA, "size": fit_size(JUA, title, 24, 142.0), 
					"color": Color(INK, dim), "align": LEFT, "clip": true})
				var desc = aug_secret(a) if aug_hidden(a) else aug_desc(a)
				out.append({"rect": Rect2(r.position.x + 204.0, mid_y - 14.0, r.size.x - 270.0, 28.0), "text": desc, "font": BODY, 
					"size": fit_size(BODY, desc, 19, r.size.x - 270.0), "color": Color(INK, dim * 0.85), "align": LEFT, "clip": true})
				out.append({"rect": Rect2(r.end.x - 62.0, mid_y - 15.0, 54.0, 30.0), "text": ("999+" if n > 999 else "×%d" % n) if n > 0 else "-", "font": JUA, "size": 22, 
					"color": Color(GOLD.darkened(0.2) if n > 0 else INK, dim), "align": RIGHT, "clip": true})
			out.append({"rect": button_rect("back").grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("뒤로"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
			return out
		out.append({"rect": book_note(476.0), "text": L("%d / %d 잡음") % [found, ids.size()], "font": JUA, "size": 30, 
			"color": INK, "align": RIGHT})

		var stars_all = 0
		var stars_have = 0
		for id in ids:
			stars_all += dex_steps(id).size()
			stars_have += dex_stars(id)
		var star_note = book_note(350.0)
		out.append({"rect": Rect2(star_note.position, Vector2(124.0, star_note.size.y)), "text": "%d / %d" % [stars_have, stars_all], "font": JUA, "size": 30, 
			"color": GOLD.darkened(0.2), "align": LEFT})
		out.append_array(dex_kind_texts())
		out.append({"rect": button_rect("back").grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("뒤로"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
		return out
	if goals_open:
		var s = goal_rect()
		var ids = T.GOALS.keys()
		var steps_all = 0
		var steps_have = 0
		for id in ids:
			steps_all += T.GOALS[id].steps.size()
			steps_have += goal_reached(id)

		out.append_array(book_texts())
		var done_note = book_note(292.0, 42.0)
		out.append({"rect": Rect2(done_note.position, Vector2(150.0, done_note.size.y)), "text": L("달성 %d / %d") % [steps_have, steps_all], "font": JUA, "size": 26, 
			"color": GOLD.darkened(0.2), "align": LEFT})
		out.append({"rect": book_note(396.0, 54.0), "text": comma(shards), "font": JUA, "size": goal_money_size(), "color": INK, 
			"align": RIGHT, "pop": 1.0 + 0.18 * goal_pop})
		for i in range(ids.size()):
			var id: String = ids[i]
			var state = goal_state(id)
			var reward = "+%s" % comma(goal_due(id) if state == 1 else T.GOALS[id].reward[goal_step(id)])
			out.append_array(feat_texts(goal_row(i), L(T.GOALS[id].name), goal_line(id), goal_progress(id), state, reward))
		out.append({"rect": button_rect("back").grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("뒤로"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
		return out
	if settings_open and credits_open:
		var c = credits_rect()
		out.append({"rect": Rect2(c.position.x + 40.0, c.position.y + 40.0, c.size.x - 80.0, 64.0), "text": L("만든 이"), "font": JUA, "size": 46, "color": INK, 
			"align": CENTER})
		for i in range(CREDITS.size()):
			var y = c.position.y + 128.0 + i * 72.0
			out.append({"rect": Rect2(c.position.x + 44.0, y, 190.0, 44.0), "text": L(CREDITS[i][0]), "font": BODY, "size": 24, "color": Color(INK, 0.7), 
				"align": LEFT})
			out.append({"rect": Rect2(c.position.x + 234.0, y, c.size.x - 278.0, 44.0), "text": L(CREDITS[i][1]), "font": JUA, "size": 30, "color": INK, 
				"align": RIGHT})
		out.append({"rect": button_rect("license").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("고지 전문"), "font": JUA, "size": 34, "color": INK, 
			"align": CENTER})
		out.append({"rect": button_rect("close_credits").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, 
			"align": CENTER})
		return out
	if settings_open and rank_setup:
		out.append_array(rank_setup_texts())
		return out
	if settings_open and backup_open and confirm == "":
		out.append_array(backup_texts())
		return out
	if settings_open:
		var s = settings_rect()
		var mid = on_board()

		if confirm == "wipe":
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 56.0, s.size.x - 60.0, 60.0), "text": L("모든 기록을 지울까요?"), 
				"font": JUA, "size": 42, "color": INK, "align": CENTER})
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 132.0, s.size.x - 60.0, 36.0), "text": L(WIPE_LINE), 
				"font": BODY, "size": 24, "color": Color(INK, 0.8), "align": CENTER})
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 170.0, s.size.x - 60.0, 36.0), "text": L(WIPE_LINE2), 
				"font": BODY, "size": 24, "color": Color(INK, 0.8), "align": CENTER})
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 212.0, s.size.x - 60.0, 36.0), "text": L("되돌릴 수 없어요"), 
				"font": BODY, "size": 24, "color": WARN, "align": CENTER})
			out.append({"rect": button_rect("yes").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("초기화"), "font": JUA, "size": 34, "color": WARN, 
				"align": CENTER})
			out.append({"rect": button_rect("no").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("취소"), "font": JUA, "size": 36, "color": INK, 
				"align": CENTER})
			return out
		if confirm != "":
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 56.0, s.size.x - 60.0, 60.0), "text": L(CONFIRM_HEADS.get(confirm, "판을 그만둘까요?")), 
				"font": JUA, "size": 42, "color": INK, "align": CENTER})
			var quit_line = L(QUIT_LINE) % [big_text(run_food()), comma(run_shards())]
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 136.0, s.size.x - 60.0, 40.0), "text": quit_line, 
				"font": BODY, "size": fit_size(BODY, quit_line, 24, s.size.x - 60.0), "color": Color(INK, 0.8), "align": CENTER})
			out.append({"rect": button_rect("yes").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L(CONFIRM_YES.get(confirm, "그만두기")), "font": JUA, 
				"size": 34, "color": INK, "align": CENTER})
			out.append({"rect": button_rect("no").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("계속하기"), "font": JUA, "size": 36, "color": INK, 
				"align": CENTER})
			return out
		out.append({"rect": Rect2(s.position.x + 40.0, s.position.y + 40.0, s.size.x - 80.0, 64.0), "text": L("멈춤") if mid else L("설정"), "font": JUA, "size": 46, "color": INK, 
			"align": CENTER})
		if mid:
			out.append({"rect": Rect2(s.position.x + 30.0, s.position.y + 108.0, s.size.x - 60.0, 36.0), "text": luck_line(), "font": BODY, "size": 22, 
				"color": Color(INK, 0.75), "align": CENTER})
		if settings_plan().rank >= 0.0:
			out.append({"rect": button_rect("rank_setup").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("랭킹 관리"), "font": JUA, "size": 32, "color": INK, 
				"align": CENTER})
		if button_rect("rank_pause").has_area():
			out.append({"rect": button_rect("rank_pause").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("랭킹"), "font": JUA, "size": 32, "color": INK, 
				"align": CENTER})
		out.append({"rect": button_rect("credits").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("만든 이"), "font": JUA, "size": 32, "color": INK, 
			"align": CENTER})
		if button_rect("artist").has_area():
			out.append({"rect": button_rect("artist").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("작가 소개"), "font": JUA, "size": 32, "color": INK, 
				"align": CENTER})
		if settings_plan().backup >= 0.0:
			out.append({"rect": button_rect("backup_open").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L(BACKUP_HEAD), "font": JUA, "size": 32, "color": INK, 
				"align": CENTER})
		if button_rect("ask_wipe").has_area():
			out.append({"rect": button_rect("ask_wipe").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("게임 초기화"), "font": JUA, "size": 32, "color": WARN, 
				"align": CENTER})
		for bar in sliders():
			var y = bar.track.get_center().y - 25.0
			out.append({"rect": Rect2(s.position.x + 46.0, y, 130.0, 50.0), "text": L(SLIDER_NAMES[bar.id]), "font": BODY, "size": 28, "color": INK, "align": LEFT})
			out.append({"rect": Rect2(s.position.x + 456.0, y, 84.0, 50.0), "text": "%d%%" % roundi(bar.value * 100.0), "font": JUA, "size": 30, "color": INK, "keep": true, 
				"align": RIGHT})
		var plan = settings_plan()
		if plan.list >= 0.0:
			var lines = run_lines()
			out.append({"rect": Rect2(s.position.x + 40.0, s.position.y + plan.list, s.size.x - 80.0, 36.0), "text": L("이번 판에 고른 단련"), "font": BODY, "size": 22, 
				"color": Color(INK, 0.65), "align": CENTER})
			for i in range(lines.size()):
				out.append({"rect": Rect2(s.position.x + 40.0, s.position.y + plan.list + 40.0 + i * 30.0, s.size.x - 80.0, 28.0), "text": lines[i], "font": BODY, 
					"size": 21, "color": INK, "align": CENTER})
		if settings_plan().lang >= 0.0:
			var lang_b = button_rect("lang_open")
			var name: String = Lang.NAMES[Lang.now]
			out.append({"rect": Rect2(s.position.x + 46.0, lang_b.position.y + 10.0, 270.0, 50.0), "text": L("언어 (Language)"), "font": BODY, 
				"size": fit_size(BODY, L("언어 (Language)"), 28, 270.0), "color": INK, "align": LEFT})
			out.append({"rect": lang_b.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": name, "font": JUA, "size": fit_size(JUA, name, 32, 178.0), "color": INK, "align": CENTER})
		if settings_plan().fps >= 0.0:
			var fps_drop = button_rect("fps_open")
			out.append({"rect": Rect2(s.position.x + 46.0, fps_drop.position.y + 10.0, 140.0, 50.0), "text": L("프레임"), "font": BODY, "size": 28, "color": INK, "align": LEFT})

			out.append({"rect": fps_drop.grow_individual(-16.0, -8.0, -56.0, -12.0), "text": str(fps), "font": JUA, "size": 32, "color": INK, "align": CENTER})
		if can_buzz:
			var buzz = button_rect("buzz")
			out.append({"rect": Rect2(s.position.x + 46.0, buzz.position.y + 10.0, 130.0, 50.0), "text": L("진동"), "font": BODY, "size": 28, "color": INK, "align": LEFT})
			out.append({"rect": buzz.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": L("켬") if buzz_on else L("끔"), "font": JUA, "size": 32, "color": INK, 
				"align": CENTER})
		if mid:
			out.append({"rect": button_rect("ask_again").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("다시 하기"), "font": JUA, "size": 34, "color": INK, 
				"align": CENTER})
			out.append({"rect": button_rect("ask_home").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("그만두기"), "font": JUA, "size": 34, "color": INK, 
				"align": CENTER})
			out.append({"rect": button_rect("ask_main").grow_individual(-16.0, -8.0, -16.0, -12.0), "text": L("메인으로"), "font": JUA, "size": 34, "color": INK, 
				"align": CENTER})
		out.append({"rect": button_rect("close").grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("이어 하기") if mid else L("닫기"), "font": JUA, "size": 36, "color": INK, 
			"align": CENTER})

		if fps_menu and settings_plan().fps >= 0.0:
			var cover = fps_list_rect()
			out = out.filter( func(t): return not t.rect.intersects(cover))
			for i in range(T.FPS_CHOICES.size()):
				out.append({"rect": fps_item_rect(i).grow_individual(-16.0, -8.0, -16.0, -12.0), "text": str(T.FPS_CHOICES[i]), "font": JUA, "size": 30, 
					"color": INK, "align": CENTER})
		return out

	if (jar_on() or tower_on() or dig_on() or cling_on()) and not mini_picking():
		var which = "jar" if jar_on() else ("tower" if tower_on() else ("dig" if dig_on() else "cling"))
		var close = button_rect(which + "_close")
		if close.has_area():
			out.append({"rect": close.grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("닫기"), "font": JUA, "size": 32, "color": INK, "align": CENTER})
		var halt = button_rect("mini_pause")
		if halt.has_area():
			out.append({"rect": halt.grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("멈춤"), "font": JUA, "size": 32, "color": INK, "align": CENTER})
		var ranks = button_rect("rank_mini")
		if ranks.has_area():
			var tall = ranks.size.y >= 74.0
			out.append({"rect": ranks.grow_individual(-14.0, -8.0 if tall else -6.0, -14.0, -12.0 if tall else -10.0), "text": L("랭킹"), "font": JUA, "size": 32 if tall else 30, 
				"color": INK, "align": CENTER})
		var again = button_rect(which + "_again")
		if again.has_area():
			out.append({"rect": again.grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("다시 하기"), "font": JUA, "size": 32, "color": INK, "align": CENTER})
		var look = button_rect("tower_look")
		if look.has_area():
			out.append({"rect": look.grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("탑 보기"), "font": JUA, "size": 32, "color": INK, "align": CENTER})
		var look_back = button_rect("tower_look_back")
		if look_back.has_area():
			out.append({"rect": look_back.grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("돌아가기"), "font": JUA, "size": 32, "color": INK, "align": CENTER})
		var help = button_rect("jar_help")
		if help.has_area():
			out.append({"rect": help.grow_individual(-16.0, -8.0, -16.0, -12.0), "text": JAR_HELP_BUTTON, "font": JUA, "size": 36, "color": INK, "align": CENTER})


	elif not title:
		out.append({"rect": button_rect("settings").grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("멈춤") if on_board() else L("설정"), "font": JUA, "size": 32, 
			"color": INK, "align": CENTER})
	if meet_shown():
		var r = meet_rect()
		var id: String = meet[0]
		out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 26.0, r.size.x - 60.0, 64.0), "text": L("새 루뺘!"), "font": JUA, "size": 50, 
			"color": GOLD.darkened(0.25), "align": CENTER})
		out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 382.0, r.size.x - 60.0, 54.0), "text": dex_name(id), "font": JUA, "size": 42, 
			"color": INK, "align": CENTER})
		var lines = meet_lines(id)
		for i in range(lines.size()):
			out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 444.0 + i * 40.0, r.size.x - 60.0, 38.0), "text": lines[i], "font": BODY, "size": 28, 
				"color": Color(INK, 0.85), "align": CENTER})
		out.append({"rect": meet_ok_rect().grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("확인"), "font": JUA, "size": 36, "color": Color(INK, meet_ready()), 
			"align": CENTER})
	if not offer.is_empty():
		var p = pick_rect()
		var a = pick_alpha()
		out.append({"rect": Rect2(p.position.x + 40.0, p.position.y + 30.0, p.size.x - 80.0, 70.0), "text": L("단련하기 · ") + L(T.AUG_TIERS.get(offer_tier, T.AUG_TIERS.common).name), 
			"font": JUA, "size": 48, "color": INK, "align": CENTER})
		for i in range(offer.size()):
			var id: String = offer[i]
			var c = card_rect(i)
			var tx = c.position.x + CARD_TEXT_X
			var tw = c.size.x - CARD_TEXT_X - 24.0
			out.append({"rect": Rect2(tx, c.position.y + 16.0, tag_rect(i).position.x - tx - 8.0, 52.0), "text": L(T.AUGMENTS[id].name), "font": JUA, "size": 38, 
				"color": Color(INK, a), "align": LEFT})
			if card_tag(id) != "":
				out.append({"rect": tag_rect(i), "text": card_tag(id), "font": BODY, "size": 22, 
					"color": Color(GOLD.darkened(0.25) if card_tag(id) == L("새 단련") else INK, a), "align": RIGHT})
			var dl = card_desc_lines(id, tw)
			for n in range(dl.size()):
				var fs = 26 if dl.size() == 1 else fit_size(BODY, dl[n], 24, tw)
				var dy = c.position.y + (78.0 if dl.size() == 1 else 70.0 + n * 32.0)
				out.append({"rect": Rect2(tx, dy, tw, 44.0 if dl.size() == 1 else 32.0), "text": dl[n], "font": BODY, "size": fs, 
					"color": Color(INK, a), "align": LEFT})
		out.append({"rect": luck_rect(), "text": luck_line(), "font": BODY, "size": 24, "color": Color(INK, 0.75), "align": CENTER})
		if rerolls > 0:
			out.append({"rect": button_rect("reroll").grow_individual(-20.0, -10.0, -20.0, -14.0), "text": L("다시 뽑기 %d") % rerolls, "font": JUA, "size": 34, 
				"color": INK, "align": CENTER})
	if over or cleared:
		var p = panel_rect()
		var head = L("5분을 지켰어요!") if cleared else (L("무한 모드 끝!") if endless else L("밭이 텅 비었어요!"))
		out.append({"rect": Rect2(p.position.x + 40.0, p.position.y + 46.0, p.size.x - 80.0, 64.0), "text": head, "font": JUA, "size": 46, 
			"color": INK, "align": CENTER})
		if new_best:
			out.append({"rect": Rect2(p.position.x + 40.0, p.position.y + 110.0, p.size.x - 80.0, 34.0), "text": L("새 기록!"), "font": JUA, "size": 28, 
				"color": GOLD, "align": CENTER})
		var rows = result_rows()
		for i in range(rows.size()):
			var y = p.position.y + 156.0 + i * row_h()
			var bonus = rows[i][0] in GAIN_ROWS
			var tight = row_h() < 58.0
			var packed = row_h() < 50.0
			var squeezed = row_h() < 44.0
			out.append({"rect": Rect2(p.position.x + 60.0, y, 240.0, row_h() - 10.0), "text": L(rows[i][0]), "font": BODY, 
				"size": 22 if squeezed else (23 if packed else (25 if tight else 27)), "color": INK, "align": LEFT})
			var value: String = rows[i][1]

			if rows[i][0] == "고구마 보상": value = "+%s" % big_text(run_food() * count_k(win_age))
			out.append({"rect": Rect2(p.position.x + 300.0, y, 220.0, row_h() - 10.0), "text": value, "font": JUA, 
				"size": 25 if squeezed else (27 if packed else (30 if tight else 34)), 
				"color": GOLD.darkened(0.2) if bonus else INK, "align": RIGHT})

		var extras = result_extras()
		for i in range(extras.size()):
			var e = extra_rect(i)
			out.append({"rect": Rect2(e.position.x + 10.0, e.position.y + 8.0, 190.0, 46.0), "text": extras[i].label, "font": BODY, "size": 25, "color": INK, 
				"align": LEFT})
			if extras[i].note != "":
				var left = 200.0 + extras[i].ids.size() * 52.0 + 8.0
				out.append({"rect": Rect2(e.position.x + left, e.position.y + 8.0, e.size.x - left - 10.0, 46.0), "text": extras[i].note, "font": JUA, "size": 25, 
					"color": INK, "align": RIGHT})
		if shop_ready():
			out.append({"rect": button_rect("to_shop").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("별의 소리로 강화하러 가기"), "font": JUA, "size": 32, 
				"color": INK, "align": CENTER})
		var first = "endless" if cleared else "again"
		out.append({"rect": button_rect(first).grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("무한 모드") if cleared else L("다시 하기"), "font": JUA, 
			"size": 36, "color": INK, "align": CENTER})
		out.append({"rect": button_rect("home").grow_individual(-16.0, -10.0, -16.0, -14.0), "text": L("닫기"), "font": JUA, "size": 36, "color": INK, 
			"align": CENTER})
	elif held and not title:
		out.append({"rect": Rect2(cx + 110.0, view().y * 0.5 - 50.0, 500.0, 100.0), "text": L("잠깐 멈춤"), "font": JUA, "size": 64, "color": INK, 
			"align": CENTER, "outline": 12, "edge": PAPER})
	if tip_shown():
		var r = tip_rect()
		out.append({"rect": r.grow_individual(-30.0, -14.0, -30.0, -16.0), "text": tip.text, "font": BODY, "size": fit_size(BODY, tip.text, 27, r.size.x - 60.0), 
			"color": Color(INK, tip_alpha()), "align": CENTER})
	return out


func boon_tip_texts() -> Array:
	var br = boon_tip_rect()
	var lines = boon_tip_lines(boon_tip.id)
	var ba = boon_tip_alpha()
	return [{"rect": Rect2(br.position.x + 20.0, br.position.y + 8.0, br.size.x - 40.0, 38.0), "text": lines[0], "font": JUA, "size": fit_size(JUA, lines[0], 28, br.size.x - 40.0), 
			"color": Color(GOLD.darkened(0.3), ba), "align": CENTER}, 
		{"rect": Rect2(br.position.x + 20.0, br.position.y + 48.0, br.size.x - 40.0, 34.0), "text": lines[1], "font": BODY, "size": fit_size(BODY, lines[1], 24, br.size.x - 40.0), 
			"color": Color(INK, ba), "align": CENTER}]


func tip_shown() -> bool:
	if tip.is_empty() or settings_open or shop_open or dex_open or goals_open or market_open or games_open or crew_open or boost_open or trophy_open or rebirth_open or jar_on() or tower_on() or dig_on() or cling_on()\
	or artist_shown() or code_tip_shown() or rank_board != "" or launch or launch_busy() or attend_shown() or mini_resume_shown():
		return false
	return title

func tip_alpha() -> float:
	if tip.is_empty(): return 0.0
	return clampf(minf(tip.age / 0.2, (T.GUIDE_TIME - tip.age) / 0.5), 0.0, 1.0)



func guide_text(id: String) -> String:
	var text: String = L(T.GUIDES[id])

	if id == "tap" and tap_most() == 1: return L(T.TAP_ONE_TEXT)
	return text % tap_most() if "%s" in text else text


func _guide(id: String) -> void :
	if guide.get(id, false): return
	guide[id] = true
	if title: tip = {"text": guide_text(id), "age": 0.0}
	else: _say({"title": "", "line": guide_text(id), "time": T.GUIDE_TIME, "guide": id})
	_save_progress()


func _open_license() -> void :
	if license_layer != null: return
	license_layer = CanvasLayer.new()
	license_layer.layer = 10
	add_child(license_layer)
	var shade = ColorRect.new()
	shade.color = Color(INK, 0.6)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	license_layer.add_child(shade)
	var panel = Panel.new()
	panel.add_theme_stylebox_override("panel", boxes.popup)
	panel.anchor_left = 0.5
	panel.anchor_right = 0.5
	panel.anchor_bottom = 1.0
	panel.offset_left = - T.COLUMN_W * 0.5 + 16.0
	panel.offset_right = T.COLUMN_W * 0.5 - 16.0
	panel.offset_top = 40.0 + notch
	panel.offset_bottom = -40.0
	license_layer.add_child(panel)
	var scroll = ScrollContainer.new()
	scroll.set_anchors_preset(Control.PRESET_FULL_RECT)
	scroll.offset_left = 36.0
	scroll.offset_right = -36.0
	scroll.offset_top = 36.0
	scroll.offset_bottom = -130.0
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(scroll)
	var words = Label.new()
	words.text = Licenses.text()
	words.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	words.add_theme_font_override("font", BODY)
	words.add_theme_font_size_override("font_size", 18)
	words.add_theme_color_override("font_color", INK)
	scroll.add_child(words)
	var close = Button.new()
	close.text = L("닫기")
	close.add_theme_font_override("font", JUA)
	close.add_theme_font_size_override("font_size", 36)
	for state in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]: close.add_theme_color_override(state, INK)
	close.add_theme_stylebox_override("normal", boxes.button_primary)
	close.add_theme_stylebox_override("hover", boxes.button_primary)
	close.add_theme_stylebox_override("pressed", boxes.button_primary_pressed)
	close.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	close.anchor_left = 0.5
	close.anchor_right = 0.5
	close.anchor_top = 1.0
	close.anchor_bottom = 1.0
	close.offset_left = -150.0
	close.offset_right = 150.0
	close.offset_top = -112.0
	close.offset_bottom = -28.0
	close.pressed.connect(_close_license)
	panel.add_child(close)

func _close_license() -> void :
	if license_layer == null: return
	license_layer.queue_free()
	license_layer = null
	screen_guard = 0.3
	sound.play("wisp")



func _input(event: InputEvent) -> void :

	var press = (event is InputEventScreenTouch or event is InputEventMouseButton or event is InputEventKey) and event.pressed
	if held:
		if press: _hold(false)
		return

	if license_layer != null:
		if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE: _close_license()
		return

	if rank_naming and event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_ESCAPE: _back()
		return

	if event is InputEventMouseButton and event.pressed and book_page() != "" and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		book_scroll = clampf(book_scroll + ( - BOOK_WHEEL if event.button_index == MOUSE_BUTTON_WHEEL_UP else BOOK_WHEEL), 0.0, book_scroll_most())
		return

	if event is InputEventMouseButton and event.pressed and rank_shown() and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		_rank_roll(-3 if event.button_index == MOUSE_BUTTON_WHEEL_UP else 3)
		return

	if event is InputEventMouseButton and event.pressed and tower_looking() and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		var notch = event.factor if event.factor > 0.0 else 1.0
		_tower_look_roll(T.TOWER_LOOK_STEP * notch * (1.0 if event.button_index == MOUSE_BUTTON_WHEEL_UP else -1.0))
		return

	if event is InputEventMouseButton and event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN] and jar_can_zoom():
		var notch_k = pow(T.JAR_WHEEL, event.factor if event.factor > 0.0 else 1.0)
		_jar_zoom_at(make_input_local(event).position, jar_zoom * (notch_k if event.button_index == MOUSE_BUTTON_WHEEL_UP else 1.0 / notch_k))
		return

	if event is InputEventMagnifyGesture and jar_can_zoom():
		_jar_zoom_at(make_input_local(event).position, jar_zoom * event.factor)
		return

	if event is InputEventScreenTouch:
		if event.pressed: tap(make_input_local(event).position, event.index)
		else: lift(event.index)
	elif event is InputEventScreenDrag:
		move(make_input_local(event).position, event.index)
	elif event is InputEventMouseButton:

		if event.button_index != MOUSE_BUTTON_LEFT or event.device == InputEvent.DEVICE_ID_EMULATION: return
		mouse_at = make_input_local(event).position
		mouse_in = true
		if event.pressed: tap(mouse_at, MOUSE)
		else: lift(MOUSE)
	elif event is InputEventMouseMotion:
		if event.device == InputEvent.DEVICE_ID_EMULATION: return
		mouse_at = make_input_local(event).position
		mouse_in = true

		if event.button_mask & MOUSE_BUTTON_MASK_LEFT == 0: lift(MOUSE)
		else: move(mouse_at, MOUSE)
	elif event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE: _back()
		elif game_info_shown():
			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("game_info_close")
		elif rank_shown():

			match event.keycode:
				KEY_UP: _rank_roll(-1)
				KEY_DOWN: _rank_roll(1)
				KEY_PAGEUP: _rank_roll( - rank_rows())
				KEY_PAGEDOWN: _rank_roll(rank_rows())
				KEY_HOME: _rank_roll( - RANK_ROLL_ALL)
				KEY_END: _rank_roll(RANK_ROLL_ALL)
		elif tower_looking():

			match event.keycode:
				KEY_UP: _tower_look_roll(T.TOWER_LOOK_STEP)
				KEY_DOWN: _tower_look_roll( - T.TOWER_LOOK_STEP)
				KEY_PAGEUP: _tower_look_roll(view().y * 0.8)
				KEY_PAGEDOWN: _tower_look_roll( - view().y * 0.8)
				KEY_HOME: _tower_look_roll(tower_look.most)
				KEY_END: _tower_look_roll( - tower_look.most)
		elif mini_paused():

			if event.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER] and screen_guard <= 0.0: _press("pause_go")
		elif (jar_on() or tower_on() or dig_on() or cling_on()) and not settings_open and event.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER] and (jar.end >= 0.0 if jar_on() else (tower.end >= 0.0 if tower_on() else (dig.end >= 0.0 if dig_on() else cling.end >= 0.0))):

			var again = "jar_again" if jar_on() else ("tower_again" if tower_on() else ("dig_again" if dig_on() else ("cling_again" if cling_on() else "whack_again")))
			if button_rect(again).has_area() and screen_guard <= 0.0: _press(again)
		elif dig_asking() and not settings_open and event.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:

			if button_rect("dig_watch").has_area() and screen_guard <= 0.0: _press("dig_watch")
		elif cling_asking() and not settings_open and event.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:

			if button_rect("cling_watch").has_area() and screen_guard <= 0.0: _press("cling_watch")
		elif (tower_on() or dig_on() or cling_on()) and not settings_open and event.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]: _title_tap(Vector2.ZERO)
		elif settings_open or shop_open or dex_open or goals_open or market_open or crew_open or boost_open or trophy_open or rebirth_open or jar_on() or tower_on() or dig_on() or cling_on() or gazua_on(): return
		elif mini_resume_shown():

			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("resume_go")
		elif attend_shown():

			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("attend_go")
		elif rank_ask_shown():

			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("join_yes")
		elif pass_shown():

			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press(pass_enter_id())
		elif meet_shown():
			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _close_meet()
		elif artist_shown():

			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("artist_ok")
		elif code_tip_shown():
			if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("code_tip_ok")
		elif launch or launch_busy():

			if launch_shown() and event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and screen_guard <= 0.0: _press("launch_go")
		elif title and games_open and (event.keycode == KEY_LEFT or event.keycode == KEY_RIGHT):

			_press("page_prev" if event.keycode == KEY_LEFT else "page_next")
		elif title and games_open and game_page == 0 and (event.keycode == KEY_DOWN or event.keycode == KEY_UP):
			_press("spicy_down" if event.keycode == KEY_DOWN else "spicy_up")
		elif cling_from_shown() and (event.keycode == KEY_DOWN or event.keycode == KEY_UP):
			_press("cfrom_down" if event.keycode == KEY_DOWN else "cfrom_up")
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:

			if title: _press(GAME_STARTS[game_page] if games_open else "games")
			elif cleared: _press("endless")
			elif over: _press("again")
		elif event.keycode == KEY_R and not title:

			if over or cleared: _press("again")
			else:
				_open_settings(true)
				confirm = "again"


const CONFIRM_HEADS = {"again": "처음부터 다시 할까요?", "home": "판을 그만둘까요?", "main": "메인으로 갈까요?"}
const CONFIRM_YES = {"again": "다시 하기", "home": "그만두기", "main": "메인으로"}

const WINDOW_SOUND_BUTTONS = [
	"settings", "close", "credits", "close_credits", "artist", "artist_ok", "license", "launch_lang", 
	"ask_again", "ask_home", "ask_main", "ask_wipe", "no", 
	"rank_hub", "rank_game", "rank_pause", "rank_mini", "rank_close", 
	"rank_join", "rank_setup", "rank_setup_close", "rank_leave", "name_cancel", "join_yes", "join_no", 
	"backup_open", "backup_close", "backup_restore", "code_tip_ok", 
	"pass_open", "pass_close", "pass_ok", 
	"shop", "to_shop", "goals", "back", "market_close", 
	"crew", "crew_close", "boost", "boost_close", "trophy", "trophy_close", "rebirth", "rebirth_close", "rebirth_no", 
	"games", "games_close", "game_info", "game_info_close", "whack_start", "whack_again", "whack_close", "whack_diff_0", "whack_diff_1", "whack_diff_2", 
	"mini_pause", "pause_go", "pause_quit", "pause_main", "resume_go", "resume_quit", 
	"home", "jar_close", "tower_close", "dig_close", "cling_close", 
	"tower_look", "tower_look_back", "dig_watch", "dig_giveup", "cling_watch", "cling_giveup", 
	"gz_close", "gz_intro", 
]

func _press(id: String) -> void :
	if game_info_shown() and id != "game_info_close": return
	pressed_id = id
	pressed_left = 0.12
	press_age[id] = 0.0
	if id in ["start", "again", "home", "endless", "shop", "back", "goals", "to_shop", "ask_again", "ask_home", "ask_wipe", "yes", "no", "market_close", 
		"games", "games_close", "jar_start", "tower_start", "dig_start", "cling_start", "gazua_start", "whack_start", "jar_again", "tower_again", "dig_again", "cling_again", "whack_again", "crew", "crew_close", "boost", "boost_close", "trophy", "trophy_close", "rebirth", "rebirth_close", "rebirth_go", 
		"rebirth_yes", "rebirth_no", "rank_hub", "rank_game", "rank_pause", "rank_mini", "rank_close", "rank_join", "rank_setup", "rank_setup_close", "rank_rename", "rank_leave", 
		"name_cancel", "artist", "mini_pause", "pause_go", "pause_quit", "pause_main", "ask_main", "tower_look", "tower_look_back", "hub_home", "resume_go", "resume_quit", "join_yes", "join_no", 
		"pass_open", "pass_close", "pass_claim", "pass_skip", "pass_ok", "attend_go"]: screen_guard = 0.3

	if id != "meet_ok" and not (id == "feed" and food >= press_cost()):
		var window_sound = (
			id in WINDOW_SOUND_BUTTONS or id.begins_with("gz_shut")
			or (id == "attend_go" and attend_card_up())
			or (id == "rebirth_go" and can_rebirth())
			or (id == "rank_rename" and not rank.renamed_today())
		)
		sound.play("wisp" if window_sound else "ui")
	if id.begins_with("gz_"):
		if gazua != null: gazua.press(id)
		screen_guard = maxf(screen_guard, 0.15)
		return
	if id.begins_with("rank_") or id.begins_with("name_"):
		_rank_press(id)
		return
	if id.begins_with("backup_"):
		_backup_press(id)
		return
	if id == "again" or id == "start": _new_run()

	elif id == "home": _leave_run()
	elif id == "jar_again" or id == "tower_again" or id == "dig_again" or id == "cling_again": _mini_again()
	elif id == "launch_go": _launch_go()
	elif id == "launch_lang": _ask_lang()
	elif id == "resume_go" or id == "resume_quit": _mini_resume(id == "resume_quit")
	elif id == "join_yes" or id == "join_no":
		rank_ask = false
		if id == "join_yes": _open_name()
	elif id == "hub_home": _go_launch()
	elif id == "pass_open" or id == "pass_close":
		pass_open = id == "pass_open"
		pass_pick = 0
		pass_claim = {}
		pass_flip = -1.0
		if pass_open: pass_page = pass_home_page()

	elif id.begins_with("pass_cell_"):
		var k = int(id.trim_prefix("pass_cell_"))
		pass_pick = 0 if pass_pick == k else k
	elif id.begins_with("pass_tab_"): _pass_tab(int(id.trim_prefix("pass_tab_")))
	elif id == "pass_claim": _pass_claim()
	elif id == "pass_skip": _pass_claim_skip()
	elif id == "pass_ok": _pass_claim_done()
	elif id == "attend_go": _attend_press()
	elif id.begins_with("attend_dig_"): _attend_dig(int(id.trim_prefix("attend_dig_")))
	elif id == "endless": _go_endless()
	elif id == "settings": _open_settings(true)
	elif id == "credits": credits_open = true
	elif id == "close_credits": _close_credits()

	elif id == "artist":
		_open_settings(false)
		artist_again = true
		artist_age = 0.0
	elif id == "license": _open_license()
	elif id == "close": _open_settings(false)
	elif id == "meet_ok": _close_meet()
	elif id == "artist_go" or id == "ad_artist": _open_link(ARTIST_URL)
	elif id == "artist_ok": _close_artist()
	elif id == "code_tip_copy":
		_copy_text(Backup.shown(backup.code()))
		code_tip_note = BACKUP_COPIED
	elif id == "code_tip_ok": _close_code_tip()
	elif id == "buzz":
		buzz_on = not buzz_on
		_save_options()
		_buzz(60)
	elif id == "fps_open": fps_menu = not fps_menu
	elif id == "lang_open": lang_open = true
	elif id.begins_with("lang_set_") and id.trim_prefix("lang_set_") in Lang.CODES: set_lang(id.trim_prefix("lang_set_"))
	elif id == "lang_ok": _lang_done()
	elif id.begins_with("fps_") and int(id.substr(4)) in T.FPS_CHOICES:
		fps = int(id.substr(4))
		fps_menu = false
		_apply_fps()
		_save_options()
	elif id == "ask_again": confirm = "again"
	elif id == "ask_home": confirm = "home"
	elif id == "ask_main": confirm = "main"
	elif id == "ask_wipe" and title: confirm = "wipe"
	elif id == "no": confirm = ""
	elif id == "yes":
		var what = confirm

		if what == "rank_leave":
			confirm = ""
			rank.leave()
			_rank_say(L("랭킹을 그만뒀어요"))
			return
		if what == "wipe":
			wipe_all()
			return
		_open_settings(false)
		if what == "again": _new_run()
		elif what == "home": _leave_run()

		elif what == "main":
			go_home()
			_close_games()
	elif id == "to_shop":
		go_home()
		_open_games()
		game_page = 0
		shop_open = true
		looks_tab = false
	elif id == "shop":
		shop_open = true
		looks_tab = false
	elif id == "book_goals" or id == "book_dex": _show_book(book_hub(), id == "book_dex")
	elif id.begins_with("hdex_") and HUB_DEX_PAGES.has(id.trim_prefix("hdex_")):
		dex_page = id.trim_prefix("hdex_")
		dex_pick = -1
	elif id == "tab_kinds" or id == "tab_augs": dex_augs = id == "tab_augs"
	elif id.begins_with("tier_") and T.AUG_TIERS.has(id.trim_prefix("tier_")): dex_tier = id.trim_prefix("tier_")
	elif id == "goals": _open_book(false)
	elif id.begins_with("claim_"): _claim(id.substr(6))
	elif id.begins_with("dex_"): dex_pick = int(id.substr(4))
	elif id == "back": _back()
	elif id == "market_close": _close_market()
	elif id == "jar_close": _jar_close()
	elif id == "tower_close": _tower_close()
	elif id == "tower_look": _tower_look_open()
	elif id == "tower_look_back": _tower_look_close()
	elif id == "dig_close": _dig_close()
	elif id == "cling_close": _cling_close()
	elif id == "mini_pause": _mini_pause_open()
	elif id == "pause_go": _mini_pause_close()
	elif id == "pause_quit": _mini_quit()
	elif id == "pause_main": _mini_main()
	elif id.begins_with("dcard"): _dig_choose(int(id.substr(5)))
	elif id == "dig_watch": _dig_watch()
	elif id == "dig_giveup": _dig_giveup()
	elif id.begins_with("ccard"): _cling_choose(int(id.substr(5)))
	elif id == "cling_watch": _cling_watch()
	elif id == "cling_giveup": _cling_giveup()
	elif id.begins_with("whack_hole_"):
		if whack != null:
			var wi: int = int(id.substr(11))
			var g: int = whack.hit(wi)
			if g != 0: _whack_hit_fx(wi, g)
	elif id.begins_with("whack_diff_"):
		whack_diff = int(id.substr(11))
		if whack != null: _whack_close()
		_whack_open()
	elif id == "whack_again":
		_whack_close()
		_whack_open()
	elif id == "whack_close": _whack_close()
	elif id.begins_with("tcard"): _tower_choose(int(id.substr(5)))
	elif id.begins_with("jcard"): _jar_choose(int(id.substr(5)))
	elif id == "jar_help": _jar_help()
	elif id == "feed": _feed()
	elif id == "games": _open_games()
	elif id == "game_info": _set_game_info(true)
	elif id == "game_info_close": _set_game_info(false)
	elif id == "games_close": _close_games()
	elif id == "page_prev": _show_game(game_page - 1, -1.0)
	elif id == "page_next": _show_game(game_page + 1, 1.0)
	elif id.begins_with("page_"):

		var to = int(id.substr(5))
		_show_game(to, -1.0 if to == posmod(game_page - 1, GAME_TABS.size()) else 1.0)
	elif id == "crew": crew_open = true
	elif id == "crew_close": crew_open = false
	elif id.begins_with("hire_"): _hire(id.substr(5))
	elif id == "boost":
		boost_open = true
		boost_looks = false
	elif id == "boost_close": boost_open = false
	elif id == "btab_up" or id == "btab_looks": boost_looks = id == "btab_looks"

	elif id in ["boost_x1", "boost_x10", "crew_x1", "crew_x10"]:
		if id.begins_with("boost"): boost_ten = id.ends_with("x10")
		else: crew_ten = id.ends_with("x10")
		_save_progress()
	elif id == "hub_look":
		look_hub = not look_hub
		_save_progress()
	elif id.begins_with("boost_buy_"): _boost(id.trim_prefix("boost_buy_"))
	elif id == "trophy": _open_book(true)
	elif id == "trophy_close": trophy_open = false
	elif id.begins_with("trophy_claim_"): _trophy_claim(id.trim_prefix("trophy_claim_"))
	elif id == "rebirth":
		rebirth_open = true
		rebirth_ask = false
		seed_pick = _seed_first()
	elif id.begins_with("seed_pick_"): seed_pick = id.trim_prefix("seed_pick_")
	elif id == "rebirth_close": rebirth_open = false
	elif id == "rebirth_go":
		if can_rebirth(): rebirth_ask = true
		else: sound.play("hit", 1.8, -6.0)
	elif id == "rebirth_yes": _do_rebirth()
	elif id == "rebirth_no": rebirth_ask = false
	elif id.begins_with("seed_buy_"):
		var had = seeds
		_seed_buy(id.trim_prefix("seed_buy_"))
		if seeds < had: _glitter(seed_pic().get_center(), 12, ["9be37a", "ffd75e", "fff3c4"])

	elif id == "jar_start":
		if not _mini_unpark("jar"): _jar_open()
	elif id == "tower_start":
		if not _mini_unpark("tower"): _tower_open()
	elif id == "dig_start":
		if not _mini_unpark("dig"): _dig_open()
	elif id == "cling_start":
		if not _mini_unpark("cling"): _cling_open()
	elif id == "gazua_start": _gazua_open()
	elif id == "whack_start":
		if not _mini_unpark("whack"): _whack_open()
	elif id == "cfrom_down": _pick_cling_from(-1)
	elif id == "cfrom_up": _pick_cling_from(1)
	elif id == "spicy_down": _pick_spicy(-1)
	elif id == "spicy_up": _pick_spicy(1)
	elif id == "reroll": _reroll()
	elif id.begins_with("card"): _choose(int(id.substr(4)))
	elif id.begins_with("buy_"): _buy(id.substr(4))
	elif id.begins_with("look_"): _pick_look(id.substr(5))
	elif id == "tab_up" or id == "tab_looks": looks_tab = id == "tab_looks"
	elif id == "tab_buy" or id == "tab_more" or id == "tab_friends":
		friends_tab = id == "tab_friends"
		more_tab = id == "tab_more"
	elif id.begins_with("pal_"): _pal_buy(id.substr(4))


func tap(p: Vector2, who: int = MOUSE) -> void :
	drags.erase(who)
	holds.erase(who)
	swipes.erase(who)
	grabs.erase(who)
	rubs[who] = p
	if games_tip_shown(): games_tip_dim_off = true

	if launch_busy() and not settings_open and not artist_shown(): return

	if settings_open and not rank_shown():
		for bar in sliders():
			if bar.touch.has_point(p):
				drags[who] = bar.id
				_slide(bar.id, p)
				return


	if settings_open and fps_menu:
		for b in buttons():
			if b.id.begins_with("fps_") and b.id != "fps_open" and b.rect.has_point(p):
				if screen_guard <= 0.0: _press(b.id)
				return
		fps_menu = false
		return

	if gazua_on() and gazua != null and not settings_open and screen_guard <= 0.0 and gazua.pk_grab(p, who): return
	var catch_first = hub_shown() and (rare_hit(p) or meteor_hit(p) >= 0 or hub_ad_hit(p))
	var list = book_list_rect()
	for b in buttons():
		if catch_first and (b.id == "settings" or b.id == "hub_home"): continue

		if b.get("clip", false):
			if not list.has_point(p) or not b.rect.has_point(p): continue
			book_drags[who] = {"y": p.y, "from": book_scroll, "moved": false, "id": b.id}
			return
		if b.rect.has_point(p):
			if screen_guard <= 0.0:
				_press(b.id)
				if b.id == "feed": feed_holds[who] = {"t": 0.0, "next": T.FEED_HOLD_WAIT}
			return

	if mini_paused(): return
	if list.has_point(p):
		book_drags[who] = {"y": p.y, "from": book_scroll, "moved": false, "id": ""}
		return

	if rank_naming: return

	if rank_shown():
		if rank_list_rect().has_point(p): rank_drags[who] = [p.y, rank_scroll]
		return

	if game_info_shown(): return

	if artist_shown() or code_tip_shown(): return

	if mini_resume_shown() or rank_ask_shown() or pass_shown() or attend_shown(): return

	if launch:
		if launch_shown() and screen_guard <= 0.0: LaunchLook.poke(self, p)
		return
	if title and not settings_open and not shop_open and not dex_open and not goals_open:



		if games_shown():
			page_swipes[who] = p
			if not page_swipes.has(page_who):
				page_who = who
				page_grab = page_shift
				page_pull = Vector2.ZERO
		elif not games_open and not crew_open and not boost_open and not trophy_open and not rebirth_open: _title_tap(p, who)
		return

	if meet_shown():
		if screen_guard <= 0.0: _close_meet()
		return
	if settings_open or not playing(): return

	var cover = _pest_tap(p, who)
	if cover == "block": return

	var ad = null if cover == "grab" else _ad_at(p)
	if ad != null:
		if pc and ad_x_rect(ad).grow(T.PC_AD_X_SLACK).has_point(p):
			_ad_cleared(ad, 0.0)
			return
		if ad.skip and ad.age >= T.AD_SKIP_AFTER and skip_rect(ad).has_point(p):
			_ad_cleared(ad, 0.0)
			return
		if not ad.skip: swipes[who] = {"ad": ad, "x": p.x - ad.drag}

	if cart_here() and cart.age >= T.CART_DROP and cart_touch().has_point(p) and _under(p) == null:
		_open_market()
		return


	if not lost.is_empty() and lost.state == "fall" and lost_spot().distance_to(p) <= T.EVENTS.friend.size * 0.6 + T.EVENT_SLACK:
		_lost_tap()
		rings.append({"p": p, "age": 0.0, "r": 46.0, "hit": true, "wide": false})
		return

	var took = false
	var reach = tap_radius()
	for s in stars:
		if s.state != "fall" or star_spot(s).distance_to(p) > T.STAR_SIZE * 0.5 + T.STAR_SLACK + reach: continue
		_take_star(s)
		took = true

	reach = tap_radius()


	for d in drops:
		if d.state != "fall" or drop_spot(d).distance_to(p) > T.EVENTS.candy_rain.size * 0.5 + T.EVENT_SLACK + reach: continue
		_take_drop(d)
		took = true

	if not took:
		for sp in sprouts:
			if slot_spot(sp.slot).distance_to(p) > 52.0 + T.EVENT_SLACK: continue
			_grow_sprout(sp)
			took = true
			break

	var hits = []
	var blocked = []
	for l in luppyas:
		if l.state != "fall" or l.t < 0.0 or out_of_reach(l) or touch_gap(l, p) > reach + l.size * T.AREA_BODY: continue
		if hittable(l): hits.append(l)
		else: blocked.append(l)
	hits.sort_custom( func(a, b): return touch_gap(a, p) < touch_gap(b, p))

	hits = _ward_first(hits)

	var sad = hits.filter( func(l): return T.KINDS[l.kind].has("soothe"))
	if not sad.is_empty():
		holds[who] = sad[0]
		hits = hits.filter( func(l): return not T.KINDS[l.kind].has("soothe"))
		sound.play("ui", 0.7, -4.0)

	if area_left <= 0.0: hits = hits.slice(0, tap_most())

	rings.append({"p": p, "age": 0.0, "r": reach, "hit": took or not hits.is_empty() or not sad.is_empty(), "wide": area_left > 0.0})
	for l in blocked: l.ting = 0.25
	if hits.is_empty():
		if not blocked.is_empty(): sound.play("hit", 1.8, -6.0)
		elif not took and sad.is_empty(): sound.play("ui", 0.8, -8.0)
		return
	for l in hits: _hit(l, true)



func _sweep(p: Vector2) -> void :
	if _pest_blocks(p): return
	var reach = area_radius()
	var any = false
	for s in stars:
		if s.state != "fall" or star_spot(s).distance_to(p) > T.STAR_SIZE * 0.5 + T.STAR_SLACK + reach: continue
		_take_star(s)
		any = true
	for d in drops:
		if d.state != "fall" or drop_spot(d).distance_to(p) > T.EVENTS.candy_rain.size * 0.5 + T.EVENT_SLACK + reach: continue
		_take_drop(d)
		any = true


	var hits = luppyas.filter( func(l): return l.swept <= 0.0 and hittable(l) and not T.KINDS[l.kind].has("soothe") and not T.KINDS[l.kind].has("mash") and touch_gap(l, p) <= reach + l.size * T.AREA_BODY)
	hits.sort_custom( func(a, b): return touch_gap(a, p) < touch_gap(b, p))
	for l in _ward_first(hits):
		l.swept = T.PC_SWEEP_SAME
		_hit(l)
		any = true
	if any: rings.append({"p": p, "age": 0.0, "r": reach, "hit": true, "wide": true})


func _ward_first(hits: Array) -> Array:
	for l in hits:
		if l.kind == "ward": return [l]
	return hits


func _under(p: Vector2):
	var best = null
	var best_d = INF
	for l in luppyas:
		if not hittable(l): continue
		var d = touch_gap(l, p)
		if d <= l.size * 0.5 + finger_slack() and d < best_d:
			best = l
			best_d = d
	return best


func move(p: Vector2, who: int = MOUSE) -> void :
	if settings_open and drags.has(who): _slide(drags[who], p)

	if swipes.has(who): swipes[who].ad.drag = p.x - swipes[who].x
	if grabs.has(who): _pest_move(p, who)
	if rubs.has(who): rubs[who] = p
	if gazua != null: gazua.pk_move(p, who)
	if jar != null and jar_fingers.has(who):
		jar_fingers[who] = p
		if not jar_pinch.is_empty() and (who == jar_pinch.a or who == jar_pinch.b): _jar_pinch_move()
	if jar != null and jar_aim == who: _jar_point(p)

	if book_drags.has(who):
		var d: Dictionary = book_drags[who]
		if absf(p.y - d.y) > BOOK_DRAG: d.moved = true
		if d.moved: book_scroll = clampf(d.from + d.y - p.y, 0.0, book_scroll_most())

	if tower != null and not tower_look.is_empty() and tower_look.drags.has(who): _tower_look_move(p, who)

	if rank_drags.has(who) and rank_shown():
		var from: Array = rank_drags[who]
		var was = rank_scroll
		rank_scroll = clampi(int(from[1]) + roundi((float(from[0]) - p.y) / RANK_ROW), 0, rank_scroll_most())
		if rank_scroll != was: rank_moved = true

	if page_swipes.has(who) and who == page_who:
		page_pull = p - page_swipes[who]
		page_shift = clampf(page_grab + page_pull.x / page_reach(), -1.0, 1.0)


func lift(who: int = MOUSE) -> void :

	if book_drags.has(who):
		var d: Dictionary = book_drags[who]
		book_drags.erase(who)
		if not d.moved and d.id != "" and screen_guard <= 0.0: _press(d.id)
	holds.erase(who)
	feed_holds.erase(who)
	rubs.erase(who)
	if gazua != null: gazua.pk_lift(who)

	if who == page_who and page_swipes.has(who):
		if games_shown() and absf(page_pull.x) >= GAME_SWIPE and absf(page_pull.x) > absf(page_pull.y) * 1.2:
			var turn = -1 if page_pull.x > 0.0 else 1
			_show_game(game_page + turn, float(turn))
			sound.play("ui")
		else: _page_let_go()
	page_swipes.erase(who)
	rank_drags.erase(who)
	if tower != null and not tower_look.is_empty() and tower_look.drags.has(who): _tower_look_lift(who)

	jar_fingers.erase(who)
	if not jar_pinch.is_empty() and (who == jar_pinch.a or who == jar_pinch.b): jar_pinch = {}

	if jar != null and jar_aim == who:
		jar_aim = null
		if jar.hand == Jar.HELP:
			jar.help_lift()
			if jar.help_pick != null: sound.play("sy_pop", 1.4, -8.0)
		else:
			jar.release()
			sound.play("pick", 1.1, -8.0)
	if grabs.has(who): _pest_lift(who)
	if swipes.has(who):
		var ad = swipes[who].ad
		swipes.erase(who)
		if absf(ad.drag) >= T.AD_SWIPE: _ad_cleared(ad, signf(ad.drag))
	if not drags.has(who): return
	drags.erase(who)
	_save_options()


func _slide(id: String, p: Vector2) -> void :
	for bar in sliders():
		if bar.id != id: continue
		var raw = clampf((p.x - bar.track.position.x) / bar.track.size.x, 0.0, 1.0)
		var value = raw if raw <= 0.0 or raw >= 1.0 else clampf(snappedf(raw, T.VOLUME_STEP), 0.0, 1.0)
		if is_equal_approx(value, bar.value): return
		if id == "music": sound.set_music(value)
		else:
			sound.set_sfx(value)
			sound.play("ui")

func _take_star(s: Dictionary) -> void :
	var at = star_spot(s)
	s.at = at
	s.state = "taken"
	s.age = 0.0
	if s.get("kind", "star") != "star":
		_take_item(s.kind, at)
		return
	area_left = area_time()
	area_pop = 1.0
	_sparkle(at, 12, STAR_TINT)
	sound.play("prey")

	if aug("galaxy") > 0:
		rings.append({"p": at, "age": 0.0, "r": 460.0, "hit": true, "wide": true, "burst": true})
		floats.append({"p": at - Vector2(0.0, T.STAR_SIZE * 0.4 + 52.0), "text": L(T.AUGMENTS.galaxy.name) + "!", "age": 0.0, "gold": true})

		for n in range(int(aug_total("galaxy"))):
			for o in luppyas.filter( func(o): return hittable(o) and splash_can_hit(o)): _hit(o)


func _take_item(kind: String, at: Vector2) -> void :
	var item = T.ITEMS[kind]

	floats.append({"p": at - Vector2(0.0, T.STAR_SIZE * 0.4), "text": L(item.say) + (L(" %s초") % num_text(item_time(kind)) if item.has("time") else ""), "age": 0.0, "gold": true})
	_sparkle(at, 12, Color(item.color))
	rings.append({"p": at, "age": 0.0, "r": 460.0, "hit": true, "wide": true, "tint": item.color})
	sound.play("prey", 1.1)
	if kind == "ice":
		for l in luppyas: _freeze(l, item_time(kind))
	elif kind == "bread": bread_left = item_time(kind)
	elif kind == "boom":
		sound.play("crit", 0.8)
		_buzz(T.BUZZ_KING)
		for o in luppyas.duplicate():
			if o.state == "fall" and o.t >= 0.0 and not o.king and not out_of_reach(o) and splash_can_hit(o) and not T.KINDS[o.kind].has("mash"): _catch(o)


func _freeze(l: Dictionary, time: float) -> void :
	if l.state != "fall" or l.king or l.t < 0.0: return
	l.frozen = maxf(l.frozen, time)
	l.pop = 1.0


func _lost_tap() -> void :
	lost.taps += 1
	lost.pop = 1.0
	_sparkle(lost_spot(), 4, Color(T.FRIENDS[lost.id].color).lightened(0.3))
	if lost.taps < T.EVENTS.friend.taps:
		sound.play("sy_pop", 0.8 + 0.1 * lost.taps)
		return
	lost.at = lost_spot()
	lost.state = "taken"
	lost.age = 0.0

	var who: String = lost.id if pal_block(lost.id) == "" else pal_offer()
	if who != "": _pal_gain(who)
	else:
		_earn(T.FRIEND_COST / 2)
		floats.append({"p": lost.at - Vector2(0.0, 60.0), "text": "+%s" % comma(T.FRIEND_COST / 2), "age": 0.0, "gold": true})
	sound.play("jackpot")


func _pal_act(id: String) -> bool:
	var from = pal_spot(id) - Vector2(0.0, T.FRIEND_SIZE * 0.5)
	var near = luppyas.filter( func(l): return l.state == "fall" and not l.king and l.t >= 0.0 and not out_of_reach(l) and buddy_reach(l))
	if id == "cannon":

		var radius = pal_value(id, "radius")
		var best = null
		var most = 0
		for l in near:
			if warded(l) or not pal_can_hit(l): continue
			var n = near.filter( func(o): return pal_can_hit(o) and spot(o).distance_to(spot(l)) <= radius).size()
			if n > most:
				most = n
				best = l
		if best == null: return false
		zaps.append({"from": from, "to": spot(best), "age": 0.0})
		_burst(spot(best), radius, pal_hits(), true)
	elif id == "push":
		var low = near.filter( func(l): return l.t >= T.FRIENDS.push.from and l.digging < 0.0 and l.fishing < 0.0)
		if low.is_empty(): return false
		for l in low:
			l.t = maxf(0.0, l.t - pal_value(id, "push"))
			l.pop = 1.0
		rings.append({"p": Vector2(col_x() + T.COLUMN_W * 0.5, land_y()), "age": 0.0, "r": 420.0, "hit": true, "wide": true, "tint": T.FRIENDS.push.color})
		sound.play("hit", 0.7, -3.0)
		_pushed(low)
	elif id == "ice":
		var warm = near.filter( func(l): return l.frozen <= 0.0)
		if warm.is_empty(): return false
		warm.sort_custom( func(a, b): return a.t > b.t)
		var chilled = warm.slice(0, int(pal_value(id, "count")))
		for l in chilled:
			zaps.append({"from": from, "to": spot(l), "age": 0.0, "tint": T.FRIENDS.ice.color})
			_freeze(l, T.FRIENDS.ice.time)
		sound.play("prey", 1.1, -6.0)

		var aims = chilled.filter( func(l): return not warded(l) and pal_can_hit(l))
		if pair_on("crash") and not aims.is_empty():
			zaps.append({"from": pal_spot("cannon") - Vector2(0.0, T.FRIEND_SIZE * 0.5), "to": spot(aims[0]), "age": 0.0})
			friend_pop["cannon"] = 1.0
			_burst(spot(aims[0]), pal_value("cannon", "radius"), pal_hits(), true)
	elif id == "pick":

		var low = null
		for s in stars:
			if s.state == "fall" and s.t >= 0.3 and (low == null or s.t > low.t): low = s
		var at = Vector2.ZERO
		if low != null:
			at = star_spot(low)
			zaps.append({"from": from, "to": at, "age": 0.0, "tint": T.FRIENDS.pick.color})
			_take_star(low)
		else:
			for d in drops:
				if d.state == "fall" and d.t >= 0.3 and (low == null or d.t > low.t): low = d
			if low == null: return false
			at = drop_spot(low)
			zaps.append({"from": from, "to": at, "age": 0.0, "tint": T.FRIENDS.pick.color})
			_take_drop(low)

		if pair_on("gift"):
			friend_pop["cannon"] = 1.0
			_burst(at, T.FRIEND_PAIRS.gift.value, pal_hits(), true)
	friend_pop[id] = 1.0
	return true


func _pushed(low: Array) -> void :
	for l in low:
		if l.state != "fall": continue
		if pair_on("slip"): _freeze(l, T.FRIEND_PAIRS.slip.value)
		if pair_on("shake"):
			_earn(pair_candy())
			floats.append({"p": spot(l) - Vector2(0.0, l.size * 0.4), "text": "+%s" % comma(pair_candy()), "age": 0.0, "gold": false, "small": true})
		if pair_on("shove") and not warded(l) and pal_can_hit(l):
			zaps.append({"from": pal_spot("cannon") - Vector2(0.0, T.FRIEND_SIZE * 0.5), "to": spot(l), "age": 0.0})
			friend_pop["cannon"] = 1.0
			for k in range(pal_hits()): _hit(l)


func _cheer() -> void :
	if cheering or (buddy_gap() <= 0.0 and friends.is_empty()): return
	cheering = true
	_shout(L("친구 신바람!"))
	if buddy_gap() > 0.0:
		var wait = buddy_left
		_buddy_catch()
		buddy_left = wait
	for id in friends.keys(): _pal_act(id)
	cheering = false


func _hit(l: Dictionary, press: bool = false) -> void :

	if l.state != "fall": return
	var kind = T.KINDS[l.kind]


	if kind.has("soothe") or (kind.has("mash") and not press):
		l.ting = 0.25
		return


	var before: int = l.hp
	var power: int = 1 if kind.has("mash") else power_on(l) + hard_hit(l)
	l.hp -= mini(power, l.hp - 1) if l.asleep else power
	l.flash = T.FLASH
	l.pop = 1.0

	if kind.has("mash"): _mash_candy(l, before - maxi(l.hp, 0))

	if l.asleep:
		l.asleep = false
		l.fall *= kind.wake
		if l.hp > 0:
			sound.play("hit", 0.8, -2.0)
			return
	if l.hp > 0 and kind.has("mash"):

		if combo > 0: combo_left = combo_window()
		sound.play("sy_pop", 0.85 + 0.06 * (l.max_hp - l.hp), -2.0)
		return
	if l.hp > 0:

		if not l.king and l.digging < 0.0 and l.fishing < 0.0: l.t = maxf(0.0, l.t - T.KNOCK)
		sound.play("hit", 1.0, -2.0)
		_sparkle(spot(l), 3, Color.WHITE)
		if l.chief: _leap_check(l)
		elif l.king: _roar_check(l)
		return
	_catch(l)



func _leap_check(l: Dictionary) -> void :
	if l.leap >= 0.0: return
	l.struck += 1
	if l.struck < T.CHIEF_LEAP_HITS: return
	l.struck = 0
	l.leap = 0.0
	l.leap_from = l.x
	var margin = l.size * 0.5 + l.sway + 6.0
	var to: float = l.x
	for i in range(8):
		to = rng.randf_range(margin, T.COLUMN_W - margin)
		if absf(to - l.x) >= T.CHIEF_LEAP_MIN: break
	if absf(to - l.x) < T.CHIEF_LEAP_MIN: to = margin if l.x > T.COLUMN_W * 0.5 else T.COLUMN_W - margin
	l.leap_to = to
	sound.play("ui", 0.8, -3.0)


func _leap_land(l: Dictionary) -> void :
	l.x = l.leap_to
	l.leap = -1.0
	l.struck = 0
	l.pop = 1.0
	var texture: Texture2D = l.art
	_sparkle(spot(l) + Vector2(0.0, l.size * texture.get_height() / texture.get_width() * 0.42), 8, Color.WHITE)
	sound.play("hit", 0.7, -2.0)


func _roar_check(l: Dictionary) -> void :
	var passed = mini(king_roars(), int((1.0 - float(l.hp) / l.max_hp) * (king_roars() + 1)))
	if passed <= l.roars: return
	l.roars = passed
	l.roar = T.KING_ROAR_TIME

	rings.append({"p": spot(l), "age": 0.0, "r": l.size * 0.9, "hit": true, "wide": true, "burst": true})
	_buzz(T.BUZZ_KING)
	_spawn_group()



func _catch(l: Dictionary) -> void :
	if l.kind != "ward":
		_catch_now(l)
		return
	var before = spared
	var at = spot(l)
	spared = before + luppyas.filter( func(o): return o.state == "fall" and o.t >= 0.0 and not o.king and o.kind != "ward" and spot(o).distance_to(at) <= T.KINDS.ward.ward)
	_catch_now(l)
	spared = before

func _catch_now(l: Dictionary) -> void :
	var at = spot(l)
	l.at = at
	l.state = "caught"
	l.age = 0.0
	combo = combo + 1 if combo_left > 0.0 else 1
	combo_left = combo_window()
	combo_pop = 1.0
	best_combo = maxi(best_combo, combo)
	_stat("catch")
	_stat_max("combo", combo)

	var iced: bool = l.frozen > 0.0
	l.frozen = 0.0

	var hot = fever_left > 0.0
	var gain = maxi(l.value, int(round(l.value * combo_mult() * candy_mult() * (frozen_candy() if iced else 1.0) * (T.FEVER_CANDY if hot else 1.0))))

	var lucky = aug("jackpot") > 0 and rng.randf() < aug_total("jackpot") / 100.0
	if lucky: gain *= int(T.AUGMENTS.jackpot.also)
	if iced:
		_sparkle(at, 8, ICE)
		sound.play("crit", 1.35, -9.0)
	_earn(gain)
	caught += 1

	if endless:
		endless_caught += 1
		if endless_caught % T.SHARD_CATCHES == 0: _shard(1)
	var dex_id = GOLD_ID if l.gold else l.kind
	var stars_before = dex_stars(dex_id)

	var meeting = meets_on and not known(dex_id) and dex_id != "twinlet"
	if meets_on and not known(dex_id):
		met[dex_id] = true
		unsaved = true
		if meeting: meet_due.append(dex_id)
	if dex.get(dex_id, 0) == 0: found.append(dex_id)
	_log_count("종류별 잡음", dex_id)
	dex[dex_id] = mini(dex.get(dex_id, 0) + 1, 999999999)
	var king_down = l.king

	var shiny: bool = l.gold or l.gilt
	if lucky:
		floats.append({"p": at - Vector2(0.0, l.size * 0.36), "text": L("대박! +%s") % comma(gain), "age": 0.0, "gold": true, "big": true})
		_glitter(at, 16, ["ffe08a", "ffd75e", "fff3c4"])
		rings.append({"p": at, "age": 0.0, "r": 120.0, "hit": true, "wide": true, "tint": "ffd75e"})
		sound.play("jackpot", 1.15)
	else: floats.append({"p": at - Vector2(0.0, l.size * 0.36), "text": "+%s" % comma(gain), "age": 0.0, "gold": shiny or king_down})

	var lift = 52.0
	if dex_stars(dex_id) > stars_before and not (meeting and stars_before == 0):
		floats.append({"p": at - Vector2(0.0, l.size * 0.36 + lift), "text": L("새 루뺘 발견!") if stars_before == 0 else L("도감 별!"), "age": 0.0, "gold": true})
		sound.play("jackpot", 1.3, -5.0)
		lift += 52.0

	if luck_on and luck_rng.randf() * 100.0 < T.LUCK_CATCH:
		luck_got += 1
		floats.append({"p": at - Vector2(0.0, l.size * 0.36 + lift), "text": L("행운 +1"), "age": 0.0, "gold": true})
		_sparkle(at, 8, Color("8fdc6a"))
		sound.play("prey", 1.1, -6.0)

	if zest() > zest_seen:
		_shout(L("신바람 %d단!") % zest())
		sound.play("prey", 1.0 + 0.025 * zest(), -3.0)
	zest_seen = zest()
	for i in range(mini(T.BITS_MAX, 1 + gain / 2)):
		bits.append({"from": at + Vector2(rng.randf_range(-26.0, 26.0), rng.randf_range(-26.0, 26.0)), "age": -0.035 * i, "bend": rng.randf_range(-90.0, 90.0)})
	if l.gold or king_down: _sparkle(at, 24 if king_down else 10, Color("ffe08a"))
	elif l.gilt: _glitter(at, 8, ["ffe08a", "ffd75e"])
	else: _look_burst(at)
	sound.play("pick", 1.0 + mini(combo - 1, T.PITCH_STEPS) * T.PITCH_STEP, 0.0, true)
	if l.gold or king_down: sound.play("jackpot")
	var kind = T.KINDS[l.kind]
	if kind.has("split"):

		var n = kind.get("split_n", 2)
		var x = at.x - col_x()
		for i in range(n):
			var side = (i - (n - 1) * 0.5) * (T.SPLIT_SIDE if n <= 2 else 110.0)
			var piece = _make(kind.split, x + side, maxf(0.0, minf(l.t - T.SPLIT_HOP, T.SPLIT_CEIL)))
			piece.group = l.group
			piece.from = at
			piece.hop = 0.0
	if kind.has("replant") and _replant(kind.replant) > 0: sound.play("paid")

	if l.gold and aug("gold_candy") > 0: _replant(int(aug_total("gold_candy")))
	if aug("beat") > 0 and combo % int(aug_total("beat")) == 0 and _replant(1) > 0: sound.play("paid", 1.2, -4.0)

	if l.echo: pass
	elif kind.has("burst"):
		_log_count("펑", "펑 루뺘")
		_burst(at, kind.burst)


	elif T.KINDS[l.kind].hp > 1 and aug("fireworks") > 0 and rng.randf() < aug_total("fireworks") / 100.0:
		_log_count("펑", "폭죽 손끝")
		_burst(at, T.POP_RADIUS)
	elif not king_down and aug("pop") > 0 and rng.randf() < aug_total("pop") / 100.0:
		_log_count("펑", "펑펑 손끝")
		_burst(at, T.POP_RADIUS)

	if king_down and l.chief:
		chiefs_caught += 1
		_buzz(T.BUZZ_KING)
	elif king_down:
		kings_caught += 1
		_stat("king")
		_buzz(T.BUZZ_KING)


		if endless:
			_shard(T.SHARD_KING)
			floats.append({"p": at - Vector2(0.0, l.size * 0.6), "text": L("별의 소리 +%d") % T.SHARD_KING, "age": 0.0, "gold": true})
			if king_cards < T.KING_CARDS:
				king_cards += 1
				_open_pick()
			_cart_in()
			cart_next = clock + T.CART_ENDLESS_EVERY
	if king_down: _log_add("왕 처치", {"시각": snappedf(clock, 0.1), "대장": l.chief})

	if aug("midas") > 0 and combo % int(aug_total("midas")) == 0: _gild(at)

	if aug("chain") > 0 and not l.echo: _chain(at)

	if fever_on:
		if hot:
			if not l.echo: _fever_burst(at)
		elif fever_left <= 0.0:
			fever += 1
			fever_pop = 1.0
			if fever >= fever_goal(): _start_fever()
	if bonus_on and combo % T.COMBO_GIFT_EVERY == 0: _combo_gift()
	if combo % T.FRIEND_CHEER == 0: _cheer()


static func perfect_line(gain: int) -> String:
	return L("퍼펙트 웨이브! 별사탕 +%s") % comma(gain)


static func perfect_banner(gain: int) -> Dictionary:
	return {"title": L("퍼펙트!"), "line": L("별사탕 +%s") % comma(gain), "tone": "good"}

func _combo_gift() -> void :
	var gain = combo_gift(combo)
	_earn(gain)
	var mid = slot_center()
	_shout(L("콤보 %d! +%s") % [combo, comma(gain)])
	_glitter(mid, 14, ["ffe08a", "ffd75e", "fff3c4"])
	for i in range(T.BITS_MAX): bits.append({"from": mid + Vector2(fx_rng.randf_range(-90.0, 90.0), fx_rng.randf_range(-20.0, 20.0)), "age": -0.04 * i, "bend": fx_rng.randf_range(-90.0, 90.0)})
	sound.play("paid", 1.25, -3.0)


func _wave_bonus() -> void :
	var clean = wave_lost == 0
	wave_lost = 0
	if not bonus_on or not clean: return
	var gain = perfect_bonus(wave() + 1)
	_earn(gain)
	_stat("perfect")

	perfect_gain = gain
	_glitter(Vector2(col_x() + T.COLUMN_W * 0.5, ground_y() - 60.0), 18, ["ffe08a", "ffd75e", "fff3c4"])
	sound.play("jackpot", 1.1, -2.0)



func _spread(targets: Array) -> void :
	for o in targets:
		if o.state != "fall": continue
		o.echo = true
		_hit(o)
		if o.state == "fall": o.echo = false


func _chain(at: Vector2) -> void :
	var near = luppyas.filter( func(o): return hittable(o) and splash_can_hit(o) and not T.KINDS[o.kind].has("soothe") and not T.KINDS[o.kind].has("mash") and spot(o).distance_to(at) <= T.CHAIN_REACH)
	if near.is_empty(): return
	near.sort_custom( func(a, b): return spot(a).distance_to(at) < spot(b).distance_to(at))
	near = near.slice(0, int(aug_total("chain")))
	for o in near: zaps.append({"from": at, "to": spot(o), "age": 0.0, "tint": "9fe8ff", "jag": [fx_rng.randf_range(-1.0, 1.0), fx_rng.randf_range(-1.0, 1.0), fx_rng.randf_range(-1.0, 1.0)]})
	sound.play("crit", 1.3, -9.0)
	_spread(near)


func _gild(at: Vector2) -> void :
	var near = luppyas.filter( func(o): return o.state == "fall" and o.t >= 0.0 and not o.king and not o.gold and not o.gilt)
	near.sort_custom( func(a, b): return spot(a).distance_to(at) < spot(b).distance_to(at))
	_log_count("횟수", "황금 손길")
	for o in near.slice(0, int(T.AUGMENTS.midas.also)):
		o.gilt = true
		o.value = maxi(o.value, T.GOLD_VALUE)
		o.pop = 1.0
	_shout(L(T.AUGMENTS.midas.name) + "!", true)
	rings.append({"p": at, "age": 0.0, "r": 520.0, "hit": true, "wide": true, "tint": "ffd75e"})
	sound.play("jackpot", 0.85)


func _start_fever() -> void :
	_log_count("횟수", "피버")
	fever = 0
	fever_need = mini(T.FEVER_MOST, fever_need + T.FEVER_GROW)
	fever_left = T.FEVER_TIME
	_stat("fever")
	var mid = slot_center()
	_shout(L("피버!"), true)
	_glitter(mid, 30, ["ffe08a", "ffb52e", "ff8a5c", "fff3c4"])
	rings.append({"p": mid, "age": 0.0, "r": 460.0, "hit": true, "wide": true, "tint": "ffb52e"})
	sound.play("jackpot", 1.3)
	sound.play("prey", 1.1, -4.0)
	_buzz(T.BUZZ_KING)


func _fever_burst(at: Vector2) -> void :
	var near = luppyas.filter( func(o): return o.state == "fall" and o.t >= 0.0 and not warded(o) and not out_of_reach(o) and splash_can_hit(o) and spot(o).distance_to(at) <= T.FEVER_POP + o.size * T.AREA_BODY)
	rings.append({"p": at, "age": 0.0, "r": T.FEVER_POP, "hit": true, "wide": true, "tint": "ffb52e"})
	if near.is_empty(): return
	sound.play("sy_pop", 1.5, -8.0)
	_spread(near)



func _potato_candy() -> void :
	var n = potatoes_left()
	if n == 0: return
	var total = potato_yield()
	var j = 0
	for i in range(slots.size()):
		if not slots[i]: continue
		var wait = T.POTATO_CANDY_STAGGER * j
		hops[i] = - wait

		pops.append({"slot": i, "n": total * (j + 1) / n - total * j / n, "age": - wait - T.POTATO_HOP * 0.4})
		j += 1
	_earn(total)
	sound.play("sy_pop", 1.3, -12.0)

	if aug("spud") > 0:
		var shots = 0
		for i in range(slots.size()):
			if not slots[i]: continue
			for k in range(int(aug_total("spud"))):
				var aim = _spud_aim()
				if aim == null: break
				zaps.append({"from": slot_spot(i) - Vector2(0.0, 34.0), "to": spot(aim), "age": 0.0, "tint": "ff9a4a"})
				_hit(aim)
				shots += 1
		if shots > 0: sound.play("crit", 1.3, -6.0)


func _spud_aim():
	var best = null
	for o in luppyas:
		if not hittable(o) or not splash_can_hit(o) or o.king or T.KINDS[o.kind].has("soothe") or T.KINDS[o.kind].has("mash"): continue
		if best == null or o.t > best.t: best = o
	if best != null: return best
	var boss = king()
	return boss if boss != null and hittable(boss) else null


static func hop_pose(age: float) -> Array:
	if age < 0.0 or age >= T.POTATO_HOP: return [0.0, 1.0, 1.0]
	var k = age / T.POTATO_HOP
	if k < 0.55:
		var up_k = sin(k / 0.55 * PI)
		return [up_k * T.POTATO_JUMP, 1.0 - 0.08 * up_k, 1.0 + 0.1 * up_k]
	var v = (k - 0.55) / 0.45
	var squash = sin(v * PI) * (1.0 - v * 0.4)
	return [0.0, 1.0 + 0.2 * squash, 1.0 - 0.24 * squash]


func _earn(gain: int) -> void :
	candy += gain
	earned += gain
	_stat_max("candy", earned)


func _shard(n: int) -> void :
	endless_shards += n
	shard_pop = 1.0




func _burst(at: Vector2, radius: float, hits: int = 1, _pal: bool = false) -> void :
	rings.append({"p": at, "age": 0.0, "r": radius, "hit": true, "wide": true, "burst": true})
	_sparkle(at, 14, Color("ffb37a"))
	sound.play("crit")

	var near = luppyas.filter( func(o): return o.state == "fall" and o.t >= 0.0 and not warded(o) and not out_of_reach(o) and splash_can_hit(o) and spot(o).distance_to(at) <= radius + o.size * T.AREA_BODY)

	for k in range(hits): _spread(near)

func _sparkle(at: Vector2, count: int, color: Color) -> void :
	for i in range(count):
		var dir = Vector2.from_angle(rng.randf() * TAU)
		sparks.append({"p": at + dir * 14.0, "v": dir * rng.randf_range(150.0, 360.0), "age": 0.0, "life": rng.randf_range(0.3, 0.55), "color": color, 
			"size": rng.randf_range(22.0, 40.0)})


func _glitter(at: Vector2, count: int, hues: Array) -> void :
	for i in range(count):
		var dir = Vector2.from_angle(fx_rng.randf() * TAU)
		sparks.append({"p": at + dir * 14.0, "v": dir * fx_rng.randf_range(180.0, 480.0), "age": 0.0, "life": fx_rng.randf_range(0.45, 0.85), 
			"color": Color(hues[i % hues.size()]), "size": fx_rng.randf_range(26.0, 46.0), "shape": "star", "turn": fx_rng.randf_range(-0.4, 0.4), 
			"spin": fx_rng.randf_range(-3.0, 3.0)})


func _look_burst(at: Vector2) -> void :
	var lk = T.LOOKS[look]
	var kinds: Array = lk.get("shapes", [lk.shape])
	for i in range(lk.count):
		var dir = Vector2.from_angle(fx_rng.randf() * TAU)
		sparks.append({"p": at + dir * 14.0, "v": dir * fx_rng.randf_range(150.0, 360.0) * lk.get("speed", 1.0), "age": 0.0, 
			"life": fx_rng.randf_range(0.3, 0.55) * lk.get("life", 1.0), "color": Color(lk.colors[fx_rng.randi() % lk.colors.size()]), 
			"size": fx_rng.randf_range(lk.small, lk.big), "shape": kinds[i % kinds.size()], "turn": fx_rng.randf_range(-0.4, 0.4), 
			"spin": fx_rng.randf_range(-1.0, 1.0) * lk.get("spin", 0.0), "weight": lk.get("weight", 1.0)})

		if lk.get("soft", false):
			var s: Dictionary = sparks[-1]
			s["soft"] = true
			s["phase"] = fx_rng.randf() * TAU
			s["drag"] = lk.get("drag", 3.0)
			s["life"] = fx_rng.randf_range(0.75, 1.05) * lk.get("life", 1.0)
			s["v"] = dir * fx_rng.randf_range(260.0, 520.0) * lk.get("speed", 1.0)


static func look_ring(id: String, now: float) -> Color:
	var hex: String = T.LOOKS[id].ring
	if hex == "": return Color.from_hsv(fmod(now * 0.8, 1.0), 0.55, 1.0)
	return Color(hex)


func _cleared_run() -> void :
	if endless or cleared or clear_wait >= 0.0 or over_wait >= 0.0 or potatoes_left() == 0: return
	clear_wait = T.CLEAR_WAIT

	for l in luppyas:
		if l.state == "fall" and l.t >= 0.0: _glitter(spot(l), 5, ["ffffff", "fff3c4"])
	luppyas = luppyas.filter( func(l): return l.state != "fall")
	_glitter(slot_center(), 30, ["ffe08a", "ffd75e", "ff9ec4", "9fd8ff", "fff3c4"])
	rings.append({"p": slot_center(), "age": 0.0, "r": 460.0, "hit": true, "wide": true, "tint": "ffd75e"})
	sound.play("jackpot", 1.0)
	_buzz(T.BUZZ_KING)



const CLEAR_POPS = [0.55, 1.1, 1.65]


func clear_age() -> float:
	return T.CLEAR_WAIT - clear_wait if clear_wait >= 0.0 and not cleared else -1.0

func clear_title() -> String:
	return L("%s 버텼다!") % span_text(T.RUN_TIME)

func clear_line() -> String:
	if run_lost == 0: return L("고구마를 하나도 안 뺏겼어요!")
	return L("고구마 %d개를 지켰어요") % potatoes_left()


func _draw_clear_burst() -> void :
	var u = clear_age()
	var a = minf(1.0, u / 0.25) * minf(1.0, clear_wait / 0.3)
	var long = 700.0 * (0.55 + 0.45 * boing(minf(1.0, u / 0.5)))
	_dst(slot_center(), u * 0.5)
	draw_texture_rect(art.burst, Rect2( - long * 0.5, - long * 0.5, long, long), false, Color(1.0, 0.86, 0.4, 0.5 * a))
	_dst(Vector2.ZERO)



func _process(delta: float) -> void :
	_fit_notch(delta)

	if title:
		title_dark = move_toward(title_dark, title_dark_goal(), delta * 1.7)
		hub_mix = move_toward(hub_mix, hub_mix_goal(), delta / HUB_MIX_TIME)

	if sound != null: _work()
	_feed_hold_step(minf(delta, 0.1))

	if backup.live and sound != null:
		backup.since += delta
		if backup.since >= Backup.EVERY: _backup_push()
	_juice(minf(delta, 0.1))
	_place_name_field()
	if not held:
		step(minf(delta, 0.1))
		_nudge_step(minf(delta, 0.1))
		_games_tip_step(minf(delta, 0.1))


	if sound != null:
		sound.music(music_track())

		sound.crowd = not title and mini_game_id() == "" and not gazua_on()
	queue_redraw()

func step(delta: float) -> void :

	if vid_game >= 0 and not games_shown(): _preview_stop()
	_book_scroll_step()

	if rank.grow_time(delta):
		_rank_grow()
		rank.rainbow_owned = rainbow_name()
		rank.retry()

	if rank.live:
		stats_wait -= delta
		if stats_wait <= 0.0:
			stats_wait = STATS_CHECK
			if rank.stats_due(): _send_stats()

	hub_up = move_toward(hub_up, 1.0 if jar == null and tower == null and cling == null and whack == null else 0.0, delta / HUB_SLIDE) if title else 1.0

	if settings_open:
		pressed_left = maxf(0.0, pressed_left - delta)
		screen_guard = maxf(0.0, screen_guard - delta)
		return
	_see_dots()
	_fx(delta)

	if not title: _mini_save_step(delta)
	if title:
		_page_step(delta)
		if gazua != null: gazua.step(delta)
		_pass_band_step(delta)
		_pass_win_step(delta)
		_attend_step(delta)
		if not crew_cheer.is_empty():
			crew_cheer.left -= delta
			if crew_cheer.left <= 0.0: crew_cheer = {}
		if not boon_tip.is_empty():
			boon_tip.age += delta
			if boon_tip.age >= BOON_TIP_TIME or not boon_tip_rect().has_area(): boon_tip = {}

		if away_food > 0 and hub_shown() and tip.is_empty():
			tip = {"text": NAP_TIP % [num_text(power_value("away")), big_text(away_food)] if away_nap else AWAY_TIP % big_text(away_food), "age": 0.0}
			away_food = 0.0
			away_nap = false

		if rank.outdated and not update_told and hub_shown() and tip.is_empty():
			tip = {"text": L(UPDATE_TIP), "age": 0.0}
			update_told = true

		if hub_save_left >= 0.0:
			hub_save_left -= delta
			if hub_save_left < 0.0: _save_progress()

		cheer_left = maxf(0.0, cheer_left - delta)
		if hub_shown(): _trophy_check()
		_rare_step(delta)
		_aura_step(delta)



		_mini_save_step(delta)
		if not shop_open and not dex_open and not goals_open and rank_board == "" and not mini_paused():
			_jar_step(delta)
			_tower_step(delta)
			_dig_step(delta)
			_cling_step(delta)
			_whack_step(delta)
		return

	if not offer.is_empty():
		if auto > 0.0 and screen_guard <= 0.0: _choose(0)
		return

	if market_open:
		if auto > 0.0 and screen_guard <= 0.0: _auto_shop()
		return

	_meet_check()
	if not meet.is_empty():
		meet_age += delta
		if auto > 0.0 and screen_guard <= 0.0: _close_meet()
		return

	if ease_left > 0.0:
		var back = 1.0 - ease_left / T.RESUME_TIME
		ease_left = maxf(0.0, ease_left - delta)
		delta *= lerpf(T.RESUME_SLOW, 1.0, back)
	if over_wait >= 0.0:
		over_wait -= delta
		if over_wait < 0.0:
			over = true
			screen_guard = T.PANEL_GUARD
			_record()
	if clear_wait >= 0.0:
		var was = T.CLEAR_WAIT - clear_wait
		clear_wait -= delta
		for i in range(CLEAR_POPS.size()):
			if was < CLEAR_POPS[i] and T.CLEAR_WAIT - clear_wait >= CLEAR_POPS[i]:
				var side = -1.0 if i % 2 == 0 else 1.0
				_glitter(slot_center() + Vector2(side * fx_rng.randf_range(120.0, 220.0), fx_rng.randf_range(-170.0, 120.0)), 16, ["ffe08a", "ff9ec4", "9fd8ff", "fff3c4"])
				sound.play("sy_pop", 1.15 + 0.05 * i, -6.0)
		if clear_wait < 0.0:
			cleared = true
			screen_guard = T.PANEL_GUARD
			_stat("clear")
			if run_lost == 0: _stat("flawless")

			var stars_had = record_stars(0)
			_stat_max("spicy", spicy_pick)
			_open_spicy()
			star_now = record_stars(0) > stars_had
			if star_now: _pass_add(T.PASS_BEST)
			_record()
	var live = playing()
	if live:

		var halt = cart_here()
		if not halt: clock += delta
		breath_left = maxf(0.0, breath_left - delta)

		if not halt:
			potato_left -= delta
			if potato_left <= 0.0:
				potato_left += potato_every()
				_potato_candy()

		var bed = fertile_slot()
		if bed < 0 or over_wait >= 0.0: fertile_left = 0.0
		elif not halt:
			fertile_left += delta
			if fertile_left >= fertile_every():
				fertile_left = 0.0

				sprouts = sprouts.filter( func(sp): return sp.slot != bed)
				_plant(bed)
				sound.play("paid", 1.2, -4.0)

		if not endless and resting() and wave_picks <= wave():
			_wave_bonus()
			wave_picks = wave() + 1
			_open_pick()
		if not endless and resting() and cart_waves <= wave():
			cart_waves = wave() + 1
			_cart_in()

		if endless and cart_next > 0.0 and clock >= cart_next:
			cart_next = clock + T.CART_ENDLESS_EVERY
			_cart_in()

		if clock >= log_next:
			log_next = clock + LOG_EVERY
			_log_add("곡선", {"시각": snappedf(clock, 0.1), "고구마": potatoes_left(), "화면 루뺘": luppyas.filter( func(o): return o.state == "fall").size(), 
				"잡음": caught, "별사탕": candy, "콤보": combo})
		if not cart.is_empty(): _cart_step(delta)

		if endless and not halt:
			shard_clock += delta
			while shard_clock >= T.SHARD_SECONDS:
				shard_clock -= T.SHARD_SECONDS
				_shard(1)

		var due = wave() + (1 if resting() else 0)
		if not endless and due > wave_seen:
			wave_seen = due
			_wave_banner()

		if perfect_gain > 0:
			_say(perfect_banner(perfect_gain))
			perfect_gain = 0
		if endless: _stat_max("endless", int(clock - endless_from))
		_goal_check()
		_intros()
		if not endless and kings == 0 and clock >= T.KING_AT: _spawn_king()

		if endless and clock >= boss_next and king() == null: _endless_boss()

		while not endless and chief_slot < T.CHIEF_HP.size() and clock >= chief_at(chief_slot):
			chief_slot += 1
			if clock - chief_at(chief_slot - 1) < 1.0: _spawn_chief()

		if not endless and kings > 0 and clock >= T.RUN_TIME and king() == null: _cleared_run()
		spawn_left -= delta
		while spawn_left <= 0.0:
			spawn_left += group_gap(clock)
			if not resting() and not halt: _spawn_group()
		if not halt: star_left -= delta
		if star_left <= 0.0:
			star_left = star_gap()
			_spawn_star()

		if not halt: item_left -= delta
		if item_left <= 0.0:
			item_left = item_gap()
			_spawn_item()
		bread_left = maxf(0.0, bread_left - delta)

		if (endless or clock >= kind_from("sneak")) and not halt and not resting():
			sneak_left -= delta
			if sneak_left <= 0.0:
				sneak_left = sneak_gap(clock)
				var side = -1.0 if rng.randf() < 0.5 else 1.0
				_spawn_signal(side)
				if clock >= T.SNEAK_PAIR_FROM and rng.randf() < T.SNEAK_PAIR: _spawn_signal( - side)
		for s in signals:
			s.left -= delta
			if s.left > 0.0: continue
			var l = _make("sneak", s.x, s.t)
			l.side = s.side
			l.slide = T.SNEAK_SLIDE
			l.slide_time = T.SNEAK_SLIDE
		signals = signals.filter( func(s): return s.left > 0.0)
		area_left = maxf(0.0, area_left - delta)

		if pc and area_left > 0.0 and mouse_in:
			sweep_left -= delta
			if sweep_left <= 0.0:
				sweep_left = T.PC_SWEEP
				_sweep(mouse_at)

		var busy = luppyas.any( func(l): return l.t > 0.05 and hittable(l))
		if combo_left > 0.0 and busy:
			combo_left -= delta
			if combo_left <= 0.0: combo = 0

		if fever_left > 0.0 and busy: fever_left = maxf(0.0, fever_left - delta)
		if not banner.is_empty():
			banner.age += delta
			banner["fresh"] = banner.get("fresh", 0.0) + delta
			if banner.age >= banner_time(banner): _next_banner()
		_events(delta)
		_ad_clock(delta, halt)
		_step_ads(delta)
		_pest_clock(halt)
		_step_pests(delta)

		if buddy_gap() > 0.0:
			buddy_left = maxf(0.0, buddy_left - delta)
			if buddy_left <= 0.0: _buddy_catch()

		for id in friends.keys():
			friend_left[id] = maxf(0.0, friend_left.get(id, 0.0) - delta)
			if friend_left[id] <= 0.0 and _pal_act(id): friend_left[id] = pal_gap(id)

		if not lost.is_empty() and lost.state == "fall":
			lost.t += delta / T.EVENTS.friend.fall
			if lost.t >= 1.0 or not event_is("friend"):
				lost.at = lost_spot()
				lost.state = "lost"
				lost.age = 0.0

		for l in luppyas:
			if not T.KINDS[l.kind].has("soothe") or l.state != "fall": continue
			if held_now(l):
				l.calm += delta
				if l.calm >= T.KINDS[l.kind].soothe: _catch(l)
			else: l.calm = maxf(0.0, l.calm - delta * T.SAD_DRAIN)
		for who in holds.keys():
			if holds[who].state != "fall": holds.erase(who)


		if not guide.has("tap") and luppyas.any( func(l): return l.state == "fall" and l.t > 0.12): _guide("tap")
		if pc and not guide.has("star_pc") and stars.any( func(st): return st.get("kind", "star") == "star" and st.state == "fall" and st.t > 0.1): _guide("star_pc")
	if not lost.is_empty() and lost.state != "fall":
		lost.age += delta
		if lost.age >= 0.4: lost = {}
	for s in stars:
		if s.state != "fall": s.age += delta
		elif live:
			s.t += delta / T.STAR_FALL

			if s.t >= 1.0:
				s.at = star_spot(s)
				s.state = "lost"
				s.age = 0.0
	stars = stars.filter( func(s): return s.state == "fall" or s.age < 0.3)
	for d in drops:
		if d.state != "fall": d.age += delta
		elif live:
			d.t += delta / T.EVENTS.candy_rain.fall
			if d.t >= 1.0:
				d.at = drop_spot(d)
				d.state = "lost"
				d.age = 0.0
	drops = drops.filter( func(d): return d.state == "fall" or d.age < 0.3)
	for l in luppyas:
		l.flash = maxf(0.0, l.flash - delta)
		l.pop = maxf(0.0, l.pop - delta * 5.0)
		l.ting = maxf(0.0, l.ting - delta)
		l.swept = maxf(0.0, l.swept - delta)
		if l.state == "fall":
			if live:

				if l.frozen > 0.0:
					l.frozen = maxf(0.0, l.frozen - delta)
					continue
				l.life += delta
				l.roar = maxf(0.0, l.roar - delta)
				if l.leap >= 0.0:
					l.leap += delta
					if l.leap >= T.CHIEF_LEAP_TELL + T.CHIEF_LEAP_TIME: _leap_land(l)
				if l.hop >= 0.0:
					l.hop += delta
					if l.hop >= T.SPLIT_TIME: l.hop = -1.0
				if l.slide > 0.0:
					l.slide = maxf(0.0, l.slide - delta)
					if l.slide == 0.0: _sparkle(spot(l), 3, Color.WHITE)
				var kind = T.KINDS[l.kind]
				if l.tell > 0.0:
					l.tell = maxf(0.0, l.tell - delta)
					if l.tell == 0.0: _sparkle(spot(l), 4, SOIL.lightened(0.2))
				elif l.digging >= 0.0:

					l.digging += delta
					if l.digging >= kind.dig + kind.out: _landed(l)
				elif l.fishing >= 0.0: _reel(l, delta)
				elif l.mashing >= 0.0: _flutter(l, delta)
				elif not held_now(l):
					l.t += delta / l.fall * sky_speed() * area_slow() * band_rush(l)

					if kind.has("fish") and l.t >= kind.fish[0]:
						l.t = kind.fish[0]
						l.fishing = 0.0
						l.hook = _near_slot(spot(l).x, -1)

					elif kind.has("mash") and l.t >= kind.mash[0]: l.mashing = 0.0
					elif l.t >= 1.0: _landed(l)
		else:
			l.age += delta
			if l.state == "run": l.x += l.dir * T.RUN_SPEED * delta
	var cx = col_x()
	var width = view().x
	luppyas = luppyas.filter( func(l):
		if l.state == "caught": return l.age < T.CATCH_TIME
		if l.state == "run": return cx + l.x > -260.0 and cx + l.x < width + 260.0
		if l.state == "leave": return l.age < 1.2
		return true)
	luppyas.sort_custom( func(a, b): return a.t < b.t)
	if auto > 0.0 and playing():
		_auto_left -= delta
		while _auto_left <= 0.0:
			_auto_left += 1.0 / auto
			_auto_tap()


func _cart_step(delta: float) -> void :
	var before = cart.age
	cart.age += delta
	if cart.has("gone"):
		cart.gone += delta
		if cart.gone >= 0.45: cart = {}
		return
	if cart.age < T.CART_DROP: return

	if before < T.CART_DROP:
		var r = cart_rect()
		_sparkle(Vector2(r.get_center().x, r.end.y), 10, Color("ffe08a"))
		sound.play("buy", 0.8)
	if not guide.has("cart"): _guide("cart")
	cart.left -= delta
	if cart.left <= 0.0: cart["gone"] = 0.0


func _auto_shop() -> void :
	var pick = ""
	var ids = market_first().keys() + (T.MARKET_MORE.keys() if market_sold_out() else [])
	for id in ids:
		if store_block(id) != "" or candy < store_cost(id): continue
		if pick == "" or store_cost(id) < store_cost(pick): pick = id
	friends_tab = false
	more_tab = T.MARKET_MORE.has(pick)
	_press("market_close" if pick == "" else "buy_" + pick)
	screen_guard = maxf(screen_guard, 0.1)



func _wave_banner() -> void :
	var start = wave_seen * T.WAVE_LEN

	var chief_here = wave_seen >= 1 and wave_seen <= T.CHIEF_HP.size()
	var b = {"title": wave_title(wave_seen + 1), "line": ""}
	if perfect_gain > 0: b["bonus"] = perfect_line(perfect_gain)
	perfect_gain = 0
	_say(b)


	var latest: float = T.EVENT_FIRST[1]
	if chief_here:
		var longest = 0.0
		for id in T.EVENTS: longest = maxf(longest, T.EVENTS[id].time)
		latest = clampf(T.CHIEF_IN - longest - 1.0, T.EVENT_FIRST[0], latest)
	event_at = start + rng.randf_range(T.EVENT_FIRST[0], latest) if wave_seen >= 1 and wave_seen < T.WAVES - 1 else -1.0


static func wave_title(n: int) -> String:
	return L("마지막 웨이브") if n == T.WAVES else L("웨이브 %d") % n



func _intros() -> void :
	if endless: return
	for id in T.KINDS:
		var kind = T.KINDS[id]
		if introduced.has(id) or (kind.weight <= 0.0 and not kind.has("sneak")) or kind.get("rare", false) or kind_from(id) <= 0.0 or clock < kind_from(id): continue
		introduced[id] = true

		if clock - kind_from(id) > 1.0: continue

		if kind.has("sneak"): sneak_left = 0.0
		elif not known(id): debuts.append(id)


func known(id: String) -> bool:
	return met.has(id) or dex.get(id, 0) > 0



func _meet_check() -> void :
	if meet_due.is_empty(): return
	if not meets_on or not on_board():
		meet_due.clear()
		return
	meet.append_array(meet_due)
	meet_due.clear()
	meet_age = 0.0
	screen_guard = T.MEET_GUARD
	_drop_drags()
	sound.play("prey", 1.1)


func _close_meet() -> void :
	if meet.is_empty(): return
	meet.pop_front()
	sound.play("wisp")
	if not meet.is_empty():
		meet_age = 0.0
		screen_guard = T.MEET_GUARD
		return
	_save_progress()
	_ease()


func meet_shown() -> bool:
	return not meet.is_empty() and on_board() and not settings_open


func meet_lines(id: String) -> PackedStringArray:
	if id == GOLD_ID: return L(T.GOLD_DEX).split(" · ")
	var kind = T.KINDS[id]
	return L(kind.get("meet", kind.get("tip", kind.get("dex", "")))).split(" · ")

func meet_rect() -> Rect2:
	var size = Vector2(600.0, 660.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)

func meet_ok_rect() -> Rect2:
	var r = meet_rect()
	return Rect2(r.get_center().x - 150.0, r.end.y - 118.0, 300.0, 84.0)


func meet_ready() -> float:
	return clampf(1.0 - screen_guard / T.MEET_GUARD, 0.0, 1.0) * 0.65 + 0.35


func _draw_meet() -> void :
	var id: String = meet[0]
	var r = meet_rect()
	draw_rect(Rect2(Vector2.ZERO, view()), Color(INK, 0.5))
	draw_style_box(boxes.popup, r)
	var mid = Vector2(r.get_center().x, r.position.y + 236.0)
	var glow = Color("ffd27a") if id == GOLD_ID else Color("fff1c9")
	draw_circle(mid, 128.0, Color(glow, 0.55))
	draw_arc(mid, 128.0, 0.0, TAU, 64, Color(GOLD, 0.5), 4.0, true)

	var pop = 1.0 + sin(clampf(meet_age / 0.3, 0.0, 1.0) * PI) * 0.12 if meet_age < 0.3 else 1.0
	pop *= lerpf(0.6, 1.0, clampf(meet_age / 0.15, 0.0, 1.0))
	var bob = sin(meet_age * 2.4) * 6.0
	var box = 240.0 * pop
	_draw_dex_art(id, Rect2(mid + Vector2( - box * 0.5, - box * 0.5 + bob), Vector2(box, box)), true)




func artist_shown() -> bool:

	if mini_resume_shown(): return false
	if artist_again: return hub_bare() or launch_bare()
	return artist_on and not artist_seen and (hub_bare() or launch_bare())


func _close_artist() -> void :

	if artist_again:
		artist_again = false
		_open_settings(true)
		screen_guard = maxf(screen_guard, 0.3)
		return
	if artist_seen: return
	artist_seen = true
	screen_guard = maxf(screen_guard, 0.3)
	_save_progress()



const CODE_TIP_HEAD = "게임 코드를 적어 두세요"
const CODE_TIP_LINES = ["저장이 날아가도 이 코드로 되찾을 수 있어요", "설정 → 게임 코드에서 언제든 다시 볼 수 있어요"]


func code_tip_shown() -> bool:
	return code_tip_on and code_tip_due and not code_tip_seen and backup.code() != "" and hub_bare() and not launch_busy()\
	and not mini_resume_shown() and not artist_shown() and attend_win.is_empty()


func _code_tip_watch(delta: float) -> void :
	if not code_tip_on or code_tip_seen or code_tip_due: return
	if not title or jar != null or tower != null or dig != null or cling != null: code_tip_away = true
	elif hub_bare() and not launch_busy():
		if code_tip_away: code_tip_due = true
		code_tip_hub += delta
		if code_tip_hub >= CODE_TIP_HUB: code_tip_due = true
	var joined = 1 if rank.joined() else 0
	if code_tip_joined == 0 and joined == 1: code_tip_due = true
	code_tip_joined = joined

func _close_code_tip() -> void :
	code_tip_seen = true
	code_tip_note = ""
	screen_guard = maxf(screen_guard, 0.3)
	_save_progress()

func code_tip_rect() -> Rect2:
	var size = Vector2(600.0, 560.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)


func code_tip_code_rect() -> Rect2:
	var r = code_tip_rect()
	return Rect2(r.position.x + 50.0, r.position.y + 118.0, r.size.x - 100.0, 88.0)

func code_tip_copy_rect() -> Rect2:
	var r = code_tip_rect()
	return Rect2(r.get_center().x - 240.0, r.end.y - 214.0, 480.0, 84.0)

func code_tip_ok_rect() -> Rect2:
	var r = code_tip_rect()
	return Rect2(r.get_center().x - 150.0, r.end.y - 116.0, 300.0, 84.0)

func _draw_code_tip() -> void :
	var r = code_tip_rect()
	draw_rect(Rect2(Vector2.ZERO, view()), Color(INK, 0.5))
	var pop = lerpf(0.9, 1.0, clampf(code_tip_age / 0.15, 0.0, 1.0))
	draw_style_box(boxes.popup, Rect2(r.get_center() - r.size * pop * 0.5, r.size * pop))
	draw_rect(code_tip_code_rect(), Color(GOLD, 0.16))

func code_tip_texts() -> Array:
	var r = code_tip_rect()
	var x = r.position.x + 30.0
	var w = r.size.x - 60.0
	var out = []
	var head = L(CODE_TIP_HEAD)
	out.append({"rect": Rect2(x, r.position.y + 36.0, w, 62.0), "text": head, "font": JUA, "size": fit_size(JUA, head, 44, w), "color": INK, "align": CENTER})
	var c = code_tip_code_rect().grow_individual(-12.0, -8.0, -12.0, -12.0)
	var shown = Backup.shown(backup.code())
	out.append({"rect": c, "text": shown, "font": JUA, "size": fit_size(JUA, shown, 46, c.size.x), "color": GOLD.darkened(0.3), "align": CENTER})
	for i in range(CODE_TIP_LINES.size()):
		var line = L(CODE_TIP_LINES[i])
		out.append({"rect": Rect2(x, r.position.y + 222.0 + i * 38.0, w, 36.0), "text": line, "font": BODY, "size": fit_size(BODY, line, 25, w), 
			"color": Color(INK, 0.8), "align": CENTER})
	if code_tip_note != "":
		var note = L(code_tip_note)
		out.append({"rect": Rect2(x, code_tip_copy_rect().position.y - 40.0, w, 34.0), "text": note, "font": BODY, "size": 24, "color": GOLD.darkened(0.3), "align": CENTER})
	var copy = L("복사")
	out.append({"rect": code_tip_copy_rect().grow_individual(-14.0, -8.0, -14.0, -12.0), "text": copy, "font": JUA, "size": 36, "color": INK, "align": CENTER})
	out.append({"rect": code_tip_ok_rect().grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("확인"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out


func _open_link(url: String) -> void :
	last_link = url
	if links_live: OS.shell_open(url)

func artist_rect() -> Rect2:
	var size = Vector2(600.0, 840.0)
	return Rect2(Vector2(col_x() + (T.COLUMN_W - size.x) * 0.5, (view().y - size.y) * 0.5), size)

func artist_go_rect() -> Rect2:
	var r = artist_rect()
	return Rect2(r.get_center().x - 240.0, r.end.y - 224.0, 480.0, 88.0)


func artist_ok_rect() -> Rect2:
	var r = artist_rect()
	return Rect2(r.get_center().x - 150.0, r.end.y - 120.0, 300.0, 84.0)


func artist_pic_rect(i: int) -> Rect2:
	var r = artist_rect()
	var mid = Vector2(r.get_center().x, r.position.y + 248.0)
	if i == 1: return Rect2(mid - Vector2(130.0, 130.0), Vector2(260.0, 260.0))
	var at = mid + Vector2(-180.0 if i == 0 else 180.0, 44.0)
	return Rect2(at - Vector2(78.0, 78.0), Vector2(156.0, 156.0))


func _draw_artist() -> void :
	var r = artist_rect()
	draw_rect(Rect2(Vector2.ZERO, view()), Color(INK, 0.5))
	draw_style_box(boxes.popup, r)
	var mid = artist_pic_rect(1).get_center()
	draw_circle(mid, 142.0, Color(Color("fff1c9"), 0.55))
	draw_arc(mid, 142.0, 0.0, TAU, 64, Color(GOLD, 0.5), 4.0, true)
	for i in [0, 2, 1]:
		var age = artist_age - (0.0 if i == 1 else 0.15 + 0.08 * i)
		if age <= 0.0: continue
		var pop = 1.0 + sin(clampf(age / 0.3, 0.0, 1.0) * PI) * 0.12 if age < 0.3 else 1.0
		pop *= lerpf(0.6, 1.0, clampf(age / 0.15, 0.0, 1.0))
		var box = artist_pic_rect(i)
		var bob = sin(artist_age * 2.4 + i * 1.7) * 6.0
		var s = box.size * pop
		_draw_fit(art[ARTIST_PICS[i]], Rect2(box.get_center() - s * 0.5 + Vector2(0.0, bob), s))

func artist_texts() -> Array:
	var r = artist_rect()
	var out = []
	out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 30.0, r.size.x - 60.0, 62.0), "text": L(ARTIST_HEAD), "font": JUA, "size": 46, 
		"color": GOLD.darkened(0.25), "align": CENTER})
	out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 398.0, r.size.x - 60.0, 64.0), "text": L(ARTIST_NAME), "font": JUA, "size": 54, 
		"color": INK, "align": CENTER})
	out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 460.0, r.size.x - 60.0, 36.0), "text": ARTIST_HANDLE, "font": BODY, "size": 26, 
		"color": Color(INK, 0.55), "align": CENTER})
	for i in range(ARTIST_LINES.size()):
		out.append({"rect": Rect2(r.position.x + 30.0, r.position.y + 512.0 + i * 42.0, r.size.x - 60.0, 40.0), "text": L(ARTIST_LINES[i]), "font": BODY, 
			"size": 30, "color": Color(INK, 0.85), "align": CENTER})
	out.append({"rect": artist_go_rect().grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L(ARTIST_GO), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	out.append({"rect": artist_ok_rect().grow_individual(-14.0, -8.0, -14.0, -12.0), "text": L("확인"), "font": JUA, "size": 36, "color": INK, "align": CENTER})
	return out


func _roll() -> Array:
	if rng.randf() < gold_chance(): return ["basic", true]
	if event_is("rush"): return ["fast" if rng.randf() < 0.3 else "basic", false]
	var counts = {}
	for l in luppyas:
		if l.state == "fall": counts[l.kind] = counts.get(l.kind, 0) + 1
	var pool = {}
	var total = 0.0
	for id in T.KINDS:
		var kind = T.KINDS[id]
		if kind.weight <= 0.0 or ( not endless and kind_from(id) > clock) or counts.get(id, 0) >= kind.get("most", 9999): continue
		var weight = kind.weight
		if not endless and kind_from(id) > 0.0 and clock - kind_from(id) < T.NEW_TIME and not kind.get("rare", false): weight *= T.NEW_BOOST
		pool[id] = weight
		total += weight
	var roll = rng.randf() * total
	for id in pool:
		roll -= pool[id]
		if roll <= 0.0: return [id, false]
	return ["basic", false]


func _spawn_group() -> void :
	var size = group_range(clock)
	var count = rng.randi_range(size[0], size[1])

	if not debuts.is_empty(): count = mini(count, 2)
	group += 1
	var lane = T.COLUMN_W / count

	var order = range(count)
	for i in range(count - 1, 0, -1):
		var j = rng.randi_range(0, i)
		var keep = order[i]
		order[i] = order[j]
		order[j] = keep
	for i in range(count):
		var pick = _roll()
		var debut = i == 0 and not debuts.is_empty()
		if debut: pick = [debuts.pop_front(), false]
		var x = lane * (order[i] + 0.5) + rng.randf_range(-0.3, 0.3) * lane
		var fall = fall_time(pick[0], pick[1])
		var l = _make(pick[0], x, - rng.randf() * T.GROUP_STAGGER / fall, pick[1])
		l.group = group

		if not debut and rng.randf() < side_share(clock) and l.digging < 0.0:
			l.t = maxf(rng.randf_range(T.SIDE_HIGH[0], T.SIDE_HIGH[1]), t_at(safe_y() + T.SAFE_SIDE, l.size))
			l.side = -1.0 if l.x < T.COLUMN_W * 0.5 else 1.0
			l.slide = T.SIDE_TIME


func t_at(y: float, size: float) -> float:
	return (y + size * 0.6) / (land_y() - size * 0.32 + size * 0.6)


func side_share(at: float) -> float:
	if at < T.SIDE_FROM: return 0.0
	return lerpf(T.SIDE_SHARE_START, T.SIDE_SHARE_END, clampf((at - T.SIDE_FROM) / (T.HEAT_AT - T.SIDE_FROM), 0.0, 1.0))


func _make(id: String, x: float, t: float, gold: bool = false) -> Dictionary:
	spawned += 1
	var kind = T.KINDS[id]
	var sway_range = kind.get("sway", [8.0, 34.0])
	var turn_range = kind.get("turns", [1.0, 2.2])
	var sway = rng.randf_range(sway_range[0], sway_range[1])
	var margin = kind.size * 0.5 + sway + 6.0
	var hp = spawn_hp(id, clock)
	var fall = fall_time(id, gold)
	if kind.get("king", false):

		hp = chief_hp() if kind.has("chief") else int(round(kind.hp * pow(T.KING_GROW, kings - 1) * (T.SPICY_KING_HP if spicy_has(4) else 1.0))) + boss_hp_plus()
		fall = kind.fall
		sway = 30.0 if not kind.has("sway") else sway
		margin = kind.size * 0.5 + sway + 6.0

	if pc: hp = maxi(1, hp - T.PC_HP_LESS)
	var shield = kind.get("shield", [])
	var l = {"kind": id, "art": art[kind.art[rng.randi() % kind.art.size()]], "x": clampf(x, margin, T.COLUMN_W - margin), "t": t, 
		"fall": fall, "hp": hp, "max_hp": hp, "value": T.GOLD_VALUE if gold else kind.value, "gold": gold, "size": kind.size, "sway": sway, 
		"phase": rng.randf() * TAU, "turns": 0.6 if kind.get("king", false) and not kind.has("turns") else rng.randf_range(turn_range[0], turn_range[1]), 
		"tilt": rng.randf_range(-0.12, 0.12), "king": kind.get("king", false), "asleep": kind.has("wake"), "digging": -1.0, "fishing": -1.0, "mashing": -1.0, "hook": -1, 
		"calm": 0.0, "tell": 0.0, "carry": 0, "hop": -1.0, "from": Vector2.ZERO, "roar": 0.0, "roars": 0, "chief": kind.has("chief"), "leap": -1.0, "leap_from": 0.0, "leap_to": 0.0, "struck": 0, "side": 0.0, "slide": 0.0, "slide_time": T.SIDE_TIME, "frozen": 0.0, "swept": 0.0, "gilt": false, "echo": false, 
		"state": "fall", "flash": 0.0, "pop": 0.0, "age": 0.0, "dir": 0.0, "at": Vector2.ZERO, "life": 0.0, "ting": 0.0, "group": 0, 
		"offset": rng.randf() * (shield[0] + shield[1]) if not shield.is_empty() else 0.0}

	if event_is("rush") and not l.king: l.value *= T.EVENTS.rush.value

	if kind.has("dig"):
		var at = col_x() + l.x
		var best = -1
		var near = INF
		for i in range(slots.size()):
			if not slots[i]: continue
			var taken = luppyas.any( func(o): return o.state == "fall" and o.digging >= 0.0 and absf(col_x() + o.x - slot_spot(i).x) < 1.0)
			var d = absf(slot_spot(i).x - at) + (10000.0 if taken else 0.0)
			if d < near:
				near = d
				best = i
		if best >= 0: l.x = slot_spot(best).x - col_x()
		l.t = 1.0
		l.digging = 0.0

		l.tell = T.DIG_TELL
		sound.play("ui", 1.25, -5.0)
	luppyas.append(l)
	return l

func _spawn_king() -> void :
	kings += 1

	var id = "king" if kings == 1 else T.KING_ORDER[(kings - 2) % T.KING_ORDER.size()]
	_make(id, T.COLUMN_W * 0.5, 0.0)

	sound.play("king", 0.9, -10.0)


func _spawn_chief() -> void :
	chiefs += 1
	_make("chief", T.COLUMN_W * 0.5, 0.0)
	sound.play("chief", 1.0, -6.0)


func _endless_boss() -> void :
	boss_turns += 1
	boss_next = clock + boss_gap()
	if boss_turns % 2 == 1: _spawn_chief()
	else: _spawn_king()


func boss_gap() -> float:
	return T.BOSS_EVERY_LATE if king_cards >= T.KING_CARDS else T.BOSS_EVERY


static func chief_at(i: int) -> float:
	return T.WAVE_LEN * (i + 1) + T.CHIEF_IN


func chief_hp() -> int:
	if not endless: return T.CHIEF_HP[clampi(wave() - 1, 0, T.CHIEF_HP.size() - 1)] + boss_hp_plus()
	return int(round(T.CHIEF_HP[-1] * pow(T.KING_GROW, ceili(boss_turns / 2.0)))) + boss_hp_plus()


func boss_hp_plus() -> int:
	return T.BOSS_HP_PLUS + (T.BOSS_HP_HELL if spicy_pick >= T.SPICY.size() else 0)


func chief_up() -> bool:
	var boss = king()
	return boss != null and boss.chief

func _spawn_star() -> void :
	var sway = rng.randf_range(18.0, 40.0)
	var margin = T.STAR_SIZE * 0.5 + sway + 6.0
	stars.append({"x": rng.randf_range(margin, T.COLUMN_W - margin), "t": 0.0, "sway": sway, "phase": rng.randf() * TAU, "state": "fall", "age": 0.0, 
		"at": Vector2.ZERO})


func _spawn_item(force: String = "") -> void :
	var kind = force
	if kind == "":
		var total = 0.0
		for id in T.ITEMS: total += T.ITEMS[id].weight
		var roll = rng.randf() * total
		for id in T.ITEMS:
			kind = id
			roll -= T.ITEMS[id].weight
			if roll < 0.0: break

		var keep = range_pace() if T.ITEMS[kind].get("range", false) else 1.0
		if keep < 1.0 and rng.randf() >= keep: return
	_spawn_star()
	stars[-1]["kind"] = kind


func _spawn_signal(side: float) -> void :
	var inside = rng.randf_range(T.SNEAK_IN[0], T.SNEAK_IN[1])
	signals.append({"side": side, "t": rng.randf_range(T.SNEAK_HIGH[0], T.SNEAK_HIGH[1]), "x": inside if side < 0.0 else T.COLUMN_W - inside, 
		"left": T.SNEAK_TELL, "age": 0.0})
	sound.play("ui", 1.25, -5.0)


func _landed(l: Dictionary) -> void :
	var kind = T.KINDS[l.kind]
	var x = spot(l).x
	l.x = x - col_x()
	l.digging = -1.0
	l.state = "run"
	l.age = 0.0
	l.dir = -1.0 if l.x < T.COLUMN_W * 0.5 else 1.0
	combo = 0
	combo_left = 0.0
	var took = 0
	var steal = kind.get("steal", T.KING_STEAL if l.king else 1)

	if not l.king and bread_left > 0.0 and steal > 0:
		steal = 0
		floats.append({"p": Vector2(spot(l).x, land_y() - l.size * 0.6), "text": L("든든!"), "age": 0.0, "gold": true})
	for n in range(steal):
		var slot = _near_slot(x, -1)
		if slot < 0: break
		_lose_slot(slot, l.kind)
		took += 1
	l.carry = took
	if took > 0: sound.play("hurt")


func _near_slot(x: float, avoid: int) -> int:
	var slot = -1
	var near = INF
	for i in range(slots.size()):
		if not slots[i] or i == avoid: continue
		var d = absf(slot_spot(i).x - x) + (10000.0 if hooked(i) else 0.0)
		if d < near:
			near = d
			slot = i
	return slot


func hooked(i: int) -> bool:
	for l in luppyas:
		if l.state == "fall" and l.fishing >= 0.0 and l.hook == i: return true
	return false


func _lose_slot(slot: int, thief: String = "") -> void :
	slots[slot] = false
	wave_lost += 1
	run_lost += 1
	if thief != "": stolen[thief] = stolen.get(thief, 0) + 1
	_log_add("뺏김", {"시각": snappedf(clock, 0.1), "루뺘": thief, "남음": potatoes_left()})
	floats.append({"p": slot_spot(slot) - Vector2(0.0, 50.0), "text": "-1", "age": 0.0, "gold": false, "bad": true})
	_buzz(T.BUZZ_STEAL)
	if potatoes_left() == 0:
		if over_wait < 0.0:
			over_wait = T.OVER_WAIT
			sound.play("lose")
	else: _breath(slot)


func _breath(slot: int) -> void :
	if breath_left > 0.0: return
	breath_left = T.BREATH_EVERY
	spawn_left = maxf(spawn_left, T.BREATH_REST * breath_mult())
	rings.append({"p": slot_spot(slot), "age": 0.0, "r": 280.0, "hit": true, "wide": true, "burst": true})
	for l in luppyas:
		if l.state != "fall" or l.king or l.t <= 0.0 or l.digging >= 0.0 or l.fishing >= 0.0 or l.mashing >= 0.0: continue
		l.t = maxf(0.0, l.t - T.BREATH_PUSH * breath_mult())
		l.pop = 1.0



func _buddy_catch() -> bool:
	var near = luppyas.filter( func(l): return l.state == "fall" and not l.king and l.t >= 0.0 and hittable(l) and buddy_reach(l) and pal_can_hit(l) and not T.KINDS[l.kind].has("mash"))
	if near.is_empty(): return false
	near.sort_custom( func(a, b): return a.t > b.t)
	buddy_left = buddy_gap()
	buddy_pop = 1.0
	sound.play("crit", 1.25, -6.0)
	for l in near.slice(0, buddy_count()):
		zaps.append({"from": buddy_spot() - Vector2(0.0, T.BUDDY_SIZE * 0.5), "to": spot(l), "age": 0.0})
		if pc or T.KINDS[l.kind].has("soothe"): _catch(l)
		else: _hit(l)
	return true


func _reel(l: Dictionary, delta: float) -> void :

	if l.hook < 0 or not slots[l.hook]:
		var again = _near_slot(spot(l).x, -1)
		if again != l.hook: l.fishing = 0.0
		l.hook = again
	if l.hook < 0: return
	l.fishing += delta * sky_speed()
	if l.fishing < T.KINDS[l.kind].fish[1]: return
	var slot = l.hook
	l.at = spot(l)
	l.state = "leave"
	l.age = 0.0
	l.fishing = -1.0
	l.hook = -1
	combo = 0
	combo_left = 0.0

	if bread_left > 0.0:
		floats.append({"p": slot_spot(slot) - Vector2(0.0, 50.0), "text": L("든든!"), "age": 0.0, "gold": true})
		return
	l.carry = 1
	_lose_slot(slot, l.kind)
	sound.play("hurt")


func _flutter(l: Dictionary, delta: float) -> void :
	l.mashing += delta * sky_speed()
	if l.mashing < T.KINDS[l.kind].mash[1]: return
	l.at = spot(l)
	l.state = "leave"
	l.age = 0.0
	l.mashing = -1.0
	sound.play("ui", 0.7, -6.0)


func _mash_candy(l: Dictionary, n: int) -> void :
	var gain = maxi(1, int(round(T.KINDS[l.kind].mash_candy * n * candy_mult() * (T.FEVER_CANDY if fever_left > 0.0 else 1.0))))
	_earn(gain)
	var at = spot(l) - Vector2(0.0, l.size * 0.12)
	for i in range(mini(n, 3)):
		var dir = Vector2.from_angle( - PI * 0.5 + fx_rng.randf_range(-1.1, 1.1))
		sparks.append({"p": at + dir * 20.0, "v": dir * fx_rng.randf_range(240.0, 400.0), "age": 0.0, "life": 0.6, "color": Color.WHITE, 
			"size": 46.0, "shape": "candy", "turn": fx_rng.randf_range(-0.5, 0.5), "spin": fx_rng.randf_range(-6.0, 6.0)})


func held_now(l: Dictionary) -> bool:
	for who in holds:
		if is_same(holds[who], l): return true
	return false




func _events(delta: float) -> void :
	if event.is_empty():
		if event_at >= 0.0 and clock >= event_at and king() == null and not telling() and not resting() and not cart_here():
			_start_event()
			event_at = clock + T.EVENT_EVERY if endless else -1.0
		return
	event.left -= delta
	if event_is("candy_rain"):
		drop_left -= delta
		while drop_left <= 0.0:
			drop_left += 1.0 / T.EVENTS.candy_rain.rate
			_spawn_drop()
	if event.left <= 0.0:
		event = {}
		sprouts.clear()


func _start_event(force: String = "") -> void :
	var pool = [force] if force != "" else []
	for id in T.EVENTS if force == "" else []:
		if id == last_event: continue
		if id == "sprout" and potatoes_left() >= slots.size(): continue

		if id == "rush" and potatoes_left() < slots.size() * T.RUSH_SAFE: continue

		if id == "friend" and T.FRIENDS.keys().all( func(f): return pal_block(f) != ""): continue
		pool.append(id)
	if pool.is_empty(): return
	var id: String = pool[rng.randi() % pool.size()]
	last_event = id
	event = {"id": id, "left": T.EVENTS[id].time}
	_log_add("이벤트", {"시각": snappedf(clock, 0.1), "id": id})
	_say({"title": L(T.EVENTS[id].name), "line": event_line(id), "tone": "bad" if T.EVENTS[id].get("bad", false) else "good"})
	drop_left = 0.0
	if id == "friend":
		var who = pal_offer()
		if who == "": who = T.FRIENDS.keys()[0]
		lost = {"id": who, "x": rng.randf_range(150.0, T.COLUMN_W - 150.0), "t": 0.0, "taps": 0, "pop": 0.0, "state": "fall", "age": 0.0, "at": Vector2.ZERO}
	if id == "sprout":
		var empty = range(slots.size()).filter( func(i): return not slots[i])
		var middle = (slots.size() - 1) * 0.5
		empty.sort_custom( func(a, b): return absf(a - middle) < absf(b - middle))
		for slot in empty.slice(0, T.EVENTS.sprout.most): sprouts.append({"slot": slot, "taps": 0, "pop": 0.0})
	sound.play("jackpot", 1.2, -3.0)


func ad_next_time() -> float:
	if endless: return clock + ad_gap()
	if ad_bursts >= T.AD_WAVES.size(): return INF
	var span = T.AD_WAVES[ad_bursts]
	return maxf(clock + 10.0, rng.randf_range(span[0], span[1]))


func ad_gap() -> float:
	var k = clampf(heat(clock) / T.AD_ENDLESS_RAMP, 0.0, 1.0) if endless else 0.0
	return rng.randf_range(lerpf(T.AD_ENDLESS_GAP_START[0], T.AD_ENDLESS_GAP_END[0], k), lerpf(T.AD_ENDLESS_GAP_START[1], T.AD_ENDLESS_GAP_END[1], k))



func _ad_clock(delta: float, halt: bool) -> void :
	if not ads_on or halt or telling() or chief_up(): return
	if ad_queue > 0:
		ad_left -= delta
		if ad_left > 0.0: return
		ad_left = T.AD_STAGGER
		ad_queue -= 1
		if ads.filter( func(a): return a.gone < 0.0).size() < T.AD_MOST: _spawn_ad()
		return
	if clock < ad_next: return
	var size = ad_burst()
	ad_queue = rng.randi_range(size[0], size[1])
	ad_left = 0.0
	if not endless: ad_bursts += 1
	ad_next = ad_next_time()


func ad_burst() -> Array:
	if pc: return T.PC_AD_BURST_ENDLESS if endless else T.PC_AD_BURST
	return T.AD_BURST_ENDLESS if endless else T.AD_BURST


func _spawn_ad(form: String = "", pic: String = "") -> void :
	if pic == "": pic = ad_pick()
	if form == "":
		var total = 0.0
		for f in T.AD_FORMS: total += T.AD_FORMS[f].weight
		var roll = rng.randf() * total
		for f in T.AD_FORMS:
			form = f
			roll -= T.AD_FORMS[f].weight
			if roll < 0.0: break
	var top = T.HUD_TOP + 110.0
	var room = ground_y() - 20.0 - top
	var w: float = T.AD_FORMS[form].w
	var h: float = T.AD_FORMS[form].get("h", w * ad_ratio(pic))

	if h > room:
		w *= room / h
		h = room
	var low = maxf(top, top + room - h)
	var edge = minf(16.0, (T.COLUMN_W - w) * 0.5)
	var best = Vector2.ZERO
	var best_cover = INF
	for i in range(6):
		var at = Vector2(rng.randf_range(edge, T.COLUMN_W - w - edge), rng.randf_range(top, low))
		var cover = 0.0
		for a in ads:
			if a.gone >= 0.0: continue
			var both = Rect2(at, Vector2(w, h)).intersection(Rect2(a.x, a.y, a.w, a.h))
			cover += both.get_area()
		if cover < best_cover:
			best = at
			best_cover = cover

	ads.append({"pic": pic, "form": form, "skip": rng.randf() < T.AD_SKIP_SHARE, "x": best.x, "y": best.y, "w": w, "h": h, "age": 0.0, "drag": 0.0, "gone": -1.0, "dir": 0.0, 
		"wig": T.AD_WIGGLE_AFTER + fx_rng.randf_range(0.0, 0.8)})
	_log_count("방해 나옴", "광고")
	sound.play("ui", 0.6, -6.0)


func _ad_away(ad: Dictionary, dir: float) -> void :
	ad.gone = 0.0
	ad.dir = dir
	for who in swipes.keys():
		if is_same(swipes[who].ad, ad): swipes.erase(who)


func _ad_cleared(ad: Dictionary, dir: float) -> void :
	if ad.gone >= 0.0: return
	_log_count("방해 치움", "광고")
	var at = ad_rect(ad).get_center()
	_ad_away(ad, dir)
	_cover_gain(at)


func _cover_gain(at: Vector2) -> void :
	var gain = ad_reward()
	_earn(gain)
	floats.append({"p": at, "text": "+%s" % comma(gain), "age": 0.0, "gold": true})
	for i in range(4):
		bits.append({"from": at + Vector2(fx_rng.randf_range(-40.0, 40.0), fx_rng.randf_range(-30.0, 30.0)), "age": -0.04 * i, "bend": fx_rng.randf_range(-90.0, 90.0)})
	sound.play("ui", 1.3)
	sound.play("buy", 1.2, -4.0)

func _step_ads(delta: float) -> void :
	for ad in ads:
		ad.age += delta
		if ad.gone >= 0.0:
			ad.gone += delta
			continue
		if ad_held(ad):

			if ad.age >= ad.wig: ad.wig = ad.age + T.AD_WIGGLE_GAP[0]
			continue

		ad.drag = move_toward(ad.drag, 0.0, 1800.0 * delta)
		if ad.age >= ad.wig + T.AD_WIGGLE_TIME: ad.wig = ad.age + fx_rng.randf_range(T.AD_WIGGLE_GAP[0], T.AD_WIGGLE_GAP[1])
	ads = ads.filter( func(a): return a.gone < T.AD_GONE)


func ad_held(ad: Dictionary) -> bool:
	return swipes.values().any( func(sw): return is_same(sw.ad, ad))



func ad_rect(ad: Dictionary) -> Rect2:
	var r = Rect2(col_x() + ad.x + ad.drag, ad.y, ad.w, ad.h)
	r.position.y -= ad_lift(ad)
	if ad.gone >= 0.0:
		var g = clampf(ad.gone / T.AD_GONE, 0.0, 1.0)
		if ad.dir == 0.0: r.position.y -= 40.0 * g
		else: r.position.x += ad.dir * g * g * T.COLUMN_W
	return r


func ad_lift(ad: Dictionary) -> float:
	var t: float = ad.age
	if t < T.AD_FALL:
		var k = t / T.AD_FALL
		return T.AD_DROP * (1.0 - k * k)
	t -= T.AD_FALL
	if t < T.AD_HOP_TIME: return T.AD_HOP * sin(PI * t / T.AD_HOP_TIME)
	return 0.0



func ad_squash(ad: Dictionary) -> Vector2:
	if ad.gone >= 0.0 or ad_held(ad): return Vector2.ONE
	var q = 0.0
	for hit in [[T.AD_FALL, 1.0], [T.AD_FALL + T.AD_HOP_TIME, 0.45]]:
		var since: float = ad.age - hit[0]
		if since >= 0.0 and since < 0.4: q += hit[1] * exp( - since * 9.0) * sin(since * 30.0)
	var wig: float = ad.age - ad.get("wig", INF)
	if wig >= 0.0 and wig < T.AD_WIGGLE_TIME:
		var k = wig / T.AD_WIGGLE_TIME
		q += sin(k * 3.0 * PI) * (1.0 - k) * 0.9
	return Vector2(1.0 + T.AD_SQUASH * q, 1.0 - T.AD_SQUASH * 1.2 * q)

func ad_alpha(ad: Dictionary) -> float:
	var a = smoothstep(0.0, T.AD_FADE, ad.age)
	if ad.gone < 0.0: return a
	return a * (1.0 - clampf(ad.gone / T.AD_GONE, 0.0, 1.0))


func ad_band(ad: Dictionary) -> Rect2:
	var r = ad_rect(ad)
	var left = r.position.x + (r.size.y if ad.get("form", "pop") == "strip" else 0.0)
	return Rect2(left, r.end.y - 54.0, r.end.x - left, 54.0)


func ad_cap(ad: Dictionary) -> Rect2:
	return ad_band(ad).grow( - AD_CAP_PAD)


func ad_cap_ink(ad: Dictionary) -> Color:
	return Color(INK, 0.78) if ad.get("form", "pop") == "strip" else Color.WHITE

func ad_arrow_lane(ad: Dictionary) -> Rect2:
	var cap = ad_cap(ad)
	return Rect2(cap.end.x - 84.0, cap.get_center().y - 10.0, 62.0, 20.0)


func ad_x_rect(ad: Dictionary) -> Rect2:
	var r = ad_rect(ad)
	return Rect2(r.end.x - 8.0 - T.PC_AD_X, r.position.y + 8.0, T.PC_AD_X, T.PC_AD_X)


func skip_rect(ad: Dictionary) -> Rect2:
	var r = ad_rect(ad)
	return Rect2(r.end.x - 206.0, r.end.y - 62.0, 196.0, 50.0)


func _ad_at(p: Vector2):
	for i in range(ads.size() - 1, -1, -1):
		if ads[i].gone < 0.0 and ad_rect(ads[i]).has_point(p): return ads[i]
	return null




func pest_gap() -> float:
	var k = clampf(heat(clock) / T.PEST_RAMP, 0.0, 1.0)
	return rng.randf_range(lerpf(T.PEST_GAP_START[0], T.PEST_GAP_END[0], k), lerpf(T.PEST_GAP_START[1], T.PEST_GAP_END[1], k))



func _pest_clock(halt: bool) -> void :
	if not pests_on or not heat_on() or halt or telling() or clock < pest_next: return
	if not pests.is_empty() or ad_queue > 0 or ads.any( func(a): return a.gone < 0.0):
		pest_next = clock + T.PEST_WAIT
		return
	var kinds = T.PESTS.keys().filter( func(k): return k != last_pest)
	var total = 0.0
	for k in kinds: total += T.PESTS[k]
	var roll = rng.randf() * total
	var kind: String = kinds[0]
	for k in kinds:
		kind = k
		roll -= T.PESTS[k]
		if roll < 0.0: break
	_spawn_pest(kind)
	pest_next = clock + pest_gap()


func _spawn_pest(kind: String) -> void :
	last_pest = kind
	_log_count("방해 나옴", kind)
	var top = T.HUD_TOP + 110.0
	var room = ground_y() - 20.0 - top
	if kind == "notice":
		pests.append({"kind": kind, "x": 16.0, "y": T.HUD_TOP + 108.0, "w": T.COLUMN_W - 32.0, "h": T.NOTICE_H, "age": 0.0, "gone": -1.0, "dir": Vector2.ZERO, 
			"line": rng.randi() % T.NOTICES.size(), "lift": 0.0})
		sound.play("ui", 1.25, -3.0)
	elif kind == "roro":
		var w: float = T.RORO_W
		var h: float = w * art.roro.get_height() / art.roro.get_width()
		var q = {"kind": kind, "x": rng.randf_range(10.0, T.COLUMN_W - w - 10.0), "y": rng.randf_range(top + (room - h) * 0.35, top + room - h), 
			"w": w, "h": h, "age": 0.0, "gone": -1.0, "dir": Vector2.ZERO, "shake": 0.0, "nudge": 0.0, "shoves": 0, "away": -1.0, "side": 0.0}
		pests.append(q)
		sound.play("ui", 0.5, -2.0)
	elif kind == "update":
		pests.append({"kind": kind, "x": (T.COLUMN_W - T.UPDATE_W) * 0.5, "y": top + (room - T.UPDATE_H) * 0.45, "w": T.UPDATE_W, "h": T.UPDATE_H, 
			"age": 0.0, "gone": -1.0, "dir": Vector2.ZERO, "state": "ask", "busy": 0.0})
		sound.play("ui", 1.0)
	elif kind == "head":

		var r: float = T.HEAD_R
		var faces: Array = T.HEAD_FACES.duplicate()
		var taken: Array = []
		for i in range(rng.randi_range(T.HEAD_COUNT[0], T.HEAD_COUNT[1])):
			var best = Vector2.ZERO
			var best_far = -1.0
			for n in range(6):
				var c = Vector2(rng.randf_range(r + 10.0, T.COLUMN_W - r - 10.0), rng.randf_range(top + r, top + room - r))
				var far = 9999.0
				for o in taken: far = minf(far, c.distance_to(o))
				if far > best_far:
					best = c
					best_far = far
			taken.append(best)
			pests.append({"kind": kind, "x": best.x - r, "y": best.y - r, "w": r * 2.0, "h": r * 2.0, "age": -0.2 * i, "gone": -1.0, "dir": Vector2.ZERO, 
				"face": faces.pop_at(rng.randi() % faces.size()), "badge": rng.randi_range(1, 9), "snap": false, "bob": rng.randf() * TAU, 
				"v": Vector2.from_angle(rng.randf() * TAU) * rng.randf_range(T.HEAD_SPEED[0], T.HEAD_SPEED[1])})
		sound.play("sy_pop", 1.5, -2.0)
	else:

		var half = Vector2(T.STICKER_W, T.STICKER_H).length() * 0.5
		var taken: Array = []
		for i in range(rng.randi_range(T.STICKER_COUNT[0], T.STICKER_COUNT[1])):
			var best = Vector2.ZERO
			var best_far = -1.0
			for n in range(6):
				var c = Vector2(rng.randf_range(half + 10.0, T.COLUMN_W - half - 10.0), rng.randf_range(top + half, top + room - half))
				var far = 9999.0
				for o in taken: far = minf(far, c.distance_to(o))
				if far > best_far:
					best = c
					best_far = far
			taken.append(best)
			pests.append({"kind": kind, "x": best.x - T.STICKER_W * 0.5, "y": best.y - T.STICKER_H * 0.5, "w": T.STICKER_W, "h": T.STICKER_H, 
				"age": -0.18 * i, "gone": -1.0, "dir": Vector2.ZERO, "tilt": rng.randf_range( - T.STICKER_TILT, T.STICKER_TILT), "peel": Vector2.ZERO})
		sound.play("hit", 0.7)

	if T.GUIDES.has(kind): _guide(kind)

func pest_gone_time(q: Dictionary) -> float:
	return T.RORO_ROLL if q.kind == "roro" else T.AD_GONE



func pest_rect(q: Dictionary) -> Rect2:
	var r = Rect2(col_x() + q.x, q.y, q.w, q.h)
	var land = clampf(q.age / 0.22, 0.0, 1.0)
	var g = clampf(q.gone / pest_gone_time(q), 0.0, 1.0) if q.gone >= 0.0 else 0.0
	if q.kind == "notice":
		r.position.y += q.lift - (q.h + 40.0) * (1.0 - land) * (1.0 - land) - (q.h + 60.0) * g
	elif q.kind == "roro":
		r.position.y -= 30.0 * (1.0 - land) * (1.0 - land)
		r.position.x += q.nudge + q.side * roro_out(q) * T.COLUMN_W + q.dir.x * g * g * T.COLUMN_W
	elif q.kind == "sticker":
		r.position += q.peel * 0.35 + q.dir * g * 520.0
	elif q.kind == "head" and q.snap: r.position = bin_spot() - r.size * 0.5
	return r




func bin_spot() -> Vector2:
	return Vector2(col_x() + T.COLUMN_W * 0.5, ground_y() - T.HEAD_BIN_UP)


func head_room() -> Rect2:
	var top = T.HUD_TOP + 110.0
	return Rect2(col_x(), top, T.COLUMN_W, ground_y() - 20.0 - top)


func head_held(q: Dictionary) -> bool:
	return grabs.values().any( func(g): return is_same(g.pest, q))


func _drift_head(q: Dictionary, delta: float) -> void :
	q.snap = false
	q.x += q.v.x * delta
	q.y += q.v.y * delta
	var room = head_room()
	if q.x < 0.0: q.v.x = absf(q.v.x)
	elif q.x + q.w > T.COLUMN_W: q.v.x = - absf(q.v.x)
	if q.y < room.position.y: q.v.y = absf(q.v.y)
	elif q.y + q.h > room.end.y: q.v.y = - absf(q.v.y)

func pest_alpha(q: Dictionary) -> float:
	var a = clampf(q.age / 0.12, 0.0, 1.0)
	if q.gone >= 0.0: a *= 1.0 - clampf(q.gone / pest_gone_time(q), 0.0, 1.0)
	if q.kind == "roro": a *= 1.0 - roro_out(q)
	return a


const RORO_BODY: = Rect2(0.03, 0.3, 0.94, 0.68)
func roro_body(q: Dictionary) -> Rect2:
	var r = pest_rect(q)
	return Rect2(r.position + r.size * RORO_BODY.position, r.size * RORO_BODY.size)




func roro_out(q: Dictionary) -> float:
	if q.away < 0.0: return 0.0
	var t: float = q.away
	if t < T.RORO_ROLL: return pow(t / T.RORO_ROLL, 2.0)
	t -= T.RORO_ROLL
	if t < T.RORO_AWAY: return 1.0
	t -= T.RORO_AWAY
	return pow(1.0 - clampf(t / T.RORO_ROLL, 0.0, 1.0), 2.0)


func _roro_shove(q: Dictionary, side: float) -> void :
	if q.shoves >= 1:
		_pest_cleared(q, Vector2(side, 0.0))
		sound.play("sy_pop", 0.8, -2.0)
		return
	q.shoves = 1
	q.away = 0.0
	q.side = side

	for who in grabs.keys():
		if is_same(grabs[who].pest, q): grabs.erase(who)
	sound.play("ui", 0.6, -2.0)


func roro_covers(q: Dictionary, p: Vector2) -> bool:
	return roro_body(q).has_point(p)


func update_later_rect(q: Dictionary) -> Rect2:
	var r = pest_rect(q)
	return Rect2(r.position.x + 36.0, r.end.y - 104.0, 210.0, 76.0)

func update_go_rect(q: Dictionary) -> Rect2:
	var r = pest_rect(q)
	return Rect2(r.end.x - 272.0, r.end.y - 104.0, 236.0, 76.0)


func update_bar(r: Rect2) -> Rect2:
	return Rect2(r.position.x + 50.0, r.position.y + 208.0, r.size.x - 100.0, 10.0)

const UPDATE_ROUND: = 38.0


func sticker_angle(q: Dictionary) -> float:
	var lift = clampf(q.peel.length() / T.STICKER_PEEL, 0.0, 1.0)
	var spin = q.gone * 7.0 * (1.0 if q.dir.x >= 0.0 else -1.0) if q.gone >= 0.0 else 0.0
	return q.tilt + lift * 0.14 * (1.0 if q.peel.x >= 0.0 else -1.0) + spin


func sticker_corner(q: Dictionary) -> Vector2:
	return pest_rect(q).get_center() + Vector2(q.w * 0.5 - 18.0, q.h * 0.5 - 18.0).rotated(sticker_angle(q))



func _pest_tap(p: Vector2, who: int) -> String:
	for i in range(pests.size() - 1, -1, -1):
		var q = pests[i]
		if q.gone >= 0.0 or q.age < 0.0: continue
		if q.kind == "update":
			if not pest_rect(q).has_point(p): continue
			if q.state == "ask":
				if update_later_rect(q).has_point(p): _pest_cleared(q, Vector2.ZERO)
				elif update_go_rect(q).has_point(p):
					q.state = "busy"
					q.busy = 0.0
					sound.play("ui", 1.1)
			return "block"
		if q.kind == "roro" and roro_covers(q, p):

			if q.gone < 0.0 and q.away < 0.0: grabs[who] = {"pest": q, "from": p, "at": p}
			return "block"
		if q.kind == "notice" and pest_rect(q).has_point(p):
			grabs[who] = {"pest": q, "from": p.y - q.lift}
			return "grab"
		if q.kind == "sticker" and sticker_corner(q).distance_to(p) <= T.STICKER_CORNER:
			grabs[who] = {"pest": q, "from": p - q.peel}
			return "grab"

		if q.kind == "head" and pest_rect(q).get_center().distance_to(p) <= T.HEAD_R and not head_held(q):
			grabs[who] = {"pest": q, "from": p - pest_rect(q).get_center()}
			return "grab"
	return ""


func _pest_blocks(p: Vector2) -> bool:
	for q in pests:
		if q.gone >= 0.0 or q.age < 0.0: continue
		if q.kind == "update" and pest_rect(q).has_point(p): return true
		if q.kind == "roro" and roro_covers(q, p): return true
	return false


func _pest_move(p: Vector2, who: int) -> void :
	var g = grabs[who]
	var q = g.pest
	if q.gone >= 0.0:
		grabs.erase(who)
		return
	if q.kind == "notice":
		var dy = p.y - g.from
		q.lift = dy if dy < 0.0 else dy * 0.2
	elif q.kind == "sticker": q.peel = p - g.from
	elif q.kind == "roro":

		var dx: float = p.x - g.from.x
		g.at = p
		q.nudge = dx * T.RORO_FOLLOW
	elif q.kind == "head":

		var c = p - g.from
		var r: float = T.HEAD_R
		c = Vector2(clampf(c.x, col_x() + r, col_x() + T.COLUMN_W - r), clampf(c.y, T.HUD_TOP + r, view().y - r))
		q.x = c.x - col_x() - r
		q.y = c.y - r
		q.snap = c.distance_to(bin_spot()) <= T.HEAD_SNAP


func _pest_lift(who: int) -> void :
	var g = grabs[who]
	var q = g.pest
	grabs.erase(who)

	if q.gone >= 0.0 or not playing(): return
	if q.kind == "notice" and - q.lift >= T.NOTICE_SWIPE: _pest_cleared(q, Vector2.UP)
	elif q.kind == "sticker" and q.peel.length() >= T.STICKER_PEEL: _pest_cleared(q, q.peel.normalized())
	elif q.kind == "roro":

		var d: Vector2 = g.at - g.from
		if absf(d.x) >= T.RORO_SHOVE and absf(d.x) > absf(d.y): _roro_shove(q, signf(d.x))
	elif q.kind == "head" and q.snap:
		_pest_cleared(q, Vector2.ZERO)
		sound.play("sy_pop", 0.8, -2.0)


func _pest_cleared(q: Dictionary, dir: Vector2) -> void :
	if q.gone >= 0.0: return
	_log_count("방해 치움", q.kind)
	var at = pest_rect(q).get_center()
	_pest_away(q, dir)
	_cover_gain(at)

func _pest_away(q: Dictionary, dir: Vector2) -> void :
	q.gone = 0.0
	q.dir = dir
	for who in grabs.keys():
		if is_same(grabs[who].pest, q): grabs.erase(who)

func _step_pests(delta: float) -> void :
	for q in pests:
		q.age += delta
		if q.gone >= 0.0:
			q.gone += delta
			continue
		var held_now = grabs.values().any( func(g): return is_same(g.pest, q))
		if q.kind == "notice" and not held_now: q.lift = move_toward(q.lift, 0.0, 1800.0 * delta)
		elif q.kind == "sticker" and not held_now: q.peel = q.peel.move_toward(Vector2.ZERO, 1800.0 * delta)
		elif q.kind == "roro":
			q.shake = maxf(0.0, q.shake - delta * 4.0)

			if q.away >= 0.0:
				q.away += delta
				if q.away >= T.RORO_ROLL: q.nudge = 0.0
				if q.away >= T.RORO_ROLL * 2.0 + T.RORO_AWAY:
					q.away = -1.0
					q.shake = 1.0
			elif not held_now: q.nudge = move_toward(q.nudge, 0.0, 1800.0 * delta)
		elif q.kind == "update" and q.state == "busy":
			q.busy += delta
			if q.busy >= T.UPDATE_TIME + T.UPDATE_DONE: _pest_away(q, Vector2.ZERO)
		elif q.kind == "head" and not held_now and q.age >= 0.0: _drift_head(q, delta)
	pests = pests.filter( func(q): return q.gone < pest_gone_time(q))

	var dragging = grabs.values().any( func(g): return g.pest.kind == "head" and g.pest.gone < 0.0)
	bin_k = move_toward(bin_k, 1.0 if dragging else 0.0, delta * 6.0)

func drop_spot(d: Dictionary) -> Vector2:
	if d.state != "fall": return d.at
	var size: float = T.EVENTS.candy_rain.size
	return Vector2(col_x() + d.x + sin(d.phase + d.t * TAU) * 14.0, lerpf( - size * 0.6, land_y() - size * 0.4, d.t))

func _spawn_drop() -> void :
	var margin = T.EVENTS.candy_rain.size * 0.5 + 20.0
	drops.append({"x": rng.randf_range(margin, T.COLUMN_W - margin), "t": 0.0, "phase": rng.randf() * TAU, "state": "fall", "age": 0.0, "at": Vector2.ZERO})

func _take_drop(d: Dictionary) -> void :
	var at = drop_spot(d)
	d.at = at
	d.state = "taken"
	d.age = 0.0
	var gain = drop_gain()
	_earn(gain)
	floats.append({"p": at - Vector2(0.0, 30.0), "text": "+%d" % gain, "age": 0.0, "gold": false})
	bits.append({"from": at, "age": 0.0, "bend": rng.randf_range(-90.0, 90.0)})
	sound.play("sy_pop", 1.1)

func _grow_sprout(sp: Dictionary) -> void :
	sp.taps += 1
	sp.pop = 1.0
	_sparkle(slot_spot(sp.slot), 4, Color("b6e36a"))
	if sp.taps < T.EVENTS.sprout.taps:
		sound.play("sy_pop", 0.8 + 0.08 * sp.taps)
		return
	sprouts.erase(sp)
	if not slots[sp.slot]:
		slots[sp.slot] = true
		floats.append({"p": slot_spot(sp.slot) - Vector2(0.0, 50.0), "text": "+1", "age": 0.0, "gold": true})
		_sparkle(slot_spot(sp.slot), 10, Color("ffe08a"))
	sound.play("paid")

func _auto_tap() -> void :

	if holds.has(MOUSE): return

	if cart_here() and cart.age >= T.CART_DROP:
		tap(cart_rect().get_center())
		return
	if not lost.is_empty() and lost.state == "fall" and lost.t > 0.2:
		tap(lost_spot())
		return

	for s in stars:
		if s.state == "fall" and s.t > 0.3:
			tap(star_spot(s))
			return
	for sp in sprouts:
		tap(slot_spot(sp.slot))
		return
	for d in drops:
		if d.state == "fall" and d.t > 0.3:
			tap(drop_spot(d))
			return
	var low = null
	for l in luppyas:
		if hittable(l) and l.t > 0.12 and (low == null or l.t > low.t): low = l
	if low == null: return
	var at = spot(low) + Vector2(rng.randf_range(-20.0, 20.0), rng.randf_range(-20.0, 20.0))

	for b in buttons():
		if b.rect.has_point(at): return
	tap(at)

func _fx(delta: float) -> void :
	shown = move_toward(shown, float(candy), maxf(4.0, absf(candy - shown) * 9.0) * delta)
	combo_pop = maxf(0.0, combo_pop - delta * 5.0)
	area_pop = maxf(0.0, area_pop - delta * 5.0)
	counter_pop = maxf(0.0, counter_pop - delta * 6.0)
	pressed_left = maxf(0.0, pressed_left - delta)
	screen_guard = maxf(0.0, screen_guard - delta)
	if artist_shown(): artist_age += delta
	_code_tip_watch(delta)
	if code_tip_shown(): code_tip_age += delta

	if not tip.is_empty() and tip_shown():
		tip.age += delta
		if tip.age >= T.GUIDE_TIME: tip = {}
	for s in sprouts: s.pop = maxf(0.0, s.pop - delta * 5.0)
	buddy_pop = maxf(0.0, buddy_pop - delta * 4.0)
	for id in friend_pop: friend_pop[id] = maxf(0.0, friend_pop[id] - delta * 4.0)
	if not lost.is_empty(): lost.pop = maxf(0.0, lost.pop - delta * 5.0)
	for sg in signals: sg.age += delta
	shard_pop = maxf(0.0, shard_pop - delta * 4.0)
	fever_pop = maxf(0.0, fever_pop - delta * 5.0)
	goal_pop = maxf(0.0, goal_pop - delta * 4.0)
	for z in zaps: z.age += delta
	zaps = zaps.filter( func(z): return z.age < 0.28)
	for slot in hops.keys():
		hops[slot] += delta
		if hops[slot] >= T.POTATO_HOP: hops.erase(slot)
	for c in pops: c.age += delta
	pops = pops.filter( func(c): return c.age < T.POTATO_POP)
	for r in rings: r.age += delta
	rings = rings.filter( func(r): return r.age < 0.32)
	for f in floats: f.age += delta
	floats = floats.filter( func(f): return f.age < f.get("life", 0.85))
	for b in bits:
		var before = b.age
		b.age += delta
		if before < 0.5 and b.age >= 0.5: counter_pop = 1.0
	bits = bits.filter( func(b): return b.age < 0.5)
	for s in sparks:
		s.age += delta
		s.v.y += 520.0 * delta * s.get("weight", 1.0)

		if s.get("weight", 1.0) < 1.0: s.v.x *= 1.0 - minf(1.0, 1.6 * delta)

		if s.has("soft"):
			s.v *= 1.0 - minf(1.0, s.drag * delta)
			s.p.x += sin(s.age * 5.0 + s.phase) * 26.0 * delta
		s.p += s.v * delta
		if s.has("spin"): s.turn += s.spin * delta
	sparks = sparks.filter( func(s): return s.age < s.life)




func _juice(delta: float) -> void :
	_spring(squish, delta)
	_spring(tilt, delta)
	_launch_step(delta)
	if hop_age >= 0.0:
		hop_age += delta
		if hop_age >= T.HOP_TIME:
			hop_age = -1.0
			_squish(T.HOP_LAND)
	food_age += delta
	lv_age += delta
	for id in press_age.keys():
		press_age[id] += delta
		if press_age[id] >= T.POP_TIME: press_age.erase(id)
	var key = window_key()
	if key != win_seen:
		win_seen = key
		if key != "": win_age = 0.0
	win_age += delta

	if key == "result": _count_fx(win_age, delta, run_food(), result_food_spot(), not new_best)
	var goal = bar_fill()
	if look_shown < 0.0 or goal < look_shown: look_shown = goal
	else: look_shown = lerpf(look_shown, goal, 1.0 - exp( - delta * 10.0))


func _spring(s: Dictionary, delta: float) -> void :
	if s.x == 0.0 and s.v == 0.0: return
	var w = sqrt(T.SQUISH_SPRING)
	var left = delta
	while left > 0.0:
		var dt = minf(left, 1.0 / 240.0)
		s.v += ( - T.SQUISH_SPRING * s.x - 2.0 * T.SQUISH_DAMP * w * s.v) * dt
		s.x += s.v * dt
		left -= dt
	if absf(s.x) < 0.002 and absf(s.v) < 0.02:
		s.x = 0.0
		s.v = 0.0


func _squish(k: float) -> void :
	squish.x = clampf((maxf(squish.x, 0.0) + k) if k > 0.0 else k, - T.SQUISH_MOST, T.SQUISH_MOST)


static func punch(u: float) -> float:
	if u >= 1.0 or u < 0.0: return 0.0
	return exp(-4.0 * u) * cos(9.0 * u)


static func boing(u: float) -> float:
	if u >= 1.0: return 1.0
	return 1.0 - exp(-5.0 * u) * cos(9.0 * u)


func hop_lift() -> float:
	return sin(PI * clampf(hop_age / T.HOP_TIME, 0.0, 1.0)) * T.HOP_HIGH if hop_age >= 0.0 else 0.0


func food_scale() -> float:
	return 1.0 + T.FOOD_POP * punch(food_age / T.POP_TIME)

func lv_scale() -> float:
	return 1.0 + T.LV_POP * punch(lv_age / T.POP_TIME)


func window_key() -> String:
	if rank_naming: return "rank_name"

	if rank_shown(): return "rank"
	if settings_open and lang_open: return "lang"
	if settings_open: return "credits" if credits_open else ("rank_setup" if rank_setup else ("backup" if backup_open else "settings")) + confirm
	if not offer.is_empty(): return "offer"

	if dex_open: return "trophy" if dex_hub else "goals"
	if goals_open: return "goals"
	if mini_paused(): return "mini_pause"
	if rank_ask_shown(): return "rank_ask"
	if pass_shown(): return "pass"

	if gazua_on(): return "gazua_stock" if gazua.sel >= 0 else "gazua"

	if games_shown(): return "games"
	if title and crew_open: return "crew"
	if title and boost_open: return "boost"
	if title and rebirth_open: return "rebirth_ask" if rebirth_ask else "rebirth"
	if mini_resume_shown(): return "mini_resume"
	if attend_shown(): return "attend"
	if title and trophy_open: return "trophy"
	if store_shown(): return "store"
	if over or cleared: return "result"
	return ""


func win_xf() -> Transform2D:

	if games_shown():
		var k = ease(clampf(win_age / GAME_SLIDE, 0.0, 1.0), 0.3)
		return Transform2D(0.0, Vector2((1.0 - k) * T.COLUMN_W * 0.6, 0.0))
	if win_age >= T.WINDOW_TIME: return Transform2D.IDENTITY
	var s = lerpf(T.WINDOW_FROM, 1.0, boing(win_age / T.WINDOW_TIME))
	var c = Vector2(col_x() + T.COLUMN_W * 0.5, view().y * 0.5)
	return Transform2D(0.0, Vector2(s, s), 0.0, c - c * s)


func _dst(p: Vector2, r: float = 0.0, s: Vector2 = Vector2.ONE) -> void :
	draw_set_transform_matrix(draw_base * Transform2D(r, s, 0.0, p))

func _base(xf: Transform2D) -> void :
	draw_base = xf
	draw_set_transform_matrix(xf)


func _dim() -> void :
	_base(Transform2D.IDENTITY)
	draw_rect(Rect2(Vector2.ZERO, view()), Color(INK, 0.5 * clampf(win_age / T.DIM_TIME, 0.0, 1.0)))
	win_base = win_xf()
	_base(win_base)



func _press_base(at: Vector2) -> void :
	var xf = press_xf(at)
	if xf != draw_base: _base(xf)

func press_xf(at: Vector2) -> Transform2D:
	var root = Transform2D.IDENTITY if still.has_point(at) else win_base
	var xf = root
	for b in pressing:
		if b.rect.has_point(at):

			var c: Vector2 = b.get("c", b.rect.get_center())
			var turn: float = b.get("r", 0.0)
			var spin = Transform2D(turn, Vector2(b.s, b.s), 0.0, Vector2.ZERO)
			xf = root * Transform2D(turn, Vector2(b.s, b.s), 0.0, c - spin * c + b.get("d", Vector2.ZERO))
			break
	return xf



func still_rect() -> Rect2:
	if title or settings_open: return Rect2()
	return button_rect("settings")



func _draw() -> void :
	_drawing_at = Engine.get_process_frames()
	if _marks_tex == null: _marks()
	win_base = hub_shake_xf()
	_base(win_base)
	_clip_setup()

	pressing = launch_moves()
	still = still_rect()
	for b in buttons():
		if press_age.has(b.id): pressing.append({"rect": b.rect, "s": 1.0 - T.BUTTON_POP * punch(press_age[b.id] / T.POP_TIME)})

	if nudge_age >= 0.0 and hub_shown() and button_rect("games").has_area():
		pressing.append({"rect": button_rect("games"), "s": nudge_size(), "r": nudge_turn()})
	var size = view()
	var cx = col_x()
	var gy = ground_y()

	if not LaunchLook.backs(self) or dig_on(): LaunchLook.off(self)
	if dig_on():

		var dig_top = dig_spot(0.0, 0.0).y
		if dig_top > -80.0: _draw_sky(size, dig_top - 30.0)
		_draw_dig_ground(size)
	elif LaunchLook.backs(self): LaunchLook.back(self, size, gazua.ground() if gazua_on() else gy)
	else:
		_draw_sky(size, gy + tower_lift())
		_draw_field(size, gy + tower_lift())
	var words = _bare_words(texts())

	if banner_shown(): _draw_banner()

	if tower_on(): _draw_tower_notice()
	for d in words:
		if d.get("back", false): _draw_text(d)

	if combo >= 2 and on_board() and clear_age() < 0.0 and not shot_clean:
		var bar = Rect2(cx + 260.0, T.HUD_TOP + 204.0 + (64.0 if king() != null else 0.0), 200.0, 8.0)
		draw_rect(bar, Color(INK, 0.25))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(combo_left / combo_window(), 0.0, 1.0), bar.size.y)), GOLD)
	if title: _draw_title()
	LaunchLook.front(self)

	for c in pops: _draw_pop(c)
	if bread_left > 0.0 and on_board(): _draw_bread()


	if title and jar == null and tower == null and dig == null and cling == null and whack == null:
		var seats = [] if games_open or launch else crew_seats()
		var coming = launch_busy()
		for i in range(seats.size()):
			if coming: _press_base(seat_spot(i))
			_draw_pal(seats[i], seat_spot(i), (T.BUDDY_SIZE if seats[i] == "buddy" else T.FRIEND_SIZE) * HUB_K, crew_wiggle(i), float(i), true, CREW_WIGGLE_HOP)
		if coming: _base(win_base)
	elif up("buddy") > 0 and not title: _draw_buddy()
	if whack == null:
		for id in friends: _draw_pal(id, pal_spot(id), T.FRIEND_SIZE, friend_pop.get(id, 0.0), 1.0 + friends.keys().find(id))
	if whack == null:
		if not cart.is_empty() and on_board(): _draw_cart()
		for sp in sprouts: _draw_sprout(sp)
		if on_board(): _draw_fertile()
	for l in luppyas:
		if l.kind == "ward" and l.state == "fall" and l.t >= 0.0 and not out_of_reach(l): _draw_ward(l)
	for l in luppyas:
		if l.state == "fall" and l.t >= 0.0 and l.digging < 0.0 and l.fishing < 0.0: _draw_shadow(l)
	for l in luppyas:
		if l.state == "fall" and l.fishing >= 0.0: _draw_line(l)

	for d in drops: _draw_drop(d)

	if on_board():
		for sg in signals: _draw_signal(sg)

	for l in luppyas:
		if l.kind != "ward": _draw_luppya(l)
	for l in luppyas:
		if l.kind == "ward": _draw_luppya(l)
	for s in stars: _draw_star(s)
	if not lost.is_empty(): _draw_lost()
	for z in zaps: _draw_zap(z)
	for r in rings: _draw_ring(r)

	var end_box = tower_end_rect() if tower_on() and tower_look.is_empty() and tower_end_age() >= 0.0 else Rect2()
	for s in sparks:
		var k = 1.0 - s.age / s.life
		if end_box.has_point(s.p): k *= 0.3

		if s.has("soft"):
			var x = minf(1.0, s.age / 0.18)
			var pop = 1.0 + 2.70158 * pow(x - 1.0, 3) + 1.70158 * pow(x - 1.0, 2)
			var tail = clampf(k / 0.35, 0.0, 1.0)
			_draw_soft_piece(s.shape, s.p, s.size * 0.5 * pop * (0.4 + 0.6 * tail), s.turn + sin(s.age * 3.0 + s.phase) * 0.35, Color(s.color, ease(tail, 0.6)))
			continue

		var candy_bit = s.get("shape", "") in ["candy", "potato"]
		_draw_spark_shape(s.get("shape", "sparkle"), s.p, s.size * ((0.6 + 0.4 * k) if candy_bit else k) * 0.5, s.get("turn", 0.0), 
			Color(s.color, minf(1.0, k * 3.0) if candy_bit else k), s.v)

	if not title:
		var veil: Color = sky_colors()[0]
		var low_y = T.HUD_TOP + 150.0
		draw_polygon(PackedVector2Array([Vector2(cx, 0.0), Vector2(cx + T.COLUMN_W, 0.0), Vector2(cx + T.COLUMN_W, low_y), Vector2(cx, low_y)]), 
			PackedColorArray([Color(veil, 0.8), Color(veil, 0.8), Color(veil, 0.0), Color(veil, 0.0)]))
	if cx > 0.0:
		draw_rect(Rect2(0.0, 0.0, cx, size.y), SHADE)
		draw_rect(Rect2(cx + T.COLUMN_W, 0.0, size.x - cx - T.COLUMN_W, size.y), SHADE)

	if area_left > 0.0 and on_board():
		var now = Time.get_ticks_msec() / 1000.0
		var glow = 0.55 + 0.2 * sin(now * (14.0 if area_left < T.AREA_ENDING else 4.0))
		for i in range(5):
			draw_rect(Rect2(cx + 3.0 + i * 6.0, 3.0 + i * 6.0, T.COLUMN_W - 6.0 - i * 12.0, gy - 6.0 - i * 12.0), Color(Color("58aef5"), glow * (1.0 - i * 0.2)), false, 6.0)

	if fever_left > 0.0 and on_board():
		var now = Time.get_ticks_msec() / 1000.0
		var glow = 0.6 + 0.25 * sin(now * (14.0 if fever_left < 1.5 else 6.0))
		var inset = 30.0 if area_left > 0.0 else 0.0
		for i in range(5):
			var edge = inset + 3.0 + i * 6.0
			draw_rect(Rect2(cx + edge, edge, T.COLUMN_W - edge * 2.0, gy - edge * 2.0), Color(FEVER_GLOW, glow * (1.0 - i * 0.2)), false, 6.0)

	if on_board() and whack == null:
		for ad in ads: _draw_ad(ad, words)
		if bin_k > 0.0: _draw_bin()
		for q in pests: _draw_pest(q, words)
	for b in bits: _draw_bit(b)

	if hub_shown() and whack == null:
		for m in meteors: _draw_meteor(m)
		if not hub_ad.is_empty(): _draw_fly_ad(hub_ad_box(), hub_ad.pic, hub_ad.age, 1.0, HUB_AD_PUFF)

	var over_hub = hub_shown()
	if whack == null:
		for f in floats:
			if not (over_hub and f.get("over", false)): _draw_float(f)
	if clear_age() >= 0.0: _draw_clear_burst()
	if not title:
		if not market_open: _draw_hud()

		for d in words:
			if d.get("hud", false): _draw_text(d)

	if hub_shown() and whack == null:

		var coming = launch_busy()
		if coming: _press_base(food_icon_spot())
		_draw_food_icon(food_icon_spot(), 54.0 * food_scale())
		boxes.pill.bg_color = PAPER
		boxes.pill.border_color = GOLD
		var pill = lv_rect()
		var grow = pill.size * (lv_scale() - 1.0) * 0.5
		if coming: _press_base(pill.get_center())
		draw_style_box(boxes.pill, pill.grow_individual(grow.x, grow.y, grow.x, grow.y))
		for tag in boon_tags():
			if coming: _press_base(tag.rect.get_center())
			draw_style_box(boxes.pill, tag.rect)
		if coming: _base(win_base)
		_draw_hub_fever()

		var bar = look_bar_rect()
		if bar.has_area():
			if coming: _press_base(bar.get_center())
			draw_style_box(boxes.bar_back, bar)
			var fill = look_shown if look_shown >= 0.0 else bar_fill()
			if fill > 0.0: draw_style_box(boxes.bar_fill, Rect2(bar.position, Vector2(maxf(16.0, bar.size.x * fill), bar.size.y)))
			if coming: _base(win_base)

		if hub_fever_left > 0.0 and hub_fever_age < HUB_FEVER_FLASH:
			draw_rect(Rect2(Vector2(-40.0, -40.0), view() + Vector2(80.0, 80.0)), Color(Color("fff4cc"), 0.6 * (1.0 - hub_fever_age / HUB_FEVER_FLASH)))

	if title and not hub_ad_view.is_empty() and hub_bare(): _draw_ad_view(hub_ad_view)

	if not offer.is_empty() and not settings_open:
		_dim()
		draw_style_box(boxes.popup, pick_rect())

	if mini_picking() and not settings_open and not mini_paused():
		_dim()
		draw_style_box(boxes.popup, mini_pick_rect())
	if meet_shown(): _draw_meet()
	if artist_shown(): _draw_artist()
	if code_tip_shown(): _draw_code_tip()
	if dex_open:
		_dim()
		draw_style_box(boxes.popup, shop_rect())
		if dex_augs:

			var shown = tier_ids(dex_tier)
			_clip(true)
			for i in range(shown.size()):
				if not book_seen(aug_row(i)): continue
				var a: String = shown[i]
				var tint = Color(INK, 0.05 if i % 2 == 0 else 0.0)
				if seen.get(a, 0) > 0 and T.AUGMENTS[a].has("need"): tint = Color(PAIR_GLOW, 0.3)
				elif seen.get(a, 0) > 0 and is_legend(a): tint = Color(Color("c79bff"), 0.32)
				draw_rect(aug_row(i), tint)

				var r = aug_row(i)
				var ic = Rect2(r.position.x + 6.0, r.get_center().y - 23.0, 46.0, 46.0)
				var shade = Color(0.0, 0.0, 0.0, 0.25) if aug_hidden(a) else Color(1.0, 1.0, 1.0, 1.0 if seen.get(a, 0) > 0 else 0.55)
				draw_texture_rect(art["aug_" + a], ic, false, shade)
			_clip(false)
		else:
			_draw_soft(hub_dex_info() if dex_hub else dex_info(), SOFT_TILE, 18)
	if goals_open:
		_dim()
		draw_style_box(boxes.popup, goal_rect())
		_clip(true)
		for i in range(T.GOALS.size()):
			if not book_seen(goal_row(i)): continue
			var gid: String = T.GOALS.keys()[i]
			_draw_feat_card(goal_row(i), goal_state(gid), i == T.GOALS.size() - 1)
		_clip(false)
	if games_shown():

		win_base = win_xf()
		_base(win_base)
		_draw_games_back()
	if gazua_on(): gazua.draw_back()
	if rank_shown(): _draw_rank_back()

	if crew_open and title and not settings_open: _draw_crew_back()

	if boost_open and title and not settings_open:
		_dim()
		draw_style_box(boxes.popup, boost_rect())
		for i in range(boost_rows() - 1): _draw_row_line(boost_row(i), boost_row(i + 1))
		var ids = [] if boost_looks else boost_ids()
		if boost_looks:
			for i in range(T.LOOKS.size()): _draw_look_preview(T.LOOKS.keys()[i], boost_pic(i))
		for i in range(ids.size()):
			var box = boost_pic(i)
			if ids[i] == "tap" or ids[i] == "magic":
				_draw_look_preview("sparkle" if ids[i] == "tap" else "stardust", box)
				continue
			_draw_soft(box, SOFT_TILE)
			if ids[i] == "luck": draw_texture_rect(art.aug_luck, box.grow(-8.0), false)
			elif ids[i] == "fever": draw_texture_rect(art.aug_feverish, box.grow(-10.0), false)
			else: _draw_pal(ids[i], Vector2(box.get_center().x, box.end.y - 6.0), 60.0, 0.0, float(i), false)

	if rebirth_open and title and not settings_open: _draw_rebirth_back()

	if mini_resume_shown():
		_dim()
		draw_style_box(boxes.popup, mini_resume_rect())

	if attend_shown():
		_dim()
		draw_style_box(boxes.popup, attend_rect())
		_draw_attend()

	if rank_ask_shown():
		_dim()
		draw_style_box(boxes.popup, rank_ask_rect())

	if pass_shown():
		_dim()
		draw_style_box(boxes.popup, pass_rect())
		_draw_pass_window()

	if trophy_open and title and not settings_open:
		_dim()
		draw_style_box(boxes.popup, trophy_rect())
		_clip(true)
		for i in range(T.TROPHIES.size()):
			if not book_seen(trophy_row(i)): continue
			var tid: String = T.TROPHIES.keys()[i]
			_draw_feat_card(trophy_row(i), trophy_state(tid), i == T.TROPHIES.size() - 1)
		_clip(false)
	if store_shown():
		_dim()
		draw_style_box(boxes.popup, store_rect())
		for i in range(store_rows() - 1): _draw_row_line(shop_row(i), shop_row(i + 1))
		if shop_open and looks_tab:
			for i in range(T.LOOKS.size()): _draw_look_preview(T.LOOKS.keys()[i], look_box(i))
		if market_open and friends_tab:
			for i in range(T.FRIENDS.size()):
				var box = look_box(i)
				_draw_soft(box, SOFT_TILE)
				_draw_pal(T.FRIENDS.keys()[i], Vector2(box.get_center().x, box.end.y - 8.0), 70.0, 0.0, float(i), false)
			for i in range(pairs_now().size()): _draw_soft(pair_row(i), Color(PAIR_GLOW, 0.32), 12)
	if settings_open and lang_open:
		_dim()
		draw_style_box(boxes.popup, lang_rect())
	elif settings_open and credits_open:
		_dim()
		draw_style_box(boxes.popup, credits_rect())
		for i in range(CREDITS.size() - 1):
			var y = credits_rect().position.y + 128.0 + i * 72.0 + 58.0
			draw_line(Vector2(credits_rect().position.x + 44.0, y), Vector2(credits_rect().end.x - 44.0, y), Color(INK, 0.12), 2.0)
	elif settings_open and not rank_naming:

		if not rank_shown():
			_dim()
			if backup_open and confirm == "":
				draw_style_box(boxes.popup, backup_rect())
				_draw_soft(backup_code_rect(), SOFT_TILE)
			else: draw_style_box(boxes.popup, rank_setup_rect() if rank_setup and confirm == "" else settings_rect())
			for bar in sliders(): _draw_slider(bar)
	elif over or cleared:
		_dim()

		var face: Texture2D = art.result_stand if cleared else art.result_eat
		var p = panel_rect()
		var tall = minf(230.0, p.position.y + 40.0)
		var wide = tall * face.get_width() / face.get_height()
		draw_texture_rect(face, Rect2(p.get_center().x - wide * 0.5, p.position.y - tall + 46.0, wide, tall), false)
		draw_style_box(boxes.popup, p)

		var extras = result_extras()
		for i in range(extras.size()):
			var e = extra_rect(i)
			_draw_soft(e, SOFT_TILE)
			for n in range(extras[i].ids.size()):
				_draw_dex_art(extras[i].ids[n], Rect2(e.position.x + 202.0 + n * 52.0, e.position.y + 6.0, 50.0, 50.0), true)

	if rank_naming:
		_dim()
		draw_style_box(boxes.popup, name_rect())
		if name_keys_open: draw_style_box(boxes.popup, name_keys_rect())

	if mini_paused():
		_dim()
		draw_style_box(boxes.popup, mini_pause_rect())

	var drawn_buttons = game_buttons() if game_info_shown() else buttons()
	if games_shown() and not games_covered(): drawn_buttons = drawn_buttons + game_ghost_buttons()
	var fps_cover = fps_list_rect() if settings_open and fps_menu and settings_plan().fps >= 0.0 else Rect2()
	for b in drawn_buttons:
		if b.frame == "" or (shot_bare and b.id in SHOT_BARE_IDS): continue

		if fps_cover.has_area():
			if not b.id.begins_with("fps_") and b.rect.intersects(fps_cover): continue
			if b.id == "fps_%d" % T.FPS_CHOICES[0]: draw_style_box(boxes.popup, fps_cover.grow(6.0))
		var frame = b.frame + ("_pressed" if pressed_id == b.id and pressed_left > 0.0 else "")
		var box: StyleBoxTexture = boxes[frame]

		if b.id.begins_with("card"): box.modulate_color = Color(1.0, 1.0, 1.0, pick_alpha())
		elif b.has("alpha"): box.modulate_color = Color(1.0, 1.0, 1.0, b.alpha)
		elif b.has("tint"): box.modulate_color = b.tint
		_press_base(b.rect.get_center())
		if b.get("clip", false): _clip(true)
		draw_style_box(box, b.rect)
		if b.get("clip", false): _clip(false)
		box.modulate_color = Color.WHITE
	if hub_shown() and whack == null:
		for id in ["feed", "crew"]:
			if id == "feed" and lv_end(): continue
			_press_base(cost_icon_spot(id))
			_draw_food_icon(cost_icon_spot(id), 34.0 * HUB_K)

	if settings_open and button_rect("fps_open").has_area():
		var drop = button_rect("fps_open")
		var at = Vector2(drop.end.x - 36.0, drop.get_center().y - 2.0)
		_press_base(drop.get_center())
		var k = -1.0 if fps_menu else 1.0
		draw_colored_polygon(PackedVector2Array([at + Vector2(-11.0, -6.0 * k), at + Vector2(11.0, -6.0 * k), at + Vector2(0.0, 7.0 * k)]), INK)
		_base(win_base)

	if title and button_rect("settings").has_area():
		_press_base(button_rect("settings").get_center())
		_draw_gear(button_rect("settings").get_center() + Vector2(0.0, -2.0), 27.0, INK)

	if launch_shown() and button_rect("launch_lang").has_area():
		_press_base(button_rect("launch_lang").get_center())
		_draw_globe(button_rect("launch_lang").get_center() + Vector2(0.0, -2.0), 25.0, INK)
		_base(win_base)
		if lang_tip:
			var tip = lang_tip_rect()
			var mid = tip.get_center().y
			var was = [boxes.pill.bg_color, boxes.pill.border_color]
			boxes.pill.bg_color = PAPER
			boxes.pill.border_color = GOLD
			draw_style_box(boxes.pill, tip)
			draw_colored_polygon(PackedVector2Array([Vector2(tip.end.x - 1.0, mid - 11.0), Vector2(tip.end.x + 13.0, mid), Vector2(tip.end.x - 1.0, mid + 11.0)]), GOLD)
			boxes.pill.bg_color = was[0]
			boxes.pill.border_color = was[1]

	if hub_shown() and button_rect("hub_home").has_area():
		_press_base(button_rect("hub_home").get_center())
		_draw_house(button_rect("hub_home").get_center() + Vector2(0.0, -2.0), 25.0, INK)
	_base(win_base)

	if crew_open and title and not settings_open:
		var top = crew_food_rect()
		_draw_food_icon(Vector2(top.end.x - JUA.get_string_size(big_text(food), LEFT, -1, 40).x - 30.0, top.get_center().y), 46.0)
		for i in range(T.WORKERS.size()):
			var buy = crew_buy(i)
			_press_base(buy.get_center())
			_draw_food_icon(Vector2(buy.position.x + 40.0, buy.get_center().y - 2.0), 40.0)
		_base(win_base)

	if boost_open and title and not settings_open and boost_looks:

		var top = boost_food_rect()
		_draw_money(Vector2(top.end.x - JUA.get_string_size(comma(shards), LEFT, -1, 40).x - 30.0, top.get_center().y), 23.0)
		for i in range(T.LOOKS.size()):
			if looks.has(T.LOOKS.keys()[i]): continue
			var buy = boost_buy(i)
			_press_base(buy.get_center())
			_draw_money(Vector2(buy.position.x + 40.0, buy.get_center().y - 2.0), 22.0)
		_base(win_base)
	elif boost_open and title and not settings_open:
		var top = boost_food_rect()
		_draw_food_icon(Vector2(top.end.x - JUA.get_string_size(big_text(food), LEFT, -1, 40).x - 30.0, top.get_center().y), 46.0)
		var ids = boost_ids()
		for i in range(ids.size()):
			if boost_n(ids[i]) >= boost_most(ids[i]): continue
			var buy = boost_buy(i)
			_press_base(buy.get_center())
			_draw_food_icon(Vector2(buy.position.x + 40.0, buy.get_center().y - 2.0), 38.0)
		_base(win_base)
	if trophy_open and title and not settings_open: _draw_trophies()
	if rebirth_open and title and not settings_open: _draw_rebirth_front()

	if games_shown() and not games_covered(): _draw_games_front()
	if gazua_on(): gazua.draw_front()
	if games_shown() and not games_covered() and game_tools_k() > 0.01:

		var st = spicy_tip_rect()
		var sk = game_tools_k()
		boxes.pill.bg_color = Color(PAPER, sk)
		boxes.pill.border_color = Color(spicy_tint(spicy_pick).darkened(0.35), sk) if spicy_pick > 0 else Color(GOLD, sk)
		draw_style_box(boxes.pill, st)
		draw_colored_polygon(PackedVector2Array([Vector2(st.get_center().x - 9.0, st.end.y - 1.0), Vector2(st.get_center().x + 9.0, st.end.y - 1.0), 
			Vector2(st.get_center().x, st.end.y + 8.0)]), boxes.pill.border_color)
		boxes.pill.bg_color = PAPER
		boxes.pill.border_color = GOLD
		for id in ["spicy_down", "spicy_up"]:
			var dir = -1.0 if id == "spicy_down" else 1.0
			var r = game_spicy_rect(int(dir))
			var at = r.get_center() + Vector2(dir * 2.0, -3.0)
			var end = spicy_pick <= 0 if dir < 0.0 else spicy_pick >= T.SPICY.size()
			_press_base(r.get_center())
			draw_colored_polygon(PackedVector2Array([at + Vector2(dir * 20.0, 0.0), at + Vector2( - dir * 14.0, -22.0), at + Vector2( - dir * 14.0, 22.0)]), 
				Color(INK, (0.25 if end else 0.85) * game_tools_k()))
		_base(win_base)

	if cling_from_shown():
		var list = cling_from_choices()
		var at_n = list.find(cling_start_stage())
		for id in ["cfrom_down", "cfrom_up"]:
			var dir = -1.0 if id == "cfrom_down" else 1.0
			var r = game_spicy_rect(int(dir))
			var at = r.get_center() + Vector2(dir * 2.0, -3.0)
			var end = at_n <= 0 if dir < 0.0 else at_n >= list.size() - 1
			_press_base(r.get_center())
			draw_colored_polygon(PackedVector2Array([at + Vector2(dir * 20.0, 0.0), at + Vector2( - dir * 14.0, -22.0), at + Vector2( - dir * 14.0, 22.0)]), 
				Color(INK, 0.25 if end else 0.85))
		_base(win_base)

	if not offer.is_empty() and not settings_open:
		var now = Time.get_ticks_msec() / 1000.0
		var hue = fmod(now * 0.45, 1.0)
		for i in range(offer.size()):
			var c = card_rect(i)
			var tier: String = T.AUGMENTS[offer[i]].tier
			var pair: bool = T.AUGMENTS[offer[i]].has("need")
			if pair: _draw_pair_glow(c, now)
			boxes.pair.bg_color = Color(1.0, 1.0, 1.0, 0.0)
			if tier == "legend":


				_draw_rainbow_edge(c.grow(12.0), hue + 0.5, 0.5, 0.45 * pick_alpha())
				_draw_rainbow_edge(c.grow(4.0), hue, 0.62, pick_alpha())
				var round_len = (c.size.x + c.size.y) * 2.0
				for n in range(7):
					var along = fmod(hue * 1.6 + n / 7.0, 1.0) * round_len
					var p = c.position
					if along < c.size.x: p += Vector2(along, 0.0)
					elif along < c.size.x + c.size.y: p += Vector2(c.size.x, along - c.size.x)
					elif along < c.size.x * 2.0 + c.size.y: p += Vector2(c.size.x * 2.0 + c.size.y - along, c.size.y)
					else: p += Vector2(0.0, round_len - along)
					var half = 20.0 + 12.0 * absf(sin(now * 5.0 + n * 1.7))
					draw_texture_rect(art.sparkle, Rect2(p - Vector2(half, half), Vector2(half, half) * 2.0), false, 
						Color(Color.from_hsv(fmod(hue + n / 7.0, 1.0), 0.35, 1.0), pick_alpha()))
			else:

				var edge: Color = TIER_EDGE[tier]
				if tier == "rare":
					boxes.pair.border_color = Color(edge, 0.3 * pick_alpha())
					draw_style_box(boxes.pair, c.grow(11.0))
				boxes.pair.border_color = Color(edge, pick_alpha())
				draw_style_box(boxes.pair, c.grow(4.0))
			draw_texture_rect(art["aug_" + offer[i]], card_icon(i), false, Color(1.0, 1.0, 1.0, pick_alpha()))
			var tag = card_tag(offer[i])
			if tag == "": continue
			var t = tag_rect(i)

			var wide = BODY.get_string_size(tag, LEFT, -1, shown_size({"rect": t, "text": tag, "font": BODY, "size": 22})).x
			boxes.pill.bg_color = Color(PAIR_GLOW if pair else PAPER, pick_alpha())
			boxes.pill.border_color = Color(GOLD, pick_alpha())
			draw_style_box(boxes.pill, Rect2(t.end.x - wide - 14.0, t.position.y + 1.0, wide + 28.0, 38.0))

	if mini_picking() and not settings_open and not mini_paused():
		var offer_now = mini_offer()
		var cards_now = mini_cards()
		for i in range(offer_now.size()):
			var c = mini_card_rect(i)
			boxes.pair.bg_color = Color(1.0, 1.0, 1.0, 0.0)
			boxes.pair.border_color = Color(TIER_EDGE.common, pick_alpha())
			draw_style_box(boxes.pair, c.grow(4.0))
			_draw_fit_tint(tower_tex(cards_now[offer_now[i]].pic), mini_card_icon(i), Color(1.0, 1.0, 1.0, pick_alpha()))
	if dex_open and dex_hub and not settings_open: _draw_hub_dex()
	elif dex_open and not dex_augs and not settings_open: _draw_dex()
	if goals_open and not settings_open: _draw_goals()
	_draw_book_bar()

	var dot_base = draw_base
	for id in red_dots():

		if id.begins_with("page_") and absf(page_shift) > 0.02: continue
		var r = button_rect(id)
		if not pressing.is_empty(): _press_base(r.get_center())
		_draw_disc(dot_spot(id), 13.0, PAPER)
		_draw_disc(dot_spot(id), 10.0, WARN)
		_base(dot_base)


	if cheer_left > 0.0 and hub_shown() and not launch_busy():
		var b = button_rect("trophy")
		var k = 1.0 - cheer_left / CHEER_TIME
		var a = minf(1.0, cheer_left / 0.4)
		var at = Vector2(b.get_center().x, seat_spot(0).y - T.FRIEND_SIZE * HUB_K - 44.0 - 48.0 * ease(k, 0.45))
		var px = int(round(34.0 * (1.0 + 0.2 * maxf(0.0, 1.0 - k * 6.0))))

		at.y = maxf(at.y, look_bar_rect().end.y + 8.0 + px * 0.7)
		var wide = JUA.get_string_size(L(CHEER_TEXT), LEFT, -1, px).x
		boxes.pill.bg_color = Color(PAPER, a)
		boxes.pill.border_color = Color(GOLD, a)
		draw_style_box(boxes.pill, Rect2(at.x - wide * 0.5 - 22.0, at.y - px * 0.7, wide + 44.0, px * 1.4))
		_draw_centered(JUA, at, L(CHEER_TEXT), px, Color(GOLD.darkened(0.3), a), 0, Color(PAPER, 0.0))
	if tip_shown():
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, tip_alpha())
		draw_style_box(boxes.popup, tip_rect())
		boxes.popup.modulate_color = Color.WHITE

	if store_shown() and not settings_open:
		var s = store_rect()

		var money_x = 650.0 - JUA.get_string_size(comma(store_money()), LEFT, -1, store_money_size()).x - 30.0
		_draw_money(Vector2(s.position.x + money_x, s.position.y + 69.0), 23.0)
		var table = store_table()
		if shop_open and looks_tab:
			for i in range(T.LOOKS.size()):
				var id = T.LOOKS.keys()[i]
				if not looks.has(id): _draw_money(Vector2(buy_rect(i).position.x + 40.0, buy_rect(i).get_center().y - 2.0), 22.0)
			table = {}
		if market_open and friends_tab:
			for i in range(T.FRIENDS.size()):
				if pal_block(T.FRIENDS.keys()[i]) == "": _draw_money(Vector2(buy_rect(i).position.x + 40.0, buy_rect(i).get_center().y - 2.0), 22.0)
			table = {}
		for i in range(table.size()):
			var id = table.keys()[i]
			if store_block(id) != "": continue
			var buy = buy_rect(i)
			_draw_money(Vector2(buy.position.x + 40.0, buy.get_center().y - 2.0), 22.0)


	var at_base = draw_base
	var lines = []
	for d in words:
		if not d.get("back", false) and not d.get("hud", false) and not d.get("game_info", false) and not d.has("ad") and not d.has("pest"):

			if d.get("loose", false): at_base = win_base
			elif not pressing.is_empty() or still.has_area(): at_base = press_xf(d.rect.get_center())
			var font = d.get("font")
			lines.append([d, at_base, font.get_instance_id() if font != null else 0, d.get("size", 0), lines.size()])
	lines.sort_custom(_text_order)
	for part in [1, 2]:
		for e in lines:
			var d: Dictionary = e[0]
			if part == 1 and (d.has("wave") or d.get("outline", 0) <= 0): continue
			if e[1] != draw_base: _base(e[1])
			if d.get("clip", false): _clip(true)
			_draw_text(d, Vector2.ZERO, Vector2.ONE, part)
			if d.get("clip", false): _clip(false)
	_base(win_base)
	if games_tip_shown(): _draw_games_tip()

	if boon_tip_shown():
		var bt = boon_tip_rect()
		var ba = boon_tip_alpha()
		var tag_x = bt.get_center().x
		for tag in boon_tags():
			if tag.id == boon_tip.id: tag_x = clampf(tag.rect.get_center().x, bt.position.x + 30.0, bt.end.x - 30.0)
		draw_colored_polygon(PackedVector2Array([Vector2(tag_x - 12.0, bt.position.y + 2.0), Vector2(tag_x + 12.0, bt.position.y + 2.0), Vector2(tag_x, bt.position.y - 12.0)]), Color(GOLD, ba))
		boxes.pill.bg_color = Color(PAPER, ba)
		boxes.pill.border_color = Color(GOLD, ba)
		draw_style_box(boxes.pill, bt)
		boxes.pill.bg_color = PAPER
		boxes.pill.border_color = GOLD
		for d in boon_tip_texts(): _draw_text(d)
	if over_hub:
		for f in floats:
			if f.get("over", false): _draw_float(f)

	if not crew_cheer.is_empty() and crew_open and title and not settings_open:
		var row = crew_row(T.WORKERS.keys().find(crew_cheer.id))
		var k = 1.0 - crew_cheer.left / T.WORKER_CHEER_TIME
		var a = minf(1.0, crew_cheer.left / 0.4)
		var say = crew_cheer_text()
		var at = Vector2(row.position.x + 112.0 + 155.0, row.get_center().y - 40.0 * ease(k, 0.45))
		var px = int(round(32.0 * (1.0 + 0.2 * maxf(0.0, 1.0 - k * 6.0))))
		var wide = BODY.get_string_size(say, LEFT, -1, px).x
		at.x = clampf(at.x, row.position.x + wide * 0.5 + 22.0, row.end.x - wide * 0.5 - 22.0)
		boxes.pill.bg_color = Color(PAPER, a)
		boxes.pill.border_color = Color(GOLD, a)
		draw_style_box(boxes.pill, Rect2(at.x - wide * 0.5 - 22.0, at.y - px * 0.7, wide + 44.0, px * 1.4))
		_draw_centered(BODY, at, say, px, Color(GOLD.darkened(0.3), a), 0, Color(PAPER, 0.0))
	if game_info_shown(): _draw_game_info(words)
	_base(Transform2D.IDENTITY)

	if notch > 0.0: draw_rect(Rect2( - size.x, - notch - 400.0, size.x * 3.0, notch + 400.0), NOTCH_BAND)
	_drawing_at = -1



var aura_glow: Texture2D
var aura_kick: = 0.0
var aura_born: = -1.0
var aura_cache: = {}


func aura_tier(n: int = -1) -> int:
	var count = rebirths if n < 0 else n
	var k = 0
	for i in range(T.AURAS.size()):
		if count >= T.AURAS[i].from: k = i
	return k


func aura(tier: int = -1) -> Dictionary:
	var k = aura_tier() if tier < 0 else tier
	if not aura_cache.has(k):
		var out = {}
		for i in range(k + 1): out.merge(T.AURAS[i], true)
		aura_cache[k] = out
	return aura_cache[k]


static func aura_color(hex: String, i: float, now: float) -> Color:
	if hex == "rainbow": return Color.from_hsv(fposmod(now * 0.12 + i * 0.17, 1.0), 0.42, 1.0)
	return Color(hex)


func aura_open() -> float:
	if aura_born < 0.0: return 1.0
	return boing(clampf((aura_born - T.AURA_FLASH * 0.4) / T.AURA_OPEN, 0.0, 1.0))

func _aura_ready() -> void :
	if aura_glow != null: return
	var g = Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.55, 0.8, 1.0])
	g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.85), Color(1, 1, 1, 0.35), Color(1, 1, 1, 0)])
	var t = GradientTexture2D.new()
	t.gradient = g
	t.width = 256
	t.height = 256
	t.fill = GradientTexture2D.FILL_RADIAL
	t.fill_from = Vector2(0.5, 0.5)
	t.fill_to = Vector2(1.0, 0.5)
	aura_glow = t

func _aura_step(delta: float) -> void :
	aura_kick = maxf(0.0, aura_kick - delta / T.AURA_KICK_TIME)
	if aura_born >= 0.0:
		aura_born += delta
		if aura_born >= T.AURA_FLASH + T.AURA_OPEN: aura_born = -1.0



func _draw_aura(p: Vector2, wide: float, tall: float, now: float, small: float = 1.0) -> void :
	_aura_ready()
	var a = aura()
	var open = aura_open()
	var fade = minf(1.0, open)
	var night = title_night()
	var moon = Color(0.86, 0.9, 1.0)
	var long = maxf(wide, tall)

	var rx = wide * 0.5
	var ry = tall * 0.5
	_dst(p)
	if aura_born >= 0.0 and aura_born < T.AURA_FLASH:
		var k = aura_born / T.AURA_FLASH
		var flash = long * (1.0 + 2.6 * ease(k, 0.4))
		draw_texture_rect(aura_glow, Rect2( - flash * 0.5, - flash * 0.5, flash, flash), false, Color(Color(a.glow).lerp(Color.WHITE, 0.35), 1.0 - k * k))

	var glow = Color(a.glow).lerp(moon, night * 0.6)
	var pad = long * a.glow_size * (1.0 + 0.25 * aura_kick + 0.3 * look_pop)
	var box = Vector2(wide + pad, tall + pad) * open
	draw_texture_rect(aura_glow, Rect2( - box * 0.5, box), false, 
		Color(glow, minf(1.0, a.glow_a * (1.0 + 0.4 * aura_kick + 0.4 * look_pop) * (1.0 - 0.35 * night))))

	var n: int = a.rays
	for i in range(n):
		var ang = now * 0.12 + TAU * i / n
		var half = PI / n * 0.55
		var c = aura_color(a.ray_colors[i % a.ray_colors.size()], i, now).lerp(moon, night * 0.6)

		var alpha = a.ray_a * fade * (1.0 + 0.4 * aura_kick) * (1.0 - 0.5 * night)
		var reach = aura_edge(rx, ry, ang) * (1.0 + a.ray_len * (0.85 + 0.15 * sin(now * 1.3 + i * 1.7))) * open

		var points = PackedVector2Array([Vector2.ZERO, Vector2.from_angle(ang - half) * aura_edge(rx, ry, ang - half) * 0.95 * open])
		var colors = PackedColorArray([Color(c, alpha), Color(c, alpha * 0.8)])
		for q in [-0.45, 0.0, 0.45]:
			points.append(Vector2.from_angle(ang + half * q) * reach * (1.0 - 0.08 * absf(q)))
			colors.append(Color(c, 0.0))
		points.append(Vector2.from_angle(ang + half) * aura_edge(rx, ry, ang + half) * 0.95 * open)
		colors.append(Color(c, alpha * 0.8))
		draw_polygon(points, colors)

	if a.halo != "":
		var seg = 36
		for w in [[16.0, 0.14], [7.0, 0.26], [2.5, 0.5]]:
			for j in range(seg):
				var t0 = TAU * j / seg
				var t1 = TAU * (j + 1) / seg
				var mid = (t0 + t1) * 0.5
				var c = aura_color(a.halo, float(j) / seg * 6.0 + now, 0.0).lerp(moon, night * 0.5)
				var up = clampf(0.25 - 0.75 * sin(mid), 0.0, 1.0)
				var arc = PackedVector2Array()
				for q in range(5):
					var t = lerpf(t0, t1 + 0.01, q / 4.0)
					arc.append(Vector2(cos(t) * (rx * 1.06 + 14.0 * small), sin(t) * (ry * 1.08 + 14.0 * small)) * open)
				draw_polyline(arc, Color(c, w[1] * fade * up), maxf(1.0, w[0] * small), true)
	_dst(Vector2.ZERO)

	_draw_drift(p, rx, ry, a.drift, a.drift_shape, a.drift_colors, a.drift_size * small, a.drift_up, 0.0, now, small)
	_draw_drift(p, rx, ry, a.petals, a.petal_shape, a.petal_colors, a.petal_size * small, false, 2.7, now, small)

	var o: int = a.orbit
	for i in range(o):
		var ang = now * 0.45 + TAU * i / o + (1.0 - fade) * 3.0
		var bob = 1.0 + 0.04 * sin(now * 2.0 + i)
		var at = p + Vector2(cos(ang) * (rx * a.orbit_r + 18.0 * small), sin(ang) * (ry * a.orbit_r + 18.0 * small)) * bob * open
		var twinkle = 0.78 + 0.22 * sin(now * 3.1 + i * 2.1)
		var c = aura_color(a.orbit_colors[i % a.orbit_colors.size()], i, now).lerp(moon, night * 0.4)
		var shape: String = a.orbit_shapes[i % a.orbit_shapes.size()]
		var turn = sin(now * 1.5 + i) * 0.5 if shape in ["leaf", "flower", "petal"] else now * 0.8 + i
		_draw_spark_shape(shape, at, a.orbit_size * 0.5 * twinkle * small, turn, Color(c, 0.95 * fade))


func _draw_drift(p: Vector2, rx: float, ry: float, n: int, shape: String, colors: Array, size: float, up: bool, salt: float, now: float, small: float = 1.0) -> void :
	var fade = minf(1.0, aura_open())
	var moon = Color(0.86, 0.9, 1.0)
	for i in range(n):
		var s = fposmod(sin(i * 12.9898 + 4.1 + salt) * 43758.5453, 1.0)
		var ph = fposmod(now / lerpf(3.6, 5.6, s) + float(i) / n + salt, 1.0)
		var side = -1.0 if (i + int(salt)) % 2 == 0 else 1.0
		var x = side * (rx * lerpf(0.75, 1.15, fposmod(s * 7.31, 1.0)) + sin(now * 1.1 + i * 2.3) * 10.0 * small)
		var y = lerpf(ry * 0.9, - ry * 1.5, ph) if up else lerpf( - ry * 1.4, ry * 0.9, ph)
		var c = aura_color(colors[i % colors.size()], i, now).lerp(moon, title_night() * 0.4)
		var half = size * lerpf(0.7, 1.2, fposmod(s * 3.7, 1.0)) * 0.5
		_draw_spark_shape(shape, p + Vector2(x, y) * aura_open(), half, sin(now * 1.4 + i) * 0.6, Color(c, 0.85 * sin(ph * PI) * fade))


static func aura_edge(rx: float, ry: float, ang: float) -> float:
	return rx * ry / maxf(1.0, sqrt(pow(ry * cos(ang), 2.0) + pow(rx * sin(ang), 2.0)))

const AURA_UP = "새 빛!"


func _aura_tap(at: Vector2) -> void :
	aura_kick = 1.0
	var a = aura()
	_aura_spray(at, a.tap, a, 1.0)


func _aura_spray(at: Vector2, n: int, a: Dictionary, k: float) -> void :
	var now = Time.get_ticks_msec() / 1000.0
	for i in range(n):
		var dir = Vector2.from_angle(fx_rng.randf_range( - PI * 0.95, - PI * 0.05) if k <= 1.0 else fx_rng.randf() * TAU)
		var shape: String = a.tap_shapes[i % a.tap_shapes.size()]
		var soft = shape in ["leaf", "petal", "bubble", "flower"]
		sparks.append({"p": at + dir * 14.0, "v": dir * fx_rng.randf_range(200.0, 420.0) * k * (0.7 if soft else 1.0), "age": 0.0, 
			"life": fx_rng.randf_range(0.5, 0.85) * (1.4 if soft else 1.0), "color": aura_color(a.tap_colors[i % a.tap_colors.size()], i + fx_rng.randf() * 3.0, now), 
			"size": fx_rng.randf_range(26.0, 40.0) * (1.25 if shape == "bubble" else 1.0), "shape": shape, "turn": fx_rng.randf_range(-0.5, 0.5), 
			"spin": fx_rng.randf_range(-3.0, 3.0), "weight": 0.35 if soft else 1.0})


func aura_ring() -> String:
	var hex: String = aura().ring
	if hex != "": return hex
	return Color.from_hsv(fposmod(Time.get_ticks_msec() / 1000.0 * 0.8, 1.0), 0.45, 1.0).to_html(false)



func _aura_reborn() -> void :
	aura_born = 0.0
	var at = title_luppya_spot()
	_aura_spray(at, 22, aura(), 1.6)
	rings.append({"p": at, "age": 0.0, "r": 420.0, "hit": true, "wide": true, "tint": aura_ring()})
	rings.append({"p": at, "age": -0.12, "r": 300.0, "hit": true, "wide": true, "tint": "ffffff"})
	if aura_tier() > aura_tier(rebirths - 1):
		var r = my_rect()
		floats.append({"p": Vector2(r.get_center().x, r.position.y), "text": L(AURA_UP), "age": 0.0, "gold": true, "big": true})



func _draw_title() -> void :
	if jar != null:
		_draw_jar()
		return
	if tower != null:
		_draw_tower()
		return
	if dig != null:
		_draw_dig()
		return
	if cling != null:
		_draw_cling()
		return
	if whack != null:
		_draw_whack()
		return
	if games_open: return
	var now = Time.get_ticks_msec() / 1000.0
	var texture: Texture2D = look_art(my_look())
	var r = my_rect()

	var near = launch_k()
	var come = near * near * (3.0 - 2.0 * near)
	var big = lerpf(launch_scale(), 1.0, come) if near < 1.0 else 1.0
	var wide = r.size.x * big
	var tall = r.size.y * big
	var long = maxf(wide, tall)
	var p = title_luppya_spot() + Vector2(0.0, sin(now * 2.2) * 14.0)
	if near < 1.0: p = launch_spot().lerp(title_luppya_spot(), come) + Vector2(0.0, sin(now * 2.2) * 14.0 - sin(PI * near) * LAUNCH_HOP)

	var gild = hub_fever_glow()
	if gild > 0.0:
		var half = long * (0.85 + 0.06 * sin(now * 6.0))
		draw_texture_rect(art.sky_glow, Rect2(p - Vector2(half, half), Vector2(half, half) * 2.0), false, Color(Color("ffc23d"), 0.85 * gild))
	_draw_aura(p, wide, tall, now)

	var tier = ring_tier()
	if tier > 0 and near >= 1.0:
		_draw_podium(tier, title_luppya_spot(), wide, tall)
		_draw_ribbon(tier)
	p.y -= hop_lift()

	_dst(p, sin(now * 1.6) * 0.08 + tilt.x, Vector2(1.0 + T.SQUISH_WIDE * squish.x, 1.0 - T.SQUISH_TALL * squish.x) * (1.0 + 0.15 * look_pop))
	draw_texture_rect(texture, Rect2( - wide * 0.5, - tall * 0.5, wide, tall), false)
	_dst(Vector2.ZERO)
	if not rare.is_empty() and hub_shown(): _draw_rare()


static func oval(c: Vector2, rx: float, ry: float, a0: float = 0.0, a1: float = TAU, n: int = 64) -> PackedVector2Array:
	var out = PackedVector2Array()
	for i in range(n + 1):
		var a = lerpf(a0, a1, float(i) / n)
		out.append(c + Vector2(cos(a) * rx, sin(a) * ry))
	return out


func _stickers(parts: Array) -> void :
	for q in parts:
		var line: PackedVector2Array = q[0].duplicate()
		line.append(line[0])
		draw_polyline(line, Color.WHITE, 9.0, true)
	for q in parts:
		draw_colored_polygon(q[0], q[1])
		var line: PackedVector2Array = q[0].duplicate()
		line.append(line[0])
		draw_polyline(line, q[2], 2.0, true)


func ring_radii(tier: int, wide: float) -> Vector2:
	var rx = minf(wide * 0.5 * (1.0 + T.RING_WIDEN * tier), T.COLUMN_W * 0.5 - T.RING_SIDE)
	return Vector2(rx, rx * T.RING_FLAT)


func _draw_podium(tier: int, spot: Vector2, wide: float, tall: float) -> void :
	var part = ring_part(tier)
	var rad = ring_radii(tier, wide)
	var thick = T.RING_THICK[0] + T.RING_THICK[1] * part[1]
	var c = spot + Vector2(0.0, tall * 0.5 + T.RING_LIP - rad.y)
	var top = Color(T.RING_COLS[part[0]][0])
	var wall = Color(T.RING_COLS[part[0]][1])
	var side = oval(c + Vector2(0.0, thick), rad.x, rad.y, 0.0, PI, 32)
	side.append(c + Vector2( - rad.x, 0.0))
	side.append(c + Vector2(rad.x, 0.0))
	_stickers([[side, wall, wall.darkened(0.15)], [oval(c, rad.x, rad.y, 0.0, TAU, 63).slice(0, 63), top, wall]])


func ribbon_rect() -> Rect2:
	var pill = lv_rect()
	var c = pill.get_center() + Vector2(0.0, T.RIBBON_DOWN)
	var half = pill.size.x * 0.5 + T.RIBBON_OUT + T.RIBBON_TAIL[1]
	return Rect2(c.x - half, c.y - T.RIBBON_HALF, half * 2.0, T.RIBBON_HALF * 2.0 + T.RIBBON_TAIL[2])


func _draw_ribbon(tier: int) -> void :
	var g: int = ring_part(tier)[0]
	var pill = lv_rect()
	var c = pill.get_center() + Vector2(0.0, T.RIBBON_DOWN)
	var half = pill.size.x * 0.5 + T.RIBBON_OUT
	var hh: float = T.RIBBON_HALF
	var t_in: float = T.RIBBON_TAIL[0]
	var t_out: float = T.RIBBON_TAIL[1]
	var drop: float = T.RIBBON_TAIL[2]
	var fork: float = T.RIBBON_TAIL[3]
	var top = Color(T.RING_COLS[g][0])
	var wall = Color(T.RING_COLS[g][1])
	var parts = []
	for side in [-1.0, 1.0]:
		parts.append([PackedVector2Array([c + Vector2(side * (half - t_in), - hh + drop), c + Vector2(side * (half + t_out), - hh + drop), 
			c + Vector2(side * (half + t_out - fork), drop), c + Vector2(side * (half + t_out), hh + drop), 
			c + Vector2(side * (half - t_in), hh + drop)]), wall.darkened(0.12), wall.darkened(0.3)])
	parts.append([PackedVector2Array([c + Vector2( - half, - hh), c + Vector2(half, - hh), c + Vector2(half, hh), c + Vector2( - half, hh)]), top.lerp(Color.WHITE, 0.25), wall])
	_stickers(parts)
	for side in [-1.0, 1.0]:
		draw_colored_polygon(PackedVector2Array([c + Vector2(side * half, hh), c + Vector2(side * (half - t_in), hh), c + Vector2(side * (half - t_in), hh + drop)]), wall.darkened(0.4))


func title_luppya_spot() -> Vector2:

	return Vector2(col_x() + T.COLUMN_W * 0.5, (HUB_TOP + ground_y() - HUB_HEADS - HUB_UNDER) * 0.5 + HUB_LUPPYA_DOWN)


func hub_grow() -> float:
	return MY_BIG * clampf(hub_old_room() / HUB_ROOM, 1.0, MY_GROW)


func hub_old_room() -> float:
	return view().y - HUB_OLD_GROUND - HUB_OLD_HEADS - HUB_TOP


func hub_act_y() -> float:
	return ground_y() + HUB_ACT_DOWN


func food_rect() -> Rect2:
	return Rect2(col_x() + 100.0, T.HUD_TOP + 6.0, T.COLUMN_W - 160.0, 70.0)


func rate_rect() -> Rect2:
	var r = food_rect()
	return Rect2(col_x() + 80.0, r.end.y - 2.0, T.COLUMN_W - 160.0, 36.0)



const HUB_FEVER_FONT: = 26
const HUB_FEVER_ICON: = 36.0
const HUB_FEVER_GAP: = 8.0
const FEVER_INK = Color("8a4310")
const FEVER_CRY = Color("ffd43b")


func hub_fever_word(left: float = -1.0) -> String:
	return L("피버 ×%s · %s") % [num_text(hub_fever_mult()), boon_left_text(hub_fever_left if left < 0.0 else left)]

func hub_fever_rect() -> Rect2:
	var word = hub_fever_word(hub_fever_time())
	var wide = HUB_FEVER_ICON + HUB_FEVER_GAP + JUA.get_string_size(word, LEFT, -1, HUB_FEVER_FONT).x + 8.0
	return Rect2(col_x() + (T.COLUMN_W - wide) * 0.5, hub_head_end() + 2.0, wide, 36.0)


func hub_head_end() -> float:
	return maxf(rate_rect().end.y, hub_record_rect().end.y)

func hub_fever_icon_rect() -> Rect2:
	var r = hub_fever_rect()
	return Rect2(r.position.x, r.get_center().y - HUB_FEVER_ICON * 0.5, HUB_FEVER_ICON, HUB_FEVER_ICON)

func hub_fever_word_rect() -> Rect2:
	var r = hub_fever_rect()
	return Rect2(r.position.x + HUB_FEVER_ICON + HUB_FEVER_GAP, r.position.y, r.size.x - HUB_FEVER_ICON - HUB_FEVER_GAP, r.size.y)


func gear_rect() -> Rect2:
	return Rect2(col_x() + T.COLUMN_W - 104.0, T.HUD_TOP, 84.0, 84.0)


const TIP_DOWN: = 106.0


func home_rect() -> Rect2:
	var g = gear_rect()
	return Rect2(g.position.x, g.end.y + 10.0, g.size.x, g.size.y)


func _draw_house(at: Vector2, half: float, color: Color) -> void :
	draw_colored_polygon(PackedVector2Array([at + Vector2( - half, - half * 0.05), at + Vector2(0.0, - half), at + Vector2(half, - half * 0.05)]), color)
	draw_rect(Rect2(at + Vector2( - half * 0.68, - half * 0.1), Vector2(half * 1.36, half * 0.95)), color)
	draw_rect(Rect2(at + Vector2( - half * 0.2, half * 0.28), Vector2(half * 0.4, half * 0.57)), Color("f3d9a6"))


func _go_launch() -> void :
	if launch or launch_busy(): return
	_save_progress()
	sound.play("pick", 0.8, -10.0)
	screen_guard = maxf(screen_guard, 0.3)
	launch_out = 0.0
	launch_in = LAUNCH_LV_AT + LAUNCH_PART



func _launch_out_step(delta: float) -> void :
	launch_out += delta
	launch_in = lerpf(LAUNCH_LV_AT + LAUNCH_PART, 0.0, clampf(launch_out / LAUNCH_OUT_TIME, 0.0, 1.0))
	if launch_out < LAUNCH_OUT_TIME: return
	_squish(T.HOP_LAND)
	launch = true
	launch_in = 9.0
	launch_out = -1.0



const HUB_RECORD_FONT: = 22
func hub_record_rect() -> Rect2:
	var mid = col_x() + T.COLUMN_W * 0.5
	var half = minf(mid - rank_hub_rect().end.x, home_rect().position.x - mid) - 8.0
	return Rect2(mid - half, rate_rect().end.y, half * 2.0, 28.0 if pass_bonus_pct() > 0.0 else 0.0)

func hub_record_word() -> String:
	return L("패스 보너스 · 고구마 +%s%%") % num_text(pass_bonus_pct())




const LAUNCH_HINT = "루뺘를 눌러 시작!"
const LAUNCH_HINT_FONT: = 46

const LAUNCH_TAP_PAD: = 30.0
const LAUNCH_NUDGE_EVERY: = 2.4
const LAUNCH_NUDGE: = 0.25

const LAUNCH_FLY: = 0.5
const LAUNCH_HOP: = 46.0
const LAUNCH_TIME: = 1.0

const LAUNCH_TOP_AT: = 0.22
const LAUNCH_ACT_AT: = 0.32
const LAUNCH_CREW_AT: = 0.4
const LAUNCH_ROW_AT: = 0.44
const LAUNCH_LV_AT: = 0.5
const LAUNCH_PART: = 0.36
const LAUNCH_STEP: = 0.05

const LAUNCH_OUT_TIME: = 0.7


func launch_busy() -> bool:
	return not launch and (launch_in < LAUNCH_TIME or launch_out >= 0.0)


func launch_k() -> float:
	return 0.0 if launch else clampf(launch_in / LAUNCH_FLY, 0.0, 1.0)


func launch_part(at: float) -> float:
	if launch: return 0.0
	return back_out(clampf((launch_in - at) / LAUNCH_PART, 0.0, 1.0))

static func back_out(u: float) -> float:
	var v = u - 1.0
	return 1.0 + 2.70158 * v * v * v + 1.70158 * v * v


func launch_spot() -> Vector2:
	return LaunchLook.spot(self)

func launch_scale() -> float:
	return LaunchLook.scale(self)


func launch_start_rect() -> Rect2:
	return LaunchLook.lay(self).button


func launch_luppya_rect() -> Rect2:
	var big: Vector2 = my_rect().size * launch_scale()
	return Rect2(launch_spot() - big * 0.5, big).grow(LAUNCH_TAP_PAD)


func launch_texts() -> Array:
	if not launch: return []
	var out = [{"rect": launch_start_rect(), "text": L(LAUNCH_HINT), "font": JUA, "size": LAUNCH_HINT_FONT, "color": PAPER, "align": CENTER, "outline": 8, "edge": INK}]
	if lang_tip:
		var word = L(LANG_TIP)
		out.append({"rect": lang_tip_rect().grow_individual( - LANG_TIP_PAD, -6.0, - LANG_TIP_PAD, -8.0), "text": word, "font": JUA, 
			"size": fit_size(JUA, word, LANG_TIP_FONT, LANG_TIP_MAX - LANG_TIP_PAD * 2.0), "color": INK, "align": CENTER})
	return out


const LANG_TIP = "여기서 언어를 바꿀 수 있어요!"
const LANG_TIP_FONT: = 28
const LANG_TIP_PAD: = 22.0
const LANG_TIP_MAX: = 560.0
func lang_tip_rect() -> Rect2:
	var g = gear_rect()
	var word = L(LANG_TIP)
	var wide = minf(JUA.get_string_size(word, LEFT, -1, fit_size(JUA, word, LANG_TIP_FONT, LANG_TIP_MAX - LANG_TIP_PAD * 2.0)).x + LANG_TIP_PAD * 2.0, LANG_TIP_MAX)
	return Rect2(g.position.x - 18.0 - wide, g.get_center().y - 30.0, wide, 60.0)


func _draw_globe(at: Vector2, radius: float, color: Color) -> void :
	var w = radius * 0.16
	draw_arc(at, radius, 0.0, TAU, 40, color, w, true)
	var ring = PackedVector2Array()
	for i in range(41):
		var a = TAU * i / 40.0
		ring.append(at + Vector2(cos(a) * radius * 0.46, sin(a) * radius))
	draw_polyline(ring, color, w, true)
	draw_line(at + Vector2(0.0, - radius), at + Vector2(0.0, radius), color, w, true)
	draw_line(at + Vector2( - radius, 0.0), at + Vector2(radius, 0.0), color, w, true)
	for k in [-0.55, 0.55]:
		var half = radius * sqrt(1.0 - k * k)
		draw_line(at + Vector2( - half, radius * k), at + Vector2(half, radius * k), color, w, true)


func _launch_go() -> void :
	if not launch: return
	launch = false
	launch_in = 0.0

	if lang_tip:
		lang_tip = false
		_save_options()
	screen_guard = maxf(screen_guard, 0.3)
	_squish(T.SQUISH_KICK)
	sound.play("pick", 1.1, -8.0)
	_buzz(20)


func _launch_step(delta: float) -> void :
	if launch_shown():
		launch_nudge += delta
		if launch_nudge >= LAUNCH_NUDGE_EVERY:
			launch_nudge -= LAUNCH_NUDGE_EVERY
			_squish(LAUNCH_NUDGE)
	else: launch_nudge = 0.0
	if launch_out >= 0.0:
		_launch_out_step(delta)
		return
	if launch or launch_in >= LAUNCH_TIME: return
	var before = launch_in
	launch_in += delta
	if before < LAUNCH_FLY and launch_in >= LAUNCH_FLY:
		_squish(T.HOP_LAND)
		rings.append({"p": title_luppya_spot(), "age": 0.0, "r": 300.0, "hit": true, "wide": true, "tint": "ffffff"})
		sound.play("pick", 0.8, -10.0)




func launch_moves() -> Array:
	if launch_shown(): return [{"rect": launch_start_rect().grow(4.0), "s": LaunchLook.breath()}]
	if not launch_busy(): return []
	var out = []
	var low = view().y
	var acts = ["feed", "crew"]
	for i in range(acts.size()):
		var b = button_rect(acts[i])
		out.append({"rect": b, "s": 1.0, "d": Vector2(0.0, (1.0 - launch_part(LAUNCH_ACT_AT + i * LAUNCH_STEP)) * (low - b.position.y + 30.0))})
	var row = hub_row()
	for i in range(row.size()):
		var b = button_rect(row[i])
		out.append({"rect": b, "s": 1.0, "d": Vector2(0.0, (1.0 - launch_part(LAUNCH_ROW_AT + i * LAUNCH_STEP)) * (low - b.position.y + 30.0))})
	var half = T.FRIEND_STEP * HUB_K * 0.5
	for i in range(crew_seats().size()):
		var foot = seat_spot(i)
		out.append({"rect": Rect2(foot.x - half, foot.y - 120.0, half * 2.0, 150.0), "s": maxf(0.001, launch_part(LAUNCH_CREW_AT + i * LAUNCH_STEP * 0.6)), "c": foot})
	out.append({"rect": lv_rect().merge(look_bar_rect()).grow(8.0), "s": maxf(0.001, launch_part(LAUNCH_LV_AT))})

	var tags = boon_tags()
	var foot_y = maxf(home_rect().end.y, hub_fever_band_rect().end.y if tags.is_empty() else tags[-1].rect.end.y)
	out.append({"rect": Rect2(col_x(), -600.0, T.COLUMN_W, 600.0 + foot_y + 4.0), "s": 1.0, "d": Vector2(0.0, - (1.0 - launch_part(LAUNCH_TOP_AT)) * (foot_y + 60.0))})
	return out


func food_icon_spot() -> Vector2:
	var r = food_rect()
	return Vector2(r.get_center().x - JUA.get_string_size(big_text(food), LEFT, -1, 58).x * 0.5 - 34.0, r.get_center().y)


func lv_rect() -> Rect2:
	var r = my_rect()
	var wide = JUA.get_string_size("Lv.%s" % comma(lv), LEFT, -1, 30).x + 40.0
	return Rect2(r.get_center().x - wide * 0.5, r.end.y - 18.0, wide, 46.0)


func look_bar_rect() -> Rect2:
	var pill = lv_rect()
	return Rect2(pill.get_center().x - 150.0, pill.end.y + 22.0, 300.0, 18.0)


func look_fill() -> float:
	var from = look_level(my_stage())
	return clampf(float(lv - from) / maxf(1.0, float(look_level(my_stage() + 1) - from)), 0.0, 1.0)


func cost_rect(id: String) -> Rect2:
	var b = button_rect(id)
	return Rect2(b.position.x + 50.0 * HUB_K, b.position.y + 64.0 * HUB_K, b.size.x - 80.0 * HUB_K, 36.0 * HUB_K)



func bar_fill() -> float:
	var n = feed_presses()
	return float(feed_steps) / n if n > 1 else look_fill()


func cost_icon_spot(id: String) -> Vector2:
	var r = cost_rect(id)
	var text = feed_cost_text() if id == "feed" else big_text(crew_cheapest())
	return Vector2(r.get_center().x - BODY.get_string_size(text, LEFT, -1, HUB_COST_FONT).x * 0.5 - 22.0 * HUB_K, r.get_center().y)


const HUB_ACT_FONT: = 28
const HUB_COST_FONT: = 22
const HUB_ROW_FONT: = 25
const HUB_COUNT_FONT: = 20


func _draw_gear(at: Vector2, radius: float, color: Color) -> void :
	draw_arc(at, radius * 0.56, 0.0, TAU, 32, color, radius * 0.36, true)

	var points = PackedVector2Array()
	var corners = PackedInt32Array()
	for i in range(8):
		var a = TAU * i / 8.0
		var n = points.size()
		for c in [Vector2(0.62, -0.2), Vector2(1.0, -0.15), Vector2(1.0, 0.15), Vector2(0.62, 0.2)]:
			points.append(at + Vector2(c.x * radius, c.y * radius).rotated(a))
		corners.append_array([n, n + 1, n + 2, n, n + 2, n + 3])
	var colors = PackedColorArray()
	colors.resize(points.size())
	colors.fill(color)
	RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), corners, points, colors)


func _draw_food_icon(at: Vector2, tall: float) -> void :
	var potato: Texture2D = art.potato
	var wide = tall * potato.get_width() / potato.get_height()
	draw_texture_rect(potato, Rect2(at.x - wide * 0.5, at.y - tall * 0.5, wide, tall), false)


func _draw_fit(texture: Texture2D, box: Rect2) -> void :
	_draw_fit_tint(texture, box, Color.WHITE)

func _draw_fit_tint(texture: Texture2D, box: Rect2, tint: Color) -> void :
	var k = minf(box.size.x / texture.get_width(), box.size.y / texture.get_height())
	var s = Vector2(texture.get_width(), texture.get_height()) * k
	draw_texture_rect(texture, Rect2(box.get_center() - s * 0.5, s), false, tint)


func jar_texts() -> Array:
	var out = []
	var r = jar_rect()

	if jar_in < T.JAR_IN: return out

	if jar_picking():
		out.append_array(mini_card_texts("능력 고르기 · 왕 %d마리" % jar.kings, "고른 능력은 이번 병에서만 들어요"))
		return out

	var cx = col_x()
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP - 4.0, 340.0, 60.0), "text": "점수 %s" % comma(jar.score), "font": JUA, "size": 44, "color": INK, 
		"align": CENTER, "outline": 8, "edge": PAPER})
	var sub_y = T.HUD_TOP + 56.0
	if jar_prev > 0:
		out.append({"rect": Rect2(cx + 190.0, sub_y, 340.0, 38.0), "text": "최고 %s" % comma(maxi(jar_best, jar.score)), "font": BODY, "size": 27, 
			"color": Color(INK, 0.8), "align": CENTER, "outline": 7, "edge": PAPER})
		sub_y += 36.0
	if jar.end < 0.0:
		out.append({"rect": Rect2(cx + 190.0, sub_y, 340.0, 34.0), "text": JAR_NEXT_STEP % comma(Jar.step_score(jar.steps)), "font": BODY, "size": 24, 
			"color": Color(GOLD.darkened(0.3), 0.9), "align": CENTER, "outline": 6, "edge": PAPER})

		var marks = jar.badges()
		for i in range(marks.size()):
			if marks[i][1] <= 0: continue
			var b = jar_badge_rect(i)
			out.append({"rect": Rect2(b.end.x - 26.0, b.end.y - 26.0, 30.0, 30.0), "text": str(marks[i][1]), "font": JUA, "size": 24, "color": INK, "align": CENTER, 
				"outline": 6, "edge": PAPER})

		var kind = jar.hand_kind()
		if kind != "" and jar.drops >= 3:
			out.append({"rect": Rect2(r.position.x + 16.0, r.position.y + 150.0, r.size.x - 32.0, 40.0), "text": JAR_TAGS[kind], 
				"font": BODY, "size": 26, "color": INK, "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
			if kind == "help" and jar.help_pick == null:
				out.append({"rect": Rect2(r.position.x + 16.0, r.position.y + 194.0, r.size.x - 32.0, 40.0), "text": JAR_HELP_GUIDE, 
					"font": BODY, "size": 26, "color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})

		var view_r = jar_view()
		for b in jar.lups:
			if b.tier != Jar.POTATO: continue
			var head = jar_screen(b.p) - Vector2(0.0, b.r * jar_zoom)
			if jar_zoomed() and not view_r.has_point(head): continue
			var left = ceili(maxf(0.0, T.JAR_POTATO_LIFE - b.age))
			out.append({"rect": Rect2(head.x - 40.0, head.y - 40.0, 80.0, 38.0), "text": str(left), "font": JUA, "size": 30, 
				"color": WARN if left <= 3 else INK, "align": CENTER, "outline": 7, "edge": PAPER})
	if jar.end < 0.0 and jar.drops < 3:
		out.append({"rect": Rect2(r.position.x + 16.0, r.position.y + 96.0, r.size.x - 32.0, 40.0), "text": "같은 루뺘끼리 닿으면 합쳐져요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
		out.append({"rect": Rect2(r.position.x + 16.0, r.position.y + 140.0, r.size.x - 32.0, 40.0), 
			"text": "옮기고 눌러서 떨어뜨려요" if pc else "좌우로 끌다 떼면 떨어져요", "font": BODY, "size": 27, "color": Color(INK, 0.75), "align": CENTER, "outline": 7, 
			"edge": Color(PAPER, 0.8), "back": true})
	if jar.end < 0.0:

		var b = jar_next_spot()
		out.append({"rect": Rect2(b.x - 38.0, b.y - 64.0, 76.0, 30.0), "text": "다음", "font": BODY, "size": 22, "color": INK, "align": CENTER, "outline": 6, "edge": PAPER})
		if not jar_flash.is_empty():

			var age: float = jar_flash.age
			var fade = 1.0 - clampf((age - (T.JAR_FLASH_TIME - 0.4)) / 0.4, 0.0, 1.0)
			out.append({"rect": Rect2(r.position.x + 10.0, r.position.y + 40.0 - age * 30.0, r.size.x - 20.0, 64.0), "text": jar_flash.text, "font": JUA, "size": 46, 
				"color": Color(GOLD.darkened(0.15), fade), "align": CENTER, "outline": 8, "edge": Color(PAPER, fade)})
			if jar_flash.has("sub"):
				out.append({"rect": Rect2(r.position.x + 10.0, r.position.y + 100.0 - age * 30.0, r.size.x - 20.0, 40.0), "text": jar_flash.sub, "font": BODY, "size": 28, 
					"color": Color(INK, fade), "align": CENTER, "outline": 7, "edge": Color(PAPER, fade)})
	else: out.append_array(_end_texts(jar_end_rect(), jar_end_lines()))
	return out



func jar_end_lines() -> Array:
	var out = [[L(MINI_QUIT_HEAD) if jar.why == "quit" else "넘쳤어요!", JUA, 58, INK, 78.0], [("최고 점수 %s!" if jar_beat() else "점수 %s") % comma(jar.score), JUA, 40, LOGO_PINK if jar_beat() else INK, 54.0]]
	var line = "왕 루뺘를 %d마리 만들었어요" % jar.kings if jar.kings > 0 else "%d / %d단계까지 합쳤어요" % [jar.best + 1, T.JAR_LADDER.size()]
	if jar.baskets > 0: line = "왕 %d마리 · 바구니 %d개 만들었어요" % [jar.kings, jar.baskets]
	out.append([line, BODY, 30, LOGO_PINK if jar.kings > 0 else INK, 46.0])
	if jar.steps > 0: out.append(["점수 고비 %d번 · 덤 +%s" % [jar.steps, big_text(unit_value(jar.bonus, T.MINI_FOOD_CUT))], BODY, 26, INK, 42.0])
	out.append_array(_end_pass_lines())
	if jar_got > 0: out.append(["고구마 +%s" % big_text(jar_got * count_k(jar.end)), JUA, 44, GOLD.darkened(0.25), 60.0])
	return out


func _end_texts(e: Rect2, lines: Array) -> Array:
	var out = []
	var y = e.position.y + END_PAD
	for l in lines:
		out.append({"rect": Rect2(e.position.x + 30.0, y, e.size.x - 60.0, l[4]), "text": l[0], "font": l[1], "size": l[2], "color": l[3], "align": CENTER})
		y += l[4]
	return out


const END_ROW: = 100.0
const END_BUTTON_H: = 84.0



func end_buttons(which: String, e: Rect2, ranks: = false) -> Array:
	var y = e.end.y - END_PAD - END_BUTTON_H
	if ranks and rank.enabled():
		var w3 = (e.size.x - 60.0 - 32.0) / 3.0
		return [{"id": which + "_again", "rect": Rect2(e.position.x + 30.0, y, w3, END_BUTTON_H), "frame": "button_primary"}, 
			{"id": "rank_mini", "rect": Rect2(e.position.x + 30.0 + w3 + 16.0, y, w3, END_BUTTON_H), "frame": "button"}, 
			{"id": which + "_close", "rect": Rect2(e.position.x + 30.0 + (w3 + 16.0) * 2.0, y, w3, END_BUTTON_H), "frame": "button"}]
	var w = (e.size.x - 60.0 - 20.0) * 0.5
	return [{"id": which + "_again", "rect": Rect2(e.position.x + 30.0, y, w, END_BUTTON_H), "frame": "button_primary"}, 
		{"id": which + "_close", "rect": Rect2(e.position.x + 30.0 + w + 20.0, y, w, END_BUTTON_H), "frame": "button"}]


const END_PAD: = 26.0
static func end_tall(lines: Array) -> float:
	var h = END_PAD * 2.0
	for l in lines: h += l[4]
	return h


const COUNT_FROM: = 0.35
const COUNT_TIME: = 1.0
static func count_k(age: float) -> float:
	return ease(clampf((age - COUNT_FROM) / COUNT_TIME, 0.0, 1.0), 0.45)


func _mini_result_fx(before: float, age: float, delta: float, got: float, at: Vector2, record: bool, record_db: float = -4.0) -> void :
	if record and before <= 0.0 and age > 0.0:
		sound.play("level", 1.0, record_db)
	_count_fx(age, delta, got, at, not record)


func _count_fx(age: float, delta: float, got: float, at: Vector2, play_reward: bool = true) -> void :
	if got <= 0.0: return
	var before = age - delta
	var done = COUNT_FROM + COUNT_TIME
	if before < done and age >= done:
		_glitter(at, 18, ["ffd75e", "fff3c4", "ffb84d"])
		if play_reward: sound.play("jackpot", 1.4, -4.0)
		_buzz(30)
	elif age > COUNT_FROM and age < done and int(age / 0.09) != int(before / 0.09):
		sound.play("sy_pop", 1.5 + 0.5 * count_k(age), -14.0)


static func end_last_spot(e: Rect2, lines: Array) -> Vector2:
	return Vector2(e.get_center().x, e.end.y - END_ROW - END_PAD - lines.back()[4] * 0.5)


func tower_texts() -> Array:
	var out = []
	if tower_in < T.TOWER_IN: return out
	var t = tower
	var cx = col_x()

	if tower_picking():
		out.append_array(mini_card_texts("능력 고르기 · %d층" % t.floors(), "고른 능력은 이번 탑에서만 들어요"))
		return out

	if not tower_ad.is_empty():
		var ad_r = tower_ad_box()

		if tower_ad.kind == "notice": out.append_array(notice_texts(ad_r, tower_ad.line, tower_ad_alpha(), {"back": true}))
		elif tower_ad.kind == "ad":
			out.append(tower_ad_tag(ad_r))
			out.append_array(ad_words(ad_r, tower_ad.pic, tower_ad_alpha(), tower_ad_bar(ad_r).position.y - 6.0))
		elif tower_ad.kind == "gauge": out.append_array(tower_gauge_texts(ad_r))

	var shown = t.best if t.end >= 0.0 else t.floors()
	if not tower_look.is_empty(): shown = tower_look_floors()
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP - 4.0, 340.0, 60.0), "text": "%d층" % shown, "font": JUA, "size": 44, "color": INK, 
		"align": CENTER, "outline": 8, "edge": PAPER})
	if not tower_look.is_empty():
		out.append_array(tower_look_texts())
		return out

	if t.end < 0.0:
		var marks = t.badges()
		for i in range(marks.size()):
			if marks[i][1] <= 0: continue
			var b = tower_badge_rect(i)
			out.append({"rect": Rect2(b.end.x - 26.0, b.end.y - 26.0, 30.0, 30.0), "text": str(marks[i][1]), "font": JUA, "size": 24, "color": INK, "align": CENTER, 
				"outline": 6, "edge": PAPER})
	var sub = "목표 %d층" % T.TOWER_GOAL if t.best < T.TOWER_GOAL else "최고 %s층" % comma(maxi(tower_best, t.best))
	out.append({"rect": Rect2(cx + 190.0, T.HUD_TOP + 56.0, 340.0, 38.0), "text": sub, "font": BODY, "size": 27, "color": Color(INK, 0.8), "align": CENTER, 
		"outline": 7, "edge": PAPER})
	if t.end < 0.0 and t.drops < 2:
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 130.0, T.COLUMN_W - 80.0, 40.0), "text": "눌러서 루뺘를 떨어뜨려요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})
		out.append({"rect": Rect2(cx + 40.0, T.HUD_TOP + 174.0, T.COLUMN_W - 80.0, 40.0), "text": "아래 루뺘 가운데에 맞춰야 안 무너져요", "font": BODY, "size": 27, 
			"color": Color(INK, 0.75), "align": CENTER, "outline": 7, "edge": Color(PAPER, 0.8), "back": true})

	var tag = tower_tag()
	if t.end < 0.0 and tag != "" and tower_in >= T.TOWER_IN:
		var foot = tower_spot(t.hand_x(), t.hand_h())
		var x = clampf(foot.x, cx + 250.0, cx + T.COLUMN_W - 250.0)
		out.append({"rect": Rect2(x - 245.0, foot.y + 12.0, 490.0, 48.0), "text": tag, "font": BODY, "size": 32, 
			"color": GOLD.darkened(0.3) if t.hand.rare or t.hand.art == T.TOWER_KING else INK, "align": CENTER, "outline": 9, "edge": PAPER})

	if tower_shiver() > 0.0:
		var c = tower_clock_spot()
		out.append({"rect": Rect2(c.x - TOWER_CLOCK_R, c.y - TOWER_CLOCK_R + 2.0, TOWER_CLOCK_R * 2.0, TOWER_CLOCK_R * 2.0), "text": str(int(ceilf(t.hold_left()))), 
			"font": JUA, "size": 34, "color": WARN, "align": CENTER})
	if not tower_flash.is_empty():

		var age: float = tower_flash.age
		var at = tower_spot(t.blocks.back().x if not t.blocks.is_empty() else 0.0, t.top_h())
		var x = clampf(at.x, cx + 300.0, cx + T.COLUMN_W - 300.0)
		var fade = 1.0 - clampf((age - 0.7) / 0.4, 0.0, 1.0)
		var hue = GOLD.darkened(0.15) if tower_flash.gold else WARN
		out.append({"rect": Rect2(x - 290.0, at.y - 124.0 - age * 40.0, 580.0, 64.0), "text": tower_flash.text, "font": JUA, "size": 42, 
			"color": Color(hue, fade), "align": CENTER, "outline": 8, "edge": Color(PAPER, fade)})
	if tower_end_age() >= 0.0: out.append_array(_end_texts(tower_end_rect(), tower_end_lines()))
	return out


func tower_end_lines() -> Array:
	var t = tower
	var won = t.best >= T.TOWER_GOAL
	var out = [[L(MINI_QUIT_HEAD) if t.why == "quit" else ("무너졌어요!" if t.why == "fall" else "기회를 다 썼어요!"), JUA, 58, INK, 78.0], 
		[("최고 기록 %s층!" if tower_beat() else "%s층 쌓았어요") % comma(t.best), JUA, 40, LOGO_PINK if tower_beat() or won else INK, 54.0]]
	var kings = (t.best - T.TOWER_GOAL) / T.TOWER_EXTRA_EVERY if won else 0
	var line = "목표 %d층까지 %d층 더" % [T.TOWER_GOAL, T.TOWER_GOAL - t.best]
	if won: line = "%d층 성공! · 왕 %s마리 얹음" % [T.TOWER_GOAL, comma(kings)] if kings > 0 else "%d층 성공!" % T.TOWER_GOAL
	out.append([line, BODY, 28, LOGO_PINK if won else Color(INK, 0.8), 44.0])
	out.append(["딱 맞음 %s번" % comma(t.perfects), BODY, 28, Color(INK, 0.8), 44.0])
	out.append_array(_end_pass_lines())
	if tower_got > 0: out.append(["고구마 +%s" % big_text(tower_got * count_k(maxf(0.0, tower_end_age()))), JUA, 44, GOLD.darkened(0.25), 60.0])
	return out


func mini_card_texts(head: String, foot: String) -> Array:
	var out = []
	var p = mini_pick_rect()
	var a = pick_alpha()
	var offer = mini_offer()
	var cards = mini_cards()
	out.append({"rect": Rect2(p.position.x + 40.0, p.position.y + 30.0, p.size.x - 80.0, 70.0), "text": head, "font": JUA, "size": 48, "color": INK, "align": CENTER})
	for i in range(offer.size()):
		var card: Dictionary = cards[offer[i]]
		var c = mini_card_rect(i)
		var tx = c.position.x + CARD_TEXT_X
		var tw = c.size.x - CARD_TEXT_X - 24.0
		out.append({"rect": Rect2(tx, c.position.y + 16.0, tw, 52.0), "text": card.name, "font": JUA, "size": 38, "color": Color(INK, a), "align": LEFT})
		var dl = desc_lines(card.desc, tw)
		for n in range(dl.size()):
			var fs = 26 if dl.size() == 1 else fit_size(BODY, dl[n], 24, tw)
			var dy = c.position.y + (78.0 if dl.size() == 1 else 70.0 + n * 32.0)
			out.append({"rect": Rect2(tx, dy, tw, 44.0 if dl.size() == 1 else 32.0), "text": dl[n], "font": BODY, "size": fs, "color": Color(INK, a), "align": LEFT})
	out.append({"rect": Rect2(p.position.x + 40.0, p.end.y - 62.0, p.size.x - 80.0, 40.0), "text": foot, "font": BODY, "size": 25, "color": Color(INK, 0.7), "align": CENTER})
	return out


func tower_shiver() -> float:
	if not tower_on() or tower.end >= 0.0 or tower.hand.is_empty() or tower_in < T.TOWER_IN or tower_picking(): return 0.0
	return clampf(1.0 - tower.hold_left() / T.TOWER_HOLD_WARN, 0.0, 1.0)


const TOWER_CLOCK_R: = 28.0
func tower_clock_spot() -> Vector2:
	var foot = tower_spot(tower.hand_x(), tower.hand_h())
	var x = minf(foot.x + tower.hand.w * 0.5 + 24.0 + TOWER_CLOCK_R, col_x() + T.COLUMN_W - TOWER_CLOCK_R - 8.0)
	return Vector2(x, foot.y - tower.hand.h * 0.5)


func tower_tag() -> String:
	if tower == null or tower.hand.is_empty(): return ""
	var n = Tower.count(tower.hand)
	if n > 1 and tower.hand.rare: return "두 마리 레어 · 한 번에 두 층"

	if n > 1:
		var c = KOR_COUNT[n] if Lang.now == "ko" else str(n)
		return L("%s 마리 묶음 · 한 번에 %s 층") % [c, c]
	if tower.hand.rare: return "레어 루뺘 · 딱 맞으면 덤"

	if tower.hand.art == T.TOWER_KING and tower.floors() >= T.TOWER_GOAL: return L("%s · 얹으면 덤") % L(T.TOWER_KINDS[T.TOWER_KING].name)
	var k: Dictionary = T.TOWER_KINDS.get(tower.hand.art, {})
	return "" if k.is_empty() else "%s · %s" % [k.name, k.line]


func tower_end_rect() -> Rect2:
	return Rect2(tower_mid() - 260.0, view().y * 0.26, 520.0, end_tall(tower_end_lines()) + END_ROW + tower_look_row())


const TOWER_LOOK_H: = 76.0
func tower_look_row() -> float:
	return TOWER_LOOK_H + 12.0 if tower != null and tower.best > 0 else 0.0


func _draw_tower_lup(id: String, at: Vector2, w: float, h: float, ang: float = 0.0, tint: Color = Color.WHITE) -> void :
	_dst(at, ang)
	var s = Vector2(w, h) * T.TOWER_ART
	draw_texture_rect(tower_tex(id), Rect2( - s * 0.5, s), false, tint)
	_dst(Vector2.ZERO)





const MOUND_TOP: = 24.0
const MOUND_SINK: = 30.0

func tower_mound_rect() -> Rect2:
	var tex: Texture2D = art.tower_mound
	var top = tower_spot(0.0, 0.0)
	return Rect2(top.x - tex.get_width() * 0.5, top.y - MOUND_TOP, tex.get_width(), tex.get_height())


func tower_mound_show(gy: float) -> float:
	var r = tower_mound_rect()
	return clampf(gy + MOUND_SINK - r.position.y, 0.0, r.size.y)

func _draw_tower_mound(gy: float, tint: Color) -> void :
	var r = tower_mound_rect()
	var show = tower_mound_show(gy)
	if show <= 0.0: return
	draw_texture_rect_region(art.tower_mound, Rect2(r.position, Vector2(r.size.x, show)), Rect2(0.0, 0.0, r.size.x, show), tint)


func _draw_tower() -> void :
	var now = Time.get_ticks_msec() / 1000.0
	var t = tower
	_draw_tower_fan()
	for g in t.gone: _draw_tower_lup(g.art, tower_spot(g.x, g.y + g.h * 0.5), g.w, g.h, g.ang, Color(1.0, 1.0, 1.0, clampf(1.0 + g.y / T.TOWER_GONE_DEPTH, 0.0, 1.0)))

	if not tower_look.is_empty():
		for b in tower_look.blocks:
			var at = tower_spot(b.x, b.y + b.h * 0.5)
			if b.rare: draw_circle(at, b.w * 0.55, Color(GOLD, 0.22))
			_draw_tower_lup(b.art, at, b.w, b.h)
		return

	var lean = t.lean() if t.end < 0.0 else {"k": 0.0, "i": -1}
	var risk = tower_risk(lean.k)
	var throb = 0.65 + 0.35 * sin(now * 10.0)
	for i in range(t.blocks.size()):
		var b = t.blocks[i]

		var squash = 1.0 - 0.18 * sin(b.pop * PI)
		var h = b.h * squash
		var x = b.x + b.get("vis", 0.0) + t.shift_at(b.y + b.h * 0.5)
		if b.rare: draw_circle(tower_spot(x, b.y + b.h * 0.5), b.w * 0.55, Color(GOLD, 0.22))
		_draw_tower_lup(b.art, tower_spot(x, b.y + h * 0.5), b.w * (2.0 - squash), h)
	_draw_tower_fly()
	var ready = tower_in >= T.TOWER_IN and t.end < 0.0
	if ready and not t.hand.is_empty():
		var x = t.hand_x()
		var foot = tower_spot(x, t.hand_h())
		draw_dashed_line(foot, Vector2(foot.x, tower_spot(x, t.top_h()).y), Color(1.0, 1.0, 1.0, 0.55), 3.0, 10.0)
		var bob = Vector2(0.0, sin(now * 3.0) * 3.0)

		var shiver = tower_shiver()
		if shiver > 0.0: bob.x += sin(now * 47.0) * (1.5 + 5.0 * shiver)
		if t.hand.rare: draw_circle(foot + Vector2(0.0, - t.hand.h * 0.5), t.hand.w * (0.62 + 0.05 * sin(now * 6.0)), Color(GOLD, 0.3))

		var more: Array = t.hand.get("more", [])
		for i in range(more.size() - 1, -1, -1):
			var up = foot + Vector2(more[i].off, - Tower.more_y(t.hand, i) - more[i].h * 0.5)
			if t.hand.rare: draw_circle(up, t.hand.w * (0.62 + 0.05 * sin(now * 6.0 + 1.0)), Color(GOLD, 0.3))
			_draw_tower_lup(more[i].art, up + bob, t.hand.w, more[i].h, sin(now * 1.7 + i) * 0.05)
		_draw_tower_lup(t.hand.art, foot + Vector2(0.0, - t.hand.h * 0.5) + bob, t.hand.w, t.hand.h, sin(now * 1.7) * 0.05)

		if shiver > 0.0:
			var c = tower_clock_spot()
			draw_circle(c + Vector2(0.0, 3.0), TOWER_CLOCK_R, Color(INK, 0.2))
			draw_circle(c, TOWER_CLOCK_R, Color(PAPER, 0.95))
			draw_arc(c, TOWER_CLOCK_R - 3.0, 0.0, TAU, 40, Color(WARN, 0.18), 5.0, true)
			draw_arc(c, TOWER_CLOCK_R - 3.0, - PI * 0.5, - PI * 0.5 + TAU * (1.0 - shiver), 40, WARN, 5.0, true)
	if not t.fall.is_empty() and t.fall.rare: draw_circle(tower_spot(t.fall.x, t.fall.y + t.fall.h * 0.5), t.fall.w * 0.62, Color(GOLD, 0.3))
	if not t.fall.is_empty():
		var more: Array = t.fall.get("more", [])
		for i in range(more.size() - 1, -1, -1):
			var up = tower_spot(t.fall.x + more[i].off, t.fall.y + Tower.more_y(t.fall, i) + more[i].h * 0.5)
			if t.fall.rare: draw_circle(up, t.fall.w * 0.62, Color(GOLD, 0.3))
			_draw_tower_lup(more[i].art, up, t.fall.w, more[i].h)
		_draw_tower_lup(t.fall.art, tower_spot(t.fall.x, t.fall.y + t.fall.h * 0.5), t.fall.w, t.fall.h)
	_draw_tower_ad()

	var potato: Texture2D = art.potato
	var ph = 46.0
	var pw = ph * potato.get_width() / potato.get_height()


	var broke = t.end >= 0.0 and t.why == "fall"
	for i in range(0 if shot_clean else T.TOWER_HEARTS):
		var at = Rect2(col_x() + 26.0 + i * (pw + 10.0), T.HUD_TOP + 14.0, pw, ph)
		var col = Color.WHITE if i < t.hearts else Color(0.2, 0.11, 0.08, 0.35)
		if i < t.hearts and broke:
			var k = clampf((t.end - 0.15 - (t.hearts - 1 - i) * 0.22) / 0.3, 0.0, 1.0)
			if k > 0.0:
				var c = at.get_center()
				at = Rect2(c - at.size * (0.5 + 0.35 * sin(k * PI)), at.size * (1.0 + 0.7 * sin(k * PI)))
				col = Color(1.0, 0.35, 0.3).lerp(Color(0.2, 0.11, 0.08, 0.35), k)
				if k < 1.0: draw_circle(c, ph * (0.4 + 0.7 * k), Color(WARN, 0.5 * (1.0 - k)))
		elif i < t.hearts and risk > 0.0:
			at.position.x += sin(now * 29.0 + i * 1.7) * 2.5 * risk
			col = Color(1.0, 1.0 - 0.55 * risk * throb, 1.0 - 0.6 * risk * throb)
		draw_texture_rect(potato, at, false, col)

	if t.end < 0.0:
		var marks = t.badges()
		for i in range(marks.size()):
			var r = tower_badge_rect(i)
			draw_circle(r.get_center(), r.size.x * 0.5 + 3.0, Color(PAPER, 0.85))
			draw_arc(r.get_center(), r.size.x * 0.5 + 3.0, 0.0, TAU, 32, Color(GOLD, 0.8), 2.0, true)
			_draw_fit(tower_tex(T.TOWER_CARDS[marks[i][0]].pic), r.grow(-5.0))
	if tower_end_age() >= 0.0:
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, clampf(tower_end_age() / 0.25, 0.0, 1.0))
		draw_style_box(boxes.popup, tower_end_rect())
		boxes.popup.modulate_color = Color.WHITE


func tower_end_age() -> float:
	if tower == null or tower.end < 0.0: return -99.0
	return tower.end - (T.TOWER_END_WAIT if tower.why == "fall" else 0.0)


static func tower_risk(k: float) -> float:
	return clampf((absf(k) - T.TOWER_LEAN_WARN) / (1.0 - T.TOWER_LEAN_WARN), 0.0, 1.0)



func _draw_tower_fan() -> void :
	var tex = look_art(my_look())
	var w = T.TOWER_FAN_W
	var h = w * tex.get_height() / tex.get_width()
	var ground = tower_spot(T.TOWER_FAN_X, - T.TOWER_BASE_H + 40.0)
	var foot = Vector2(ground.x, minf(ground.y, view().y - 8.0))
	var ang = 0.0
	if tower_hop >= 0.0:
		var k = tower_hop / TOWER_HOP_TIME
		foot.y -= sin(k * PI) * T.TOWER_FAN_HOP[1 if tower_hop_big else 0]
	if tower_sad >= 0.0: ang = sin(tower_sad / TOWER_SAD_TIME * TAU * 2.0) * 0.18 * (1.0 - tower_sad / TOWER_SAD_TIME)
	_dst(foot, ang)
	draw_texture_rect(tex, Rect2( - w * 0.5, - h, w, h), false)
	_dst(Vector2.ZERO)




const WOOD_LIGHT: = 0.5

func _make_wood_boxes() -> void :
	var img: Image = load("res://assets/ui/panel.png").get_image()
	if img.is_compressed(): img.decompress()
	img.clear_mipmaps()
	img.convert(Image.FORMAT_RGBA8)
	for y in range(img.get_height()):
		for x in range(img.get_width()):
			var c = img.get_pixel(x, y)
			if c.a > 0.5 and c.r8 >= 205 and c.g8 >= 185 and c.b >= c.r * 0.66: img.set_pixel(x, y, c.lerp(Color.WHITE, WOOD_LIGHT))
	var wood = StyleBoxTexture.new()
	wood.texture = ImageTexture.create_from_image(img)
	wood.set_texture_margin_all(24.0)
	boxes["popup"] = wood

	boxes["feat_track"] = _flat_box(Color(INK, 0.09), 5)
	boxes["feat_fill"] = _flat_box(FEAT_STAR, 5)
	boxes["feat_fill_full"] = _flat_box(Color("e89a1a"), 5)
	boxes["feat_ready"] = _flat_box(Color(PAIR_GLOW, 0.2), 18)
	boxes["feat_medal"] = _flat_box(FEAT_STAR, 40, Color(FEAT_STAR, 0.32), MEDAL_GLOW)
	boxes["book_track"] = _flat_box(Color(INK, 0.08), 3)
	boxes["book_thumb"] = _flat_box(Color(INK, 0.32), 3)
	boxes["soft"] = _flat_box(SOFT_TILE, 14)

	boxes["pass_band"] = _flat_box(Color(PAPER, 0.92), 24)
	boxes["pass_band"].set_border_width_all(3)
	boxes["pass_band"].border_color = INK
	boxes["pass_track"] = _flat_box(Color(INK, 0.18), 8)
	boxes["pass_fill"] = _flat_box(LOGO_PINK, 8)
	boxes["pass_cell"] = _flat_box(Color(INK, 0.07), 14)
	boxes["pass_cell"].border_color = GOLD
	boxes["pass_tail"] = _flat_box(Color(Color("f5d36b"), 0.35), 30)
	boxes["pass_card"] = _flat_box(Color(1.0, 0.812, 0.227, 0.24), 22)
	boxes["pass_chip"] = _flat_box(Color(LOGO_PINK, 0.16), 21)
	boxes["pass_chip"].set_border_width_all(2)
	boxes["pass_chip"].border_color = Color(LOGO_PINK, 0.7)
	boxes["pass_pick"] = _flat_box(Color(0.0, 0.0, 0.0, 0.0), 17)
	boxes["pass_pick"].set_border_width_all(3)
	boxes["pass_pick"].border_color = INK



static func _flat_box(fill: Color, radius: int, shadow: Color = Color(0.0, 0.0, 0.0, 0.0), blur: int = 0, drop: float = 0.0) -> StyleBoxFlat:
	var b = StyleBoxFlat.new()
	b.bg_color = fill
	b.set_corner_radius_all(radius)
	b.shadow_color = shadow
	b.shadow_size = blur
	b.shadow_offset = Vector2(0.0, drop)
	b.anti_aliasing = true
	return b


func _bare_words(words: Array) -> Array:
	if not shot_bare: return words
	var hide = buttons().filter( func(b): return b.id in SHOT_BARE_IDS).map( func(b): return b.rect)
	var kept = words.filter( func(d): return not d.get("clock", false) and not hide.any( func(r): return r.has_point(d.rect.get_center())))
	if shot_clean: kept = kept.filter( func(d): return not d.get("hud", false) and d.rect.get_center().y > T.HUD_TOP + SHOT_CLEAN_BAND)
	return kept


func _draw_games_back() -> void :
	_draw_preview()
	_draw_pass_band()






const PREVIEW_IDS = ["catch", "jar", "tower", "dig", "cling", "gazua", "whack"]
const PREVIEW_N: = 3
const PREVIEW_HOLD: = 3.2
const PREVIEW_FADE: = 0.8

const PREVIEW_START: = 0.25
const PREVIEW_SHARP: = 0.8


func _preview_tex(name: String) -> Texture2D:
	if not previews.has(name):
		var path = "res://assets/previews/%s.jpg" % name
		var tex: Texture2D = null
		if ResourceLoader.exists(path): tex = load(path)
		if tex == null and FileAccess.file_exists(path):
			var img = Image.new()
			if img.load_jpg_from_buffer(FileAccess.get_file_as_bytes(path)) == OK: tex = ImageTexture.create_from_image(img)
		previews[name] = tex
	return previews[name]


func preview_pic(g: int) -> Texture2D:
	return _preview_tex("%s_1" % PREVIEW_IDS[g])

func preview_blur(g: int) -> Texture2D:
	return _preview_tex("%s_blur" % PREVIEW_IDS[g])


func preview_video(g: int, n: int) -> VideoStream:
	var path = "res://assets/previews/%s_%d.ogv" % [PREVIEW_IDS[g], n + 1]
	return load(path) if ResourceLoader.exists(path) else null


func preview_now() -> Vector2:
	var cycle = PREVIEW_HOLD + PREVIEW_FADE
	return Vector2(floorf(vid_age / cycle), smoothstep(PREVIEW_HOLD, cycle, fposmod(vid_age, cycle)))



func _preview_step(delta: float) -> void :
	if not vid_on or not games_shown():
		_preview_stop()
		return
	if page_who == -1 and absf(page_shift) < 0.02 and vid_game != game_page: _preview_start(game_page)
	if vid_game < 0: return
	vid_age += delta
	var now = preview_now()
	if now.y > 0.0: _preview_play(int(now.x) + 1)
	for i in range(vids.size()):
		if vid_clip[i] >= 0 and vids[i].stream_position > 0.0: vid_ready[i] = true
		if vid_clip[i] >= 0 and vid_clip[i] < int(now.x):
			vids[i].stop()
			vid_clip[i] = -1

func _preview_start(g: int) -> void :
	_preview_stop()
	# whack 卡没有 ogv，但要用 vid_age 驱动实时帧动画，所以放行
	if preview_video(g, 0) == null and PREVIEW_IDS[g] != "whack": return
	if vids.is_empty():
		for i in range(2):
			var v = VideoStreamPlayer.new()
			v.visible = false
			v.volume_db = -80.0
			add_child(v)
			vids.append(v)
	vid_game = g
	vid_age = 0.0
	_preview_play(0)


func _preview_play(c: int) -> void :
	var i = c % 2
	if vid_clip[i] == c: return
	var stream = preview_video(vid_game, c % PREVIEW_N)
	if stream == null: return
	vid_clip[i] = c
	vid_ready[i] = false
	vids[i].stream = stream
	vids[i].play()

func _preview_stop() -> void :
	if vid_game < 0: return
	vid_game = -1
	for i in range(vids.size()):
		vids[i].stop()
		vid_clip[i] = -1


func preview_frame(c: int) -> Texture2D:
	var i = c % 2
	if vids.is_empty() or vid_clip[i] != c or not vid_ready[i]: return null
	return vids[i].get_video_texture()


func preview_slot_rect(d: float) -> Rect2:
	var pic = preview_pic_rect()
	var far = absf(d)
	var x = page_reach() * minf(far, 1.0) + maxf(0.0, far - 1.0) * pic.size.x * 0.7
	var size = pic.size * (lerpf(1.0, PREVIEW_SIDE, far) if far <= 1.0 else lerpf(PREVIEW_SIDE, PREVIEW_SIDE * 0.86, minf(far - 1.0, 1.0)))
	return Rect2(pic.get_center().x + signf(d) * x - size.x * 0.5, pic.get_center().y - size.y * 0.5, size.x, size.y)





func _draw_preview() -> void :
	var cards = []
	for k in range(-2, 3):
		var d = k + page_shift
		if absf(d) < 1.95: cards.append([absf(d), d, posmod(game_page + k, GAME_TABS.size())])

	cards.sort_custom( func(a, b): return a[0] > b[0])
	for c in cards: _draw_preview_card(c[2], c[1])
	boxes.card_shade.shadow_color = Color(INK, CARD_SHADE)
	boxes.card_rim.border_color = Color(1.0, 1.0, 1.0, CARD_RIM)
	boxes.card_rim_back.border_color = Color(1.0, 1.0, 1.0, CARD_RIM_BACK)


func _draw_preview_card(g: int, d: float) -> void :
	var r = preview_slot_rect(d)
	var front = clampf(1.0 - absf(d), 0.0, 1.0)
	var seen = clampf(2.0 - absf(d), 0.0, 1.0)
	var sharp = smoothstep(0.0, 1.0, minf(1.0, front / PREVIEW_SHARP))
	var radius = lerpf(16.0, 18.0, front)
	if front > 0.0:
		boxes.card_shade.shadow_color = Color(INK, CARD_SHADE * front)
		draw_style_box(boxes.card_shade, r)
	if sharp < 1.0: _draw_pic_round(preview_blur(g), r, radius, Color(1.0, 1.0, 1.0, seen))
	if sharp > 0.0: _draw_preview_live(g, r, radius, sharp)
	var rim: StyleBoxFlat = boxes.card_rim if front >= 0.5 else boxes.card_rim_back
	rim.border_color = Color(1.0, 1.0, 1.0, lerpf(CARD_RIM_BACK, CARD_RIM, front) * seen)
	draw_style_box(rim, r)


func _draw_preview_live(g: int, r: Rect2, radius: float, a: float) -> void :
	# whack 特例：无 ogv，用已导入的动画帧在卡片上实时逐帧播放
	if g == vid_game and vid_game >= 0 and PREVIEW_IDS[g] == "whack":
		_draw_whack_preview_live(g, r, radius, a)
		return
	var now = preview_now()
	var frame = preview_frame(int(now.x)) if g == vid_game else null
	var begun = clampf(vid_age / PREVIEW_START, 0.0, 1.0) if frame != null and int(now.x) == 0 else (1.0 if frame != null else 0.0)
	if begun < 1.0: _draw_pic_round(preview_pic(g), r, radius, Color(1.0, 1.0, 1.0, a))
	if begun > 0.0: _draw_pic_round(frame, r, radius, Color(1.0, 1.0, 1.0, a * begun))
	if frame != null and now.y > 0.0: _draw_pic_round(preview_frame(int(now.x) + 1), r, radius, Color(1.0, 1.0, 1.0, a * now.y))


## 卡片预览用帧纹理（peek 35 / hurt 14 / happy 8，复用 setup 已加载的动画帧）
func _whack_prev_tex(anim: String, i: int) -> Texture2D:
	var n: int = int(WHACK_ANIM_N.get(anim, 0))
	if n <= 0: return null
	return art.get("%s_%02d" % [anim, clampi(i, 0, n - 1)])


static func _whack_ping(k: int, n: int) -> int:
	var m := posmod(k, maxi(1, n * 2 - 2))
	return m if m < n else n * 2 - 2 - m


## whack 卡动态预览：底中坑位实时播动画（片段 0 探头 / 1 受击 / 2 开心）
func _draw_whack_preview_live(g: int, r: Rect2, radius: float, a: float) -> void :
	_draw_pic_round(preview_pic(g), r, radius, Color(1.0, 1.0, 1.0, a))
	if vid_age < 0.0: return
	var cycle: float = PREVIEW_HOLD + PREVIEW_FADE
	var t: float = fposmod(vid_age, cycle)
	var now: Vector2 = preview_now()
	var begun: float = clampf(vid_age / PREVIEW_START, 0.0, 1.0) if int(now.x) == 0 else 1.0
	if begun > 0.0: _draw_whack_prev_mole(r, t, posmod(int(now.x), 3), a * begun)
	if now.y > 0.0: _draw_whack_prev_mole(r, t, posmod(int(now.x) + 1, 3), a * now.y)


func _draw_whack_prev_mole(r: Rect2, t: float, clip: int, a: float) -> void :
	if a <= 0.003: return
	var tex: Texture2D = null
	match clip:
		0:
			# peek：升起 0→8（0.45s）→ 停留乒乓 8↔24（2.25s）→ 缩回 24→34（0.6s）→ 藏 0.7s
			if t < 0.45:
				tex = _whack_prev_tex("peek", int(round(t / 0.45 * 8.0)))
			elif t < 2.70:
				tex = _whack_prev_tex("peek", _whack_ping(int((t - 0.45) * 10.7), 17) + 8)
			elif t < 3.30:
				tex = _whack_prev_tex("peek", 24 + int(round((t - 2.70) / 0.60 * 10.0)))
			else:
				return
		1:
			tex = _whack_prev_tex("hurt", _whack_ping(int(t * 14.0), 14))
		2:
			tex = _whack_prev_tex("happy", _whack_ping(int(t * 8.0), 8))
	if tex == null: return
	var w: float = r.size.x * 0.40
	var h: float = w * float(tex.get_height()) / maxf(1.0, float(tex.get_width()))
	# 底中坑实测：卡片内 (0.498, 0.705)
	var bx: float = r.position.x + r.size.x * 0.498
	var by: float = r.position.y + r.size.y * 0.705
	draw_texture_rect(tex, Rect2(bx - w * 0.5, by - h, w, h), false, Color(1.0, 1.0, 1.0, a))


func _draw_pic_round(tex: Texture2D, dst: Rect2, radius: float, tint: Color, part: Rect2 = Rect2(0.0, 0.0, 1.0, 1.0)) -> void :
	if tex == null: return
	var r = minf(radius, minf(dst.size.x, dst.size.y) * 0.5)
	var pts = PackedVector2Array()
	var uvs = PackedVector2Array()
	var corners = [[dst.end - Vector2(r, r), 0.0], [Vector2(dst.position.x + r, dst.end.y - r), PI * 0.5], [dst.position + Vector2(r, r), PI], 
		[Vector2(dst.end.x - r, dst.position.y + r), PI * 1.5]]
	for c in corners:
		for k in range(7):
			var p: Vector2 = c[0] + Vector2.from_angle(c[1] + PI * 0.5 * k / 6.0) * r
			pts.append(p)
			uvs.append(part.position + (p - dst.position) / dst.size * part.size)
	draw_colored_polygon(pts, tint, uvs, tex)


func _draw_page_chevron(c: Vector2, dir: int) -> void :
	var n = _marks().get_height()
	draw_texture_rect_region(_marks_tex, Rect2(c - Vector2(MARK_HALF, MARK_HALF), Vector2(MARK_HALF, MARK_HALF) * 2.0), Rect2(n * (0 if dir < 0 else 1), 0, n, n))



const MARK_HALF: = 42.0
const MARK_CHEVRON: = [Vector2(-13.0, -30.0), Vector2(0.0, -30.0), Vector2(16.0, 0.0), Vector2(0.0, 30.0), Vector2(-13.0, 30.0), Vector2(3.0, 0.0)]
var _marks_tex: ImageTexture = null
var _marks_k: = 0.0
func _marks() -> ImageTexture:
	var k = clampf(get_viewport().get_final_transform().get_scale().x, 0.25, 4.0) if is_inside_tree() else 1.0
	if _marks_tex != null and absf(k - _marks_k) < 0.01: return _marks_tex
	_marks_k = k
	var n = int(ceil(MARK_HALF * 2.0 * k))
	var px = PackedByteArray()
	px.resize(n * 4 * n * 4)
	var ink = Color(INK, 0.22)
	for y in range(n):
		for x in range(n):
			var p = (Vector2(x, y) + Vector2(0.5, 0.5)) / k - Vector2(MARK_HALF, MARK_HALF)

			var d = _poly_sdf(p, MARK_CHEVRON)
			var sa = ink.a * clampf((2.5 - absf(d)) * k + 1.0, 0.0, 1.0)
			var fa = 0.8 * clampf( - d * k + 0.5, 0.0, 1.0)
			var oa = fa + sa * (1.0 - fa)
			var rgb = (Vector3.ONE * fa + Vector3(ink.r, ink.g, ink.b) * sa * (1.0 - fa)) / maxf(oa, 0.0001)
			var col = [int(rgb.x * 255.0 + 0.5), int(rgb.y * 255.0 + 0.5), int(rgb.z * 255.0 + 0.5), int(oa * 255.0 + 0.5)]
			for side in [1, 0]:
				var at = (y * n * 4 + side * n + (x if side == 1 else n - 1 - x)) * 4
				for i in range(4): px[at + i] = col[i]

			var xd = minf(Geometry2D.get_closest_point_to_segment(p, Vector2(-12.0, -12.0), Vector2(12.0, 12.0)).distance_to(p), 
				Geometry2D.get_closest_point_to_segment(p, Vector2(-12.0, 12.0), Vector2(12.0, -12.0)).distance_to(p))
			var at = (y * n * 4 + 2 * n + x) * 4
			px[at] = 255
			px[at + 1] = 255
			px[at + 2] = 255
			px[at + 3] = int(clampf((3.5 - xd) * k + 1.0, 0.0, 1.0) * 255.0 + 0.5)

			at += n * 4
			px[at] = 255
			px[at + 1] = 255
			px[at + 2] = 255
			px[at + 3] = int(clampf((13.0 - p.length()) * k + 0.5, 0.0, 1.0) * 255.0 + 0.5)
	_marks_tex = ImageTexture.create_from_image(Image.create_from_data(n * 4, n, false, Image.FORMAT_RGBA8, px))
	return _marks_tex


func _draw_disc(c: Vector2, r: float, color: Color) -> void :
	var n = _marks().get_height()
	var half = MARK_HALF * r / 13.0
	draw_texture_rect_region(_marks_tex, Rect2(c - Vector2(half, half), Vector2(half, half) * 2.0), Rect2(n * 3, 0, n, n), color)


static func _poly_sdf(p: Vector2, pts: Array) -> float:
	var d = INF
	for i in range(pts.size()):
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[(i + 1) % pts.size()]
		d = minf(d, Geometry2D.get_closest_point_to_segment(p, a, b).distance_to(p))
	return - d if Geometry2D.is_point_in_polygon(p, PackedVector2Array(pts)) else d


func _draw_game_info(words: Array) -> void :
	_base(Transform2D.IDENTITY)
	draw_rect(Rect2(Vector2.ZERO, view()), Color(INK, 0.55))
	_base(win_base)
	draw_style_box(boxes.popup, game_info_rect())
	_draw_soft(game_reward_rect(), SOFT_GOLD, 18)
	if game_picnic_text() != "":
		boxes.pill.bg_color = PAIR_GLOW
		boxes.pill.border_color = GOLD
		draw_style_box(boxes.pill, game_picnic_rect())
	var close = game_info_close_rect()
	_press_base(close.get_center())
	draw_style_box(boxes["button_primary_pressed" if pressed_id == "game_info_close" and pressed_left > 0.0 else "button_primary"], close)
	for d in words:
		if not d.get("game_info", false): continue
		_press_base(d.rect.get_center())
		_draw_text(d)
	_base(win_base)


func _draw_games_front() -> void :
	for dir in [-1, 1]:
		var r = game_arrow_rect(dir)
		_press_base(r.get_center())
		_draw_page_chevron(r.get_center(), dir)
	var close = game_back_rect()
	_press_base(close.get_center())
	_draw_close_x(close.get_center() + Vector2(0.0, -2.0), 12.0, INK)
	_base(win_base)


func _draw_close_x(c: Vector2, r: float, color: Color) -> void :
	var n = _marks().get_height()
	var half = MARK_HALF * r / 12.0
	draw_texture_rect_region(_marks_tex, Rect2(c - Vector2(half, half), Vector2(half, half) * 2.0), Rect2(n * 2, 0, n, n), color)


func jar_end_rect() -> Rect2:
	var r = jar_rect()
	var tall = end_tall(jar_end_lines()) + END_ROW if jar != null else 222.0
	return Rect2(r.get_center().x - 260.0, r.get_center().y - 150.0, 520.0, tall)


func jar_next_spot() -> Vector2:
	return Vector2(col_x() + T.COLUMN_W - 38.0, jar.hand_y())



func jar_help_spot() -> Vector2:
	var pick = jar.help_pick
	if pick != null:
		var side = -1.0 if pick.p.x > jar_rect().get_center().x else 1.0
		return pick.p + Vector2(0.6 * side, -0.8) * (pick.r + Jar.radius(Jar.HELP) * 0.8)

	return jar.help_at + Vector2(0.0, - JAR_HELP_LIFT / jar_zoom)


func jar_hand_shown_y() -> float:
	var y = jar.hand_y()
	if not jar_zoomed() or jar.hand < 0: return y
	var top = jar_world(jar_view().position).y
	return maxf(y, top + jar_art_long(jar.hand, Jar.radius(jar.hand)) * 0.5 + 6.0)


const JAR_POTATO_BLINK: = 3.0
const JAR_HELP_LIFT: = 70.0


func jar_help_rect() -> Rect2:
	var r = jar_rect()
	return Rect2(r.get_center().x - 170.0, jar.hand_y() - 42.0, 340.0, 84.0)



func _jar_point(p: Vector2) -> void :
	var w = jar_world(p)
	if jar.hand == Jar.HELP: jar.help_point(w)
	else: jar.aim(w.x)


func _jar_help() -> void :
	if jar == null or not jar.help_take(): return
	sound.play("jackpot", 1.5, -6.0)


func jar_ladder_spot(i: int) -> Vector2:
	var step = T.COLUMN_W / T.JAR_LADDER.size()
	return Vector2(col_x() + step * (i + 0.5), bed_rect().get_center().y)

static func jar_ladder_r() -> float:
	return minf(33.0, T.COLUMN_W / T.JAR_LADDER.size() * 0.5 - 2.0)


static func jar_pic(tier: int) -> String:
	if tier == Jar.BOMB: return T.JAR_BOMB_ART
	if tier == Jar.FISH: return T.JAR_FISH_ART
	if tier == Jar.POTATO: return T.JAR_POTATO_ART
	if tier == Jar.HELP: return T.JAR_HELP_ART
	if tier == Jar.RORO: return T.JAR_RORO_ART
	return T.JAR_LADDER[tier]


static func jar_glow(tier: int) -> Color:
	if tier == Jar.BOMB: return Color("ffb37a")
	if tier == Jar.FISH: return Color("9fd8ff")
	if tier == Jar.POTATO: return Color("ffd75e")
	if tier == Jar.HELP: return Color("ff9ec4")
	if tier == Jar.RORO: return Color("b6f0a0")
	return Color(1.0, 1.0, 1.0, 0.0)


func jar_art_long(tier: int, r: float) -> float:
	var texture: Texture2D = art[jar_pic(tier)]
	var w = float(texture.get_width())
	var h = float(texture.get_height())
	var fit = 1.0 if Jar.special(tier) else T.JAR_FIT[tier]
	return r * 2.0 * T.JAR_ART * fit * pow(maxf(w, h) / minf(w, h), T.JAR_WIDE)


func _draw_jar_lup(tier: int, at: Vector2, r: float, ang: float, grow: float = 1.0, tint: Color = Color.WHITE) -> void :
	if Jar.special(tier) and tint.a > 0.0:
		var now = Time.get_ticks_msec() / 1000.0
		draw_circle(at, r * grow * (1.25 + 0.06 * sin(now * 6.0)), Color(jar_glow(tier), 0.35 * tint.a))
	var texture: Texture2D = art[jar_pic(tier)]
	var long = jar_art_long(tier, r) * grow
	var k = long / maxf(texture.get_width(), texture.get_height())
	var s = Vector2(texture.get_width(), texture.get_height()) * k
	_dst(at, ang)
	draw_texture_rect(texture, Rect2( - s * 0.5, s), false, tint)
	_dst(Vector2.ZERO)



func _draw_jar() -> void :
	var now = Time.get_ticks_msec() / 1000.0
	var r = jar_rect()
	var k = clampf(jar_in / T.JAR_IN, 0.0, 1.0)
	var off = Vector2(0.0, (1.0 - ease(k, 0.35)) * (view().y - r.position.y + 60.0))
	var glass = Rect2(r.position + off, r.size)


	var zoomed = jar_zoomed()
	var screen_base = draw_base
	_base(screen_base * jar_cam())
	if zoomed: _clip(true)
	draw_style_box(boxes.jar_glass, glass.grow_individual(8.0, 0.0, 8.0, 8.0))

	var line = Color(INK, 0.2)
	if jar.over > 0.0 and jar.end < 0.0: line = Color(WARN, 0.55 + 0.45 * sin(now * 14.0))
	draw_dashed_line(glass.position, Vector2(glass.end.x, glass.position.y), line, 4.0, 14.0)
	var ready = jar.hand >= 0 and jar.end < 0.0 and k >= 1.0

	var helping = ready and jar.hand == Jar.HELP

	var hold_y = jar_hand_shown_y()
	if ready and not helping:
		var x = jar.hand_x
		draw_dashed_line(Vector2(x, hold_y + Jar.radius(jar.hand)), Vector2(x, glass.end.y), Color(1.0, 1.0, 1.0, 0.55), 3.0, 10.0)
	for b in jar.lups:

		var tint = Color.WHITE
		if b.tier == Jar.POTATO and b.age > T.JAR_POTATO_LIFE - JAR_POTATO_BLINK: tint = Color(1.0, 1.0, 1.0, 0.55 + 0.45 * cos(now * 12.0))
		_draw_jar_lup(b.tier, b.p + off, b.r, b.ang, 1.0 + 0.22 * sin(b.pop * PI), tint)

	if helping and jar.help_pick != null:
		var pick: Dictionary = jar.help_pick
		var pulse = 0.5 + 0.5 * sin(now * 6.0)
		draw_arc(pick.p + off, pick.r + 8.0, 0.0, TAU, 64, Color(PAPER, 0.95), 14.0 + 2.0 * pulse, true)
		draw_arc(pick.p + off, pick.r + 8.0, 0.0, TAU, 64, Color(LOGO_PINK, 0.85 + 0.15 * pulse), 7.0 + 2.0 * pulse, true)

	for l in jar.lifts:
		var roro = Jar.lift_roro(l)
		for c in l.bodies:
			var at = Jar.lift_at(l, c)
			draw_line(roro + off, at + off, Color("b6f0a0", 0.35), 3.0, true)
			_draw_jar_lup(c.b.tier, at + off, c.b.r, c.b.ang + sin(l.t * 7.0 + c.slot.x) * 0.06)
		_draw_jar_lup(Jar.RORO, roro + off, Jar.radius(Jar.RORO), sin(l.t * 9.0) * 0.1)
	for f in jar_flies:
		var fk = f.age / JAR_FLY_TIME
		_draw_jar_lup(Jar.RORO, f.at + off + Vector2(sin(f.age * 10.0) * 8.0, - JAR_FLY_SPEED * f.age * (0.4 + fk)), Jar.radius(Jar.RORO), sin(f.age * 10.0) * 0.15, 1.0, Color(1.0, 1.0, 1.0, 1.0 - fk * fk))

	for t in jar_trails:
		var tk = t.age / JAR_TRAIL_TIME
		for n in range(6):
			var f = clampf(tk * 1.6 - n * 0.1, 0.0, 1.0)
			draw_circle(t.a.lerp(t.b, f) + off, 9.0 - n, Color(Color("9fd8ff") if n % 2 == 0 else Color("fff3c4"), (1.0 - tk) * 0.9))
	draw_style_box(boxes.jar_edge, glass.grow_individual(8.0, 0.0, 8.0, 8.0))

	boxes.pill.bg_color = Color(1.0, 1.0, 1.0, 0.22)
	boxes.pill.border_color = Color(1.0, 1.0, 1.0, 0.0)
	draw_style_box(boxes.pill, Rect2(glass.position.x + 14.0, glass.position.y + 40.0, 14.0, glass.size.y - 120.0))
	for x in [glass.position.x - 4.0, glass.end.x + 4.0]: draw_circle(Vector2(x, glass.position.y), 9.0, Color(1.0, 1.0, 1.0, 0.9))
	if helping and jar.help_at != null: _draw_jar_lup(Jar.HELP, jar_help_spot() + off, Jar.radius(Jar.HELP), sin(now * 1.7) * 0.08)
	elif ready: _draw_jar_lup(jar.hand, Vector2(jar.hand_x, hold_y + sin(now * 3.0) * 3.0), Jar.radius(jar.hand), sin(now * 1.7) * 0.08)
	elif k < 1.0:

		var e = ease(k, -2.0)
		var texture: Texture2D = art.lupa_basic
		var from = jar_from_long * maxf(texture.get_width(), texture.get_height()) / texture.get_width()
		var to = jar_art_long(jar.hand, Jar.radius(jar.hand))
		var long = lerpf(from, to, e)
		var s = Vector2(texture.get_width(), texture.get_height()) * (long / maxf(texture.get_width(), texture.get_height()))
		_dst(jar_from.lerp(Vector2(jar.hand_x, jar.hand_y()), e), e * TAU)
		draw_texture_rect(texture, Rect2( - s * 0.5, s), false)
		_dst(Vector2.ZERO)
	if zoomed: _clip(false)
	_base(screen_base)
	if jar.end < 0.0 and k >= 1.0 and not shot_clean:
		var b = jar_next_spot()
		draw_circle(b, 32.0, Color(PAPER, 0.85))
		draw_arc(b, 32.0, 0.0, TAU, 40, Color(INK, 0.2), 2.0, true)
		_draw_jar_lup(jar.next, b, 25.0 / T.JAR_ART, 0.0)

	for i in range(T.JAR_LADDER.size()):
		var at = jar_ladder_spot(i)
		var got = i <= jar.best
		var lr = jar_ladder_r()
		draw_circle(at, lr, Color(PAPER, 0.3 if got else 0.14))
		if i == jar.best: draw_arc(at, lr, 0.0, TAU, 40, GOLD, 3.0, true)
		_draw_jar_lup(i, at, (lr - 4.0) / T.JAR_ART, 0.0, 1.0, Color.WHITE if got else Color(0.2, 0.11, 0.08, 0.5))

	if jar.end < 0.0 and k >= 1.0:
		var marks = jar.badges()
		for i in range(marks.size()):
			var b = jar_badge_rect(i)
			draw_circle(b.get_center(), b.size.x * 0.5 + 3.0, Color(PAPER, 0.85))
			draw_arc(b.get_center(), b.size.x * 0.5 + 3.0, 0.0, TAU, 32, Color(GOLD, 0.8), 2.0, true)
			_draw_fit(tower_tex(T.JAR_CARDS[marks[i][0]].pic), b.grow(-5.0))
	if jar.end >= 0.0:
		boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, clampf(jar.end / 0.25, 0.0, 1.0))
		draw_style_box(boxes.popup, jar_end_rect())
		boxes.popup.modulate_color = Color.WHITE




const AD_RIM: = 6.0
const AD_ROUND: = 22
const AD_SHADE: = 0.2
const AD_PAPER = Color("fffdf8")
const AD_GLASS = Color("38231a")
const AD_GLASS_A: = 0.74
const AD_CAP_PAD: = 8.0


func _draw_ad(ad: Dictionary, words: Array) -> void :
	var a = ad_alpha(ad)
	var r = ad_rect(ad)

	var squash = ad_squash(ad)
	var foot = Vector2(r.get_center().x, r.end.y)

	if squash.x > 1.0:
		var room = minf(foot.x - col_x(), col_x() + T.COLUMN_W - foot.x)
		squash.x = minf(squash.x, maxf(1.0, room / (r.size.x * 0.5 + AD_RIM)))
	_dst(foot * (Vector2.ONE - squash), 0.0, squash)

	var strip = ad.get("form", "pop") == "strip"
	_draw_ad_board(r, ad.pic, a, strip, ad_band(ad).position.y - 2.0)
	if ad.skip:
		var b = skip_rect(ad)
		var ready = ad.age >= T.AD_SKIP_AFTER
		_draw_glass(b, a * (1.0 if ready else 0.7), 0.5 if ready else 0.16)
		if ready:
			var c = Vector2(b.end.x - 30.0, b.get_center().y)
			draw_colored_polygon(PackedVector2Array([c + Vector2(9.0, 0.0), c + Vector2(-7.0, -10.0), c + Vector2(-7.0, 10.0)]), Color(1.0, 1.0, 1.0, a))
	else:

		if strip: _draw_flat(ad_cap(ad), Color(INK, 0.08 * a), 19.0)
		else: _draw_glass(ad_cap(ad), a)
		var ink = ad_cap_ink(ad)

		var lane = ad_arrow_lane(ad)
		var now = Time.get_ticks_msec() / 1000.0
		for i in range(3):
			var phase = fposmod(now * 1.6 + i / 3.0, 1.0)
			var c = Vector2(lane.position.x + 7.0 + phase * (lane.size.x - 13.0), lane.get_center().y)
			var fade = sin(phase * PI)
			draw_polyline(PackedVector2Array([c + Vector2(-5.0, -8.0), c + Vector2(4.0, 0.0), c + Vector2(-5.0, 8.0)]), Color(ink, ink.a * fade * a), 3.0, true)

	if pc:
		var xb = ad_x_rect(ad)
		_draw_glass(xb, a, 0.5)
		var xc = xb.get_center()
		var arm = xb.size.x * 0.2
		for s in [1.0, -1.0]:
			draw_line(xc + Vector2( - arm, - arm * s), xc + Vector2(arm, arm * s), Color(1.0, 1.0, 1.0, a), 5.0, true)
	for d in words:
		if d.has("ad") and is_same(d.ad, ad): _draw_text(d, foot, squash)
	_dst(Vector2.ZERO)


func ad_pick() -> String:
	var pic: String = T.AD_PICS.keys()[rng.randi() % T.AD_PICS.size()]
	if fx_rng.randf() < T.AD_TIP_SHARE: pic = "tip%d" % (fx_rng.randi() % ad_tips().size())
	return pic


func ad_plain(pic: String) -> String:
	if not ad_is_tip(pic): return pic
	return T.AD_PICS.keys()[ad_tip_index(pic) % T.AD_PICS.size()]

static func ad_is_tip(pic: String) -> bool:
	return pic.begins_with("tip")

static func ad_tip_index(pic: String) -> int:
	return int(pic.substr(3))


func ad_tip(pic: String) -> Array:
	var tips = ad_tips()
	return tips[ad_tip_index(pic) % tips.size()]


func ad_tip_lup(pic: String) -> String:
	var tip = ad_tip(pic)
	if tip.size() > 2: return tip[2]
	return T.CLING_LUPS[ad_tip_index(pic) % T.CLING_LUPS.size()]


func ad_ratio(pic: String) -> float:
	if ad_is_tip(pic): return 1.0
	var texture: Texture2D = art[pic]
	return float(texture.get_height()) / texture.get_width()


func ad_tips() -> Array:
	return [
		[L("환생은 Lv %d 부터") % T.REBIRTH_LV, L("환생 포인트로 영구 강화!")], 
		[L("환생 포인트 하나마다"), L("모든 고구마 +%s%%") % _tenths_text(roundi(T.SEED_BONUS * 1000.0))], 
		[L("업적 별 하나마다"), L("모든 고구마 +%s%%") % _tenths_text(roundi(T.TROPHY_BONUS * 1000.0))], 
		[L("행운이 높을수록"), L("피버 · 대박이 자주!")], 
		[L("키우기 피버는"), L("고구마 ×%s 부터!") % _tenths_text(roundi(T.HUB_FEVER_TIMES[0] * 10.0))], 
		[L("땅굴 루뺘는"), L("직접 눌러 잡아요"), "lupa_burrower"], 
		[L("부딪혀도 광고 보면"), L("판마다 %d번 이어하기") % dig_revives()], 
		[L("먹어라는 빨리 깰수록"), L("시간 덤 점수!")], 
		[L("먹어라 빠른 시작"), L("%d단계 뒤부터 (환생 상점)") % T.CLING_QUICK_AT], 
		[L("광고를 밀어 넘기면"), L("별사탕을 받아요")], 
		[L("환생 상점 이어하기 +1"), L("판마다 %d번까지!") % (T.DIG_REVIVES + seed_most("revive"))], 
	]




func ad_words(r: Rect2, pic: String, a: float, low: float, under_x: bool = false) -> Array:
	var out = []
	if ad_is_tip(pic):
		var lines = ad_tip(pic)
		var lh = ad_tip_line_h(r)
		for i in range(2):
			var at = Rect2(r.position.x + 8.0, low - (2 - i) * lh - (1 - i) * 4.0, r.size.x - 16.0, lh)
			var size = fit_size(ad_font, lines[i], int(lh * 0.78), at.size.x - lh * 0.4, 0.4)
			out.append({"rect": at, "text": lines[i], "font": ad_font, "size": size, "color": INK if i == 0 else LOGO_PINK, "align": CENTER, 
				"outline": maxi(4, int(size * 0.24)), "edge": PAPER, "wave": i * 7, "alpha": a})
		var chip = ad_tip_chip(r)
		out.append({"rect": chip.grow_individual(-2.0, 0.0, -2.0, 0.0), "text": L("꿀팁"), "font": BODY, "size": 20, "color": Color(1.0, 1.0, 1.0, a), "align": CENTER})
		return out
	var text: String = Lang.shown(T.AD_PICS[pic].get("wave", ""))
	if text == "": return out

	var lh = clampf(r.size.x * 0.15, 30.0, 64.0)
	var wide = r.size.x - 16.0 - lh * 0.4
	var lines = [text]
	if fit_size(ad_font, text, int(lh * 0.8), wide, 0.3) < AD_WAVE_LEAST: lines = _halves(text)
	var sizes = lines.map( func(l): return fit_size(ad_font, l, int(lh * 0.8), wide, 0.3))
	if sizes.min() < AD_WAVE_LEAST: return out

	var first = ad_tag_rect(r).end.y + clampf(r.size.y * 0.02, 2.0, 12.0) if T.AD_PICS[pic].get("top", false) else low - lines.size() * lh
	if under_x and T.AD_PICS[pic].get("top", false): first = maxf(first, r.position.y + 8.0 + T.PC_AD_X + 4.0)
	for i in range(lines.size()):
		var at = Rect2(r.position.x + 8.0, first + i * lh, r.size.x - 16.0, lh)
		out.append({"rect": at, "text": lines[i], "font": ad_font, "size": sizes.min(), "color": LOGO_PINK, "align": CENTER, "outline": maxi(4, int(sizes.min() * 0.26)), 
			"edge": PAPER, "wave": i * 5, "alpha": a})
	return out


const AD_WAVE_LEAST: = 18


static func _halves(text: String) -> Array:
	var best = -1
	for i in range(text.length()):
		if text[i] == " " and (best < 0 or absi(i - text.length() / 2) < absi(best - text.length() / 2)): best = i
	if best < 0: return [text]
	return [text.substr(0, best), text.substr(best + 1)]


static func ad_tip_line_h(r: Rect2) -> float:
	return clampf(r.size.x * 0.13, 24.0, 54.0)

static func ad_tip_chip(r: Rect2) -> Rect2:
	return Rect2(r.position.x + 82.0, r.position.y + 10.0, 66.0, 32.0)


func _draw_ad_board(r: Rect2, pic: String, a: float, thumb: bool = false, low: float = -1.0) -> void :
	if not ad_is_tip(pic):
		_draw_ad_card(r, art[pic], a, thumb)
		return
	_draw_tip_card(r, pic, a, thumb, low if low >= 0.0 else r.end.y - 8.0)




func _draw_tip_card(r: Rect2, pic: String, a: float, thumb: bool, low: float) -> void :
	var card: StyleBoxFlat = boxes.ad_card
	card.bg_color = Color(AD_PAPER, a)
	card.shadow_color = Color(INK, AD_SHADE * a)
	draw_style_box(card, r.grow(AD_RIM))
	var at = Rect2(r.position, Vector2(r.size.y, r.size.y)) if thumb else r
	_draw_warm(at, AD_ROUND - AD_RIM - 2.0, a)
	var tex = tower_tex(ad_tip_lup(pic))
	var room = at.grow(-14.0) if thumb else Rect2(r.position.x + 14.0, r.position.y + 48.0, r.size.x - 28.0, low - 2.0 * ad_tip_line_h(r) - 10.0 - (r.position.y + 48.0))
	if ad_tip(pic).size() > 2: _draw_tip_burrow(room, tex, a)
	else:
		var k = minf(room.size.x / tex.get_width(), room.size.y / tex.get_height())
		var size = tex.get_size() * k
		var now = Time.get_ticks_msec() / 1000.0
		var foot = Vector2(room.get_center().x, room.end.y - absf(sin(now * 3.0)) * minf(10.0, room.size.y * 0.06))
		draw_texture_rect(tex, Rect2(foot.x - size.x * 0.5, foot.y - size.y, size.x, size.y), false, Color(1.0, 1.0, 1.0, a))
	_draw_glass(ad_tag_rect(r), a)
	if not thumb:
		var chip: StyleBoxFlat = boxes.ad_glass
		chip.bg_color = Color(LOGO_PINK, 0.92 * a)
		chip.border_color = Color(1.0, 1.0, 1.0, 0.3 * a)
		draw_style_box(chip, ad_tip_chip(r))




const AD_BURROW_LOOP: = 3.4
var ad_burrow_at: = -1.0

func _draw_tip_burrow(room: Rect2, tex: Texture2D, a: float) -> void :
	var now = Time.get_ticks_msec() / 1000.0
	var t = ad_burrow_at if ad_burrow_at >= 0.0 else fposmod(now, AD_BURROW_LOOP)

	var fit = minf(room.size.x / tex.get_width(), room.size.y / (tex.get_height() + tex.get_width() * 0.2))
	var full = tex.get_size() * fit
	var ground = room.end.y - full.x * 0.2
	var x = room.get_center().x
	var tell = clampf(t / 0.9, 0.0, 1.0)
	var rise = clampf((t - 0.9) / 0.6, 0.0, 1.0)
	var gone = clampf((t - 2.35) / 0.35, 0.0, 1.0)
	var white = Color(1.0, 1.0, 1.0, a)
	if rise > 0.0 and gone < 1.0:
		var up = ease(rise, 0.6)
		var size = full * lerpf(T.DIG_SINK, 1.0, up)
		var shiver = sin(now * 34.0) * 3.0 * (1.0 - up)
		if gone > 0.0:

			var s = size * lerpf(1.25, 0.0, gone * gone)
			var c = Vector2(x, ground - size.y * 0.5 - 40.0 * gone)
			draw_texture_rect(tex, Rect2(c - s * 0.5, s), false, Color(1.0, 1.0, 1.0, a * (1.0 - gone)))
		else:

			var hop = absf(sin(now * 9.0)) * 4.0 * clampf((t - 1.5) / 0.2, 0.0, 1.0)
			var seen = lerpf(0.35, 1.0, up)
			var body = Rect2(x - size.x * 0.5 + shiver, ground - size.y * seen - hop, size.x, size.y * seen)
			draw_texture_rect_region(tex, body, Rect2(Vector2.ZERO, Vector2(tex.get_width(), tex.get_height() * seen)), white)

	var mound = full.x * lerpf(0.4, 0.8, tell)
	var base = Vector2(x + sin(now * 40.0) * 2.5 * (1.0 - rise), ground + 4.0)
	for part in [[-0.21, 3.0, 0.15], [0.0, -3.0, 0.21], [0.21, 3.0, 0.15]]:
		draw_circle(base + Vector2(mound * part[0], part[1]), mound * part[2], Color(SOIL.lightened(0.08), a))
	draw_arc(base + Vector2(0.0, -3.0), mound * 0.21, PI * 1.1, PI * 1.9, 16, Color(SOIL_EDGE, a), 3.0, true)

	if rise < 0.3:
		var beat = 0.5 + 0.5 * sin(now * 22.0)
		var mr = full.x * 0.1 + 3.0 * beat
		var p = Vector2(x, ground - full.y * 0.42 - absf(sin(now * 9.0)) * 8.0)
		var fade = a * (1.0 - rise / 0.3)
		draw_circle(p, mr + 4.0, Color(PAPER, 0.95 * fade))
		draw_circle(p, mr, Color(WARN, (0.75 + 0.25 * beat) * fade))
		_draw_centered(JUA, p + Vector2(0.0, -2.0), "!", int(mr * 1.45), Color(PAPER, fade), 5, Color(INK, 0.5 * fade))

	var press = (t - 2.25) / 0.45
	if press > 0.0 and press < 1.0:
		var at = Vector2(x, ground - full.y * 0.5)
		for n in range(2):
			var q = clampf(press * 1.3 - n * 0.3, 0.0, 1.0)
			if q > 0.0: draw_arc(at, full.x * (0.12 + 0.4 * q), 0.0, TAU, 40, Color(LOGO_PINK, a * (1.0 - q)), 6.0 * (1.0 - q) + 2.0, true)




func _draw_ad_card(r: Rect2, pic: Texture2D, a: float, thumb: bool = false) -> void :
	var card: StyleBoxFlat = boxes.ad_card
	card.bg_color = Color(AD_PAPER, a)
	card.shadow_color = Color(INK, AD_SHADE * a)
	draw_style_box(card, r.grow(AD_RIM))
	var at = r
	var part = Rect2(0.0, 0.0, 1.0, 1.0)
	if thumb:
		at = Rect2(r.position, Vector2(r.size.y, r.size.y))
		var size = pic.get_size()
		var side = minf(size.x, size.y)
		part = Rect2((size - Vector2(side, side)) * 0.5 / size, Vector2(side, side) / size)
	_draw_pic_round(pic, at, AD_ROUND - AD_RIM - 2.0, Color(1.0, 1.0, 1.0, a), part)
	var rim: StyleBoxFlat = boxes.ad_rim
	rim.border_color = Color(AD_PAPER, a)
	draw_style_box(rim, at.grow(AD_RIM))
	_draw_glass(ad_tag_rect(r), a)


func _draw_glass(r: Rect2, a: float, edge: float = 0.16) -> void :
	var box: StyleBoxFlat = boxes.ad_glass
	box.bg_color = Color(AD_GLASS, AD_GLASS_A * a)
	box.border_color = Color(1.0, 1.0, 1.0, edge * a)
	draw_style_box(box, r)


func ad_artist_button(seen: Dictionary) -> Dictionary:
	return {"id": "ad_artist", "rect": ad_artist_rect(ad_view_rect(seen.pic)), "frame": "button", "alpha": clampf(float(seen.age) / 0.25, 0.0, 1.0)}


func ad_tag_rect(r: Rect2) -> Rect2:
	return Rect2(r.position.x + 10.0, r.position.y + 10.0, 66.0, 32.0)



func _draw_notice_card(r: Rect2, a: float, handle: bool = true) -> void :
	_draw_notice_paper(r, a)
	var icon = notice_icon_rect(r)
	_draw_warm(icon, 17.0, a)
	draw_texture_rect(art.lupa_basic, icon.grow(-6.0), false, Color(1.0, 1.0, 1.0, a))
	if handle: _draw_flat(notice_handle_rect(r), Color(INK, 0.2 * a), 3.0)



func _draw_notice_paper(r: Rect2, a: float, solid: bool = false) -> void :
	var card: StyleBoxFlat = boxes.notice_card
	card.bg_color = Color(AD_PAPER, (1.0 if solid else 0.97) * a)
	card.shadow_color = Color(INK, AD_SHADE * a)
	draw_style_box(card, r)



func _draw_warm(r: Rect2, radius: float, a: float) -> void :
	_draw_flat(r, Color(NOTICE_ICON[1], a), radius)
	var glow = r.grow(-1.5)
	var pts = PackedVector2Array()
	var tints = PackedColorArray()
	var rad = radius - 1.5

	var steps = maxi(6, int(ceil(rad * 0.35)))
	var corners = [[glow.end - Vector2(rad, rad), 0.0], [Vector2(glow.position.x + rad, glow.end.y - rad), PI * 0.5], [glow.position + Vector2(rad, rad), PI], 
		[Vector2(glow.end.x - rad, glow.position.y + rad), PI * 1.5]]
	for c in corners:
		for k in range(steps + 1):
			var p: Vector2 = c[0] + Vector2.from_angle(c[1] + PI * 0.5 * k / steps) * rad
			pts.append(p)
			tints.append(Color(NOTICE_ICON[0].lerp(NOTICE_ICON[1], (p.y - glow.position.y) / glow.size.y), a))
	draw_polygon(pts, tints)


const NOTICE_ICON = [Color("ffe7a0"), Color("fbcf63")]
const NOTICE_BAR = Color("eebc4a")


func notice_icon_rect(r: Rect2) -> Rect2:
	return Rect2(r.position + Vector2(22.0, 24.0), Vector2(66.0, 66.0))

func notice_bar(r: Rect2) -> Rect2:
	return Rect2(r.position.x + 104.0, r.position.y + 136.0, r.size.x - 128.0, 6.0)


func notice_handle_rect(r: Rect2) -> Rect2:
	return Rect2(r.get_center().x - 34.0, r.end.y - 11.0, 68.0, 6.0)


func notice_texts(r: Rect2, line: int, a: float, more: Dictionary) -> Array:
	var n = T.NOTICES[line]
	var left = r.position.x + 104.0
	var out = [{"rect": Rect2(left, r.position.y + 16.0, r.end.x - left - 110.0, 28.0), "text": L(n[0]), "font": BODY, "size": 20, "color": Color(INK, 0.6 * a), "align": LEFT}, 
		{"rect": Rect2(r.end.x - 104.0, r.position.y + 16.0, 80.0, 28.0), "text": L("지금"), "font": BODY, "size": 20, "color": Color(INK, 0.6 * a), "align": RIGHT}, 
		{"rect": Rect2(left, r.position.y + 48.0, r.end.x - left - 24.0, 40.0), "text": L(n[1]), "font": JUA, "size": 30, "color": Color(INK, a), "align": LEFT}, 
		{"rect": Rect2(left, r.position.y + 90.0, r.end.x - left - 24.0, 34.0), "text": L(n[2]), "font": BODY, "size": 25, "color": Color(INK, 0.85 * a), "align": LEFT}]
	for d in out: d.merge(more)
	return out


func _draw_pest(q: Dictionary, words: Array) -> void :
	if q.age < 0.0: return
	var a = pest_alpha(q)
	var r = pest_rect(q)
	if q.kind == "notice": _draw_notice_card(r, a)
	elif q.kind == "roro":

		var g = clampf(q.gone / T.RORO_ROLL, 0.0, 1.0) if q.gone >= 0.0 else 0.0
		var angle = sin(q.age * 38.0) * 0.05 * q.shake + q.dir.x * g * PI + q.side * roro_out(q) * PI
		_dst(r.get_center(), angle)
		draw_texture_rect(art.roro, Rect2( - q.w * 0.5, - q.h * 0.5, q.w, q.h), false, Color(1.0, 1.0, 1.0, a))
		_dst(Vector2.ZERO)
	elif q.kind == "update":


		_draw_notice_paper(r, a, true)
		if q.state == "ask":
			_draw_flat(update_later_rect(q), Color(INK, 0.08 * a), UPDATE_ROUND)
			_draw_warm(update_go_rect(q), UPDATE_ROUND, a)
		else:
			var bar = update_bar(r)
			_draw_flat(bar, Color(INK, 0.1 * a), bar.size.y * 0.5)
			var k = clampf(q.busy / T.UPDATE_TIME, 0.0, 1.0)
			if k > 0.02: _draw_flat(Rect2(bar.position, Vector2(bar.size.x * k, bar.size.y)), Color(NOTICE_BAR, a), bar.size.y * 0.5)
	elif q.kind == "head":


		var land = clampf(q.age / 0.22, 0.0, 1.0)
		var g = clampf(q.gone / T.AD_GONE, 0.0, 1.0) if q.gone >= 0.0 else 0.0
		var held = head_held(q)
		var grow = (1.0 + 0.25 * sin(land * PI)) * (1.0 - g) * (1.08 if held else 1.0)
		if grow <= 0.01: return
		var c = r.get_center() + (Vector2.ZERO if held or q.snap else Vector2(0.0, sin(q.age * 2.2 + q.bob) * 5.0))
		var rad: float = q.w * 0.5 * grow
		draw_circle(c + Vector2(0.0, 7.0 * grow), rad, Color(INK, 0.25 * a))
		draw_circle(c, rad, Color(Color("fde7ef"), a))
		var face: Texture2D = art[q.face]
		var aspect = float(face.get_width()) / face.get_height()
		var ring = PackedVector2Array()
		var uvs = PackedVector2Array()
		for i in range(40):
			var dir = Vector2.from_angle(TAU * i / 40.0)
			ring.append(c + dir * (rad - 3.0))
			uvs.append(Vector2(0.5 + dir.x * 0.4, 0.45 + dir.y * 0.4 * aspect))
		draw_colored_polygon(ring, Color(1.0, 1.0, 1.0, a), uvs, face)
		draw_arc(c, rad, 0.0, TAU, 48, Color(1.0, 1.0, 1.0, a), 6.0 * grow, true)
		var badge = c + Vector2(rad, - rad) * 0.72
		draw_circle(badge, 21.0 * grow, Color(Color("f0443a"), a))
		draw_arc(badge, 21.0 * grow, 0.0, TAU, 24, Color(1.0, 1.0, 1.0, a), 3.0, true)
		_draw_centered(BODY, badge, str(q.badge), int(24 * grow), Color(1.0, 1.0, 1.0, a), 0, Color(0.0, 0.0, 0.0, 0.0))
		return
	elif q.kind == "sticker":

		var land = clampf(q.age / 0.12, 0.0, 1.0)
		var pop = 1.0 + 0.4 * (1.0 - land) * (1.0 - land)
		var lift = clampf(q.peel.length() / T.STICKER_PEEL, 0.0, 1.0)
		var hw: float = q.w * 0.5
		var hh: float = q.h * 0.5
		var cut = 36.0
		var body = PackedVector2Array([Vector2( - hw, - hh), Vector2(hw, - hh), Vector2(hw, hh - cut), Vector2(hw - cut, hh), Vector2( - hw, hh)])
		var shadow = PackedVector2Array()
		for v in body: shadow.append(v + Vector2(6.0, 8.0) * (1.0 + lift * 2.0))
		_dst(r.get_center(), sticker_angle(q), Vector2(pop, pop) * (1.0 + lift * 0.06))
		draw_colored_polygon(shadow, Color(INK, (0.22 - lift * 0.08) * a))
		draw_colored_polygon(body, Color(Color("f9d98c"), a))
		var edge = body.duplicate()
		edge.append(body[0])
		draw_polyline(edge, Color(STICKER_INK, a), 4.0, true)
		var fold = PackedVector2Array([Vector2(hw, hh - cut), Vector2(hw - cut, hh), Vector2(hw - cut, hh - cut)])
		draw_colored_polygon(fold, Color(Color("fff3cf"), a))
		fold.append(fold[0])
		draw_polyline(fold, Color(STICKER_INK, a), 3.0, true)
		for d in words:
			if not d.has("pest") or not is_same(d.pest, q): continue
			var font: Font = d.font
			var wide = font.get_string_size(d.text, LEFT, -1, d.size).x
			var at = Vector2( - wide * 0.5, (font.get_ascent(d.size) - font.get_descent(d.size)) * 0.5)
			draw_string(font, at, d.text, LEFT, -1, d.size, d.color)
			Lang.draw_potatoes(self, font, at, d.text, d.size, d.color.a)
		_dst(Vector2.ZERO)
		return
	for d in words:
		if d.has("pest") and is_same(d.pest, q): _draw_text(d)


func _draw_bin() -> void :
	var c = bin_spot() + Vector2(0.0, 40.0 * (1.0 - bin_k))
	var near = pests.any( func(q): return q.kind == "head" and q.snap and q.gone < 0.0)
	var rad = T.HEAD_BIN_R * (1.25 if near else 1.0)
	draw_circle(c, rad, Color(INK, 0.55 * bin_k))
	draw_arc(c, rad, 0.0, TAU, 48, Color(1.0, 1.0, 1.0, 0.9 * bin_k), 4.0, true)
	var arm = rad * 0.38
	for s in [1.0, -1.0]: draw_line(c + Vector2( - arm, - arm * s), c + Vector2(arm, arm * s), Color(1.0, 1.0, 1.0, bin_k), 7.0, true)


func _draw_flat(r: Rect2, color: Color, radius: float, shade: Color = Color(0.0, 0.0, 0.0, 0.0)) -> void :
	var box = StyleBoxFlat.new()
	box.bg_color = color
	box.set_corner_radius_all(int(radius))
	if shade.a > 0.0:
		box.shadow_color = shade
		box.shadow_size = 10
		box.shadow_offset = Vector2(0.0, 6.0)
	draw_style_box(box, r)


func _draw_banner() -> void :

	if banner.get("shout", false): return
	var a = banner_alpha()
	var b = banner_rect()
	boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, a)
	draw_style_box(boxes.popup, b)
	boxes.popup.modulate_color = Color.WHITE
	var rows = banner.get("rows", [])
	for i in range(rows.size()):
		var texture: Texture2D = art[T.KINDS[rows[i]].art[0]]
		var box = 76.0
		var k = box / maxf(texture.get_width(), texture.get_height())
		var at = Vector2(b.position.x + 34.0 + box * 0.5, b.position.y + 110.0 + i * 86.0)
		var half = Vector2(texture.get_width(), texture.get_height()) * k * 0.5
		draw_texture_rect(texture, Rect2(at - half, half * 2.0), false, Color(1.0, 1.0, 1.0, a))


func _draw_ward(l: Dictionary) -> void :
	var p = spot(l)
	var r: float = T.KINDS.ward.ward
	var pulse = 0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * 3.0)
	draw_circle(p, r, Color(WARD, 0.1 + 0.05 * pulse))
	draw_arc(p, r, 0.0, TAU, 64, Color(WARD, 0.55 + 0.25 * pulse), 4.0, true)



func sky_at() -> float:
	if sky_force >= 0.0: return sky_force

	if title: return title_dark
	if endless: return minf(NIGHT_SKY, NIGHT_SKY - 1.0 + clampf((clock - endless_from) / SKY_BLEND, 0.0, 1.0))
	var w = wave()
	var step = (NIGHT_SKY - 1.0) / maxf(1.0, T.WAVES - 1.0)
	return clampf((w - 1.0 + clampf((clock - w * T.WAVE_LEN) / SKY_BLEND, 0.0, 1.0)) * step, 0.0, NIGHT_SKY - 1.0)



func sky_pair() -> Array:
	if endless and not title and sky_force < 0.0:
		var since = clock - endless_from
		if since < T.SKY_FIRST: return [NIGHT_SKY - 1, NIGHT_SKY, clampf(since / SKY_BLEND, 0.0, 1.0)]
		var turn = int(floor((since - T.SKY_FIRST) / T.SKY_EVERY))
		var into = since - T.SKY_FIRST - turn * T.SKY_EVERY
		var n = ENDLESS_SKIES.size()
		return [ENDLESS_SKIES[turn % n], ENDLESS_SKIES[(turn + 1) % n], clampf(into / SKY_BLEND, 0.0, 1.0)]
	var last = (TITLE_SKIES if title else SKIES).size() - 1
	var at = clampf(sky_at(), 0.0, last)
	return [int(floor(at)), mini(int(floor(at)) + 1, last), at - floor(at)]


func sky_colors() -> Array:
	var table = TITLE_SKIES if title else SKIES
	var p = sky_pair()
	var a = table[p[0]]
	var b = table[p[1]]
	var out = [a[0].lerp(b[0], p[2]), a[1].lerp(b[1], p[2])]
	if title and hub_mix > 0.0:
		var q = hub_sky_pair()
		var c = HUB_SKIES[q[0]]
		var d = HUB_SKIES[q[1]]
		out = [out[0].lerp(c[0].lerp(d[0], q[2]), hub_mix), out[1].lerp(c[1].lerp(d[1], q[2]), hub_mix)]
	return out


func sky_night() -> float:
	if title:
		var q = hub_sky_pair()
		return lerpf(title_night(), lerpf(HUB_NIGHT[q[0]], HUB_NIGHT[q[1]], q[2]), hub_mix)
	var p = sky_pair()
	return lerpf(SKY_NIGHT[p[0]], SKY_NIGHT[p[1]], p[2])





const HUB_SKIES = [[Color("acd9ee"), Color("f7f5e6")], [Color("a3c7e3"), Color("fbe8c8")], [Color("e3b39c"), Color("fbe3c0")], 
	[Color("8c88b6"), Color("ecc1aa")], [Color("3b4780"), Color("6e6fa3")], [Color("1b2550"), Color("43477e")], [Color("34406f"), Color("c99aae")], 
	[Color("8fb0d8"), Color("fbc99a")]]
const HUB_MOODS = [[0.0, 0.0], [0.25, 0.0], [0.85, 0.05], [0.5, 0.45], [0.05, 0.85], [0.0, 1.0], [0.4, 0.55], [0.75, 0.08]]
const HUB_NIGHT = [0.0, 0.0, 0.0, 0.33, 1.0, 1.0, 0.5, 0.0]
const HUB_MIX_TIME: = 0.6
var hub_mix: = 1.0


func hub_sky_pos() -> float:
	var from = start_lv()
	var life = clampf(float(lv - from) / maxf(1.0, float(T.REBIRTH_LV - from)), 0.0, 1.0)
	return float(rebirths) + life


func hub_sky_pair() -> Array:
	var n = HUB_SKIES.size()
	var at = hub_sky_pos()
	var k = int(floor(at))
	return [posmod(k, n), posmod(k + 1, n), at - floor(at)]


func hub_mix_goal() -> float:
	return 0.0 if games_open or jar != null or tower != null or dig != null or cling != null else 1.0


func title_dark_goal() -> float:

	if tower != null:
		var f = tower_look_floors() if not tower_look.is_empty() else tower.best
		return clampf(float(f) / T.TOWER_NIGHT, 0.0, 1.0) * (TITLE_SKIES.size() - 1.0)

	if jar != null or dig != null or cling != null or gazua != null or (games_open and game_page != 0): return 0.0
	return maxf(0.0, float(spicy_pick)) / maxi(1, T.SPICY.size()) * (TITLE_SKIES.size() - 1.0)


func title_night() -> float:
	return clampf((title_dark - 2.5) / 1.5, 0.0, 1.0) if title else 0.0


func sky_mood() -> Array:
	var table = TITLE_MOODS if title else SKY_MOODS
	var p = sky_pair()
	var a = table[p[0]]
	var b = table[p[1]]
	var out = [lerpf(a[0], b[0], p[2]), lerpf(a[1], b[1], p[2])]
	if title and hub_mix > 0.0:
		var q = hub_sky_pair()
		var c = HUB_MOODS[q[0]]
		var d = HUB_MOODS[q[1]]
		out = [lerpf(out[0], lerpf(c[0], d[0], q[2]), hub_mix), lerpf(out[1], lerpf(c[1], d[1], q[2]), hub_mix)]
	return out


func field_tint(base: Color) -> Color:
	var mood = sky_mood()
	return base.lerp(base * Color(1.12, 0.86, 0.7), mood[0] * 0.7).lerp(base * Color(0.42, 0.47, 0.68), mood[1] * 0.85)


func _draw_meteors(gy: float, amount: float, now: float, cv: CanvasItem = null) -> void :
	if cv == null: cv = self
	if amount <= 0.0: return
	var dir = Vector2(-0.86, 0.5)
	var side = Vector2( - dir.y, dir.x) * 2.5

	var tails = PackedVector2Array()
	var tail_colors = PackedColorArray()
	var heads = []
	for i in range(4):
		var every = 2.3 + i * 0.9
		var t = now + i * 1.37
		var turn = floor(t / every)
		var age = fposmod(t, every)
		if age > METEOR_LIFE or _hash(turn * 7.1 + i) > amount: continue
		var k = age / METEOR_LIFE
		var start = Vector2(col_x() + 200.0 + _hash(turn * 3.3 + i * 11.0) * 480.0, 40.0 + _hash(turn * 5.7 + i * 3.0) * gy * 0.32)
		var head = start + dir * 640.0 * age
		var fade = sin(k * PI)
		var tail = 160.0 * minf(1.0, k * 3.0)
		var glow = Color(1.0, 0.97, 0.88, 0.8 * fade)
		tails.append_array([head + side, head - side, head - dir * tail])
		tail_colors.append_array([glow, glow, Color(glow, 0.0)])
		heads.append([head, fade])
	if tails.is_empty(): return
	var order = PackedInt32Array()
	for i in range(tails.size()): order.append(i)
	RenderingServer.canvas_item_add_triangle_array(cv.get_canvas_item(), order, tails, tail_colors)
	for h in heads: cv.draw_texture_rect(art.sky_twinkle, Rect2(h[0] - Vector2(12.0, 12.0), Vector2(24.0, 24.0)), false, Color(1.0, 0.98, 0.9, h[1]))

const METEOR_LIFE: = 0.85




func _draw_sky(size: Vector2, gy: float, bare: = false, cv: CanvasItem = null) -> void :

	if cv == null: cv = self
	var at = sky_at()
	var top: Color = sky_colors()[0]
	var low: Color = sky_colors()[1]
	var mood = sky_mood()
	var warm: float = mood[0]
	var dark: float = mood[1]
	var now = Time.get_ticks_msec() / 1000.0

	var mid = top.lerp(low, 0.62)
	var mid_y = gy * 0.55

	RenderingServer.canvas_item_add_triangle_array(cv.get_canvas_item(), PackedInt32Array([0, 1, 2, 0, 2, 3, 3, 2, 4, 3, 4, 5, 5, 4, 6, 5, 6, 7]), 
		PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0.0), Vector2(size.x, mid_y), Vector2(0.0, mid_y), Vector2(size.x, gy), Vector2(0.0, gy), Vector2(size.x, gy + 40.0), Vector2(0.0, gy + 40.0)]), 
		PackedColorArray([top, top, mid, mid, low, low, low, low]))

	var gild = hub_fever_glow() if title else 0.0
	if gild > 0.0:
		var hi = Color(Color("ffd977"), 0.42 * gild)
		var lo = Color(Color("ffb347"), 0.16 * gild)
		cv.draw_polygon(PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0.0), Vector2(size.x, gy + 40.0), Vector2(0.0, gy + 40.0)]), PackedColorArray([hi, hi, lo, lo]))

	var sun = 1.0 - dark
	if sun > 0.01:
		var glow_at = Vector2(col_x() + T.COLUMN_W - 60.0, 40.0)
		cv.draw_texture_rect(art.sky_glow, Rect2(glow_at - Vector2(460.0, 460.0), Vector2(920.0, 920.0)), false, 
			Color(1.0, 0.98, 0.88).lerp(Color(1.0, 0.8, 0.6), warm) * Color(1, 1, 1, 0.5 * sun))

	var night = sky_night()
	if night > 0.0:

		for pass_n in range(2):
			for i in range(56):
				if (i % 9 == 4) != (pass_n == 1): continue
				var spot_at = Vector2(fposmod(i * 197.3 + 31.0, size.x), fposmod(i * 131.7 + 57.0, gy * 0.78))
				var glow = (0.4 + 0.6 * absf(sin(now * (0.5 + fposmod(i * 0.37, 1.1)) + i))) * night
				if i % 9 == 4:
					var half = 9.0 + fposmod(i * 3.7, 5.0)
					cv.draw_texture_rect(art.sky_twinkle, Rect2(spot_at - Vector2(half, half), Vector2(half, half) * 2.0), false, Color(1.0, 0.97, 0.88, glow))
				else:
					LaunchLook.dot(cv, spot_at, 1.1 + fposmod(i * 1.37, 1.5), Color(1.0, 0.97, 0.9, glow * 0.85))
		var moon = Vector2(col_x() + T.COLUMN_W - 120.0, 230.0 + (title_shift() if title else 0.0))
		cv.draw_texture_rect(art.sky_glow, Rect2(moon - Vector2(150.0, 150.0), Vector2(300.0, 300.0)), false, Color(1.0, 0.95, 0.8, 0.3 * night))
		cv.draw_texture_rect(art.sky_moon, Rect2(moon - Vector2(58.0, 58.0), Vector2(116.0, 116.0)), false, Color(1.0, 0.96, 0.84, 0.95 * night))
	if title: _draw_meteors(gy, lerpf(clampf((at - 2.5) / 2.5, 0.0, 1.0), night * 0.6, hub_mix), now, cv)
	if bare: return

	var body = Color.WHITE.lerp(Color(1.0, 0.94, 0.88), warm).lerp(Color(0.72, 0.76, 0.92), dark)
	var shade = Color(0.8, 0.85, 0.93).lerp(Color(0.98, 0.68, 0.52), warm).lerp(Color(0.32, 0.36, 0.56), dark)
	var fade = lerpf(1.0, 0.4, dark)

	var clouds = [[0.45, gy - 250.0, 0.36, 2.0, 2, 0.45], [0.05, gy - 205.0, 0.46, 2.8, 1, 0.5], [0.72, gy - 175.0, 0.4, 2.4, 0, 0.5], 
		[0.12, 150.0, 0.95, 7.0, 0, 0.8], [0.62, 330.0, 0.75, 10.0, 1, 0.75], [0.88, 520.0, 0.8, 5.5, 2, 0.7]]
	for c in clouds:
		var tex: Texture2D = art["sky_cloud_%d" % c[4]]
		var w = tex.get_width() * c[2]
		var h = tex.get_height() * c[2]
		var x = fposmod(c[0] * (size.x + w) + now * c[3], size.x + w) - w
		var r = Rect2(x, c[1] - h * CLOUD_BASE, w, h)
		cv.draw_texture_rect(tex, r, false, Color(body, c[5] * fade))
		cv.draw_texture_rect(art["sky_shade_%d" % c[4]], r, false, Color(shade, 0.75 * c[5] * fade))

	var hill = low.lerp(top, 0.3).lerp(Color("88a894"), 0.36 * (1.0 - dark)).lerp(low.darkened(0.15), dark * 0.5)
	var hx = fposmod(col_x() * 0.5, 1024.0) - 1024.0
	while hx < size.x:
		cv.draw_texture_rect(art.sky_hill, Rect2(hx, gy - 150.0, 1024.0, 180.0), false, hill)
		hx += 1024.0

	var haze = low.lerp(Color.WHITE, 0.35 * (1.0 - dark)).lerp(low.lightened(0.12), dark)

	var haze_a = lerpf(0.6, 0.2, dark)
	cv.draw_polygon(PackedVector2Array([Vector2(0.0, gy - 280.0), Vector2(size.x, gy - 280.0), Vector2(size.x, gy + 40.0), Vector2(0.0, gy + 40.0)]), 
		PackedColorArray([Color(haze, 0.0), Color(haze, 0.0), Color(haze, haze_a), Color(haze, haze_a)]))

	var gx = 0.0
	while gx < size.x:
		var gyy = 0.0
		while gyy < gy:
			cv.draw_texture_rect(art.sky_grain, Rect2(gx, gyy, 256.0, 256.0), false, Color(1.0, 1.0, 1.0, 0.045))
			gyy += 256.0
		gx += 256.0


const CLOUD_BASE: = 0.824



const SKY_SHEET: = {
	"sky_glow": Rect2(1, 1, 256, 256), 
	"sky_moon": Rect2(259, 1, 128, 128), 
	"sky_twinkle": Rect2(389, 1, 64, 64), 
	"disc": Rect2(455, 1, 24, 24), 
}
func _pack_sky_art() -> void :
	var sheet: Texture2D = load("res://assets/bg/sky_sheet.png")
	for id in SKY_SHEET:
		var a = AtlasTexture.new()
		a.atlas = sheet
		a.region = SKY_SHEET[id]
		if id == "disc": LaunchLook._disc = a
		else: art[id] = a


static func _hash(x: float) -> float:
	return fposmod(sin(x * 12.9898) * 43758.5453, 1.0)

func _draw_field(size: Vector2, gy: float) -> void :

	_draw_ground(size, gy)
	var bed = bed_rect()
	var potato: Texture2D = art.potato

	var wide = minf(78.0 * potato.get_width() / potato.get_height(), bed.size.x / maxi(1, slots.size()) * 0.94)
	var tall = wide * potato.get_height() / potato.get_width()

	if title: return
	for slot in range(slots.size()):
		var p = slot_spot(slot)

		if slots[slot] and not hooked(slot):
			_dst(p + Vector2(0.0, tall * 0.38), 0.0, Vector2(1.0, 0.36))
			draw_circle(Vector2.ZERO, wide * 0.5, Color(SOIL_HOLE, 0.55))
			_dst(Vector2.ZERO)

			var pose = hop_pose(hops.get(slot, -1.0))
			_dst(Vector2(p.x, p.y + tall * 0.44 - pose[0]), 0.0, Vector2(pose[1], pose[2]))
			draw_texture_rect(potato, Rect2( - wide * 0.5, - tall, wide, tall), false)
			_dst(Vector2.ZERO)
		else:
			_dst(p + Vector2(0.0, 14.0), 0.0, Vector2(1.0, 0.42))
			draw_circle(Vector2.ZERO, wide * 0.44, SOIL_HOLE)
			_dst(Vector2.ZERO)


func _draw_ground(size: Vector2, gy: float) -> void :
	var tint = field_tint(Color.WHITE)
	var x = fposmod(col_x(), 512.0) - 512.0
	while x < size.x:
		var y = gy + 30.0
		while y < size.y:
			draw_texture_rect(art.field_soil, Rect2(x, y, 512.0, 512.0), false, tint)
			y += 512.0
		if not title or jar_on(): draw_texture_rect(art.field_ridge, Rect2(x, bed_rect().get_center().y - 78.0, 512.0, 150.0), false, tint)
		x += 512.0

	if tower_on(): _draw_tower_mound(gy, tint)
	x = fposmod(col_x() + 180.0, 512.0) - 512.0
	while x < size.x:
		draw_texture_rect(art.field_grass, Rect2(x, gy - 22.0, 512.0, 110.0), false, tint)
		x += 512.0

	var clump: Texture2D = art.field_clump
	for k in range(-2, 3):
		for c in [[18.0, 0.62, 6.0], [292.0, 0.42, 16.0], [566.0, 0.52, 2.0]]:
			var w = clump.get_width() * c[1]
			var h = clump.get_height() * c[1]
			var cx = col_x() + c[0] + k * T.COLUMN_W
			if cx + w < 0.0 or cx > size.x: continue
			draw_texture_rect(clump, Rect2(cx, gy + c[2] - h * 0.85, w, h), false, tint)


func _draw_pop(c: Dictionary) -> void :
	if c.age < 0.0: return
	var k = c.age / T.POTATO_POP
	var at = slot_spot(c.slot) - Vector2(0.0, 40.0 + 32.0 * ease(k, 0.4))
	var grow = minf(1.0, k / 0.12) * (1.0 + 0.3 * maxf(0.0, 1.0 - k / 0.3))
	var alpha = 1.0 - maxf(0.0, k - 0.65) / 0.35
	var count = clampi(c.n, 1, T.POTATO_ICONS)
	var half = (19.0 + 2.5 * clampi(c.n - T.POTATO_ICONS, 0, 4)) * grow
	for q in range(count):
		var side = (q - (count - 1) * 0.5) * 20.0
		draw_texture_rect(art.candy, Rect2(at + Vector2(side, - absf(side) * 0.25) - Vector2(half, half), Vector2(half, half) * 2.0), false, Color(1.0, 1.0, 1.0, alpha))


func _draw_shadow(l: Dictionary) -> void :
	var radius = l.size * (0.16 + 0.26 * l.t)
	var color = Color(INK, 0.1 + 0.2 * l.t)
	if l.t >= T.WARN_AT:
		var blink = 0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * 16.0)
		color = Color(WARN, 0.3 + 0.3 * blink)
	_dst(Vector2(spot(l).x, land_y()), 0.0, Vector2(1.0, 0.34))
	draw_circle(Vector2.ZERO, radius, color)
	_dst(Vector2.ZERO)


var ice_cube: StyleBoxFlat
func ice_box() -> StyleBoxFlat:
	if ice_cube == null:
		ice_cube = StyleBoxFlat.new()
		ice_cube.set_corner_radius_all(28)
		ice_cube.set_border_width_all(4)
		ice_cube.anti_aliasing = true
	return ice_cube

func _draw_luppya(l: Dictionary) -> void :
	if l.state == "fall" and l.tell > 0.0:
		_draw_dig_tell(l)
		return
	var texture: Texture2D = l.art
	var wide: float = l.size
	var tall = wide * texture.get_height() / texture.get_width()
	var p = spot(l)
	var now = Time.get_ticks_msec() / 1000.0
	var grow = 1.0 + (0.08 if l.king else 0.2) * l.pop
	var turn = l.tilt + sin(l.phase + now * 2.4) * 0.08
	if l.state == "caught":
		var k = clampf(l.age / T.CATCH_TIME, 0.0, 1.0)
		grow = lerpf(1.3, 0.0, k * k)
		turn += k * 2.6
		p += Vector2(0.0, -46.0 * k)
	elif l.state == "run":
		turn = l.dir * 0.16
	elif l.slide > 0.0:

		turn = - l.side * 0.4 * l.slide / l.slide_time
	elif l.digging >= 0.0:
		grow *= lerpf(T.DIG_SINK, 1.0, dig_k(l))

		turn = sin(l.digging * 26.0) * (0.12 * (1.0 - dig_k(l)) + 0.1 * dig_out_k(l))
	elif l.asleep:
		turn = l.tilt * 0.5 + sin(now * 1.2 + l.phase) * 0.05
	elif l.state == "fall" and T.KINDS[l.kind].has("mash"):

		var b = fposmod(now * 1.6 + l.phase, 1.0)
		grow *= 1.0 + 0.07 * (maxf(0.0, 1.0 - absf(b - 0.08) / 0.08) + 0.6 * maxf(0.0, 1.0 - absf(b - 0.3) / 0.08))

	var squash = Vector2.ONE
	if l.state == "fall" and l.leap >= 0.0:
		if l.leap < T.CHIEF_LEAP_TELL:
			var k = l.leap / T.CHIEF_LEAP_TELL
			squash = Vector2(1.0 + 0.14 * k, 1.0 - 0.16 * k)
		else:
			var k = sin(leap_k(l) * PI)
			squash = Vector2(1.0 - 0.1 * k, 1.0 + 0.12 * k)
		_draw_leap_mark(l, tall)
	var rect = Rect2( - wide * 0.5, - tall * 0.5, wide, tall)

	var lit = safe_alpha(l)
	if l.gold and l.state != "run":
		_dst(p, now * 0.9, Vector2(grow, grow))
		draw_texture_rect(art.burst, Rect2( - wide, - wide, wide * 2.0, wide * 2.0), false, Color(1.0, 0.82, 0.25, 0.6 * lit))
	_dst(p, turn, Vector2(grow, grow) * squash)
	draw_texture_rect(texture, rect, false, Color(Color(1.5, 1.22, 0.5) if l.gold or l.gilt else Color.WHITE, lit))
	if lit < 1.0:
		_dst(Vector2.ZERO)
		return
	if l.flash > 0.0: draw_texture_rect(texture, rect, false, Color(4.0, 4.0, 4.0, minf(1.0, l.flash / 0.12) * 0.85))

	if l.state == "fall" and l.frozen > 0.0:
		var melt = 1.0 if l.frozen > 0.6 else 0.5 + 0.5 * absf(sin(now * 18.0))
		draw_texture_rect(texture, rect, false, Color(0.45, 0.8, 1.6, 0.55 * melt))
		_dst(p, 0.0, Vector2(grow, grow))

		var block = Rect2( - wide * 0.56, - tall * 0.56, wide * 1.12, tall * 1.12)
		var cube = ice_box()
		cube.bg_color = Color(ICE, 0.3 * melt)
		cube.border_color = Color(ICE.lightened(0.55), 0.8 * melt)
		draw_style_box(cube, block)
		var gleam = Color(1.0, 1.0, 1.0, 0.75 * melt)
		draw_line(block.position + Vector2(14.0, block.size.y * 0.42), block.position + Vector2(block.size.x * 0.42, 14.0), gleam, 6.0, true)
		draw_line(block.position + Vector2(14.0, block.size.y * 0.62), block.position + Vector2(block.size.x * 0.62, 14.0), Color(gleam, 0.4 * melt), 3.0, true)
		_dst(p, turn, Vector2(grow, grow) * squash)
	var guarded = l.state == "fall" and warded(l)
	if guarded: draw_texture_rect(texture, rect, false, Color(2.4, 1.9, 0.4, 0.38 + 0.4 * minf(1.0, l.ting * 4.0)))
	_dst(Vector2.ZERO)

	if l.state == "fall" and l.digging >= 0.0:
		var base = Vector2(p.x, land_y() + 34.0)

		for part in [[-0.21, 3.0, 0.15], [0.0, -3.0, 0.21], [0.21, 3.0, 0.15]]:
			draw_circle(base + Vector2(wide * part[0], part[1]), wide * part[2], SOIL.lightened(0.08))
		draw_arc(base + Vector2(0.0, -3.0), wide * 0.21, PI * 1.1, PI * 1.9, 16, SOIL_EDGE, 3.0, true)

		if dig_k(l) >= 1.0:
			var mark = p - Vector2(0.0, tall * 0.5 + 20.0)
			draw_circle(mark, 17.0, Color(PAPER, 0.9))
			draw_arc(mark, 12.0, - PI * 0.5, - PI * 0.5 + TAU * (1.0 - dig_out_k(l)), 24, WARN, 7.0, true)

	if l.state == "fall" and l.asleep:
		for n in range(2):
			var k = fposmod(now * 0.6 + n * 0.5 + l.phase, 1.0)
			_draw_centered(JUA, p + Vector2(wide * 0.3 + k * 26.0, - tall * 0.45 - k * 46.0), "z", 26 + n * 6, Color(INK, 1.0 - k), 6, Color(PAPER, 1.0 - k))

	if l.state == "fall" and T.KINDS[l.kind].has("soothe"):
		var k = clampf(l.calm / T.KINDS[l.kind].soothe, 0.0, 1.0)
		draw_arc(p, wide * 0.56, 0.0, TAU, 48, Color(PAPER, 0.7), 10.0, true)
		if k > 0.0: draw_arc(p, wide * 0.56, - PI * 0.5, - PI * 0.5 + TAU * k, 48, Color("ff8fb1"), 10.0, true)
		if l.ting > 0.0: draw_arc(p, wide * 0.6, 0.0, TAU, 48, Color(WARN, minf(1.0, l.ting * 4.0)), 4.0, true)

	if l.state == "fall" and T.KINDS[l.kind].has("mash"):
		var mash = T.KINDS[l.kind].mash
		var left = 1.0 - clampf(l.mashing / mash[1], 0.0, 1.0) if l.mashing >= 0.0 else 1.0
		var glow = 0.45 + 0.55 * absf(sin(now * 16.0)) if l.mashing >= 0.0 and mash[1] - l.mashing < 1.0 else 1.0
		draw_arc(p, wide * 0.6, 0.0, TAU, 48, Color(PAPER, 0.7), 9.0, true)
		if left > 0.0: draw_arc(p, wide * 0.6, - PI * 0.5, - PI * 0.5 + TAU * left, 48, Color(Color("ff6f9a"), glow), 9.0, true)

	if shielded(l):
		var bright = minf(1.0, l.ting * 4.0)
		var fade = 1.0
		if l.roar <= 0.0 and shield_left(l) < T.SHIELD_TELL: fade = 0.3 + 0.7 * absf(sin(now * 20.0))
		draw_circle(p, wide * 0.62, Color(SHIELD, (0.16 + 0.2 * bright) * fade))
		draw_arc(p, wide * 0.62, 0.0, TAU, 48, Color(SHIELD.lightened(0.3 * bright), (0.75 + 0.25 * bright) * fade), 5.0 + 3.0 * bright, true)
	elif l.state == "fall" and T.KINDS[l.kind].has("shield"):

		var left = clampf(shield_left(l) / T.KINDS[l.kind].shield[1], 0.0, 1.0)
		draw_arc(p, wide * 0.62, - PI * 0.5, - PI * 0.5 + TAU * left, 40, Color(SHIELD, 0.7), 4.0, true)

	if l.state == "fall" and l.digging < 0.0 and T.KINDS[l.kind].has("burst"):
		var spark_at = p + Vector2(wide * 0.3, - tall * 0.48)
		var half = wide * (0.2 + 0.05 * sin(now * 11.0 + l.phase))
		draw_circle(spark_at, half * 0.62, Color(INK, 0.55))
		draw_circle(spark_at, half * 0.5, Color("ff8a3c"))
		draw_texture_rect(art.sparkle, Rect2(spark_at - Vector2(half, half), Vector2(half, half) * 2.0), false, Color(1.0, 0.95, 0.6))
	if l.state == "fall" and l.hp > 1 and T.KINDS[l.kind].has("mash"):

		var tag = p - Vector2(0.0, wide * 0.6)
		draw_circle(tag, 25.0, PAPER)
		draw_arc(tag, 25.0, 0.0, TAU, 32, Color("ff6f9a"), 4.0, true)
		_draw_centered(JUA, tag, str(l.hp), 32, INK, 0, PAPER)
	elif l.state == "fall" and l.hp > 1 and not l.king and not l.asleep:
		_draw_centered(JUA, p + Vector2(0.0, - tall * 0.5 - 14.0), str(l.hp), 34, INK, 8, PAPER)
	elif (l.state == "run" or l.state == "leave") and l.get("carry", 0) > 0:
		var potato: Texture2D = art.potato
		var potato_tall = 62.0
		var potato_wide = potato_tall * potato.get_width() / potato.get_height()
		for n in range(l.carry):
			_dst(p + Vector2((n - (l.carry - 1) * 0.5) * potato_wide * 0.8, - tall * 0.5 - 22.0), l.dir * 0.3)
			draw_texture_rect(potato, Rect2( - potato_wide * 0.5, - potato_tall * 0.5, potato_wide, potato_tall), false)
		_dst(Vector2.ZERO)


func _draw_leap_mark(l: Dictionary, tall: float) -> void :
	var k = clampf(l.leap / (T.CHIEF_LEAP_TELL + T.CHIEF_LEAP_TIME), 0.0, 1.0)
	var feet = leap_spot(l) + Vector2(0.0, tall * 0.44)
	var radius = l.size * (0.3 + 0.08 * k)
	_dst(feet, 0.0, Vector2(1.0, 0.32))
	draw_circle(Vector2.ZERO, radius, Color(INK, 0.14 + 0.22 * k))
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 40, Color(WARN, 0.5 + 0.4 * k), 6.0, true)
	_dst(Vector2.ZERO)


func _draw_dig_tell(l: Dictionary) -> void :
	var now = Time.get_ticks_msec() / 1000.0
	var x = col_x() + l.x
	var k = clampf(1.0 - l.tell / T.DIG_TELL, 0.0, 1.0)
	var beat = 0.5 + 0.5 * sin(now * 22.0)

	var base = Vector2(x + sin(now * 40.0) * 2.5, land_y() + 34.0)
	var wide = l.size * lerpf(0.35, 0.75, k)
	for part in [[-0.21, 3.0, 0.15], [0.0, -3.0, 0.21], [0.21, 3.0, 0.15]]:
		draw_circle(base + Vector2(wide * part[0], part[1]), wide * part[2], SOIL.lightened(0.08))

	var slot_at = Vector2(x, bed_rect().get_center().y)
	draw_arc(slot_at, 40.0 + 4.0 * beat, 0.0, TAU, 32, Color(WARN, 0.55 + 0.4 * beat), 5.0, true)

	var p = tell_mark(l) - Vector2(0.0, absf(sin(now * 9.0)) * 12.0)
	var r = T.DIG_MARK + 6.0 * beat
	var tail = PackedVector2Array([p + Vector2( - r * 0.45, r * 0.7), p + Vector2(r * 0.45, r * 0.7), p + Vector2(0.0, r + 26.0)])
	draw_colored_polygon(tail, Color(PAPER, 0.95))
	draw_circle(p, r + 6.0, Color(PAPER, 0.95))
	draw_circle(p, r, Color(WARN, 0.75 + 0.25 * beat))
	draw_arc(p, r + 11.0, - PI * 0.5, - PI * 0.5 + TAU * k, 40, Color(WARN, 0.9), 6.0, true)
	_draw_centered(JUA, p + Vector2(0.0, -3.0), "!", int(r * 1.45), PAPER, 7, Color(INK, 0.5))


func _draw_star(s: Dictionary) -> void :
	var item: Dictionary = T.ITEMS.get(s.get("kind", "star"), {})
	var texture: Texture2D = art.star if item.is_empty() else art[item.art]
	var wide: float = T.STAR_SIZE
	var tall = wide * texture.get_height() / texture.get_width()
	var now = Time.get_ticks_msec() / 1000.0
	var grow = 1.0 + 0.06 * sin(now * 6.0 + s.phase)
	var alpha = 1.0
	if s.state != "fall":
		var k = clampf(s.age / 0.3, 0.0, 1.0)
		grow = lerpf(1.0, 1.7, k) if s.state == "taken" else lerpf(1.0, 0.4, k)
		alpha = 1.0 - k
	var p = star_spot(s)
	_dst(p, now * 1.2, Vector2(grow, grow))
	draw_texture_rect(art.burst, Rect2( - wide * 0.95, - wide * 0.95, wide * 1.9, wide * 1.9), false, Color(STAR_TINT if item.is_empty() else Color(item.color), 0.7 * alpha))
	_dst(p, sin(now * 2.0 + s.phase) * 0.22, Vector2(grow, grow))
	draw_texture_rect(texture, Rect2( - wide * 0.5, - tall * 0.5, wide, tall), false, Color(1.0, 1.0, 1.0, alpha))
	_dst(Vector2.ZERO)


func _draw_line(l: Dictionary) -> void :
	var p = spot(l)
	var rod = p + Vector2( - l.size * 0.42, l.size * 0.2)
	if l.hook < 0:
		draw_line(rod, rod + Vector2(0.0, 120.0), Color(INK, 0.6), 2.0, true)
		return
	var k = clampf(l.fishing / T.KINDS[l.kind].fish[1], 0.0, 1.0)
	var bottom = slot_spot(l.hook)
	var catch_at = bottom.lerp(rod + Vector2(0.0, 40.0), k)
	draw_line(rod, catch_at, Color(INK, 0.75), 2.5, true)
	var potato: Texture2D = art.potato
	var tall = 62.0
	var wide = tall * potato.get_width() / potato.get_height()
	_dst(catch_at + Vector2(0.0, tall * 0.4), sin(Time.get_ticks_msec() / 1000.0 * 5.0) * 0.25)
	draw_texture_rect(potato, Rect2( - wide * 0.5, - tall * 0.5, wide, tall), false)
	_dst(Vector2.ZERO)


func _draw_sprout(sp: Dictionary) -> void :
	var p = slot_spot(sp.slot)
	var need: int = T.EVENTS.sprout.taps
	var size = (56.0 + 40.0 * sp.taps / float(need)) * (1.0 + 0.2 * sp.pop)
	var now = Time.get_ticks_msec() / 1000.0
	_dst(p + Vector2(0.0, 10.0), sin(now * 3.0 + sp.slot) * 0.08)
	draw_texture_rect(art.sprout, Rect2( - size * 0.5, - size * 0.85, size, size), false)
	_dst(Vector2.ZERO)
	var bar = Rect2(p.x - 24.0, p.y + 30.0, 48.0, 8.0)
	draw_rect(bar.grow(2.0), Color(INK, 0.6))
	draw_rect(bar, Color(PAPER, 0.7))
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * sp.taps / float(need), bar.size.y)), Color("8fd14f"))


func _draw_fertile() -> void :
	var slot = fertile_slot()
	if slot < 0: return
	var p = slot_spot(slot)
	var k = clampf(fertile_left / fertile_every(), 0.0, 1.0)
	var size = 40.0 + 24.0 * k
	_dst(p + Vector2(0.0, 10.0), sin(Time.get_ticks_msec() / 1000.0 * 2.0 + slot) * 0.06)
	draw_texture_rect(art.sprout, Rect2( - size * 0.5, - size * 0.85, size, size), false, Color(1.0, 1.0, 1.0, 0.35 + 0.35 * k))
	_dst(Vector2.ZERO)

	var r = minf(30.0, bed_rect().size.x / maxi(1, slots.size()) * 0.42)
	draw_arc(p, r, 0.0, TAU, 40, Color(INK, 0.22), 5.0, true)
	if k > 0.0: draw_arc(p, r, - PI * 0.5, - PI * 0.5 + TAU * k, maxi(4, int(40 * k)), Color("8fd14f"), 5.0, true)


func _draw_drop(d: Dictionary) -> void :
	var size: float = T.EVENTS.candy_rain.size
	var alpha = 1.0
	var grow = 1.0
	if d.state != "fall":
		var k = clampf(d.age / 0.3, 0.0, 1.0)
		alpha = 1.0 - k
		grow = lerpf(1.0, 1.5, k) if d.state == "taken" else lerpf(1.0, 0.4, k)
	var p = drop_spot(d)
	_dst(p, Time.get_ticks_msec() / 1000.0 * 2.0 + d.phase, Vector2(grow, grow))
	draw_texture_rect(art.candy_big, Rect2( - size * 0.5, - size * 0.5, size, size), false, Color(1.0, 1.0, 1.0, alpha))
	_dst(Vector2.ZERO)



func _draw_pair_glow(c: Rect2, now: float) -> void :
	var a = pick_alpha()
	var inner = c.grow(-6.0)
	var glow = 0.8 + 0.2 * sin(now * 3.0)

	boxes.pair.bg_color = Color(Color("ffd84a"), 0.34 * glow * a)
	boxes.pair.border_color = Color(Color("ffe27a"), 0.75 * glow * a)
	draw_style_box(boxes.pair, inner)
	boxes.pair.bg_color = Color(1.0, 1.0, 1.0, 0.0)

	for n in range(22):
		var seed = n * 0.618
		var life = fmod(now * (0.35 + fmod(seed * 1.7, 0.25)) + seed, 1.0)
		var x = inner.position.x + 14.0 + fmod(seed * 0.381 * 7.0, 1.0) * (inner.size.x - 28.0) + sin(now * 2.0 + n) * 8.0
		var y = inner.end.y - 6.0 - life * (inner.size.y + 20.0)
		var half = 8.0 + 10.0 * fmod(seed * 3.3, 1.0)
		var fade = sin(life * PI)
		draw_texture_rect(art.sparkle, Rect2(Vector2(x, y) - Vector2(half, half), Vector2(half, half) * 2.0), false, 
			Color(Color("fff2a8"), fade * a))


func _draw_rainbow_edge(r: Rect2, hue: float, sat: float, alpha: float) -> void :
	var width = float(boxes.pair.border_width_top)
	var box = r.grow( - width * 0.5)
	var rad = maxf(2.0, boxes.pair.corner_radius_top_left - width * 0.5)
	var points = PackedVector2Array()
	var corners = [[box.end.x - rad, box.position.y + rad, - PI * 0.5], [box.end.x - rad, box.end.y - rad, 0.0], 
		[box.position.x + rad, box.end.y - rad, PI * 0.5], [box.position.x + rad, box.position.y + rad, PI]]
	for k in corners:
		for n in range(9):
			var ang: float = k[2] + n / 8.0 * PI * 0.5
			points.append(Vector2(k[0], k[1]) + Vector2(cos(ang), sin(ang)) * rad)
	points.append(points[0])
	var colors = PackedColorArray()
	var total = 0.0
	var along = [0.0]
	for i in range(1, points.size()):
		total += points[i].distance_to(points[i - 1])
		along.append(total)
	for i in range(points.size()): colors.append(Color(Color.from_hsv(fposmod(hue + along[i] / total, 1.0), sat, 1.0), alpha))
	draw_polyline_colors(points, colors, width, true)

func _draw_dex() -> void :
	var ids = dex_ids()
	var s = shop_rect()

	if not dex_hub: _draw_star_mark(Vector2(s.position.x + 328.0, s.position.y + BOOK_ROW_Y + BOOK_ROW_H * 0.5), 17.0, true)
	_clip(true)
	for i in range(ids.size()):
		var c = dex_cell(i)
		if not book_seen(c): continue
		_draw_dex_art(ids[i], Rect2(c.position.x + 10.0, c.position.y + 28.0, c.size.x - 20.0, c.size.y - 62.0))
		for k in range(dex_steps(ids[i]).size()):
			_draw_star_mark(Vector2(c.position.x + 18.0 + k * 19.0, c.position.y + 16.0), 8.5, dex_stars(ids[i]) > k)
	_clip(false)
	if dex_pick >= 0:
		var info = dex_info()
		_draw_dex_art(ids[dex_pick], Rect2(info.position.x + 20.0, info.position.y + 20.0, 190.0, info.size.y - 40.0))
		for k in range(dex_steps(ids[dex_pick]).size()):
			_draw_star_mark(Vector2(info.position.x + 248.0 + k * 40.0, info.position.y + 164.0), 17.0, dex_stars(ids[dex_pick]) > k)


func _draw_goals() -> void :
	var s = goal_rect()
	var money_x = 650.0 - JUA.get_string_size(comma(shards), LEFT, -1, goal_money_size()).x - 30.0
	_draw_shard(Vector2(s.position.x + money_x, s.position.y + BOOK_ROW_Y + BOOK_ROW_H * 0.5), 23.0)
	_clip(true)
	for i in range(T.GOALS.size()):
		if not book_seen(goal_row(i)): continue
		var id: String = T.GOALS.keys()[i]
		var state = goal_state(id)
		var target: float = T.GOALS[id].steps[goal_step(id)]
		var k = 1.0 if state > 0 else clampf(goal_value(id) / maxf(1.0, target), 0.0, 1.0)
		_draw_feat_marks(goal_row(i), goal_reached(id), T.GOALS[id].steps.size(), k, state, "shard")
	_clip(false)


func _draw_star_mark(at: Vector2, r: float, on: bool) -> void :
	_draw_big_star(at, r, on)


func _draw_dex_art(id: String, box: Rect2, shown: bool = false) -> void :
	var texture: Texture2D = art[T.KINDS["basic" if id == GOLD_ID else id].art[0]]
	var k = minf(box.size.x / texture.get_width(), box.size.y / texture.get_height())
	var half = Vector2(texture.get_width(), texture.get_height()) * k * 0.5
	var known = shown or dex.get(id, 0) > 0
	var tint = Color(0.15, 0.1, 0.08, 0.55)
	if known: tint = Color(1.5, 1.22, 0.5) if id == GOLD_ID else Color.WHITE
	draw_texture_rect(texture, Rect2(box.get_center() - half, half * 2.0), false, tint)


func _draw_buddy() -> void :
	var texture: Texture2D = art.buddy
	var wide: float = T.BUDDY_SIZE * (1.0 + 0.16 * buddy_pop)
	var tall = wide * texture.get_height() / texture.get_width()
	var now = Time.get_ticks_msec() / 1000.0
	var p = buddy_spot() - Vector2(0.0, absf(sin(now * 2.0)) * 5.0 + buddy_pop * 28.0)
	_dst(buddy_spot() + Vector2(0.0, -2.0), 0.0, Vector2(1.0, 0.3))
	draw_circle(Vector2.ZERO, T.BUDDY_SIZE * 0.36, Color(INK, 0.22))
	_draw_cool("buddy", buddy_spot())
	_dst(p, sin(now * 1.7) * 0.05)
	_draw_edge("buddy", Rect2( - wide * 0.5, - tall, wide, tall), Color(T.BUDDY_COLOR))
	draw_texture_rect(texture, Rect2( - wide * 0.5, - tall, wide, tall), false)
	_dst(Vector2.ZERO)


func _draw_cool(id: String, foot: Vector2) -> void :
	if not on_board(): return
	var k = pal_cool(id)
	_dst(foot + Vector2(0.0, -2.0), 0.0, Vector2(1.0, 0.34))
	draw_arc(Vector2.ZERO, T.FRIEND_SIZE * 0.5, 0.0, TAU, 48, Color(INK, 0.3), 9.0, true)
	if k < 1.0: draw_arc(Vector2.ZERO, T.FRIEND_SIZE * 0.5, - PI * 0.5, - PI * 0.5 + TAU * k, 48, Color(PAPER, 0.95), 7.0, true)
	else: draw_arc(Vector2.ZERO, T.FRIEND_SIZE * 0.5, 0.0, TAU, 48, Color(PAIR_GLOW, 0.9), 7.0, true)
	_dst(Vector2.ZERO)


func _make_mask(id: String) -> void :
	var texture: Texture2D = art.get(id)
	var image: Image = texture.get_image() if texture != null else null
	if image == null or image.is_empty(): return
	if image.is_compressed(): image.decompress()
	image.convert(Image.FORMAT_RGBA8)
	image.resize(128, maxi(1, int(128.0 * image.get_height() / image.get_width())))
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			image.set_pixel(x, y, Color(1.0, 1.0, 1.0, image.get_pixel(x, y).a))
	masks[id] = ImageTexture.create_from_image(image)


func _draw_edge(id: String, rect: Rect2, color: Color) -> void :
	if not masks.has(id): return
	for i in range(12):
		draw_texture_rect(masks[id], Rect2(rect.position + Vector2.from_angle(i * TAU / 12.0) * T.FRIEND_EDGE, rect.size), false, color)




func _draw_pal(id: String, foot: Vector2, size: float, pop: float, beat: float, lively: bool = true, hop: float = 1.0) -> void :
	var pic: String = "buddy" if id == "buddy" else T.FRIENDS[id].art
	var tint = Color(T.BUDDY_COLOR) if id == "buddy" else Color(T.FRIENDS[id].get("edge", T.FRIENDS[id].color))
	var texture: Texture2D = art[pic]
	var wide = size
	var tall = wide * texture.get_height() / texture.get_width()
	var now = Time.get_ticks_msec() / 1000.0 if lively else 0.0
	if lively:
		_dst(foot + Vector2(0.0, -2.0), 0.0, Vector2(1.0, 0.3))
		draw_circle(Vector2.ZERO, size * 0.36, Color(INK, 0.22))
		_draw_cool(id, foot)

	var u = 1.0 - pop
	var lift = 0.0
	var flat = 0.0
	if pop > 0.0:
		if u < 0.55:
			lift = sin(PI * u / 0.55) * 32.0 * hop
			flat = -0.12 * sin(PI * u / 0.55)
		else: flat = 0.22 * sin(PI * (u - 0.55) / 0.45)
	_dst(foot - Vector2(0.0, (absf(sin(now * 2.0 + beat)) * 5.0 if lively else 0.0) + lift), sin(now * 1.7 + beat) * 0.05, Vector2(1.0 + flat, 1.0 - flat * 0.8))
	_draw_edge(pic, Rect2( - wide * 0.5, - tall, wide, tall), tint)
	draw_texture_rect(texture, Rect2( - wide * 0.5, - tall, wide, tall), false)
	_dst(Vector2.ZERO)


func _draw_lost() -> void :
	var p = lost_spot()
	var size: float = T.EVENTS.friend.size
	var color = Color(T.FRIENDS[lost.id].color)
	var alpha = 1.0
	var grow = 1.0 + 0.18 * lost.pop
	if lost.state != "fall":
		var k = clampf(lost.age / 0.4, 0.0, 1.0)
		alpha = 1.0 - k
		grow = lerpf(1.0, 1.5, k) if lost.state == "taken" else lerpf(1.0, 0.5, k)
	var now = Time.get_ticks_msec() / 1000.0
	var top = p + Vector2(sin(now * 2.0) * 6.0, - size * 1.05)
	draw_line(p + Vector2(0.0, - size * 0.3), top + Vector2(0.0, size * 0.36), Color(INK, 0.6 * alpha), 2.5, true)
	draw_circle(top, size * 0.4 * grow, Color(color.lightened(0.25), alpha))
	draw_arc(top, size * 0.4 * grow, 0.0, TAU, 40, Color(INK, 0.5 * alpha), 3.0, true)
	draw_circle(top + Vector2( - size * 0.13, - size * 0.14), size * 0.09, Color(1.0, 1.0, 1.0, 0.7 * alpha))
	if alpha >= 1.0: _draw_pal(lost.id, p + Vector2(0.0, size * 0.45), size * grow, 0.0, 0.0, false)
	if lost.state != "fall": return
	var need: int = T.EVENTS.friend.taps
	var bar = Rect2(p.x - 36.0, p.y + size * 0.5 + 6.0, 72.0, 9.0)
	draw_rect(bar.grow(2.0), Color(INK, 0.6))
	draw_rect(bar, Color(PAPER, 0.8))
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * lost.taps / float(need), bar.size.y)), color)


func _draw_signal(s: Dictionary) -> void :
	var p = signal_spot(s)
	var beat = 0.5 + 0.5 * sin(s.age * 22.0)
	var r = 30.0 + 5.0 * beat
	draw_circle(p, r + 5.0, Color(PAPER, 0.95))
	draw_circle(p, r, Color(WARN, 0.75 + 0.25 * beat))
	var dir = - s.side
	var tip_at = p + Vector2(dir * (r + 26.0), 0.0)
	draw_colored_polygon(PackedVector2Array([tip_at, p + Vector2(dir * (r + 4.0), -15.0), p + Vector2(dir * (r + 4.0), 15.0)]), Color(WARN, 0.75 + 0.25 * beat))
	_draw_centered(JUA, p + Vector2(0.0, -2.0), "!", 44, PAPER, 6, Color(INK, 0.5))


func _draw_bread() -> void :
	var bed = bed_rect()
	var now = Time.get_ticks_msec() / 1000.0
	var glow = 0.6 + 0.3 * sin(now * (14.0 if bread_left < 1.5 else 4.0))
	var dome = bed.grow_individual(6.0, 26.0, 6.0, 0.0)
	draw_rect(dome, Color(Color("ffd27a"), 0.16 * glow))
	draw_rect(dome, Color(Color("f0b445"), glow), false, 5.0)
	var bar = Rect2(bed.get_center().x - 90.0, dome.position.y - 16.0, 180.0, 8.0)
	draw_rect(bar.grow(2.0), Color(INK, 0.45))
	draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(bread_left / item_time("bread"), 0.0, 1.0), bar.size.y)), Color("f0b445"))



func _draw_cart() -> void :
	var r = cart_rect()
	var now = Time.get_ticks_msec() / 1000.0
	var foot = Vector2(r.get_center().x, r.end.y)
	var landed = clampf((cart.age - T.CART_DROP) / 0.3, 0.0, 1.0) if cart.age >= T.CART_DROP else 0.0
	var squash = 1.0 - 0.16 * sin(landed * PI)

	var near = clampf(1.0 - (ground_y() + 46.0 - foot.y) / 600.0, 0.0, 1.0)
	_dst(Vector2(foot.x - r.size.x * 0.2, ground_y() + 46.0), 0.0, Vector2(1.0, 0.28))
	draw_circle(Vector2.ZERO, r.size.x * 0.62, Color(INK, 0.24 * near))
	_dst(foot, 0.0, Vector2(2.0 - squash, squash))
	draw_texture_rect(art.stall, Rect2( - r.size.x * 0.5, - r.size.y, r.size.x, r.size.y), false)
	var merchant: Texture2D = art.merchant
	var mw = r.size.x * 0.56
	var mh = mw * merchant.get_height() / merchant.get_width()
	_dst(foot + Vector2( - r.size.x * 0.56, - absf(sin(now * 3.0)) * 6.0), sin(now * 2.4) * 0.08, Vector2(2.0 - squash, squash))
	draw_texture_rect(merchant, Rect2( - mw * 0.5, - mh, mw, mh), false)
	_dst(Vector2.ZERO)

	var word = L("상점")
	var wide = JUA.get_string_size(word, LEFT, -1, 32).x + 36.0
	var bob = absf(sin(now * 4.2)) * 12.0
	var plate = Rect2(foot.x - wide * 0.5, r.position.y - 46.0 - bob, wide, 46.0)
	boxes.pill.bg_color = PAPER
	boxes.pill.border_color = GOLD
	draw_style_box(boxes.pill, plate)
	_draw_centered(JUA, plate.get_center() + Vector2(0.0, 1.0), word, 32, INK, 0, PAPER)

	if cart_here() and cart.age >= T.CART_DROP:
		var bar = Rect2(plate.position.x + 10.0, plate.end.y + 5.0, plate.size.x - 20.0, 7.0)
		draw_rect(bar.grow(2.0), Color(INK, 0.45))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(cart.left / T.CART_STAY, 0.0, 1.0), bar.size.y)), Color("f0b445"))


func _draw_shard(at: Vector2, half: float) -> void :
	draw_texture_rect(art.star, Rect2(at - Vector2(half, half), Vector2(half, half) * 2.0), false, SHARD_TINT)


func _draw_money(at: Vector2, half: float) -> void :
	if market_open: draw_texture_rect(art.candy, Rect2(at - Vector2(half, half), Vector2(half, half) * 2.0), false)
	else: _draw_shard(at, half)


func _draw_zap(z: Dictionary) -> void :
	var k = clampf(z.age / 0.28, 0.0, 1.0)

	if z.has("jag"):
		var side: Vector2 = (z.to - z.from).orthogonal().normalized()
		var points = PackedVector2Array([z.from])
		for i in range(z.jag.size()): points.append(z.from.lerp(z.to, (i + 1.0) / (z.jag.size() + 1.0)) + side * z.jag[i] * 20.0)
		points.append(z.to)
		draw_polyline(points, Color(PAPER, 0.9 * (1.0 - k)), 12.0, true)
		draw_polyline(points, Color(Color(z.tint), 1.0 - k), 6.0, true)
		var glint = 30.0 * (1.0 - k * 0.5)
		draw_texture_rect(art.sparkle, Rect2(z.to - Vector2(glint, glint), Vector2(glint, glint) * 2.0), false, Color(0.75, 0.95, 1.0, 1.0 - k))
		return
	var head: Vector2 = z.from.lerp(z.to, minf(1.0, k * 2.4))
	var tail: Vector2 = z.from.lerp(z.to, clampf(k * 2.4 - 0.7, 0.0, 1.0))
	draw_line(tail, head, Color(PAPER, 0.9 * (1.0 - k)), 13.0, true)
	draw_line(tail, head, Color(Color(z.get("tint", "ffd24a")), 1.0 - k), 7.0, true)
	var half = 26.0 * (1.0 - k * 0.5)
	draw_texture_rect(art.sparkle, Rect2(head - Vector2(half, half), Vector2(half, half) * 2.0), false, Color(1.0, 0.92, 0.5, 1.0 - k))


func _draw_slider(bar: Dictionary) -> void :
	var track: Rect2 = bar.track
	draw_style_box(boxes.bar_back, track)
	if bar.value > 0.0: draw_style_box(boxes.bar_fill, Rect2(track.position, Vector2(maxf(16.0, track.size.x * bar.value), track.size.y)))
	var half = 26.0 if drags.values().has(bar.id) else 22.0
	var knob = Vector2(track.position.x + track.size.x * bar.value, track.get_center().y)
	draw_texture_rect(art.grabber, Rect2(knob - Vector2(half, half), Vector2(half, half) * 2.0), false)


func _make_shapes() -> void :
	var heart = PackedVector2Array()
	for i in range(28):
		var t = TAU * i / 28.0
		heart.append(Vector2(16.0 * pow(sin(t), 3), - (13.0 * cos(t) - 5.0 * cos(2.0 * t) - 2.0 * cos(3.0 * t) - cos(4.0 * t))) / 17.0)
	var star = PackedVector2Array()
	for i in range(10): star.append(Vector2.from_angle( - PI * 0.5 + TAU * i / 10.0) * (1.0 if i % 2 == 0 else 0.45))
	var petal = PackedVector2Array()
	for i in range(18):
		var t = TAU * i / 18.0
		petal.append(Vector2(0.55 * sin(t) * (1.0 - 0.35 * cos(t)), - cos(t)))

	var leaf = PackedVector2Array()
	for i in range(20):
		var t = TAU * i / 20.0
		leaf.append(Vector2(0.42 * signf(sin(t)) * pow(absf(sin(t)), 1.5), - cos(t)))

	var puff = PackedVector2Array()
	for i in range(10): puff.append(Vector2.from_angle( - PI * 0.5 + TAU * i / 10.0) * (1.0 if i % 2 == 0 else 0.6))
	var twinkle = PackedVector2Array()
	for i in range(8): twinkle.append(Vector2.from_angle( - PI * 0.5 + TAU * i / 8.0) * (1.0 if i % 2 == 0 else 0.42))
	shapes = {"heart": heart, "star": star, "petal": petal, "leaf": leaf, "puff_star": _chaikin(puff, 3), "twinkle": _chaikin(twinkle, 2)}


static func _chaikin(points: PackedVector2Array, times: int) -> PackedVector2Array:
	var out = points
	for t in range(times):
		var next = PackedVector2Array()
		for i in range(out.size()):
			var a = out[i]
			var b = out[(i + 1) % out.size()]
			next.append(a.lerp(b, 0.25))
			next.append(a.lerp(b, 0.75))
		out = next
	var far = 0.0
	for q in out: far = maxf(far, q.length())
	var grown = PackedVector2Array()
	for q in out: grown.append(q / maxf(far, 0.001))
	return grown


func _draw_soft_piece(shape: String, at: Vector2, half: float, turn: float, color: Color, glow: bool = true) -> void :
	if half <= 0.5: return
	if glow: draw_circle(at, half * 1.5, Color(color.lightened(0.35), color.a * 0.2))
	if shape == "bubble" or shape == "flower":
		_draw_spark_shape(shape, at, half, turn, color)
		return
	if shape == "dot":
		draw_circle(at, half * 0.62, color)
		draw_circle(at + Vector2(-0.22, -0.24) * half, half * 0.2, Color(1.0, 1.0, 1.0, color.a * 0.8))
		return
	var points = PackedVector2Array()
	for q in shapes.get(shape, shapes.puff_star): points.append(at + q.rotated(turn) * half)
	draw_colored_polygon(points, color)
	points.append(points[0])
	draw_polyline(points, Color(color.darkened(0.12), color.a * 0.5), 1.5, true)
	draw_circle(at + Vector2(-0.26, -0.3) * half, half * 0.17, Color(1.0, 1.0, 1.0, color.a * 0.85))


func _draw_spark_shape(shape: String, at: Vector2, half: float, turn: float, color: Color, v: Vector2 = Vector2.ZERO) -> void :
	if half <= 0.5: return
	if shapes.has(shape):
		var points = PackedVector2Array()
		for q in shapes[shape]: points.append(at + q.rotated(turn) * half)
		draw_colored_polygon(points, color)
		points.append(points[0])

		draw_polyline(points, Color(color.darkened(0.25), color.a), 1.5, true)
	elif shape == "flower":

		for j in range(5): draw_circle(at + Vector2.from_angle(turn + TAU * j / 5.0) * half * 0.52, half * 0.44, color)
		draw_circle(at, half * 0.34, Color(Color("ffe066").lerp(Color.WHITE, 0.2), color.a))
	elif shape == "bubble":

		draw_circle(at, half, Color(color, color.a * 0.24))
		draw_arc(at, half, 0.0, TAU, 32, Color(color.darkened(0.15), color.a * 0.95), maxf(1.5, half * 0.1), true)
		draw_arc(at, half * 0.72, PI * 1.05, PI * 1.45, 10, Color(1.0, 1.0, 1.0, color.a * 0.85), maxf(1.5, half * 0.1), true)
		draw_circle(at + Vector2(-0.4, -0.4) * half, maxf(1.0, half * 0.13), Color(1.0, 1.0, 1.0, color.a * 0.9))
	elif shape == "fire":
		var tail = v.normalized() * half * 2.6 if v.length() > 1.0 else Vector2.ZERO
		draw_line(at - tail, at, Color(color, color.a * 0.55), maxf(2.0, half * 0.4), true)
		draw_circle(at, maxf(1.5, half * 0.38), color)
	elif shape == "candy":
		_dst(at, turn)
		draw_texture_rect(art.candy, Rect2( - half, - half, half * 2.0, half * 2.0), false, color)
		_dst(Vector2.ZERO)
	elif shape == "potato":
		var potato: Texture2D = art.potato
		var wide = half * 2.0 * potato.get_width() / potato.get_height()
		_dst(at, turn)
		draw_texture_rect(potato, Rect2( - wide * 0.5, - half, wide, half * 2.0), false, color)
		_dst(Vector2.ZERO)
	else: draw_texture_rect(art.sparkle, Rect2(at - Vector2(half, half), Vector2(half, half) * 2.0), false, color)


func _draw_look_preview(id: String, box: Rect2) -> void :
	var lk = T.LOOKS[id]
	draw_rect(box, Color("3b3352"))
	var c = box.get_center()
	var now = Time.get_ticks_msec() / 1000.0
	var k = fmod(now, 1.4) / 1.4
	draw_arc(c, 8.0 + 30.0 * ease(k, 0.4), 0.0, TAU, 32, Color(look_ring(id, now), 1.0 - k), 5.0 * (1.0 - k) + 1.5, true)
	var n = 6
	var half = (lk.small + lk.big) * 0.22
	var kinds: Array = lk.get("shapes", [lk.shape])
	for j in range(n):
		var angle = now * 1.3 + TAU * j / n
		var reach = 18.0 + 10.0 * sin(now * 2.6 + j)
		var at = c + Vector2.from_angle(angle) * reach
		if lk.get("soft", false):

			_draw_soft_piece(kinds[j % kinds.size()], at, half * 0.8, sin(now * 2.0 + j) * 0.35, Color(lk.colors[j % lk.colors.size()]), false)
			continue
		_draw_spark_shape(kinds[j % kinds.size()], at, half, angle * 0.5 if lk.has("spin") else 0.0, Color(lk.colors[j % lk.colors.size()]), Vector2.from_angle(angle) * 100.0)
	draw_rect(box, Color(INK, 0.25), false, 2.0)

func _draw_ring(r: Dictionary) -> void :

	if r.age < 0.0: return
	var k = r.age / 0.32
	var radius = r.r * (0.55 + 0.45 * ease(k, 0.4))
	var tint = Color("ffb37a") if r.get("burst", false) else (STAR_TINT if r.get("wide", false) else look_ring(look, Time.get_ticks_msec() / 1000.0))
	if r.has("tint"): tint = Color(r.tint)
	var color = Color(tint, (1.0 - k) * (0.85 if r.hit else 0.4))
	draw_circle(r.p, radius, Color(color, color.a * 0.22))
	draw_arc(r.p, radius, 0.0, TAU, 48, color, 7.0 * (1.0 - k) + 2.0, true)
	draw_arc(r.p, radius + 5.0, 0.0, TAU, 48, Color(INK, color.a * 0.35), 2.0, true)


func _draw_bit(b: Dictionary) -> void :
	var k = clampf(b.age / 0.5, 0.0, 1.0)
	var eased = k * k
	var goal = counter_spot()
	var p = b.from.lerp(goal, eased) + Vector2(b.bend, -60.0) * sin(k * PI)
	var half = lerpf(20.0, 13.0, k)
	draw_texture_rect(art.candy, Rect2(p - Vector2(half, half), Vector2(half, half) * 2.0), false)

func _draw_float(f: Dictionary) -> void :

	if f.age < 0.0: return
	var k = f.age / f.get("life", 0.85)

	var p = f.p + Vector2(0.0, (-40.0 if f.get("small", false) else -78.0) * ease(k, 0.45))
	var alpha = 1.0 - maxf(0.0, k - 0.6) / 0.4
	var color = WARN if f.get("bad", false) else (GOLD if f.gold else INK)
	var size = 46 if f.gold else (28 if f.get("small", false) else 34)

	if f.get("big", false): size = int(round(64.0 * (1.0 + 0.25 * maxf(0.0, 1.0 - k * 6.0))))
	size = f.get("size", size)

	if f.get("tap", false):
		size = int(round(size * (1.0 + T.FLOAT_POP * punch(f.age / T.POP_TIME))))
		p.x += f.get("drift", 0.0) * T.FLOAT_DRIFT * ease(k, 0.45)

	var half = JUA.get_string_size(f.text, LEFT, -1, size).x * 0.5 + 12.0
	if half * 2.0 < T.COLUMN_W: p.x = clampf(p.x, col_x() + half, col_x() + T.COLUMN_W - half)
	_draw_centered(JUA, p, f.text, size, Color(color, alpha), 9, Color(PAPER, alpha))


func _draw_candy_icon(grow: float) -> void :
	var half = 30.0 * grow
	draw_texture_rect(art.candy, Rect2(counter_spot() - Vector2(half, half), Vector2(half, half) * 2.0), false)

func _draw_hud() -> void :
	if shot_clean: return
	var cx = col_x()
	var top = T.HUD_TOP
	_draw_candy_icon(1.0 + 0.18 * counter_pop)
	var live = on_board()
	if live and not shot_bare: draw_style_box(boxes.clock_plate, Rect2(cx + 280.0, top - 2.0, 160.0, 64.0))

	if live and endless: _draw_shard(Vector2(cx + 538.0, top + 83.0), 18.0 * (1.0 + 0.25 * shard_pop))

	if area_left > 0.0 and live:
		var star: Texture2D = art.star
		var star_half = 24.0 * (1.0 + 0.2 * area_pop)
		draw_texture_rect(star, Rect2(Vector2(cx + 484.0, top + 26.0) - Vector2(star_half, star_half), Vector2(star_half, star_half) * 2.0), false)
		var bar = Rect2(cx + 516.0, top + 54.0, 176.0, 8.0)
		draw_rect(bar, Color(INK, 0.25))
		draw_rect(Rect2(bar.position, Vector2(bar.size.x * clampf(area_left / area_time(), 0.0, 1.0), bar.size.y)), STAR_TINT.darkened(0.25))

	if live and fever_on:
		var gauge = fever_bar()
		var on = fever_left > 0.0
		var full = clampf(fever_left / T.FEVER_TIME if on else float(fever) / fever_goal(), 0.0, 1.0)
		var beat = 0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * 9.0)
		draw_rect(gauge.grow(2.0), Color(PAPER, 0.7))
		draw_rect(gauge, Color(INK, 0.28))
		if full > 0.0:
			var tall = (2.0 if on else 1.5 * fever_pop)
			draw_rect(Rect2(gauge.position - Vector2(0.0, tall * 0.5), Vector2(gauge.size.x * full, gauge.size.y + tall)), 
				FEVER_GLOW.lerp(Color("fff3c4"), beat * 0.6) if on else FEVER_GLOW.darkened(0.12))

	var boss = king()
	if boss != null and live:
		var bar = king_bar()
		draw_style_box(boxes.bar_back, bar)
		var left = clampf(float(boss.hp) / boss.max_hp, 0.0, 1.0)
		if left > 0.0: draw_rect(Rect2(bar.position + Vector2(3.0, 3.0), Vector2(maxf(4.0, (bar.size.x - 6.0) * left), bar.size.y - 6.0)), WARN)


static func _text_order(a: Array, b: Array) -> bool:
	if a[2] != b[2]: return a[2] < b[2]
	if a[3] != b[3]: return a[3] < b[3]
	return a[4] < b[4]




var _grow_memo: = {}
func shown_size(d: Dictionary) -> int:
	var size: int = d.size

	if Lang.now != "ko" and not d.has("wave"):
		var fkey = [d.font.get_instance_id(), d.text, size, d.rect.size.x, "fit"]
		if not _grow_memo.has(fkey):
			if _grow_memo.size() > 4000: _grow_memo.clear()
			_grow_memo[fkey] = fit_size(d.font, d.text, size, d.rect.size.x, T.LANG_FIT_LEAST)
		if _grow_memo[fkey] < size: return _grow_memo[fkey]
	if size >= T.TEXT_GROW_TO or d.has("wave") or d.get("keep", false): return size
	var k = T.TEXT_GROW if size <= T.TEXT_GROW_FROM else lerpf(T.TEXT_GROW, 1.0, float(size - T.TEXT_GROW_FROM) / float(T.TEXT_GROW_TO - T.TEXT_GROW_FROM))
	var want = int(roundf(size * k))
	if want <= size: return size
	var font: Font = d.font
	var rect: Rect2 = d.rect
	var key = [font.get_instance_id(), d.text, size, rect.size]
	if _grow_memo.has(key): return _grow_memo[key]
	var now = font.get_string_size(d.text, LEFT, -1, size)
	var room = Vector2(maxf(now.x, (rect.size.x + now.x) * 0.5), maxf(now.y, (rect.size.y + now.y) * 0.5))
	var s = want
	while s > size:
		var g = font.get_string_size(d.text, LEFT, -1, s)
		if g.x <= room.x and g.y <= room.y: break
		s -= 1
	if _grow_memo.size() > 4000: _grow_memo.clear()
	_grow_memo[key] = s
	return s




func _draw_text(d: Dictionary, foot: Vector2 = Vector2.ZERO, squash: Vector2 = Vector2.ONE, part: int = 0) -> void :
	if d.has("wave"):
		_draw_logo(d, foot, squash)
		return
	var font: Font = d.font
	var size: int = shown_size(d)
	var rect: Rect2 = d.rect
	var wide = font.get_string_size(d.text, LEFT, -1, size).x
	var x = 0.0
	if d.align == CENTER: x = (rect.size.x - wide) * 0.5
	elif d.align == RIGHT: x = rect.size.x - wide
	var base = Vector2( - wide * 0.5, (font.get_ascent(size) - font.get_descent(size)) * 0.5)
	var pop: float = d.get("pop", 1.0)
	var mid = rect.position + Vector2(x + wide * 0.5, rect.size.y * 0.5)
	_dst(foot + (mid - foot) * squash, 0.0, Vector2(pop, pop) * squash)

	var a: float = d.get("alpha", 1.0)
	if part != 2 and d.get("outline", 0) > 0: draw_string_outline(font, base, d.text, LEFT, -1, size, d.outline, Color(d.edge, d.edge.a * a))
	if part != 1:
		if d.get("rainbow", false): _draw_rainbow_string(font, base, d.text, size, a)
		else: draw_string(font, base, d.text, LEFT, -1, size, Color(d.color, d.color.a * a))
		Lang.draw_potatoes(self, font, base, d.text, size, d.color.a * a)
	_dst(Vector2.ZERO)



const RAINBOW_INK = ["b8574f", "b8743a", "9c8726", "4f8a4c", "4472a8", "7a5ba8"]
const RAINBOW_LOOP: = 9.0
const RAINBOW_STEP: = 0.45
func rainbow_color(i: int, at: float = -1.0) -> Color:
	var t = (Time.get_ticks_msec() / 1000.0 if at < 0.0 else at) / RAINBOW_LOOP * RAINBOW_INK.size()
	var k = fposmod(t - i * RAINBOW_STEP, RAINBOW_INK.size())
	var lo = int(floorf(k))
	return Color(RAINBOW_INK[lo]).lerp(Color(RAINBOW_INK[(lo + 1) % RAINBOW_INK.size()]), k - lo)

func _draw_rainbow_string(font: Font, base: Vector2, text: String, size: int, a: float) -> void :
	var x = 0.0
	for i in range(text.length()):
		var ch = text[i]
		draw_string(font, base + Vector2(x, 0.0), ch, LEFT, -1, size, Color(rainbow_color(i), a))
		x += font.get_string_size(ch, LEFT, -1, size).x


static func _make_logo_font(gap: int = LOGO_GAP) -> FontVariation:
	var f = FontVariation.new()
	f.base_font = JUA
	f.fallbacks = [BODY]
	f.spacing_glyph = gap
	return f



func _draw_logo(d: Dictionary, foot: Vector2 = Vector2.ZERO, squash: Vector2 = Vector2.ONE) -> void :
	var font: Font = d.font
	var size: int = d.size
	var rect: Rect2 = d.rect
	var text: String = d.text

	var pop: float = d.get("pop", 1.0)
	if pop != 1.0 and squash == Vector2.ONE:
		foot = rect.get_center()
		squash = Vector2(pop, pop)
	var left = rect.position.x + (rect.size.x - font.get_string_size(text, LEFT, -1, size).x) * 0.5
	var base_y = rect.position.y + rect.size.y * 0.5 + (font.get_ascent(size) - font.get_descent(size)) * 0.5
	var now = Time.get_ticks_msec() / 1000.0
	var drop = Vector2(0.0, size * 0.07)
	var a: float = d.get("alpha", 1.0)

	for layer in range(4):
		for i in range(text.length()):
			var ch = text[i]
			var wide = font.get_string_size(ch, LEFT, -1, size).x
			var x = left + font.get_string_size(text.substr(0, i + 1), LEFT, -1, size).x - wide
			var n = i + int(d.wave)
			var bob = sin(now * 2.4 - n * 0.7) * size * 0.045
			var tilt = (0.05 if n % 2 == 0 else -0.04) + sin(now * 1.9 - n * 0.9) * 0.02
			_dst(foot + (Vector2(x + wide * 0.5, base_y + bob) - foot) * squash, tilt, squash)
			var at = Vector2( - wide * 0.5, 0.0)
			if layer == 0: draw_string_outline(font, at + drop, ch, LEFT, -1, size, d.outline, Color(INK, 0.22 * a))
			elif layer == 1: draw_string(font, at + drop, ch, LEFT, -1, size, Color(INK, 0.22 * a))
			elif layer == 2: draw_string_outline(font, at, ch, LEFT, -1, size, d.outline, Color(d.edge, d.edge.a * a))
			else: draw_string(font, at, ch, LEFT, -1, size, Color(d.color, d.color.a * a))
	_dst(Vector2.ZERO)


func _draw_centered(font: Font, at: Vector2, text: String, size: int, color: Color, outline: int, edge: Color) -> void :
	var wide = font.get_string_size(text, LEFT, -1, size).x
	var base = at + Vector2( - wide * 0.5, (font.get_ascent(size) - font.get_descent(size)) * 0.5)
	draw_string_outline(font, base, text, LEFT, -1, size, outline, edge)
	draw_string(font, base, text, LEFT, -1, size, color)
	Lang.draw_potatoes(self, font, base, text, size, color.a)



# ================= 第 7 个小游戏：打地鼠 / 때려라 =================

func whack_on() -> bool:
	return title and whack != null


const WHACK_HUD_H: = 104.0
const WHACK_DIFF_H: = 72.0


func whack_rect() -> Rect2:
	var vh: float = view().y
	var top: float = T.HUD_TOP + WHACK_HUD_H + 26.0
	var bottom: float = vh - 196.0
	var avail: float = maxf(320.0, bottom - top)
	var w: float = minf(T.COLUMN_W - 44.0, avail / 1.04)
	var h: float = w * 1.04
	var y: float = top + (avail - h) * 0.5
	return Rect2(Vector2(col_x() + (T.COLUMN_W - w) * 0.5, y), Vector2(w, h))


func whack_hole_rect(i: int) -> Rect2:
	var r: Rect2 = whack_rect()
	var cw: float = r.size.x / 3.0
	var ch: float = r.size.y / 3.0
	var i3: int = clampi(i, 0, 8)
	var col: int = i3 % 3
	var row: int = i3 / 3
	return Rect2(r.position.x + col * cw + 5.0, r.position.y + row * ch + 5.0, cw - 10.0, ch - 10.0)


func whack_diff_rect(d: int) -> Rect2:
	var r: Rect2 = whack_rect()
	var dw: float = (r.size.x - 32.0) / 3.0
	return Rect2(r.position.x + 8.0 + d * dw + 4.0, r.end.y + 54.0, dw - 8.0, WHACK_DIFF_H)


func whack_end_rect() -> Rect2:
	var r: Rect2 = whack_rect()
	var w: float = minf(r.size.x - 36.0, 560.0)
	var h: float = 560.0
	return Rect2(Vector2(r.get_center().x - w * 0.5, r.get_center().y - h * 0.5), Vector2(w, h))


func whack_units() -> int:
	return 0 if whack == null else whack.score_units()


func whack_end_btn_rects() -> Array:
	var e: Rect2 = whack_end_rect()
	var bw: float = (e.size.x - 92.0) * 0.5
	var by: float = e.end.y - 122.0
	return [Rect2(e.position.x + 30.0, by, bw, 84.0), Rect2(e.position.x + 62.0 + bw, by, bw, 84.0)]


func _whack_open() -> void:
	mini_pause = false
	games_open = false
	game_info_open = false
	whack_settled = false
	whack = Whack.new(seed_value, whack_diff)
	whack_in = 0.0
	whack_paid = 0
	whack_got = 0.0
	whack_prev = whack_best
	_mini_log_start("때려라")
	_picnic_start()


func _whack_step(delta: float) -> void:
	if whack == null: return
	whack_in += delta
	if mini_paused(): return
	if whack.end >= 0.0:
		whack.end += delta
		if not whack_settled:
			whack_settled = true
			_whack_record()
			_whack_pay()
			_save_mini_log("때려라 끝")
		return
	whack.step(delta)


func _whack_hit_fx(i: int, gain: int) -> void:
	var hr: Rect2 = whack_hole_rect(i)
	var p := Vector2(hr.get_center().x, hr.end.y - hr.size.y * 0.55)
	if gain > 0:
		_glitter(p, 12 if gain < 50 else 24, ["ffe08a", "fff3c4", "ff9ec4"])
	elif gain < 0:
		_glitter(p, 10, ["e8452c", "ffb199", "ffffff"])


func _whack_pay() -> void:
	if whack == null: return
	var due: int = whack_units() - whack_paid
	if due <= 0: return
	whack_paid += due
	_pass_add(due)
	whack_got = minf(whack_got + _give(due, T.MINI_FOOD_CUT), FOOD_MOST)
	_save_progress()


func _whack_record() -> void:
	if whack == null: return
	var beat: bool = whack.score > whack_best
	if beat:
		whack_best = whack.score
		whack_gold = whack.gold_hits
		_save_progress()
	# 打地鼠分数上服务器榜(中继自建 whack 板,结构对齐其它计分游戏)
	if whack.score >= 1:
		rank.offer("whack", {"score": whack.score, "gold": whack.gold_hits, "time": mini_seconds()})
	# 与其它小游戏对齐:破纪录发通行证奖励分
	if _pass_best(beat): _save_progress()


func _whack_close() -> void:
	if whack == null: return
	if not whack_settled:
		_whack_record()
		_whack_pay()
	whack = null
	whack_in = 0.0
	whack_settled = true
	_back_to_game(6)


func _draw_whack() -> void:
	if whack == null: return
	_dst(Vector2.ZERO)
	var r: Rect2 = whack_rect()

	_draw_flat(r.grow_individual(16.0, 18.0, 16.0, 22.0), Color("6da85f"), 46.0, Color(0.08, 0.18, 0.04, 0.24))
	_draw_flat(r.grow(7.0), Color("8ccb78"), 36.0)
	_draw_flat(r, Color("a88057"), 30.0)
	var soil: Texture2D = art.get("bg_field_soil")
	if soil != null:
		draw_texture_rect(soil, r.grow(-22.0), true, Color(1.0, 0.97, 0.93, 0.92))
	for k in range(5):
		var gy: float = r.position.y + r.size.y * (float(k) + 0.5) / 5.0
		_draw_flat(Rect2(r.position.x + 14.0, gy, r.size.x - 28.0, 4.0), Color(0.30, 0.19, 0.10, 0.13), 2.0)

	var clump: Texture2D = art.get("bg_field_clump")
	if clump != null:
		for k in range(6):
			var gx: float = r.position.x + r.size.x * (0.09 + 0.164 * float(k))
			var gw: float = 64.0 + 18.0 * float(k % 3)
			var gh: float = gw * float(clump.get_height()) / maxf(1.0, float(clump.get_width()))
			draw_texture_rect(clump, Rect2(gx - gw * 0.5, r.position.y - gh * 0.58, gw, gh), false)

	for i in range(9):
		_draw_whack_hole(i)

	for f in whack.flash:
		if int(f["v"]) == 0:
			continue
		var a: float = clampf(1.0 - float(f["age"]) / 0.85, 0.0, 1.0)
		var hr: Rect2 = whack_hole_rect(int(f["i"]))
		var cx: float = hr.get_center().x
		var cy: float = hr.end.y - hr.size.y * 0.62 - float(f["age"]) * 104.0
		var v: int = int(f["v"])
		var txt: String = "漏" if v == 0 else (("+" if v > 0 else "") + str(v))
		var col: Color = Color("7d5b3a") if v == 0 else (Color("f2a11c") if v > 0 else Color("e8452c"))
		col.a = a
		_draw_centered(ZH_FONT, Vector2(cx, cy), txt, 38 if v != 0 else 26, col, 9, Color(PAPER, a))

	_draw_whack_hud(r)
	if not mini_paused() and whack.end < 0.0:
		var pb: Rect2 = mini_pause_button().rect
		draw_style_box(boxes["button"], pb)
		_draw_centered(ZH_FONT, pb.get_center(), "暂停", 32, Color("fff6e2"), 8, Color(0.18, 0.09, 0.03, 0.62))
	_draw_whack_diff(r)
	if whack.end >= 0.0:
		_draw_whack_end(r)
	_dst(Vector2.ZERO)


func _draw_whack_hole(i: int) -> void:
	# 几何完全按原版打地鼠 CSS 的比例换算；全部绝对坐标 + 椭圆多边形，不依赖 draw_set_transform
	var hr: Rect2 = whack_hole_rect(i)
	var cx: float = hr.get_center().x
	var cw: float = hr.size.x
	var ch: float = hr.size.y
	var bot: float = hr.end.y

	# ── 1. 坑口（最底层）：草环 → 土丘 → 坑沿 → 坑内 → 坑底
	var pit_cy: float = bot - ch * 0.21
	var prx: float = cw * 0.36
	var pry: float = ch * 0.13
	draw_colored_polygon(oval(Vector2(cx, pit_cy + pry * 0.12), prx * 1.34, pry * 1.42, 0.0, TAU, 44), Color("82cf8c"))
	draw_colored_polygon(oval(Vector2(cx, pit_cy + pry * 0.12), prx * 1.22, pry * 1.30, 0.0, TAU, 44), Color("6cc178"))
	draw_colored_polygon(oval(Vector2(cx, pit_cy + pry * 0.16), prx * 1.14, pry * 1.10, 0.0, TAU, 40), Color("b98f63"))
	draw_colored_polygon(oval(Vector2(cx, pit_cy), prx * 1.02, pry * 0.98, 0.0, TAU, 40), Color("8a6440"))
	draw_colored_polygon(oval(Vector2(cx, pit_cy + pry * 0.08), prx * 0.86, pry * 0.82, 0.0, TAU, 36), Color("432c1c"))
	draw_colored_polygon(oval(Vector2(cx, pit_cy + pry * 0.18), prx * 0.62, pry * 0.56, 0.0, TAU, 36), Color("22150e"))

	var ph: String = str(whack.holes[i].phase)
	if ph == "":
		_whack_lip(cx, cw, ch, bot)
		return

	# ── 2. 角色（中层）：原版 .mole-wrap 宽 84%，底边压进草丘里，硬切边被草吃掉
	var kind: int = int(whack.holes[i].kind)
	var anim: String = whack.anim_of(i)
	var fidx: int = whack.frame_of(i)
	var tex: Texture2D = art.get("%s_%02d" % [anim, fidx])
	if tex == null:
		tex = art.get("%s_00" % anim)
	var s_bot: float = bot - ch * 0.06
	if tex != null:
		var sw: float = cw * 0.84
		var sh: float = sw * float(tex.get_height()) / maxf(1.0, float(tex.get_width()))
		var sq: float = whack.squash_of(i)
		var dw: float = sw * sq
		var dh: float = sh / sq
		var tint: Color = Color.WHITE
		if kind == 1:
			tint = Color(1.22, 1.10, 0.72)
		var wf: float = whack.flash_white(i)
		if wf > 0.0:
			tint = tint.lerp(Color(2.2, 2.2, 2.2), wf * 0.8)
		draw_texture_rect(tex, Rect2(cx - dw * 0.5, s_bot - dh, dw, dh), false, tint)

	# ── 3. 金色光环（金色露帕脚下）
	if kind == 1:
		var glow: float = whack.fully_up(i)
		draw_colored_polygon(oval(Vector2(cx, s_bot - ch * 0.10), cw * 0.34, ch * 0.11, 0.0, TAU, 30),
			Color(1.0, 0.84, 0.30, 0.22 * glow))

	# ── 4. 草丘前沿（最前）：半椭圆绿丘，两端自然收尖，不要竖直硬边
	_whack_lip(cx, cw, ch, bot)


func _whack_lip(cx: float, cw: float, ch: float, bot: float) -> void:
	var lip_cy: float = bot + ch * 0.04
	var lrx: float = cw * 0.56
	var lry: float = ch * 0.16
	draw_colored_polygon(oval(Vector2(cx, lip_cy), lrx, lry, PI, TAU, 44), Color("6cc178"))
	draw_polyline(oval(Vector2(cx, lip_cy), lrx, lry, PI, TAU, 44), Color("8ede9a"), 4.0, true)

func _draw_whack_hud(r: Rect2) -> void:
	var hb := Rect2(r.position.x - 6.0, T.HUD_TOP + 8.0, r.size.x - 194.0, WHACK_HUD_H)
	_draw_flat(hb, Color("fbf3e0"), 30.0, Color(0.12, 0.06, 0.02, 0.26))
	var row1: float = hb.position.y + 42.0
	var row2: float = hb.position.y + 78.0
	var left: float = hb.position.x + hb.size.x * 0.17
	var mid: float = hb.get_center().x
	var right: float = hb.position.x + hb.size.x * 0.83

	var tm: int = maxi(0, int(ceilf(whack.time_left)))
	var cc: Color = WARN if tm <= 10 else INK
	_draw_centered(JUA, Vector2(left, row1), "%d:%02d" % [tm / 60, tm % 60], 48, cc, 9, PAPER)
	_draw_centered(JUA, Vector2(mid, row1), str(whack.score), 58, INK, 9, PAPER)
	_draw_centered(JUA, Vector2(right, row1), "x%d" % whack.combo, 46, Color("e8811f") if whack.combo >= 2 else Color(INK, 0.45), 9, PAPER)

	_draw_centered(ZH_FONT, Vector2(left, row2), "剩余", 22, Color(INK, 0.55), 0, PAPER)
	_draw_centered(ZH_FONT, Vector2(mid, row2), "分数", 22, Color(INK, 0.55), 0, PAPER)
	_draw_centered(ZH_FONT, Vector2(right, row2), "连击", 22, Color(INK, 0.55), 0, PAPER)


func _draw_whack_diff(r: Rect2) -> void:
	var names: Array = ["简单", "普通", "困难"]
	for d in range(3):
		var dr: Rect2 = whack_diff_rect(d)
		var on: bool = d == whack.difficulty
		_draw_flat(dr, Color(0.16, 0.09, 0.05, 0.28) if not on else Color("e2a63a"), 22.0)
		if on:
			_draw_flat(dr.grow(-6.0), Color("ffd977"), 17.0)
		_draw_centered(ZH_FONT, dr.get_center(), names[d], 32, INK if on else Color(PAPER, 0.92), 0, PAPER)


func _draw_whack_end(r: Rect2) -> void:
	var e: Rect2 = whack_end_rect()
	var k: float = clampf(whack.end / 0.24, 0.0, 1.0)
	draw_rect(Rect2(Vector2.ZERO, view()), Color(INK, 0.34 * k))
	boxes.popup.modulate_color = Color(1.0, 1.0, 1.0, k)
	draw_style_box(boxes.popup, e)
	boxes.popup.modulate_color = Color.WHITE

	var good: bool = whack.score >= 240
	var ok: bool = whack.score >= 110
	var pic: String = "lupa_strong" if good else ("result_eat" if ok else "lupa_sad")
	var tex: Texture2D = tower_tex(pic)
	if tex != null:
		var ph: float = e.size.y * 0.24
		var pw: float = ph * float(tex.get_width()) / maxf(1.0, float(tex.get_height()))
		draw_texture_rect(tex, Rect2(e.get_center().x - pw * 0.5, e.position.y + 18.0, pw, ph), false)

	var br: Array = whack_end_btn_rects()
	draw_style_box(boxes["button_primary"], br[0])
	draw_style_box(boxes["button"], br[1])
	_draw_centered(ZH_FONT, br[0].get_center(), "再来一局", 32, INK, 0, PAPER)
	_draw_centered(ZH_FONT, br[1].get_center(), "关闭", 32, INK, 0, PAPER)

	var cx: float = e.get_center().x
	_draw_centered(ZH_FONT, Vector2(cx, e.position.y + 208.0), "打地鼠结束", 50, INK, 12, PAPER)
	_draw_centered(JUA, Vector2(cx, e.position.y + 272.0), comma(whack.score), 76, GOLD, 12, PAPER)
	_draw_centered(JUA, Vector2(cx, e.position.y + 336.0),
		"最高 %s · 命中 %d · 金色 %d · 黑影 %d" % [comma(whack_best), whack.hits, whack.gold_hits, whack.bad_hits],
		24, Color(INK, 0.78), 8, PAPER)
	var beat: bool = whack.score > whack_prev and whack_prev > 0
	var gain: int = whack_units()
	if beat:
		_draw_centered(ZH_FONT, Vector2(cx, e.position.y + 382.0), "新纪录！", 30, Color("e8811f"), 9, PAPER)
	elif gain > 0:
		_draw_centered(JUA, Vector2(cx, e.position.y + 382.0), "红薯 +%s" % big_text(gain), 30, INK, 8, PAPER)
