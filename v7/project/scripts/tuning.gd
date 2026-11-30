extends RefCounted




const COLUMN_W: = 720.0
const GROUND_H: = 260.0
const HUD_TOP: = 26.0
const NOTCH_MOST: = 160.0

const SAFE_LINE: = 104.0
const SAFE_ALPHA: = 0.12
const SAFE_SIDE: = 40.0



const SAFE_RUSH: = 5.0



const FPS_CHOICES: = [30, 60, 120]
const FPS_DEFAULT: = 60


const TEXT_GROW: = 1.2
const TEXT_GROW_FROM: = 24
const TEXT_GROW_TO: = 36

const LANG_FIT_LEAST: = 0.75


const POTATOES: = 10


const POTATO_CANDY_STAGGER: = 0.06

const POTATO_CANDY_EVERY: = 5.0
const POTATO_CANDY: = 1


const POTATO_FULL: = 10
const POTATO_FULL_BONUS: = 50.0
const POTATO_MORE_BONUS: = 10.0
const POTATO_HOP: = 0.42
const POTATO_JUMP: = 14.0
const POTATO_ICONS: = 3
const POTATO_POP: = 0.75
const RUN_SPEED: = 330.0
const OVER_WAIT: = 1.0
const PANEL_GUARD: = 0.45

const BREATH_PUSH: = 0.1
const BREATH_REST: = 1.2
const BREATH_EVERY: = 6.0






const TAP_AREA: = 0.4762

const TAP_MOST: = 3
const SPREAD_MOST: = 2



const TAP_ONE: = 1
const TAP_ONE_TEXT: = "눌러 잡아요"
const FINGER_SLACK: = 18.0
const AREA_RADIUS: = 105.0
const AREA_BODY: = 0.3
const POWER: = 1

const KNOCK: = 0.007
const FLASH: = 0.14
const CATCH_TIME: = 0.26







const PC_SWEEP: = 0.08
const PC_SWEEP_SAME: = 0.25



const PC_AD_X: = 52.0
const PC_AD_X_SLACK: = 10.0
const PC_AD_BURST: = [2, 3]
const PC_AD_BURST_ENDLESS: = [2, 4]


const PC_HP_LESS: = 2


const STAR_FIRST: = 18.0
const STAR_GAP_MIN: = 26.0
const STAR_GAP_MAX: = 40.0

const PHONE_STAR_GAP: = 1.3
const STAR_FALL: = 4.6
const STAR_SIZE: = 104.0
const STAR_SLACK: = 26.0
const AREA_TIME: = 8.0
const AREA_ENDING: = 2.0


const COMBO_WINDOW: = 1.6
const COMBO_STEP: = 0.01
const COMBO_CAP: = 100
const PITCH_STEP: = 0.022
const PITCH_STEPS: = 16


const ZEST_EVERY: = 25
const ZEST_MOST: = 4
const ZEST_PACE: = 0.1




const PERFECT_BONUS: = 150
const COMBO_GIFT_EVERY: = 100
const COMBO_GIFT: = 60
const COMBO_GIFT_TOP: = 5





const FEVER_NEED: = 40
const FEVER_GROW: = 20
const FEVER_MOST: = 160
const FEVER_TIME: = 7.0
const FEVER_CANDY: = 2.0
const FEVER_POP: = 110.0





























const KINDS = {
	"basic": {"name": "루뺘", "art": ["lupa_basic", "lupa_extra3", "lupa_extra5"], "hp": 1, "fall": 6.4, "size": 128.0, "value": 1, "weight": 100.0, 
		"from": 0.0, "plain": true, "tip": "눌러서 잡아요"}, 
	"fast": {"name": "날쌘 루뺘", "art": ["lupa_weak"], "hp": 1, "fall": 3.4, "size": 112.0, "value": 2, "weight": 34.0, "from": 12.0, 
		"plain": true, "tip": "아주 빨리 떨어져요"}, 
	"tank": {"name": "튼튼 루뺘", "art": ["lupa_strong"], "hp": 6, "fall": 9.5, "size": 168.0, "value": 5, "weight": 20.0, "from": 47.0, 
		"tip": "튼튼해서 여러 번 눌러야 해요"}, 
	"twin": {"name": "쌍둥 루뺘", "art": ["lupa_splitter"], "hp": 1, "fall": 6.8, "size": 140.0, "value": 2, "weight": 24.0, "from": 31.0, 
		"split": "twinlet", "plain": true, "tip": "잡으면 꼬마 둘로 갈라져요"}, 
	"twinlet": {"name": "꼬마 쌍둥 루뺘", "art": ["lupa_splitter"], "hp": 1, "fall": 4.0, "size": 84.0, "value": 1, "weight": 0.0, "from": 0.0, 
		"plain": true, "dex": "쌍둥 루뺘에서 갈라져 나와요"}, 
	"sleep": {"name": "잘자 루뺘", "art": ["lupa_sleep"], "hp": 2, "fall": 14.0, "size": 150.0, "value": 4, "weight": 18.0, "from": 68.0, 
		"wake": 0.21, "tip": "첫 누름엔 깨기만 해요 · 깨면 빨라져요", "meet": "두 번 눌러요"}, 
	"zig": {"name": "쌩쌩 루뺘", "art": ["lupa_skirmisher"], "hp": 1, "fall": 6.0, "size": 112.0, "value": 3, "weight": 22.0, "from": 88.0, 
		"sway": [120.0, 165.0], "turns": [1.6, 2.4], "plain": true, "tip": "좌우로 왔다 갔다 해요"}, 
	"bomb": {"name": "펑 루뺘", "art": ["lupa_waterer"], "hp": 1, "fall": 7.2, "size": 128.0, "value": 2, "weight": 15.0, "from": 101.0, 
		"burst": 175.0, "most": 2, "tip": "잡으면 펑! 주변 루뺘도 맞아요", "meet": "잡으면 주변도 펑!"}, 
	"burrow": {"name": "땅굴 루뺘", "art": ["lupa_burrower"], "hp": 1, "fall": 5.4, "size": 128.0, "value": 3, "weight": 16.0, "from": 115.0, 
		"dig": 3.0, "out": 1.5, "steal": 2, "one": true, "tip": "파고 나오면 눌러서 잡아요 · 놓치면 고구마 2개", "meet": "파고 나오면 눌러요"}, 
	"guard": {"name": "방패 루뺘", "art": ["lupa_guard"], "hp": 1, "fall": 9.5, "size": 136.0, "value": 4, "weight": 18.0, "from": 129.0, 
		"shield": [1.3, 1.8], "tip": "방패를 내렸을 때 눌러요"}, 
	"ward": {"name": "할로윈 루뺘", "art": ["lupa_barrier"], "hp": 2, "fall": 9.0, "size": 140.0, "value": 5, "weight": 10.0, "from": 142.0, 
		"ward": 200.0, "most": 1, "tip": "주변을 지켜요 · 얘부터 잡아야 해요", "meet": "얘부터 잡아요"}, 
	"fish": {"name": "낚시 루뺘", "art": ["lupa_drummer"], "hp": 4, "fall": 5.8, "size": 150.0, "value": 6, "weight": 11.0, "from": 156.0, 
		"fish": [0.42, 4.5], "most": 2, "tip": "낚싯줄로 고구마를 훔쳐요 · 그 전에 잡아요", "meet": "낚기 전에 잡아요"}, 
	"sad": {"name": "슬픈 루뺘", "art": ["lupa_sad"], "hp": 1, "fall": 10.0, "size": 156.0, "value": 6, "weight": 13.0, "from": 172.0, 
		"soothe": 0.35, "most": 2, "tip": "꾹 눌러서 달래 줘요"}, 
	"cool": {"name": "멋쟁이 루뺘", "art": ["elite_1"], "hp": 1, "fall": 3.6, "size": 140.0, "value": 30, "weight": 2.0, "from": 47.0, "rare": true, 
		"tip": "드물게 와요 · 아주 빨라요", "meet": "아주 빨라요"}, 
	"sweet": {"name": "사탕 루뺘", "art": ["lupa_extra1"], "hp": 2, "fall": 6.0, "size": 132.0, "value": 20, "weight": 2.5, "from": 0.0, "rare": true, 
		"tip": "드물게 와요 · 별사탕을 듬뿍", "meet": "별사탕을 듬뿍"}, 
	"spud": {"name": "고구마 루뺘", "art": ["elite_3"], "hp": 3, "fall": 7.6, "size": 150.0, "value": 10, "weight": 1.6, "from": 47.0, "rare": true, 
		"replant": 1, "tip": "잡으면 고구마를 하나 다시 심어요"}, 
	"heart": {"name": "콩닥 루뺘", "art": ["lupa_extra2"], "hp": 12, "fall": 6.0, "size": 150.0, "value": 40, "weight": 1.2, "from": 60.0, "rare": true, 
		"most": 1, "steal": 0, "mash": [0.42, 3.5], "mash_candy": 3, "tip": "마구 연타해요 · 누를 때마다 별사탕이 톡", "meet": "마구 연타해요"}, 
	"chief": {"name": "대장 루뺘", "art": ["elite_poison"], "hp": 24, "fall": 18.0, "size": 240.0, "value": 80, "weight": 0.0, "from": 0.0, "king": true, 
		"chief": true, "steal": 2, "dex": "중간 보스 · 맞으면 폴짝 뛰어요", "tip": "맞으면 폴짝 뛰어요 · 그림자 자리에 내려앉아요", "meet": "맞으면 폴짝 뛰어요"}, 
	"king": {"name": "왕 루뺘", "art": ["boss"], "hp": 70, "fall": 45.0, "size": 300.0, "value": 200, "weight": 0.0, "from": 0.0, "king": true, 
		"dex": "마지막 웨이브에 와요 · 마구 눌러요", "tip": "마구 눌러요"}, 
	"king_sack": {"name": "자루 왕 루뺘", "art": ["boss_dash"], "hp": 70, "fall": 45.0, "size": 300.0, "value": 200, "weight": 0.0, "from": 0.0, 
		"king": true, "sway": [150.0, 150.0], "turns": [2.2, 2.2], "dex": "무한에서 와요 · 크게 오가요", "tip": "크게 오가요 · 마구 눌러요", "meet": "마구 눌러요"}, 
	"king_candy": {"name": "사탕 왕 루뺘", "art": ["boss_candy"], "hp": 70, "fall": 45.0, "size": 300.0, "value": 600, "weight": 0.0, "from": 0.0, 
		"king": true, "dex": "무한에서 와요 · 별사탕을 듬뿍", "tip": "별사탕을 듬뿍 줘요 · 마구 눌러요", "meet": "마구 눌러요"}, 
	"king_twin": {"name": "겹친 왕 루뺘", "art": ["boss_split"], "hp": 70, "fall": 45.0, "size": 300.0, "value": 200, "weight": 0.0, "from": 0.0, 
		"king": true, "split": "twinlet", "split_n": 6, "dex": "무한에서 와요 · 잡으면 꼬마가 우르르", "tip": "잡으면 꼬마가 우르르 · 마구 눌러요", "meet": "마구 눌러요"}, 

	"sneak": {"name": "살금 루뺘", "art": ["elite_2"], "hp": 1, "fall": 15.0, "size": 150.0, "value": 3, "weight": 0.0, "from": 54.0, "sneak": true, 
		"sway": [4.0, 10.0], "tip": "느낌표 쪽에서 몰래 다가와요"}
}

const KING_ORDER = ["king_sack", "king_candy", "king_twin", "king"]

const NEW_BOOST: = 2.0
const NEW_TIME: = 14.0


const SPLIT_CEIL: = 0.35
const SPLIT_HOP: = 0.1
const SPLIT_TIME: = 0.35
const SPLIT_SIDE: = 112.0
const SHIELD_TELL: = 0.4

const GOLD_CHANCE: = 0.03
const GOLD_VALUE: = 25
const GOLD_FALL: = 0.8
const GOLD_DEX: = "드물게 금빛으로 와요 · 별사탕 듬뿍"


