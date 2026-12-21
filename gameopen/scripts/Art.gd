extends RefCounted

const SHEET = preload("res://assets/0x72_dungeon/0x72_DungeonTilesetII_v1.7.png")

const ANIMS := {
	"skelet": [Rect2(368, 88, 16, 16), 4, 16],
	"orc_warrior": [Rect2(368, 177, 16, 23), 4, 16],
	"orc_shaman": [Rect2(368, 201, 16, 23), 4, 16],
	"big_demon": [Rect2(16, 428, 32, 36), 4, 32],
	"dwarf_m": [Rect2(128, 292, 16, 28), 4, 16],
	"coin": [Rect2(289, 385, 6, 7), 4, 8],
	"goblin": [Rect2(368, 40, 16, 16), 4, 16],
	"masked_orc": [Rect2(368, 153, 16, 23), 4, 16],
	"chort": [Rect2(368, 273, 16, 23), 4, 16],
	"ogre": [Rect2(16, 380, 32, 36), 4, 32],
	"big_zombie": [Rect2(16, 332, 32, 36), 4, 32],
	"elf_f": [Rect2(128, 4, 16, 28), 4, 16],
	"elf_m": [Rect2(128, 36, 16, 28), 4, 16],
	"knight_m": [Rect2(128, 100, 16, 28), 4, 16],
	"knight_f": [Rect2(128, 68, 16, 28), 4, 16],
	"wizzard_m": [Rect2(128, 164, 16, 28), 4, 16],
	"wizzard_f": [Rect2(128, 132, 16, 28), 4, 16],
	"dwarf_f": [Rect2(128, 260, 16, 28), 4, 16],
	"lizard_f": [Rect2(128, 196, 16, 28), 4, 16],
	"spikes": [Rect2(16, 192, 16, 16), 4, 16],
}

const STATIC := {
	"chest_closed": Rect2(304, 416, 16, 16),
	"chest_open": Rect2(336, 416, 16, 16),
	"chest_empty": Rect2(336, 400, 16, 16),
	"door_closed": Rect2(32, 240, 32, 32),
	"door_open": Rect2(80, 240, 32, 32),
	"door_frame_top": Rect2(32, 224, 32, 16),
	"door_frame_left": Rect2(16, 240, 16, 32),
	"door_frame_right": Rect2(64, 240, 16, 32),
	"ladder": Rect2(48, 96, 16, 16),
	"stairs": Rect2(80, 192, 16, 16),
	"banner_red": Rect2(16, 32, 16, 16),
	"weapon_rusty_sword": Rect2(307, 10, 10, 21),
	"weapon_regular_sword": Rect2(323, 10, 10, 21),
	"weapon_knight_sword": Rect2(339, 98, 10, 29),
	"weapon_double_axe": Rect2(288, 167, 16, 24),
	"weapon_golden_sword": Rect2(291, 137, 10, 22),
	"weapon_green_magic_staff": Rect2(340, 129, 8, 30),
	"weapon_red_magic_staff": Rect2(324, 129, 8, 30),
	"weapon_knife": Rect2(293, 10, 6, 13),
	"weapon_katana": Rect2(293, 66, 6, 29),
	"weapon_duel_sword": Rect2(325, 97, 9, 30),
	"weapon_anime_sword": Rect2(322, 65, 12, 30),
	"skull": Rect2(288, 432, 16, 16),
	"coin": Rect2(289, 385, 6, 7),
	"spikes_up": Rect2(64, 192, 16, 16),
	"column": Rect2(80, 80, 16, 48),
}

const SOLARIA = preload("res://assets/Assets_backgroung/Demo_06_License_Update/Demo_06_License_Update/Solaria Demo Tiles.png")
const SOLARIA_RECTS := {
	"house": Rect2(80, 128, 80, 104),
	"stall": Rect2(160, 64, 48, 80),
	"tree_big": Rect2(160, 0, 32, 32),
	"tree_small": Rect2(192, 0, 16, 32),
	"tree_round": Rect2(192, 0, 16, 32),
	"bush": Rect2(160, 32, 16, 16),
	"lamp": Rect2(112, 0, 16, 32),
	"torch": Rect2(80, 0, 16, 16),
	"lantern": Rect2(96, 0, 16, 16),
	"flowers": Rect2(96, 16, 16, 16),
	"banner_blue": Rect2(144, 0, 16, 32),
	"sign": Rect2(144, 32, 16, 16),
	"cross_sign": Rect2(128, 80, 16, 16),
	"statue": Rect2(144, 80, 16, 32),
	"bench": Rect2(128, 64, 32, 16),
	"table": Rect2(80, 80, 48, 16),
	"barrel": Rect2(144, 112, 16, 16),
	"bucket": Rect2(80, 64, 16, 16),
	"pot": Rect2(144, 48, 16, 16),
	"tombstone": Rect2(112, 48, 16, 16),
	"rock": Rect2(128, 0, 16, 32),
	"mushrooms": Rect2(128, 96, 16, 16),
	"shield": Rect2(112, 32, 16, 16),
	"gem": Rect2(304, 176, 16, 16),
	"crystal": Rect2(304, 192, 16, 16),
	"ore_red": Rect2(304, 160, 16, 16),
	"ore_dark": Rect2(320, 160, 16, 16),
	"cave": Rect2(304, 80, 48, 48),
	"fence_h": Rect2(48, 256, 32, 16),
}

const FLOOR_TILES := [Vector2i(1, 4), Vector2i(2, 4), Vector2i(3, 4), Vector2i(1, 5), Vector2i(2, 5), Vector2i(3, 5), Vector2i(1, 6), Vector2i(2, 6)]
const WALL_FACE := Vector2i(2, 1)
const WALL_TOP := Vector2i(2, 0)
const WALL_VOID := Vector2i(31, 31)

static var _frames_cache := {}

static func tex(key: String) -> AtlasTexture:
	var t := AtlasTexture.new()
	if STATIC.has(key):
		t.atlas = SHEET
		t.region = STATIC[key]
	else:
		t.atlas = SOLARIA
		t.region = SOLARIA_RECTS[key]
	return t

static func icon(key: String) -> AtlasTexture:
	if STATIC.has(key) or SOLARIA_RECTS.has(key):
		return tex(key)
	if ANIMS.has(key):
		var t := AtlasTexture.new()
		t.atlas = SHEET
		t.region = ANIMS[key][0]
		return t
	return null

static func frames(key: String) -> SpriteFrames:
	if _frames_cache.has(key):
		return _frames_cache[key]
	var sf := SpriteFrames.new()
	sf.add_animation("idle")
	sf.set_animation_speed("idle", 6)
	var first: Rect2 = ANIMS[key][0]
	for i in ANIMS[key][1]:
		var t := AtlasTexture.new()
		t.atlas = SHEET
		t.region = Rect2(first.position + Vector2(ANIMS[key][2] * i, 0), first.size)
		sf.add_frame("idle", t)
	_frames_cache[key] = sf
	return sf

static func sprite(key: String, scale := 4.0) -> AnimatedSprite2D:
	var s := AnimatedSprite2D.new()
	s.sprite_frames = frames(key)
	s.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	s.scale = Vector2(scale, scale)
	s.play("idle")
	return s

static func still(key: String, scale := 4.0) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = tex(key)
	s.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	s.scale = Vector2(scale, scale)
	return s