const DIG_TELL: = 1.2

const DIG_MARK_UP: = 150.0
const DIG_MARK: = 42.0
const DIG_SINK: = 0.55
const SAD_DRAIN: = 2.0
const WARN_AT: = 0.72






const WAVE_LEN: = 42.5
const WAVES: = 7
const RUN_TIME: = 300.0
const WAVE_REST: = 3.0




const BANNER_TIME: = 2.2
const SHOUT_TIME: = 1.0









const RUSH_FROM: = 20.0
const HEAT_AT: = 210.0
const GROUP_BEND: = 0.6


const GROUP_GAP_START: = 1.5
const GROUP_GAP_END: = 1.1
const GROUP_MIN_START: = 2
const GROUP_MAX_START: = 4
const GROUP_MIN_END: = 6
const GROUP_MAX_END: = 11
const GROUP_STAGGER: = 1.4
const GROUP_CURVE: = 1.6
const FALL_END: = 0.86
const ENDLESS_GAP: = 0.92
const ENDLESS_FALL: = 0.96
const FALL_FLOOR: = 0.54
const ENDLESS_GROW: = 45.0


const ENDLESS_GAP_LATE: = 0.96
const ENDLESS_GROW_LATE: = 90.0
const GROUP_CAP: = 14











const PHONE_HP_GROW: = 240.0








const ENDLESS_HP_RISE: = 1.08






const SIDE_FROM: = 0.0
const SIDE_SHARE_START: = 0.3
const SIDE_SHARE_END: = 0.5
const SIDE_HIGH: = [0.1, 0.4]
const SIDE_TIME: = 0.45






const SNEAK_TELL: = 0.9
const SNEAK_HIGH: = [0.56, 0.68]
const SNEAK_SLIDE: = 0.8
const SNEAK_IN: = [100.0, 250.0]
const SNEAK_GAP_START: = 9.0
const SNEAK_GAP_END: = 4.0
const SNEAK_GAP_FLOOR: = 2.2
const SNEAK_PAIR_FROM: = 129.0
const SNEAK_PAIR: = 0.4


const KING_AT: = 255.0
const KING_ENTER: = 1.4
const KING_TOP: = 440.0
const KING_ROARS: = 2
const KING_ROAR_TIME: = 1.6
const KING_STEAL: = 3
const KING_CROWD: = 0.5


const BOSS_EVERY: = 60.0




const KING_CARDS: = 3
const BOSS_EVERY_LATE: = 40.0
const KING_GROW: = 1.31


const BOSS_HP_PLUS: = 3
const BOSS_HP_HELL: = 10









const CHIEF_IN: = 20.0
const CHIEF_HP: = [14, 18, 24, 30, 36]
const CHIEF_LEAP_HITS: = 6
const CHIEF_LEAP_TELL: = 0.3
const CHIEF_LEAP_TIME: = 0.5
const CHIEF_LEAP_HIGH: = 120.0
const CHIEF_LEAP_MIN: = 180.0
const CLEAR_WAIT: = 2.4









const SPICY = [
	{"name": "매운맛 1", "line": "새 루뺘가 일찍 와요", "candy": 20.0}, 
	{"name": "매운맛 2", "line": "루뺘가 더 빨리 떨어져요", "candy": 40.0}, 
	{"name": "매운맛 3", "line": "떼가 더 커요", "candy": 70.0}, 
	{"name": "매운맛 4", "line": "왕이 더 튼튼해요", "candy": 100.0}, 
	{"name": "매운맛 5", "line": "고구마가 둘 적어요", "candy": 150.0}, 
	{"name": "지옥 모드", "line": "루뺘가 훨씬 많이 와요", "candy": 210.0}
]
const SPICY_EARLY: = 0.6
const SPICY_FALL: = 0.88
const SPICY_GROUP: = 1
const SPICY_KING_HP: = 1.5
const SPICY_ROARS: = 1
const SPICY_POTATOES: = 2
const SPICY_HELL_GROUP: = 2
const SPICY_HELL_GAP: = 0.85


















const AUGMENTS = {
	"area_time": {"name": "오래 가는 별빛", "desc": "범위 공격 시간 +%s초", "value": 3.0, "tier": "common"}, 
	"area_size": {"name": "큰 원", "desc": "누르기 원 크기 +%s%%", "value": 10.0, "tier": "common"}, 
	"star": {"name": "별똥별 비", "desc": "반짝 별이 %s%% 더 자주 내려옴", "value": 30.0, "tier": "common"}, 
	"power": {"name": "꾹 누르기", "desc": "한 번 누를 때 체력 %s 더 깎음", "value": 1.0, "tier": "rare"}, 
	"finger": {"name": "넓은 손끝", "desc": "조금 빗나가도 잡힘 (너비 +%s)", "value": 8.0, "tier": "common"}, 
	"combo": {"name": "숨 고르기", "desc": "콤보가 끊기기까지 +%s초", "value": 0.8, "tier": "common"}, 
	"candy": {"name": "단맛 듬뿍", "desc": "잡을 때 별사탕 +%s%%", "value": 25.0, "tier": "common"}, 
	"slow": {"name": "느긋한 하늘", "desc": "루뺘가 떨어지는 시간 +%s%%", "value": 10.0, "tier": "rare"}, 
	"replant": {"name": "다시 심기", "desc": "빼앗긴 고구마를 %s개까지 다시 심음", "value": 2.0, "tier": "common"}, 
	"gold": {"name": "황금 손님", "desc": "황금 루뺘가 %s배 자주 나옴", "value": 2.0, "tier": "common"}, 

	"pop": {"name": "펑펑 손끝", "desc": "잡을 때 %s%% 확률로 둘레가 펑", "value": 7.0, "tier": "rare"}, 
	"scare": {"name": "기름진 밭", "desc": "꽉 찬 밭은 별사탕 %s배 · 빈 칸엔 %s초마다 고구마", "value": 2.0, "also": 40.0, "tier": "rare"}, 
	"king": {"name": "왕 사냥꾼", "desc": "왕 루뺘에게 누름 피해 %s배", "value": 2.0, "tier": "common"}, 
	"luck": {"name": "행운의 별", "desc": "행운 +%s (높은 등급 · 아이템이 잘 나옴)", "value": 5.0, "tier": "common"}, 
	"regular": {"name": "단골 손님", "desc": "상점 값 −%s%% (친구도)", "value": 15.0, "tier": "common"}, 

	"busy": {"name": "바쁜 친구들", "desc": "친구 · 지킴이 루뺘 쿨타임 −%s%%", "value": 10.0, "tier": "rare"}, 
	"strong": {"name": "힘센 친구들", "desc": "쾅쾅 루뺘 · 짝꿍 펑 %s대 더 · 지킴이 루뺘 %s마리 더", "value": 1.0, "also": 1.0, "tier": "rare"}, 
	"cards": {"name": "넉넉한 고르기", "desc": "단련 카드가 %s장 더 나옴", "value": 1.0, "tier": "rare"}, 
	"feverish": {"name": "피버 체질", "desc": "피버 눈금 −%s%%", "value": 25.0, "tier": "rare"}, 
	"artisan": {"name": "아이템 장인", "desc": "얼음 · 든든빵 시간 +%s%%", "value": 50.0, "tier": "rare"}, 

	"galaxy": {"name": "은하수", "desc": "별을 주우면 화면의 루뺘 모두에게 %s대", "value": 1.0, "tier": "rare", "need": ["area_time", "area_size"]}, 
	"fireworks": {"name": "폭죽 손끝", "desc": "원래 여러 번 누르는 루뺘는 잡을 때 %s%% 펑", "value": 100.0, "tier": "rare", "need": ["power", "pop"]}, 
	"gold_candy": {"name": "황금 사탕", "desc": "황금 루뺘를 잡으면 고구마 %s개 다시 심음", "value": 1.0, "tier": "rare", "need": ["candy", "gold"]}, 
	"starlit": {"name": "느긋한 별빛", "desc": "범위 공격 동안 루뺘가 %s%% 느려짐", "value": 40.0, "tier": "rare", "need": ["slow", "star"]}, 
	"beat": {"name": "신바람 박자", "desc": "콤보 %s마다 고구마 하나 다시 심음", "value": 50.0, "tier": "rare", "need": ["combo", "finger"]}, 
	"sturdy": {"name": "튼튼한 밭", "desc": "고구마를 뺏길 때 루뺘가 %s배 더 물러남", "value": 2.0, "tier": "rare", "need": ["scare", "replant"]}, 

	"chain": {"name": "번개 손끝", "desc": "잡을 때마다 곁의 루뺘 %s마리에게 번개", "value": 2.0, "tier": "legend"}, 
	"spud": {"name": "고구마 대포", "desc": "밭이 별사탕을 낼 때 고구마마다 %s발 쏨", "value": 1.0, "tier": "legend"}, 
	"jackpot": {"name": "대박 손", "desc": "잡을 때 %s%% 확률로 별사탕 %s배", "value": 15.0, "also": 5.0, "tier": "legend"}, 

	"midas": {"name": "황금 손길", "desc": "콤보 %s마다 루뺘 최대 %s마리가 황금", "value": 100.0, "also": 10.0, "tier": "legend"}, 
	"harvest": {"name": "대풍년", "desc": "밭이 별사탕을 %s배 빨리 냄", "value": 2.0, "tier": "legend"}, 


	"spread": {"name": "범위 손끝", "desc": "누르기 한 번에 %s마리까지 잡음", "value": 0.0, "tier": "legend", "phone": true}
}


const AUG_TIERS = {
	"common": {"name": "일반", "chance": 50.0, "luck": -1.0, "near": ["rare", "legend"]}, 
	"rare": {"name": "희귀", "chance": 35.0, "luck": 0.6, "near": ["common", "legend"]}, 
	"legend": {"name": "전설", "chance": 15.0, "luck": 0.4, "near": ["rare", "common"]}
}





const LUCK_CATCH: = 0.3
const LUCK_ITEM: = 2.0
const LUCK_MOST: = 30



const RANGE_NEED: = 4.0
const RANGE_SHORT: = 5.0
const RANGE_FLOOR: = 25.0
const CHAIN_REACH: = 260.0
const PAIR_WEIGHT: = 2.0
const AUG_CARDS: = 3
const AUG_GUARD: = 0.5
const POP_RADIUS: = 150.0









const CANDY_PER_SHARD: = 1000
const SHARD_SECONDS: = 10.0
const SHARD_CATCHES: = 50
const SHARD_KING: = 10

















const CLEAR_SECONDS: = 375.0
const CLEAR_TAPS: = 1875.0
const SPICY_FOOD: = 0.2

const SPICY_HELL_FOOD: = 1.35
const SPICY_SHARDS: = 0.5


const FAIL_SHARE: = 0.75



const ENDLESS_FOOD: = 1.0
const CLEAR_SHARDS: = 60
const JAR_SHARE: = 100.0



const MINI_FOOD_CUT: = 0.8
const CLING_FOOD_CUT: = 0.6


const OLD_SHARD_FOOD: = 100.0












const MARKET = {
	"candy": {"name": "달콤한 손", "desc": "별사탕 +%s%%", "unit": "%", "value": 10.0, "most": 0, "open": 5, "cost": 500, "grow": 1.8}, 
	"area_time": {"name": "별빛 모으기", "desc": "범위 공격 시간 +%s초", "unit": "초", "value": 1.5, "most": 0, "open": 4, "cost": 600, "grow": 2.0}, 
	"area_size": {"name": "커지는 원", "desc": "누르기 원 +%s%%", "unit": "%", "value": 5.0, "most": 0, "open": 4, "cost": 600, "grow": 2.0}, 
	"finger": {"name": "날쌘 손끝", "desc": "빗나가도 잡히는 너비 +%s", "unit": "", "value": 5.0, "most": 0, "open": 3, "cost": 400, "grow": 2.0}, 
	"combo": {"name": "끈기", "desc": "콤보 유지 +%s초", "unit": "초", "value": 0.3, "most": 0, "open": 3, "cost": 450, "grow": 2.0}, 
	"potato": {"name": "고구마 심기", "desc": "빈 칸에 고구마 %s개", "unit": "개", "value": 1.0, "most": 0, "cost": 400, "grow": 1.6}, 
	"clover": {"name": "네잎 클로버", "desc": "행운 +%s (높은 등급 · 아이템)", "unit": "", "value": 3.0, "most": 0, "open": 5, "cost": 500, "grow": 1.8}
}






const PHONE_SWAP: = "area_size"
const PHONE_WARE: = {"hard": {"name": "단단한 손끝", "desc": "여러 번 누르는 루뺘에게 +%s대", "unit": "대", "value": 0.1, "most": 0, "open": 5, "cost": 300, "grow": 1.35}}




const MARKET_MORE = {
	"sugar": {"name": "왕사탕 손", "desc": "별사탕 +%s%%", "unit": "%", "value": 20.0, "most": 0, "cost": 3000, "grow": 1.8}, 
	"gold": {"name": "황금 미끼", "desc": "황금 루뺘가 %s%% 더 자주 나옴", "unit": "%", "value": 50.0, "most": 0, "cost": 2500, "grow": 1.8}, 
	"fever": {"name": "피버 사탕", "desc": "피버 눈금 −%s%%", "unit": "%", "sign": "−", "value": 10.0, "most": 0, "cost": 2500, "grow": 1.8}, 
	"slow": {"name": "산들바람", "desc": "루뺘가 떨어지는 시간 +%s%%", "unit": "%", "value": 5.0, "most": 0, "cost": 3000, "grow": 2.0}, 
	"busy": {"name": "친구 간식", "desc": "친구 · 지킴이 루뺘 쿨타임 −%s%%", "unit": "%", "sign": "−", "value": 4.0, "most": 0, "cost": 2500, "grow": 1.8}, 
	"item": {"name": "아이템 상자", "desc": "얼음 · 든든빵 시간 +%s%%", "unit": "%", "value": 20.0, "most": 0, "cost": 2000, "grow": 1.8}
}
const CART_STAY: = 5.0
const CART_DROP: = 0.55
const CART_ENDLESS_EVERY: = 60.0
const CART_SIZE: = 200.0










const UPGRADES = {
	"potatoes": {"name": "넓은 밭", "desc": "고구마 +%s개", "unit": "개", "value": 1.0, "most": 4, "cost": 15, "grow": 2.0}, 
	"reroll": {"name": "다시 뽑기", "desc": "판마다 단련 다시 뽑기 +%s번", "unit": "번", "value": 1.0, "most": 3, "cost": 20, "grow": 2.5}, 
	"grab": {"name": "한 줌 더", "desc": "누르기 한 번에 +%s마리 더 잡음", "phone_desc": "범위 손끝을 고른 판에 +%s마리 더", "unit": "마리", "value": 1.0, "most": 3, 
		"cost": 150, "grow": 3.0}, 
	"buddy": {"name": "지킴이 루뺘", "desc": "급한 루뺘를 대신 잡는 친구 · 끝 단계는 둘씩", "most": 5, "cost": 15, "grow": 2.0}, 




	"purse": {"name": "비상금", "desc": "판을 시작할 때 별사탕 +%s", "unit": "", "value": 150.0, "most": 3, "cost": 30, "grow": 2.0}, 
	"deal": {"name": "흥정", "desc": "상점 값 −%s%% (친구도)", "unit": "%", "sign": "−", "value": 5.0, "most": 3, "cost": 40, "grow": 2.0}, 
	"charm": {"name": "행운 부적", "desc": "행운 +%s (높은 등급 · 아이템)", "unit": "", "value": 2.0, "most": 3, "cost": 50, "grow": 2.0}, 
	"starcall": {"name": "별 부르기", "desc": "반짝 별이 %s%% 더 자주 내려옴", "unit": "%", "value": 10.0, "most": 3, "cost": 40, "grow": 2.0}
}







const LOOKS = {
	"sparkle": {"name": "반짝 손끝", "line": "하얀 반짝이가 튀어요", "cost": 0, "shape": "sparkle", "colors": ["ffffff"], "ring": "ffffff", "count": 5, 
		"small": 22.0, "big": 40.0}, 
	"heart": {"name": "하트", "line": "분홍 하트가 퐁퐁", "cost": 10, "shape": "heart", "colors": ["ff5c93", "ff8fb5", "ffbdd3"], "ring": "ff8fb5", "count": 6, 
		"small": 28.0, "big": 42.0, "spin": 1.5, "weight": 0.6}, 
	"stardust": {"name": "별가루", "line": "노란 별이 흩어져요", "cost": 30, "shape": "star", "colors": ["ffb800", "ffcf33", "ffe066"], "ring": "ffd23a", "count": 8, 
		"small": 26.0, "big": 38.0, "spin": 7.0}, 
	"petal": {"name": "꽃잎", "line": "꽃잎이 팔랑팔랑 내려요", "cost": 80, "shape": "petal", "colors": ["ffb3cc", "ffd6e3", "ff8fb2", "fff0f5"], "ring": "ffc4d8", 
		"count": 9, "small": 22.0, "big": 34.0, "spin": 4.0, "weight": 0.25, "life": 1.5, "speed": 0.7}, 
	"rainbow": {"name": "무지개", "line": "일곱 빛 반짝이", "cost": 200, "shape": "sparkle", 
		"colors": ["ff6b6b", "ffa94d", "ffe066", "69db7c", "4dabf7", "748ffc", "da77f2"], "ring": "", "count": 9, "small": 24.0, "big": 42.0}, 
	"fireworks": {"name": "불꽃놀이", "line": "잡을 때마다 불꽃이 팡", "cost": 500, "shape": "fire", "colors": ["ff6b6b", "ffd43b", "74c0fc", "b197fc", "ffffff"], 
		"ring": "ffd43b", "count": 16, "small": 20.0, "big": 30.0, "weight": 0.5, "life": 1.4, "speed": 1.4}, 
	"bouquet": {"name": "꽃다발", "line": "꽃송이가 활짝", "cost": 1500, "shape": "flower", "shapes": ["flower", "flower", "dot"], 
		"colors": ["ff8fbf", "ffb27a", "c9a8ff", "ffe066"], "ring": "ff9ec4", "count": 11, "small": 20.0, "big": 30.0, "spin": 1.2, "weight": 0.18, 
		"drag": 3.0, "life": 1.1, "speed": 0.9, "soft": true}, 
	"gold_star": {"name": "황금 별빛", "line": "금빛 별이 반짝반짝", "cost": 5000, "shape": "puff_star", "shapes": ["puff_star", "twinkle", "dot", "heart"], 
		"colors": ["ffd75e", "ffc23d", "fff0a8", "ffe08a"], "ring": "ffd75e", "count": 18, "small": 18.0, "big": 33.0, "spin": 1.0, "weight": -0.03, 
		"drag": 2.5, "life": 1.35, "speed": 1.1, "soft": true}
}
const OLD_UPGRADES = {"candy": [200, 1.45], "area_time": [150, 1.7], "area_size": [150, 1.7], "finger": [100, 1.8], "combo": [120, 1.7]}


const BUDDY_TOP: = 350.0
const BUDDY_GAPS: = [6.0, 5.5, 5.0, 4.5, 4.0]
const BUDDY_TWO: = 5
const BUDDY_SIZE: = 104.0






const ITEM_FIRST: = 40.0
const ITEM_GAP_MIN: = 30.0
const ITEM_GAP_MAX: = 44.0
const ITEMS = {
	"ice": {"name": "얼음", "art": "item_clock", "weight": 45.0, "time": 3.0, "say": "꽁꽁!", "color": "8fd4ff"}, 
	"bread": {"name": "든든빵", "art": "item_bread", "weight": 32.0, "time": 6.0, "say": "든든빵!", "color": "ffd27a"}, 
	"boom": {"name": "깜짝 폭발", "art": "item_boom", "weight": 23.0, "say": "깜짝 폭발!", "color": "ff9a6a", "range": true}
}

const FROZEN_CANDY: = 1.5












const FRIEND_TOP: = 3
const FRIEND_COST: = 800
const FRIEND_GROW: = 2.2
const FRIEND_SIZE: = 96.0
const FRIEND_STEP: = 104.0
const FRIEND_EDGE: = 5.0
const FRIEND_CHEER: = 50
const BUDDY_COLOR: = "e5484d"
const FRIENDS = {
	"cannon": {"name": "쾅쾅 루뺘", "art": "friend_bomber", "color": "f08a24", "edge": "4a2f24", "desc": "루뺘가 몰린 곳에 펑", "gap": [9.0, 8.0, 7.0], "radius": [120.0, 135.0, 150.0]}, 
	"push": {"name": "훠이 루뺘", "art": "friend_scarecrow", "color": "43a84a", "edge": "4a2f24", "desc": "밭 가까이 온 루뺘를 밀어냄", "gap": [8.0, 7.0, 6.0], "push": [0.16, 0.19, 0.22], "from": 0.68}, 
	"ice": {"name": "눈꽃 루뺘", "art": "lupa_2", "color": "3aa0e8", "desc": "급한 루뺘 몇 마리를 얼림", "gap": [10.0, 9.0, 8.0], "count": [3, 4, 5], "time": 2.5}, 
	"pick": {"name": "줍줍 루뺘", "art": "friend_hamster", "color": "e8b923", "edge": "4a2f24", "desc": "떨어지는 아이템을 대신 주움", "gap": [6.0, 4.0, 2.5], "more": [15.0, 25.0, 35.0]}
}





const FRIEND_PAIRS = {
	"crash": {"of": ["cannon", "ice"], "name": "얼음 폭격", "line": "얼릴 때마다 펑 한 발 더"}, 
	"shove": {"of": ["cannon", "push"], "name": "반격", "line": "밀려난 루뺘가 한 대 맞음"}, 
	"gift": {"of": ["cannon", "pick"], "name": "선물 폭죽", "line": "주운 자리에 반지름 %s 펑", "value": 90.0}, 
	"slip": {"of": ["push", "ice"], "name": "찬바람", "line": "밀려난 루뺘가 %s초 얾", "value": 1.5}, 
	"shake": {"of": ["push", "pick"], "name": "주머니 털기", "line": "밀려난 루뺘마다 별사탕 +%s", "value": 3}, 
	"frost": {"of": ["ice", "pick"], "name": "눈꽃 선물", "line": "언 루뺘 별사탕 ×%s", "value": 2.0}
}




const DEX_STARS: = [1, 30, 150]
const DEX_STARS_RARE: = [1, 5, 20]
const DEX_REWARD: = [1, 2, 5]








const GOALS = {
	"catch": {"name": "루뺘 사냥꾼", "line": "루뺘 %s마리 잡기", "steps": [300, 2000, 10000], "reward": [2, 5, 15]}, 
	"combo": {"name": "콤보 달인", "line": "한 판에서 콤보 %s", "steps": [50, 150, 400], "reward": [2, 5, 15]}, 
	"candy": {"name": "별사탕 부자", "line": "한 판에 별사탕 %s개 벌기", "steps": [3000, 15000, 60000], "reward": [2, 5, 15]}, 
	"clear": {"name": "밭 지킴이", "line": "5분 지키기 %s번", "steps": [1, 5, 20], "reward": [3, 8, 20]}, 
	"flawless": {"name": "철벽 밭", "line": "고구마를 다 지킨 채 5분 지키기 %s번", "steps": [1, 3, 10], "reward": [5, 10, 25]}, 
	"king": {"name": "왕 사냥꾼", "line": "왕 루뺘 %s마리 잡기", "steps": [1, 5, 20], "reward": [2, 5, 15]}, 
	"perfect": {"name": "완벽주의", "line": "퍼펙트 웨이브 %s번", "steps": [3, 15, 50], "reward": [2, 5, 15]}, 
	"fever": {"name": "피버 타임", "line": "피버 %s번 켜기", "steps": [5, 30, 100], "reward": [2, 5, 15]}, 
	"legend": {"name": "전설 수집가", "line": "전설 단련 %s종류 고르기", "steps": [1, 3, 5], "reward": [3, 8, 20]}, 
	"pair": {"name": "짝 수집가", "line": "짝 단련 %s종류 고르기", "steps": [1, 3, 6], "reward": [3, 8, 20]}, 
	"spicy": {"name": "매운맛 도전", "line": "매운맛 %s 지키기", "steps": [1, 3, 5], "reward": [5, 15, 40]}, 
	"endless": {"name": "끝없는 밭", "line": "무한 모드에서 %s 버티기", "steps": [60, 180, 360], "reward": [3, 8, 20], "time": true}
}











const EVENTS = {
	"candy_rain": {"name": "별사탕 소나기", "line": "별사탕을 눌러 주워요 · 개당 +%s", "time": 7.0, "rate": 5.0, "value": 3, "fall": 3.0, "size": 70.0}, 
	"gold_time": {"name": "황금 타임", "line": "황금 루뺘가 %s배 자주 와요", "time": 8.0, "gold": 10.0}, 
	"rush": {"name": "루뺘 소나기", "line": "우르르 와요 · 별사탕 %s배", "time": 6.0, "gap": 0.45, "value": 2, "bad": true}, 
	"nap": {"name": "낮잠 바람", "line": "%s초 동안 모두 느려져요", "time": 7.0, "speed": 0.5}, 
	"sprout": {"name": "새싹", "line": "새싹을 %s번 눌러 고구마로 키워요", "time": 9.0, "taps": 6, "most": 2}, 
	"friend": {"name": "길 잃은 친구", "line": "풍선을 %s번 눌러 친구를 구해요", "time": 10.0, "taps": 5, "fall": 9.0, "size": 104.0}
}










const AD_WAVES: = [[54.0, 102.0], [125.0, 169.0], [215.0, 245.0]]
const AD_BURST: = [3, 4]
const AD_BURST_ENDLESS: = [3, 5]
const AD_STAGGER: = 0.2
const AD_ENDLESS_FIRST: = 25.0
const AD_ENDLESS_GAP_START: = [40.0, 55.0]
const AD_ENDLESS_GAP_END: = [22.0, 30.0]
const AD_ENDLESS_RAMP: = 300.0
const AD_MOST: = 5
const AD_PICS: = {
	"ad_door": {"line": "문 앞에 루뺘가 와 있어요", "sub": "지금 열면 별사탕 두 배", "wave": "문 앞에 루뺘 도착!"}, 
	"ad_yell": {"line": "미쳤다! 역대급 할인", "sub": "오늘만 · 정말 오늘만", "wave": "역대급 할인!"}, 
	"ad_babu": {"line": "바부 스티커 무료 증정", "sub": "이마에 붙이면 하루 종일 바부", "wave": "바부 스티커 증정!"}, 
	"ad_night": {"line": "밤새 하는 폰게임 1위", "sub": "딱 한 판만… 벌써 새벽 3시", "wave": "밤샘 게임 1위!"}, 
	"ad_wah": {"line": "응애 루뺘 키우기", "sub": "지금 깔면 젖병 100개", "wave": "응애 루뺘 키우기"}, 
	"ad_shock": {"line": "이 광고를 보고 놀라지 마세요", "sub": "…놀랐죠?", "wave": "놀라지 마세요!"}, 
	"ad_potato": {"line": "돌려줘! 내 고구마!", "sub": "도망가는 고구마를 잡아라", "wave": "돌려줘! 내 고구마!", "top": true}, 
	"ad_thumbs": {"line": "따봉루뺘를 만났어요!", "sub": "오늘하루도 화이팅!", "wave": "따봉루뺘야 고마워!"}
}



const AD_TIP_SHARE: = 0.25
const AD_TIP_LEAST: = 200.0


const AD_FORMS: = {
	"pop": {"weight": 45.0, "w": 330.0}, 
	"big": {"weight": 25.0, "w": 600.0}, 
	"strip": {"weight": 30.0, "w": 690.0, "h": 180.0}
}
const AD_SKIP_AFTER: = 3.5
const AD_SWIPE: = 100.0
const AD_REWARD: = 40
const AD_GONE: = 0.3




const AD_FADE: = 0.35
const AD_DROP: = 70.0
const AD_FALL: = 0.2
const AD_HOP: = 16.0
const AD_HOP_TIME: = 0.22
const AD_SQUASH: = 0.1
const AD_WIGGLE_AFTER: = 3.0
const AD_WIGGLE_GAP: = [1.6, 2.8]
const AD_WIGGLE_TIME: = 0.6
const AD_SKIP_SHARE: = 0.0
const RUSH_SAFE: = 0.4
const EVENT_FIRST: = [7.0, 25.0]
const EVENT_EVERY: = 75.0
const EVENT_SLACK: = 30.0










const PEST_FIRST: = 25.0
const PEST_GAP_START: = [35.0, 50.0]
const PEST_GAP_END: = [20.0, 30.0]
const PEST_RAMP: = 300.0
const PEST_WAIT: = 4.0
const PESTS: = {"notice": 1.0, "roro": 1.0, "update": 1.0, "sticker": 1.0, "head": 1.0}




const NOTICE_H: = 166.0
const NOTICE_SWIPE: = 70.0
const NOTICES: = [
	["루뺘톡", "루뺘", "너한테만 말하는 건데..."], 
	["루뺘톡", "루뺘", "고구마 숨긴 데 알려줄까?"], 
	["루뺘톡", "루뺘", "사진을 보냈습니다"], 
	["루뺘톡", "루뺘", "나 엄청 큰 고구마를..."], 
	["루뺘톡", "루뺘", "랑쨔가 어제 나한테..."]
]






const RORO_W: = 380.0
const RORO_ROLL: = 0.6
const RORO_SHOVE: = 150.0
const RORO_FOLLOW: = 0.5
const RORO_AWAY: = 0.5


const UPDATE_W: = 540.0
const UPDATE_H: = 300.0
const UPDATE_TIME: = 3.0
const UPDATE_DONE: = 0.8


const STICKER_COUNT: = [1, 2]
const STICKER_W: = 270.0
const STICKER_H: = 150.0
const STICKER_TILT: = 0.22
const STICKER_CORNER: = 80.0
const STICKER_PEEL: = 110.0



const HEAD_COUNT: = [2, 3]
const HEAD_R: = 66.0
const HEAD_SPEED: = [50.0, 80.0]
const HEAD_FACES: = ["lupa_basic", "lupa_extra5", "lupa_weak", "lupa_2", "lupa_extra3"]
const HEAD_BIN_UP: = 120.0
const HEAD_BIN_R: = 54.0
const HEAD_SNAP: = 96.0






const GUIDES = {
	"tap": "눌러 잡아요 · 한 번에 %s마리", 
	"star_pc": "반짝 별: 잠깐 마우스만 대도 잡혀요", 
	"cart": "상점을 눌러 강화해요", 
	"roro": "로로는 옆으로 두 번 밀어요", 
	"sticker": "접힌 모서리를 끌어 떼요", 
	"head": "얼굴을 아래 X로 끌어요", 
	"spicy": "매운맛 해금!"
}
const GUIDE_TIME: = 3.5








const MEET_GUARD: = 0.7



const RESUME_TIME: = 0.8
const RESUME_SLOW: = 0.2


const BUZZ_STEAL: = 45
const BUZZ_KING: = 90



const SFX_DEFAULT: = 0.8
const MUSIC_DEFAULT: = 0.7
const VOLUME_STEP: = 0.05
const MUSIC_DB: = -6.0
const VOLUME_TRIM_DB: = -6.0


const BUY_DB: = -4.0




const CROWD_STEP_DB: = -3.0
const CROWD_STEPS: = 4
const CROWD_SAME: = 0.04
const CROWD_VOICES: = 5
const CROWD_KEEP: = ["hurt", "lose", "king", "chief"]


const BITS_MAX: = 6




const SQUISH_KICK: = 0.8
const SQUISH_MOST: = 1.3
const SQUISH_SPRING: = 420.0
const SQUISH_DAMP: = 0.26
const SQUISH_WIDE: = 0.16
const SQUISH_TALL: = 0.14

const TILT_KICK: = 0.07
const TILT_MOST: = 0.16

const HOP_HIGH: = 46.0
const HOP_TIME: = 0.32
const HOP_LAND: = 1.0

const POP_TIME: = 0.5
const FOOD_POP: = 0.14
const LV_POP: = 0.3
const BUTTON_POP: = 0.09
const FLOAT_POP: = 0.45
const FLOAT_DRIFT: = 34.0

const WINDOW_FROM: = 0.82
const WINDOW_TIME: = 0.42
const DIM_TIME: = 0.14





const SKY_FIRST: = 90.0
const SKY_EVERY: = 60.0











const TAP_FOOD: = 3.0
const TAP_GROW: = 1.05



const TAP_CREW_SHARE: = 0.2


const TAP_POTATOES: = 2
const TAP_LUCKY: = 0.001
const TAP_LUCKY_TIMES: = 10.0
const TAP_LUCKY_POTATOES: = 12
const FEED_COST: = 300.0
const FEED_GROW: = 1.12



const FEED_PRESSES: = 5
const FEED_PRESS_UNTIL: = 200



const FEED_POP_DB: = -3.0

const FEED_POP_SEMI: = 0.3


const FEED_HOLD_WAIT: = 0.4
const FEED_HOLD_GAP_START: = 0.16
const FEED_HOLD_GAP_END: = 0.035
const FEED_HOLD_RAMP: = 2.5


const FEED_HOLD_BATCH: = 10


const FEED_HOLD_QUIET_FROM: = 1.5
const FEED_HOLD_QUIET_RAMP: = 3.0
const FEED_HOLD_QUIET_DB: = -18.0












const LOOK_EVERY: = 6
const LOOK_FINAL_LV: = 200
const MY_LOOKS: = ["lupa_weak", "lupa_sad", "look_flat", "look_desk", "lupa_basic", "lupa_2", "lupa_extra1", "result_eat", 
	"lupa_extra2", "lupa_extra5", "lupa_extra6", "lupa_guard", "lupa_burrower", "lupa_drummer", "lupa_skirmisher", "look_hot", 
	"lupa_splitter", "lupa_extra3", "look_blanket", "lupa_sleep", "look_suit", "elite_2", "elite_1", "lupa_barrier", 
	"lupa_extra4", "boss", "lupa_waterer", "elite_3", "look_plump", "lupa_strong", "look_comet", "look_moon", 
	"look_basket", "look_final"]
const MY_SIZE: = [360.0, 369.0, 378.0, 387.0, 396.0, 405.0, 413.0, 422.0, 431.0, 440.0, 449.0, 458.0, 467.0, 476.0, 485.0, 494.0, 
	502.0, 511.0, 520.0, 529.0, 538.0, 547.0, 556.0, 565.0, 574.0, 583.0, 592.0, 600.0, 609.0, 618.0, 627.0, 636.0, 
	641.0, 645.0]





const LOOK_LATE_EVERY: = 50
const RING_TIERS: = 16
const RING_COLS: = [["b9e38c", "6fae4b"], ["a6d4f7", "5a98d4"], ["ffd866", "d9981e"], ["ffb7d0", "dd6f9a"]]
const RING_WIDEN: = 0.005
const RING_SIDE: = 40.0
const RING_FLAT: = 0.2
const RING_THICK: = [4.0, 3.0]
const RING_LIP: = 6.0
const RIBBON_OUT: = 46.0
const RIBBON_HALF: = 14.0
const RIBBON_DOWN: = 6.0
const RIBBON_TAIL: = [14.0, 22.0, 6.0, 11.0]




const RARE_LOOKS: = ["look_moon", "look_comet", "look_desk", "look_hot", "look_suit", "lupa_sleep", "lupa_strong", "lupa_barrier", 
	"elite_3", "lupa_drummer", "lupa_2", "result_eat", "look_blanket", "look_basket", "lupa_skirmisher"]





const RARE_QUIET: = 90.0
const RARE_PER_SEC: = 0.005
const RARE_PER_TAP: = 0.000125
const RARE_TAP_CAP: = 12.0
const RARE_CEIL: = 600.0
const RARE_STAY: = 12.0
const RARE_BLINK: = 3.0
const RARE_SIZE: = 190.0










const RARE_POWERS: = {
	"look_moon": {"name": "달밤 일꾼", "weight": 2.0, "time": 60.0, "crew": 7.0}, 
	"look_comet": {"name": "유성우", "weight": 2.0, "time": 15.0, "drops": 10, "taps": 50.0}, 
	"look_desk": {"name": "느긋한 오후", "weight": 1.0, "time": 300.0, "often": 3.0}, 
	"look_hot": {"name": "불꽃 손끝", "weight": 2.0, "time": 20.0, "tap": 10.0, "hops": 4}, 
	"look_suit": {"name": "월급날", "weight": 2.0, "taps": 900.0, "seconds": 1800.0}, 
	"lupa_sleep": {"name": "꿀잠", "weight": 2.0, "away": 3.0}, 
	"lupa_strong": {"name": "우승", "weight": 2.0, "time": 30.0, "lucky": 0.25}, 
	"lupa_barrier": {"name": "사탕 줄래?", "weight": 1.0, "two": 0.1}, 
	"elite_3": {"name": "황금 고구마", "weight": 1.0, "levels": 1}, 
	"lupa_drummer": {"name": "자동 낚시", "weight": 2.0, "time": 30.0, "auto": 10.0}, 
	"lupa_2": {"name": "소풍", "weight": 2.0, "game": 3.0}, 
	"result_eat": {"name": "배부른 할인", "weight": 2.0, "time": 60.0, "sale": 0.5}, 
	"look_blanket": {"name": "고구마 이불", "weight": 2.0, "fever": true}, 
	"look_basket": {"name": "보물 바구니", "weight": 0.5, "seeds": 1}, 
	"lupa_skirmisher": {"name": "최고야!", "weight": 2.0, "time": 30.0, "both": 3.0}
}
const RARE_STORE_MOST: = 9




const RARE_OWN_MOST: = 3
const RARE_OWN_STEP: = 0.1
const RARE_TEXT_TIME: = 2.6
const METEOR_SIZE: = 92.0
const METEOR_FALL: = 3.2
const MY_TALL: = 460.0

const HUB_SAVE_EVERY: = 5.0




const WORKERS = {
	"pick": {"name": "줍줍 루뺘", "cost": 25.0, "rate": 0.5, "line": "떨어진 고구마를 하나하나 주워 와요"}, 
	"push": {"name": "호미 루뺘", "cost": 250.0, "rate": 4.0, "line": "호미로 김을 매 고구마를 더 거둬요"}, 
	"cannon": {"name": "곡괭이 루뺘", "cost": 3000.0, "rate": 35.0, "line": "곡괭이로 고구마를 한 번에 캐요"}, 
	"ice": {"name": "눈밭 루뺘", "cost": 40000.0, "rate": 300.0, "line": "눈 덮인 밭에서도 고구마를 캐요"}, 
	"buddy": {"name": "밭주인 루뺘", "cost": 600000.0, "rate": 3000.0, "line": "밭 하나를 통째로 맡아 돌봐요"}, 
}


const WORKER_GROW: = 1.11




const WORKER_MILES: = [25, 50, 75, 100, 125, 150, 175, 200]
const WORKER_MILE_STEP: = 25
const WORKER_MILE_TIMES: = 3.0







const CREW_SYNERGY: = 0.001
const CREW_SET_EVERY: = 100
const CREW_SET_TIMES: = 2.0
const WORKER_CHEER_TIME: = 1.6



const AWAY_MOST: = 28800.0
const AWAY_KEEP: = 1.0
const AWAY_TELL: = 60.0










const BOOST_TIMES: = 2.0
const BOOST_MAGIC: = 0.01
const BOOSTS = {
	"tap": {"name": "손끝 힘", "need": "lv", "at": [5, 15, 30, 50, 75, 100, 150], 
		"cost": [5000, 15000, 80000, 800000, 15000000, 200000000, 60000000000]}, 
	"magic": {"name": "손끝 마법", "need": "crew", "at": [25, 50, 100, 200, 300], "cost": [20000, 200000, 2000000, 20000000, 200000000]}, 
	"luck": {"name": "행운", "need": "none", "at": [], "cost": [500, 5000, 50000, 500000, 5000000], "split": 5}, 
	"fever": {"name": "피버", "need": "lv", "at": [10, 40, 80, 120, 160], "cost": [8000, 250000, 25000000, 2000000000, 200000000000]}, 
}





const BOOST_WORKER_AT: = [10, 25, 50, 100, 150, 200]
const BOOST_WORKER_COST: = [10.0, 50.0, 500.0, 5000.0, 50000.0, 500000.0]



const BOOST_CAPPED: = ["luck"]
const BOOST_ENDLESS_MOST: = 9999









const HUB_FEVER_CHANCE: = 0.001
const HUB_FEVER_TIME: = 10.0
const HUB_FEVER_TAP_CAP: = 12.0

const HUB_FEVER_TIMES: = [1.5, 2.0, 3.0, 4.0, 5.0, 6.0]
const HUB_FEVER_STEP: = 0.1
const HUB_FEVER_HOPS: = 2





const HUB_AD_GAP: = [180.0, 300.0]
const HUB_AD_FLY: = 10.0
const HUB_AD_W: = 250.0
const HUB_AD_TIMES: = 3.0
const HUB_AD_FEVER: = 30.0








const HUB_LUCK_STEP: = 10
const HUB_LUCK_EACH: = 0.01













const TROPHY_BONUS: = 0.02
const TROPHIES = {
	"taps": {"name": "콕콕", "line": "내 루뺘 %s번 누르기", "steps": [1000, 10000, 100000, 200000, 500000, 1000000]}, 
	"lucky": {"name": "대박!", "line": "대박 %s번 터뜨리기", "steps": [1, 25, 250, 500, 1000, 2500]}, 
	"rare": {"name": "반짝 손님", "line": "레어 루뺘 %s번 누르기", "steps": [1, 20, 100, 200, 500, 1000]}, 
	"meteors": {"name": "별똥별 줍기", "line": "별똥 고구마 %s개 줍기", "steps": [5, 50, 200, 500, 1000, 2000]}, 
	"earned": {"name": "먹보", "line": "고구마 모두 %s 모으기", "steps": [10000, 100000000, 1000000000000, 1e+16, 1e+20, 1e+24]}, 
	"level": {"name": "무럭무럭", "line": "내 루뺘 Lv.%s 되기", "steps": [10, 50, 100, 300, 600, 999]}, 
	"crew": {"name": "북적북적", "line": "도와줘 루뺘 모두 %s명 모으기", "steps": [10, 100, 300, 600, 1500, 3000]}, 
	"kinds": {"name": "다 모였다", "line": "도와줘 루뺘 %s종류 모으기", "steps": [1, 2, 3, 4, 5]}, 

	"boosts": {"name": "단단해졌다", "line": "강화 %s단계 배우기", "steps": [10, 40, 100, 200, 500, 1000]}, 
	"games": {"name": "놀러 가자", "line": "미니게임 %s판 하기", "steps": [1, 10, 50, 100, 250, 500]}, 
}




































const REBIRTH_LV: = 200
const SEED_AT: = 2.0
const SEED_STEP: = 0.4
const SEED_MILE_EVERY: = 50
const SEED_BONUS: = 0.01



const REBIRTH_MOST: = 200
const LV_END: = 999











const SEED_SHOP = {
	"start": {"name": "시작 고구마", "food": [20000.0, 200000.0, 2000000.0, 20000000.0, 200000000.0, 2000000000.0, 20000000000.0, 200000000000.0, 2000000000000.0, 20000000000000.0], "cost": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}, 
	"crew": {"name": "도와줘 할인", "each": 0.07, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"away": {"name": "비운 시간", "each": 14400.0, "cost": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}, 
	"luck": {"name": "영원한 행운", "each": 20, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"fever_x": {"name": "피버 배수", "each": 0.2, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"fever_t": {"name": "피버 시간", "each": 2.0, "cost": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}, 
	"lucky_x": {"name": "대박 배수", "each": 2.0, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"tap": {"name": "누르기 고구마", "each": 0.2, "cost": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}, 
	"auto": {"name": "자동 누르기", "each": 1.0, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"rare": {"name": "레어 루뺘 자주", "each": 0.15, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"meteor": {"name": "별똥 고구마", "gap": 120.0, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"start_lv": {"name": "시작 레벨", "each": 5, "cost": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}, 
	"seed_more": {"name": "환생 포인트 더", "each": 0.1, "cost": [3, 6, 12, 24, 40, 60, 85, 115, 150, 200]}, 
	"ad_fever": {"name": "광고 피버 시간", "each": 3.0, "cost": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}, 
	"crew_x": {"name": "도와줘 고구마", "each": 0.2, "cost": [3, 6, 12, 24, 40, 60, 85, 115, 150, 200]}, 
	"feed_sale": {"name": "레벨 할인", "each": 0.04, "cost": [3, 6, 12, 24, 40, 60, 85, 115, 150, 200]}, 
	"boost_sale": {"name": "강화 할인", "each": 0.05, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"rare_t": {"name": "레어 시간", "each": 0.1, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"fever_often": {"name": "피버 자주", "each": 0.1, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"lucky_often": {"name": "대박 자주", "each": 0.1, "cost": [2, 4, 8, 16, 32, 48, 64, 85, 110, 140]}, 
	"gazua": {"name": "가즈아 수익", "each": 0.05, "cost": [20, 40, 80, 120, 160]}, 
	"revive": {"name": "이어하기 +1", "cost": [60]}, 
	"cling_quick": {"name": "먹어라 빠른 시작", "cost": [30]}, 
	"rainbow": {"name": "무지개 이름", "cost": [400]}, 
}
const SEED_ENDLESS: = []
const SEED_REFUND = {"game": [2, 4, 8, 16, 32], "fee": [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], "keep": [1, 3, 6, 10, 15, 22, 30, 40, 55, 75]}










const AURAS = [
	{"from": 0, "glow": "ffe7a3", "glow_a": 0.7, "glow_size": 0.36, "rays": 0, "ray_len": 0.45, "ray_a": 0.45, "ray_colors": ["fff0b8"], "halo": "", 
		"orbit": 0, "orbit_shapes": ["star"], "orbit_colors": ["ffd75e", "ffe9a0"], "orbit_size": 24.0, "orbit_r": 1.12, 
		"drift": 0, "drift_shape": "bubble", "drift_colors": ["bfe6ff"], "drift_size": 48.0, "drift_up": true, 
		"petals": 0, "petal_shape": "petal", "petal_colors": ["ffc4d8", "ffd6e3"], "petal_size": 30.0, 
		"tap": 0, "tap_shapes": ["sparkle"], "tap_colors": ["fff3c4"], "ring": "ffd75e", "pitch": 0.95, "chime": 0.0}, 
	{"from": 1, "glow": "ffe08a", "glow_a": 0.75, "rays": 6, "tap": 2, "tap_colors": ["fff3c4", "ffd75e"]}, 
	{"from": 2, "orbit": 3, "tap": 3}, 
	{"from": 3, "glow": "ffd0a0", "rays": 8, "ray_colors": ["ffe4c4"], "orbit": 4, "orbit_size": 30.0, "orbit_colors": ["ffd75e", "ffb27a"], 
		"drift": 3, "tap_shapes": ["star", "bubble"], "tap_colors": ["ffd75e", "bfe6ff", "fff3c4"], "pitch": 1.0, "chime": 1.6}, 
	{"from": 5, "glow": "ffc2d6", "ray_colors": ["ffd6e6"], "halo": "ffd6e6", "orbit": 5, "orbit_shapes": ["star", "flower"], "orbit_colors": ["ff9ec4", "ffd75e", "fff0f5"], 
		"drift": 4, "drift_colors": ["bfe6ff", "ffc8e6"], "tap": 4, "tap_shapes": ["star", "bubble", "petal"], "tap_colors": ["ff9ec4", "ffd75e", "ffd6e3"], "ring": "ff9ec4"}, 
	{"from": 8, "glow": "dcc4ff", "rays": 10, "ray_colors": ["e8dcff"], "halo": "e8dcff", "orbit": 6, "orbit_shapes": ["star", "flower", "leaf"], 
		"orbit_colors": ["c9a8ff", "ffd6e6", "b6e38a"], "drift": 5, "drift_colors": ["d8ccff", "ffc8e6", "bfe6ff"], "petals": 4, 
		"tap": 5, "tap_shapes": ["star", "bubble", "flower"], "tap_colors": ["c9a8ff", "ffc8e6", "fff3c4"], "ring": "c9a8ff", "pitch": 1.05, "chime": 1.8}, 
	{"from": 12, "glow": "bfe0ff", "rays": 12, "ray_colors": ["d8ecff"], "halo": "d8ecff", "orbit": 7, "orbit_colors": ["9fd8ff", "ffd6e6", "7fe0d0"], 
		"drift": 6, "drift_size": 54.0, "drift_colors": ["bfe6ff", "b8f0dc", "ffe8a8"], "petals": 6, "petal_colors": ["ffffff", "ffd6e3", "d8ecff"], 
		"tap": 6, "tap_colors": ["9fd8ff", "7fe0d0", "ffffff"], "ring": "9fd8ff"}, 
	{"from": 20, "glow": "fff6d8", "glow_a": 0.8, "ray_colors": ["ffd6d6", "fff0b8", "d8ffe0", "d8ecff", "eedcff"], "halo": "rainbow", "orbit": 8, 
		"orbit_colors": ["ff8a8a", "ffd75e", "b9e88a", "9fd8ff", "c9a8ff"], "drift": 7, "drift_colors": ["rainbow"], "petals": 7, "petal_colors": ["ffffff", "fff3c4", "ffd6e3"], 
		"tap": 7, "tap_colors": ["rainbow"], "ring": "", "pitch": 1.1, "chime": 2.0}, 
]

const AURA_FLASH: = 0.5
const AURA_OPEN: = 1.1

const AURA_KICK_TIME: = 0.35












const RECORD_BONUS: = 0.03
const RECORD_JAR_SCORE: = [1000, 2500, 5000, 10000]

const RECORD_JAR_KINGS: = [1, 3, 20, 50]
const RECORD_TOWER_FROM: = 20
const RECORD_TOWER_EVERY: = 10
const RECORD_DIG_FROM: = 100
const RECORD_DIG_EVERY: = 100
const RECORD_CLING_FROM: = 10
const RECORD_CLING_EVERY: = 5











const PASS_STEP: = 100
const PASS_PAGE: = 30
const PASS_TIERS: = 90
const PASS_TAIL_UNITS: = 50
const PASS_BEST: = 20
const PASS_FULL_UNITS: = 100
const PASS_HIDDEN_AT: = 999
const PASS_HIDDEN_PERM: = 0.5
const PASS_REWARDS: = [
	["food", 50], ["food", 50], ["ticket", 1], ["food", 60], ["perm", 0.03], ["food", 60], ["picnic", 1], ["ticket", 1], ["food", 80], ["perm", 0.03], 
	["food", 80], ["nap", 1], ["ticket", 1], ["food", 100], ["perm", 0.04], ["food", 100], ["picnic", 1], ["ticket", 1], ["food", 120], ["perm", 0.04], 
	["food", 120], ["nap", 1], ["ticket", 1], ["food", 150], ["perm", 0.05], ["food", 150], ["picnic", 1], ["ticket", 1], ["food", 200], ["perm", 0.06], 
	["food", 50], ["food", 50], ["ticket", 1], ["food", 60], ["perm", 0.02], ["food", 60], ["picnic", 1], ["ticket", 1], ["food", 80], ["perm", 0.02], 
	["food", 80], ["nap", 1], ["ticket", 1], ["food", 100], ["perm", 0.03], ["food", 100], ["picnic", 1], ["ticket", 1], ["food", 120], ["perm", 0.03], 
	["food", 120], ["nap", 1], ["ticket", 1], ["food", 150], ["perm", 0.04], ["food", 150], ["picnic", 1], ["ticket", 1], ["food", 200], ["perm", 0.05], 
	["food", 50], ["food", 50], ["ticket", 1], ["food", 60], ["perm", 0.01], ["food", 60], ["picnic", 1], ["ticket", 1], ["food", 80], ["perm", 0.01], 
	["food", 80], ["nap", 1], ["ticket", 1], ["food", 100], ["perm", 0.02], ["food", 100], ["picnic", 1], ["ticket", 1], ["food", 120], ["perm", 0.02], 
	["food", 120], ["nap", 1], ["ticket", 1], ["food", 150], ["perm", 0.03], ["food", 150], ["picnic", 1], ["ticket", 1], ["food", 200], ["perm", 0.04]]





const ATTEND_UNITS: = 100
const ATTEND_STREAK: = 1.5
const ATTEND_FULL_UNITS: = 100


const ATTEND_FIRST_CUT: = 0.03




const ATTEND_HOP: = 0.25
const ATTEND_PULL: = 1.2
const ATTEND_PULLS: = 3
const ATTEND_OPEN_AT: = 0.4
const ATTEND_OPEN_GAP: = 0.05
const ATTEND_CARD_AT: = 0.8
const ATTEND_STAMP_TIME: = 0.3
const ATTEND_WIGGLE_EVERY: = 2.4
const ATTEND_WIGGLE_TIME: = 0.3

const ATTEND_TICKETS_MOST: = 9


const ATTEND_SLICES: = [["food", 30, "fbf3e0"], ["pass", 30, "f6c9d6"], ["food", 50, "fbf3e0"], ["picnic", 1, "cfe6b8"], 
	["food", 100, "fbf3e0"], ["pass", 50, "f6c9d6"], ["nap", 1, "cfd9ee"], ["jackpot", 300, "f5d36b"]]







const RANK_BONUS: = [[1, 0.2], [10, 0.15], [100, 0.1], [1000, 0.05]]














const GAZUA_CURVES = [{"low": -0.5, "high": 0.4998}, {"top": 2.0, "pow": 1.0}, {"top": 4.0, "pow": 3.0, "floor": 0.03, "drop": 16, "best": 3.0}, {"top": 8.0, "pow": 7.0, "floor": 0.03, "drop": 26, "best": 6.0}]
const GAZUA_CUSHION: = [0.2, 0.4]

const GAZUA_RETURN: = 0.99






const GAZUA_WIN: = [0.65, 0.65, 0.48, 0.34]
const GAZUA_LOSS_KEEP: = [0.6, 0.5, 0.5, 0.6]
const GAZUA_BEST: = [0.38, 0.63, 3.0, 6.0]
const GAZUA_PAYBACK: = [1.03, 1.08, 1.12, 1.14]


const GAZUA_FIRST_WAIT: = 2.0
const GAZUA_ASK_AFTER: = 0.3
const GAZUA_RETRY: = 3.0
const GAZUA_LOCK_BEFORE: = 5.0
const GAZUA_EDGE: = 1.0











const GAZUA_HOME_LEFT: = 1.5
const GAZUA_HOME: = 0.6
const GAZUA_HOME_GAP: = 0.1
const GAZUA_OPEN_DELAY: = 0.8
const GAZUA_OPEN_FLY: = 1.2
const GAZUA_RIDER_IN: = 0.5
const GAZUA_RIDER_GAP: = 0.08
const GAZUA_SHOW: = 2.4
const GAZUA_SHOW_LONG: = 3.0
const GAZUA_HEIGHT_PCT: = 40.0
const GAZUA_FAKE_DOWN: = -0.4
const GAZUA_FAKE_ODDS: = 0.35
const GAZUA_COMEBACK_UP: = 0.5
const GAZUA_COMEBACK_ODDS: = 0.4
const GAZUA_BOOST_UP: = 0.1
const GAZUA_BOOST_ODDS: = 0.25




const GAZUA_CRASH_DOWN: = -0.8
const GAZUA_CRASH_ODDS: = 0.4
const GAZUA_CRASH_MATE: = -0.5
const GAZUA_SLIDE_DOWN: = -0.1
const GAZUA_SLIDE_ODDS: = 0.45
const GAZUA_PCT_COUNT: = 0.75
const GAZUA_COUNT_RATE: = 2.5

const GAZUA_CARD_TIME: = 4.0
const GAZUA_PUFF_TIME: = 1.0
const GAZUA_WIN_GROW: = 0.16
const GAZUA_HOP: = 0.5
const GAZUA_COIN_FLY: = 0.5
const GAZUA_GAIN_TIME: = 2.5

const GAZUA_GOT_TIME: = 1.4
const GAZUA_BEAT_LEFT: = 3.0

const GAZUA_CHEER_UP: = 0.5
const GAZUA_CHEER_TIME: = 1.5
const GAZUA_SAD_DOWN: = -0.5


const GAZUA_JACK_UP: = 0.5
const GAZUA_JACK_TIME: = 1.8

const GAZUA_BOB: = 5.0
const GAZUA_BOB_TIME: = 2.4
const GAZUA_CROUCH_LEFT: = 3.0
const GAZUA_CROUCH: = 0.94







const GAZUA_PICK_COST: = 0.1
const GAZUA_PICK_ONE: = 2.0
const GAZUA_PICK_TWO: = 3.0
const GAZUA_PICK_ALL = {"0123": 8.4, "0132": 10.0, "0213": 13.0, "0231": 21.0, "0312": 27.0, "0321": 30.0, "1023": 3.5, "1032": 4.1, "1203": 5.7, "1230": 31.0, "1302": 11.0, "1320": 31.0, "2013": 6.1, "2031": 13.0, "2103": 5.5, "2130": 26.0, "2301": 22.0, "2310": 28.0, "3012": 11.0, "3021": 19.0, "3102": 8.5, "3120": 25.0, "3201": 18.0, "3210": 21.0}
const GAZUA_PICK_GAP: = 0.12
const GAZUA_PICK_FLY_AT: = 0.24
const GAZUA_PICK_FLY: = 0.45



const GAZUA_PAPER_DROP: = 0.25
const GAZUA_PAPER_OUT: = 0.15
const GAZUA_PAPER_SHUT: = 0.3
const GAZUA_PAPER_HINT: = 2.0
const GAZUA_PAPER_HINT_FADE: = 0.3















const JAR_LADDER: = ["lupa_weak", "lupa_basic", "lupa_extra6", "lupa_splitter", "lupa_skirmisher", "lupa_barrier", "lupa_sleep", "lupa_strong", 
	"elite_3", "boss", "look_basket"]



const JAR_RADIUS: = [34.0, 40.0, 46.0, 53.0, 60.0, 68.0, 74.0, 96.0, 108.0, 129.0, 129.0]
const JAR_ART: = 1.16


const JAR_MERGE_SLACK: = 0.15
const JAR_FIT: = [1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 0.92, 1.06, 1.0, 1.0, 1.0]
const JAR_WIDE: = 0.4




const JAR_DEAL: = [0.6, 1.0, 1.0, 1.0, 0.7, 0.3]
const JAR_W: = 560.0
const JAR_H: = 760.0
const JAR_HAND: = 76.0
const JAR_GRAVITY: = 2400.0
const JAR_DAMP: = 0.998
const JAR_FRICTION: = 0.12
const JAR_ROLL: = 1.0
const JAR_SPEED: = 2600.0
const JAR_RISE: = 700.0

const JAR_KICK: = 240.0
const JAR_GROW: = 0.15

const JAR_GAP: = 0.2
const JAR_GRACE: = 1.0
const JAR_OVER: = 2.0
const JAR_IN: = 0.5


const JAR_ZOOM_MOST: = 2.0
const JAR_WHEEL: = 1.15
const JAR_ZOOM_BACK: = 3.0







const JAR_UNIT_POINTS: = 50
const JAR_KING_UNITS: = 8
const JAR_BASKET_UNITS: = 8
const JAR_BASKET_POP: = 200
const JAR_FLASH_TIME: = 1.3


const JAR_POINTS: = [0, 1, 3, 6, 10, 15, 21, 28, 36, 45, 100]

const JAR_END_TAP: = 0.8











const JAR_BOMB_ART: = "lupa_waterer"
const JAR_FISH_ART: = "lupa_drummer"
const JAR_POTATO_ART: = "jar_potato"
const JAR_HELP_ART: = "jar_help"
const JAR_RORO_ART: = "roro"
const JAR_SPECIAL_R: = 44.0
const JAR_SPECIAL_FROM: = 8
const JAR_BOMB_EVERY: = 0.04
const JAR_FISH_EVERY: = 0.05
const JAR_POTATO_EVERY: = 0.025
const JAR_HELP_EVERY: = 0.025
const JAR_RORO_EVERY: = 0.012
const JAR_POTATO_TIER: = 3
const JAR_POTATO_TO: = 4
const JAR_POTATO_LIFE: = 13.0
const JAR_HELP_SLACK: = 18.0
const JAR_FISH_TOP: = 6
const JAR_BOMB_REACH: = 170.0
const JAR_BOMB_TIER: = 3



const JAR_RORO_REACH: = 150.0
const JAR_RORO_UP: = 90.0
const JAR_RORO_PULL: = 0.35
const JAR_RORO_HOLD: = 1.0
const JAR_RORO_SQUEEZE: = 0.02



const JAR_STEPS: = [300, 800, 1500, 2500, 4000, 6000, 8500]
const JAR_STEP_LATE: = 3000
const JAR_STEP_UNITS: = [2, 2, 4, 4, 6, 6, 8]
const JAR_RAIN_COUNT: = 5
const JAR_RAIN_WAIT: = 0.5
const JAR_RAIN_GAP: = 0.15
const JAR_RAIN_TIER: = 3
const JAR_RAIN_GRACE: = 2.5





const JAR_CARD_SHOW: = 3
const JAR_CARD_WAIT: = 0.8
const JAR_CARDS: = {
	"bomb": {"name": "펑 루뺘 둘", "desc": "다음에 펑 루뺘가 2번 와요", "pic": "lupa_waterer", "count": 2}, 
	"fish": {"name": "낚시 루뺘 둘", "desc": "닿은 루뺘로 변하는 낚시 루뺘가 2번 와요", "pic": "lupa_drummer", "count": 2}, 
	"potato": {"name": "고구마 둘", "desc": "작은 루뺘를 5단계로 키우는 고구마가 2번 와요", "pic": "jar_potato", "count": 2}, 
	"help": {"name": "따봉 루뺘 둘", "desc": "고른 루뺘를 손으로 데려오는 따봉 루뺘가 2번 와요", "pic": "jar_help", "count": 2}, 
	"roro": {"name": "플로로 둘", "desc": "둘레 루뺘를 들어 모아 다시 내려놓는 플로로가 2번 와요", "pic": "roro", "count": 2}, 
	"auto": {"name": "척척 합치기", "desc": "병 속 같은 루뺘 3쌍이 바로 합쳐져요", "pic": "aug_chain", "value": 3}, 

	"big": {"name": "큰 손", "desc": "높은 루뺘가 잘 나와요 · 최대 5번", "pic": "aug_power", "most": 5, "value": 1.21}, 
	"slow": {"name": "느긋한 병", "desc": "넘쳐도 4초까지 버텨요 · 이번 병 내내", "pic": "aug_slow", "once": true, "value": 4.0}, 
	"sweep": {"name": "작은 것 정리", "desc": "병 속 가장 작은 두 단계가 모두 터져요", "pic": "aug_pop", "value": 1}, 
}














const TOWER_LUPS: = ["lupa_basic", "lupa_extra1", "lupa_extra5", "lupa_2", "lupa_burrower", "lupa_extra6", "lupa_extra2", "lupa_sad"]




const TOWER_KINDS: = {
	"lupa_weak": {"name": "날쌘 루뺘", "line": "빨리 흔들려요", "swing": 1.7}, 
	"lupa_sleep": {"name": "잘자 루뺘", "line": "느리고 사뿐히 얹혀요", "swing": 0.6, "soft": true}, 
	"lupa_strong": {"name": "튼튼 루뺘", "line": "무거워요", "wide": 1.1, "mass": 3.0}, 
	"lupa_guard": {"name": "방패 루뺘", "line": "넓어서 받치기 좋아요", "wide": 1.35}, 
	"boss": {"name": "왕 루뺘", "line": "얹으면 성공!", "wide": 1.5, "mass": 3.0, "swing": 0.8}, 
}
const TOWER_KING: = "boss"
const TOWER_KIND_FROM: = 3
const TOWER_KIND_EVERY: = 0.3





const TOWER_RARE: = 0.12
const TOWER_RARE_UNITS: = 2


const TOWER_SAME: = 3
const TOWER_SAME_UNITS: = 1
const TOWER_DOUBLE: = 0.35
const TOWER_TALL: = [0.5, 1.15]




const TOWER_BUNDLE_2: = [15, 45, 0.12, 0.35]
const TOWER_BUNDLE_3: = [30, 60, 0.06, 0.2]
const TOWER_BUNDLE_OFF: = [8.0, 20.0]
const TOWER_BUNDLE_SWAY: = 0.5
const TOWER_BUNDLE_TALL: = [1.15, 0.75, 0.55]


const TOWER_FAN_W: = 150.0
const TOWER_FAN_X: = -268.0
const TOWER_FAN_HOP: = [36.0, 90.0]
const TOWER_W: = 170.0
const TOWER_ART: = 1.14
const TOWER_BASE_W: = 250.0
const TOWER_BASE_H: = 124.0
const TOWER_SWING: = 230.0





const TOWER_PERIOD: = [2.4, 1.7, 1.4]
const TOWER_PERIOD_MIN: = 1.4
const TOWER_FAST: = [25, 50]



const TOWER_WIND: = [50, 10, 3.5, 34.0]
const TOWER_HAND: = 300.0
const TOWER_GRAVITY: = 3000.0
const TOWER_PERFECT: = [12.0, 8.0]
const TOWER_CALM: = 0.35
const TOWER_SWAY_GAIN: = 0.44
const TOWER_SWAY_MOST: = 62.0
const TOWER_SWAY_HZ: = 0.8
const TOWER_SWAY_TIME: = 1.6
const TOWER_GAP: = 0.45


const TOWER_LEAN_WARN: = 0.55

const TOWER_END_WAIT: = 1.2




const TOWER_HOLD: = [10.0, 6.0, 4.0]
const TOWER_HOLD_WARN: = 3.0
const TOWER_HEARTS: = 3
const TOWER_GOAL: = 20
const TOWER_NIGHT: = 24
const TOWER_GOAL_UNITS: = 4
const TOWER_EXTRA_EVERY: = 10
const TOWER_EXTRA_UNITS: = 2


const TOWER_FLOOR_EVERY: = 3











const TOWER_CARD_EVERY: = 20
const TOWER_CARD_WAIT: = 0.8
const TOWER_CARD_SHOW: = 3
const TOWER_CARDS: = {
	"slow": {"name": "느린 손", "desc": "루뺘가 천천히 흔들려요 · 이번 탑 내내", "pic": "aug_starlit", "once": true, "value": 0.75}, 
	"wide": {"name": "넓적 셋", "desc": "다음 3마리가 방패 루뺘만큼 넓어요", "pic": "lupa_guard", "count": 3, "value": 1.35}, 
	"heart": {"name": "고구마 되찾기", "desc": "잃은 고구마 하나를 되찾아요", "pic": "aug_harvest"}, 

	"perfect": {"name": "눈썰미", "desc": "딱 맞음 범위가 넓어져요 · 이번 탑 내내", "pic": "card_stare", "once": true, "value": 20.0}, 
	"calm": {"name": "잔잔한 탑", "desc": "탑이 덜 출렁여요 · 이번 탑 내내", "pic": "aug_combo", "once": true, "value": 40.0}, 
	"magnet": {"name": "가운데 자석", "desc": "다음 3마리가 가운데로 끌려요", "pic": "aug_finger", "count": 3, "value": 0.5}, 
	"straight": {"name": "허리 펴기", "desc": "쌓인 탑이 가운데로 모여 곧게 서요", "pic": "aug_strong", "value": 0.5}, 
	"prop": {"name": "버팀목", "desc": "무너질 때 한 번 · 맨 위 하나만 떨어져요", "pic": "aug_artisan"}, 
	"soft": {"name": "자장가", "desc": "다음 5마리가 잘자 루뺘처럼 사뿐히 얹혀요", "pic": "lupa_sleep", "count": 5}, 
	"streak": {"name": "딱딱딱", "desc": "딱 맞음 3번 이어질 때마다 고구마 하나", "pic": "aug_beat", "once": true, "value": 3}, 
}











const TOWER_AD_FROM: = 5
const TOWER_AD_FIRST: = [2.0, 5.0]
const TOWER_AD_GAP: = [6.0, 10.0]
const TOWER_AD_STAY: = 4.0
const TOWER_AD_FADE: = 0.4
const TOWER_AD_W: = 300.0
const TOWER_AD_CLEAR: = 30.0
const TOWER_AD_BELOW: = 56.0
const TOWER_NOTICE: = 0.4









const TOWER_GAUGE: = 0.25
const TOWER_GAUGE_RATIO: = 0.66
const TOWER_GAUGE_PERIOD: = 1.0
const TOWER_GAUGE_GREEN: = 0.16
const TOWER_FLY: = 0.6
const TOWER_FLY_TIME: = 4.5
const TOWER_FLY_EASE: = 1.7
const TOWER_FLY_W: = 280.0
const TOWER_FLY_LOW: = 70.0
const TOWER_FLY_BOB: = 8.0
const TOWER_FLY_OUT: = 70.0
const TOWER_TOP_Y: = 720.0
const TOWER_CAM_SPEED: = 5.0

const TOWER_CAM_UP: = 14.0
const TOWER_GONE_DEPTH: = 900.0
const TOWER_IN: = 0.5

const TOWER_END_TAP: = 0.8





const TOWER_LOOK_FLING: = 6000.0
const TOWER_LOOK_SLOW: = 4.0
const TOWER_LOOK_STOP: = 8.0
const TOWER_LOOK_REST: = 0.1
const TOWER_LOOK_STEP: = 180.0
const TOWER_LOOK_MARK: = 5







const DIG_COLS: = 9
const DIG_CELL: = 80.0
const DIG_PATH_COLS: = [2, 6]
const DIG_PATH_RUN: = [1, 4]
const DIG_HIT: = 22.0
const DIG_REACH: = 34.0
const DIG_ROCK_INSET: = 6.0
const DIG_START_UP: = 40.0






const DIG_SPEED_START: = 266.0
const DIG_SPEED_GAIN: = 2.0







const DIG_SPEED_MOST: = 500.0


const DIG_HARD_FROM: = 1100
const DIG_HARD_ROCK: = 0.1
const DIG_HARD_ROCK_MOST: = 3.0
const DIG_HARD_GAP: = 20.0
const DIG_HARD_GAP_AT: = 1000

const DIG_STEP_MOST: = 16.0

const DIG_GAP: = [50.0, 30.0]
const DIG_GAP_AT: = 300




const DIG_LAYER: = 50
const DIG_LAYERS: = [
	{"name": "흙층", "color": "9e6e48", "rock": 0.11, "clump": 0.0}, 
	{"name": "돌층", "color": "64626e", "rock": 0.04, "clump": 0.075}, 
	{"name": "뿌리층", "color": "6f7758", "rock": 0.1, "clump": 0.0, "roro": [5, 8]}, 
	{"name": "깊은 층", "color": "6e5269", "rock": 0.07, "clump": 0.05, "roro": [6, 10]}, 
]
const DIG_LAP_MORE: = 0.25
const DIG_LAP_MOST: = 1.75
const DIG_CLEAR: = 7
const DIG_WARM: = 18

const DIG_RORO_RUN: = 4
const DIG_RORO_AWAY: = 2
const DIG_RORO_SPEED: = [70.0, 130.0]
const DIG_RORO_HIT: = 26.0
const DIG_RORO_W: = 106.0


const DIG_GEM: = 0.24
const DIG_GEMS: = [
	{"name": "고구마", "points": 30, "from": 0, "share": 1.0}, 
	{"name": "은 고구마", "points": 60, "from": 30, "share": 0.5}, 
	{"name": "금 고구마", "points": 120, "from": 80, "share": 0.3}, 
	{"name": "무지개 고구마", "points": 300, "from": 150, "share": 0.12}, 
]


const DIG_ROW_POINTS: = 10
const DIG_UNIT_POINTS: = 300




const DIG_UNIT_RATE: = 15.0
const DIG_UNIT_FREE: = 2
const DIG_IN: = 0.7
const DIG_TOP_Y: = 430.0
const DIG_END_TAP: = 0.8
const DIG_LUP: = "lupa_burrower"
const DIG_LUP_W: = 104.0









const DIG_PAL: = 0.04
const DIG_PAL_FROM: = 20
const DIG_PALS: = {
	"lupa_guard": {"name": "방패 루뺘", "line": "바위를 한 번 막아요"}, 
	"lupa_strong": {"name": "튼튼 루뺘", "line": "바위를 부숴요", "time": 4.0}, 
	"lupa_sleep": {"name": "잘자 루뺘", "line": "천천히 내려가요", "time": 5.0, "speed": 0.6}, 
	"lupa_weak": {"name": "날쌘 루뺘", "line": "빨라져요 · 점수 2배", "time": 5.0, "speed": 1.3}, 
	"look_star": {"name": "별똥별 루뺘", "line": "쓩! 바위도 부숴요", "time": 5.0, "speed": 2.0, "rarest": true}, 
}



const DIG_STAR: = 0.006
const DIG_STAR_FROM: = 40


const DIG_ROCK_POINTS: = 20
const DIG_RORO_TIMES: = 5
const DIG_CHAIN_STEP: = 0.1

const DIG_GUARD_SAFE: = 1.6

const DIG_COUNT: = 3.0
const DIG_SHIELD_MOST: = 9
const DIG_FORM_WARN: = 1.0
const DIG_FORM_W: = 112.0
const DIG_FORM_H: = 92.0
const DIG_SAFE: = 0.6
const DIG_PAL_W: = 70.0

const DIG_RARE: = 0.012
const DIG_RARE_FROM: = 30
const DIG_RARE_UNITS: = 1





const DIG_ROOMS: = [100, 270, 510, 900, 1600]
const DIG_ROOM_LATER: = 2.0
const DIG_ROOM_ROWS: = 5
const DIG_ROOM_UNITS: = 2
const DIG_ROOM_IN: = 8.0
const DIG_ROOM_DROP: = 0.55
const DIG_ROOM_STAND: = 36.0
const DIG_ROOM_LEAVE: = 0.5
const DIG_BONANZA_ROWS: = 6
const DIG_BONANZA: = 0.7
const DIG_KING: = "boss"
const DIG_KING_W: = 200.0
const DIG_FAN_W: = 120.0



const DIG_FEVER_NEED: = 7
const DIG_FEVER_LINK: = 2.2
const DIG_FEVER_TIME: = 4.0
const DIG_FEVER_SPEED: = 1.2



const DIG_CARD_WAIT: = 0.8
const DIG_CARD_SHOW: = 3
const DIG_CARDS: = {
	"hard": {"name": "단단한 머리", "desc": "바위를 한 번 막아요", "pic": "aug_sturdy", "value": 1}, 
	"slow": {"name": "느긋한 삽", "desc": "천천히 내려가요 · 이번 판 내내", "pic": "aug_slow", "once": true, "value": 0.85}, 
	"magnet": {"name": "고구마 자석", "desc": "옆 칸 보물이 끌려와요 · 이번 판 내내", "pic": "aug_spud", "once": true, "value": 130.0}, 
	"slim": {"name": "날씬한 몸", "desc": "몸이 작아져 틈을 쉽게 지나요 · 이번 판 내내", "pic": "lupa_burrower", "once": true, "value": 0.75}, 
	"pals": {"name": "친구 부르기", "desc": "묻힌 루뺘가 자주 나와요 · 이번 판 내내", "pic": "lupa_2", "once": true, "value": 2.5}, 
	"fever": {"name": "긴 피버", "desc": "피버가 2초 길어져요 · 이번 판 내내", "pic": "aug_feverish", "once": true, "value": 2.0}, 
}




const DIG_AD_FIRST: = [2.0, 5.0]
const DIG_AD_GAP: = [6.0, 10.0]
const DIG_AD_STAY: = 3.5
const DIG_AD_W: = 280.0
const DIG_AD_ROWS: = 3
const DIG_AD_HUSH: = 12
const DIG_NOTICE: = 0.4



const DIG_REVIVES: = 1
const DIG_ASK_TAP: = 0.6
const DIG_VIEW_TIME: = 5.0




const AD_BACK_SHARE: = 0.25
const AD_BACK_AT: = [3.5, 4.5]
const AD_BACK: = 3.0
const AD_BACK_TIME: = 0.5
const AD_STALL_SHARE: = 0.33
const AD_STALL_AT: = 4.0
const AD_STALL: = 1.5
const DIG_VIEW_W: = 560.0
const DIG_WAKE: = 0.9
const DIG_WAKE_SAFE: = 1.5










const CLING_R: = 220.0
const CLING_DROP: = 452.0
const CLING_FROM: = 428.0
const CLING_SPEED: = 1664.0
const CLING_ARC: = 0.275

const CLING_BODY: = 86.0
const CLING_GAP: = 0.1
const CLING_BUFFER: = 0.18







const CLING_LAST: = 50
const CLING_NEED: = [5, 11]
const CLING_NEED_EVERY: = 2
const CLING_SLEEP_FROM: = 4
const CLING_SLEEP_EVERY: = 4
const CLING_SLEEP_MOST: = 4
const CLING_SLEEP_MIX: = [2, 4]
const CLING_ROOM: = 11
const CLING_EAT: = 0.85
const CLING_NEXT: = 0.4









const CLING_KINDS: = [
	{"id": "steady", "name": "", "from": 1}, 
	{"id": "fast", "name": "빠름", "from": 3}, 
	{"id": "stall", "name": "멈칫", "from": 5}, 
	{"id": "flip", "name": "거꾸로", "from": 7}, 
	{"id": "wave", "name": "출렁", "from": 9}, 
]
const CLING_MIX_FROM: = 11



const CLING_SPIN: = [1.5, 1.7, 2.0]
const CLING_SPIN_AT: = [1, 20, 50]
const CLING_FAST: = 1.35
const CLING_STALL_RUN: = [1.8, 2.8]
const CLING_STALL_STOP: = [0.4, 0.7]
const CLING_STALL_EASE: = 0.25
const CLING_FLIP_FORE: = [1.6, 2.6]
const CLING_FLIP_BACK: = [0.4, 0.6]
const CLING_FLIP_EASE: = 0.25
const CLING_WAVE: = 0.6
const CLING_WAVE_T: = 2.6
const CLING_WAVE_SPREAD: = 0.15
const CLING_STOP_WARN: = 1.0
const CLING_GO_CUE: = 0.3


const CLING_HOLD: = [10.0, 4.0]
const CLING_HOLD_AT: = 20
const CLING_HOLD_WARN: = 3.0



const CLING_STICK_POINTS: = 10
const CLING_STAGE_POINTS: = 20
const CLING_STAGE_MOST: = 20
const CLING_UNIT_POINTS: = 200



const CLING_PAR_EACH: = 1.5
const CLING_FAST_POINTS: = 2





const CLING_QUICK_AT: = 5
const CLING_QUICK_KEEP: = 10
const CLING_QUICK_RATE: = 0.9



const CLING_UNIT_RATE: = 15.0
const CLING_UNIT_FREE: = 2
const CLING_IN: = 0.5
const CLING_END_TAP: = 0.8


const CLING_LUPS: = ["lupa_basic", "lupa_extra1", "lupa_extra5", "lupa_extra6", "lupa_extra2", "lupa_extra3", "lupa_extra4", "lupa_burrower"]
const CLING_QUEUE: = 3
const CLING_W: = 100.0
const CLING_SINK: = 10.0
const CLING_SLEEPER: = "look_plump"
const CLING_SLEEP_W: = 120.0








const CLING_PAL_FROM: = 2
const CLING_PAL: = 0.2
const CLING_PALS: = {
	"lupa_weak": {"name": "날쌘 루뺘", "line": "아주 빨리 날아가요", "speed": 2.2}, 
	"lupa_strong": {"name": "튼튼 루뺘", "line": "부딪혀도 밀어내고 붙어요"}, 
	"lupa_guard": {"name": "방패 루뺘", "line": "넓어서 자리를 많이 차지해요"}, 
}
const CLING_NOT_RARE: = ["lupa_sleep"]
const CLING_GUARD_ARC: = 0.37
const CLING_GUARD_MOST: = 2
const CLING_GUARD_W: = 1.3





const CLING_KING_EVERY: = 5
const CLING_KING_AXES: = [270.0, 178.0]
const CLING_KING_NEED: = 2
const CLING_KING_POINTS: = 2
const CLING_KING_UNITS: = 2
const CLING_BONUS_TIME: = 5.0
const CLING_BONUS_POINTS: = 10




const CLING_STAR_FROM: = 2
const CLING_STARS: = [1, 2]
const CLING_STAR_MORE: = 12
const CLING_STAR_ARC: = 0.2
const CLING_STAR_POINTS: = 30
const CLING_STAR_W: = 56.0
const CLING_FEVER_NEED: = 8
const CLING_FEVER_LINK: = 1.5
const CLING_FEVER_STAR: = 3
const CLING_FEVER_TIME: = 4.0





const CLING_AD_FROM: = 6
const CLING_AD_FIRST: = [2.0, 5.0]
const CLING_AD_GAP: = [6.0, 10.0]
const CLING_AD_STAY: = 4.0
const CLING_AD_W: = 300.0
const CLING_AD_ABOVE: = 16.0
const CLING_NOTICE: = 0.3
const CLING_FLY: = 0.4
const CLING_FLY_TIME: = 4.5
const CLING_FLY_W: = 280.0


const CLING_REVIVES: = 1
const CLING_WAKE: = 0.6



const CLING_TWIN_FROM: = 30
const CLING_TWIN: = 0.2
const CLING_TWIN_GAP: = 0.15
const CLING_TWIN_SPAN: = 1.6


const CLING_RARE_FROM: = 3
const CLING_RARE: = 0.04
const CLING_RARE_UNITS: = 1
const CLING_RARE_POINTS: = 50



const CLING_FAN_W: = 170.0
const CLING_FAN_X: = 240.0
const CLING_FAN_HOP: = [22.0, 70.0]



const CLING_CARD_SHOW: = 3
const CLING_CARDS: = {
	"slow": {"name": "느린 고구마", "desc": "고구마가 천천히 돌아요 · 이번 판 내내", "pic": "aug_slow", "once": true, "value": 0.8}, 
	"glue": {"name": "꾹 붙기", "desc": "부딪혀도 한 번 그 자리에 붙어요", "pic": "aug_sturdy"}, 
	"strong": {"name": "튼튼 셋", "desc": "다음 3마리가 튼튼 루뺘", "pic": "lupa_strong", "count": 3}, 
	"rare": {"name": "레어 셋", "desc": "다음 3마리가 레어 루뺘 · 붙이면 덤", "pic": "aug_gold", "count": 3}, 
	"fever": {"name": "긴 피버", "desc": "피버가 2초 길어져요 · 이번 판 내내", "pic": "aug_feverish", "once": true, "value": 2.0}, 
}
