extends Control

@onready var category_panel := $CategoryPanel
@onready var category_text := $CategoryPanel/CategoryText
@onready var icons := $CategoryPanel/Icons

func evaluate(card: Card, answer: Card, i: int):
	var style := category_panel.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
	var image := TextureRect.new()
	if (i == 0):
		custom_minimum_size = Vector2(64, 64)
		category_panel.custom_minimum_size = Vector2(64, 64)
		style.corner_radius_top_left = 0
		style.corner_radius_top_right = 0
		style.corner_radius_bottom_left = 0
		style.corner_radius_bottom_right = 0
		image.texture = card.image
		image.custom_minimum_size = Vector2(60, 60)
		image.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
		icons.add_child(image)
	elif (i == 1):
		custom_minimum_size = Vector2(96, 64)
		category_panel.custom_minimum_size = Vector2(96, 64)
		if (card.card_pack == Card.CardPack.CLASSIC):
			image.texture = load("res://Assets/Icons/30px-BCS_pack_icon_Classic.png")
		elif (card.card_pack == Card.CardPack.LEAD_STORM):
			image.texture = load("res://Assets/Icons/30px-BCS_pack_icon_Lead_Storm.png")
		elif (card.card_pack == Card.CardPack.CAMO_STORM):
			image.texture = load("res://Assets/Icons/30px-BCS_pack_icon_Camo_Storm.png")
		image.custom_minimum_size = Vector2(48, 48)
		icons.add_child(image)
		if (card.card_pack == answer.card_pack):
			style.bg_color = Color8(108, 169, 101)
		else:
			style.bg_color = Color8(120 ,124, 127)
	elif (i == 2):
		custom_minimum_size = Vector2(96, 64)
		category_panel.custom_minimum_size = Vector2(96, 64)
		if (card.token == Card.Token.PRIMARY):
			image.texture = load("res://Assets/Icons/BCS_token_Primary_Monkey.png")
		elif (card.token == Card.Token.MILITARY):
			image.texture = load("res://Assets/Icons/BCS_token_Military_Monkey.png")
		elif (card.token == Card.Token.MAGIC):
			image.texture = load("res://Assets/Icons/BCS_token_Magic_Monkey.png")
		elif (card.token == Card.Token.SUPPORT):
			image.texture = load("res://Assets/Icons/BCS_token_Support_Monkey.png")
		elif (card.token == Card.Token.BASIC_BLOON):
			image.texture = load("res://Assets/Icons/BCS_token_Basic_Bloon.png")
		elif (card.token == Card.Token.ADVANCED_BLOON):
			image.texture = load("res://Assets/Icons/BCS_token_Advanced_Bloon.png")
		elif (card.token == Card.Token.LARGE_BLOON):
			image.texture = load("res://Assets/Icons/BCS_token_Large_Bloon.png")
		elif (card.token == Card.Token.BASIC_POWER):
			image.texture = load("res://Assets/Icons/BCS_token_Basic_Power.png")
		elif (card.token == Card.Token.ADVANCED_POWER):
			image.texture = load("res://Assets/Icons/BCS_token_Advanced_Power.png")
		elif (card.token == Card.Token.EXOTIC_POWER):
			image.texture = load("res://Assets/Icons/BCS_token_Exotic_Power.png")
		image.custom_maximum_size = Vector2(48, 48)
		icons.add_child(image)
		if (card.token == answer.token):
			style.bg_color = Color8(108, 169, 101)
		elif (card.type == answer.type):
			style.bg_color = Color8(200, 182, 83)
		else:
			style.bg_color = Color8(120 ,124, 127)
	elif (i == 3):
		custom_minimum_size = Vector2(96, 64)
		category_panel.custom_minimum_size = Vector2(96, 64)
		if (card.rarity == Card.Rarity.COMMON):
			image.texture = load("res://Assets/Icons/common.png")
		elif (card.rarity == Card.Rarity.UNCOMMON):
			image.texture = load("res://Assets/Icons/uncommon.png")
		elif (card.rarity == Card.Rarity.RARE):
			image.texture = load("res://Assets/Icons/rare.png")
		elif (card.rarity == Card.Rarity.SUPER_RARE):
			image.texture = load("res://Assets/Icons/superrare.png")
		elif (card.rarity == Card.Rarity.ULTRA_RARE):
			image.texture = load("res://Assets/Icons/ultrarare.png")
		image.custom_maximum_size = Vector2(48, 48)
		icons.add_child(image)
		if (card.rarity == answer.rarity):
			style.bg_color = Color8(108, 169, 101)
		else:
			style.bg_color = Color8(120 ,124, 127)
	elif (i == 4):
		custom_minimum_size = Vector2(64, 64)
		category_panel.custom_minimum_size = Vector2(64, 64)
		category_text.text = str(card.cost)
		category_text.add_theme_font_size_override("font_size", 32)
		if (card.cost == answer.cost):
			style.bg_color = Color8(108, 169, 101)
		else:
			style.bg_color = Color8(120 ,124, 127)
	elif (i == 5):
		custom_minimum_size = Vector2(208, 64)
		category_panel.custom_minimum_size = Vector2(208, 64)
		var label
		var x_offset = 0
		var y_offset = 0
		if !is_nan(card.attack):
			label = Label.new()
			image = TextureRect.new()
			if (card.type == Card.Type.MONKEY):
				image.texture = load("res://Assets/Icons/monkey attack.png")
				label.add_theme_font_size_override("font_size", 24)
			else:
				image.texture = load("res://Assets/Icons/bloon attack.png")
				label.add_theme_font_size_override("font_size", 18)
				x_offset = 6
				y_offset = -2
			label.text = str(card.attack as int)
			image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			image.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			label.offset_right += x_offset
			label.offset_top += y_offset
			label.add_theme_color_override("font_shadow_color", Color.BLACK)
			label.add_theme_constant_override("shadow_offset_x", 1)
			label.add_theme_constant_override("shadow_offset_y", 1)
			image.add_child(label)
			icons.add_child(image)
			
		if !is_nan(card.ammo):
			label = Label.new()
			image = TextureRect.new()
			image.texture = load("res://Assets/Icons/ammo.png")
			label.text = str(card.ammo as int)
			image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			image.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			label.add_theme_font_size_override("font_size", 24)
			label.offset_top += -8
			label.add_theme_color_override("font_shadow_color", Color.BLACK)
			label.add_theme_constant_override("shadow_offset_x", 1)
			label.add_theme_constant_override("shadow_offset_y", 1)
			image.add_child(label)
			icons.add_child(image)
			
		if !is_nan(card.delay):
			label = Label.new()
			image = TextureRect.new()
			image.texture = load("res://Assets/Icons/delay.png")
			if is_inf(card.delay):
				label.text = "∞"
			else:
				label.text = str(card.delay as int)
			image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			image.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			label.add_theme_font_size_override("font_size", 26)
			label.add_theme_color_override("font_shadow_color", Color.BLACK)
			label.add_theme_constant_override("shadow_offset_x", 1)
			label.add_theme_constant_override("shadow_offset_y", 1)
			image.add_child(label)
			icons.add_child(image)
		
		if card.type == Card.Type.POWER:
			label = Label.new()
			image = TextureRect.new()
			if (card.cost_type == Card.CostType.GOLD):
				image.texture = load("res://Assets/Icons/178px-BCS_CoinIcon.png")
			else:
				image.texture = load("res://Assets/Icons/BCS_BloontoniumIcon.png")
			label.text = str(card.charges)
			image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			image.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			label.add_theme_font_size_override("font_size", 26)
			label.offset_top += -4
			label.add_theme_color_override("font_shadow_color", Color.BLACK)
			label.add_theme_constant_override("shadow_offset_x", 1)
			label.add_theme_constant_override("shadow_offset_y", 1)
			image.add_child(label)
			icons.add_child(image)
			if (card.charges == answer.charges):
				style.bg_color = Color8(108, 169, 101)
			else:
				style.bg_color = Color8(120 ,124, 127)
		else:
			if (floats_match(card.attack, answer.attack) and floats_match(card.ammo, answer.ammo) and floats_match(card.delay, answer.delay)):
				style.bg_color = Color8(108, 169, 101)
			elif (card.attack == answer.attack or card.ammo == answer.ammo or card.delay == answer.delay):
				style.bg_color = Color8(200, 182, 83)
			else:
				style.bg_color = Color8(120 ,124, 127)
	elif (i == 6):
		custom_minimum_size = Vector2(208, 64)
		category_panel.custom_minimum_size = Vector2(208, 64)
		var yellow = false
		for keyword in card.keywords:
			if (answer.keywords.has(keyword)):
				yellow = true
			image = TextureRect.new()
			if (keyword == Card.Keyword.ACID_POOL):
				image.texture = load("res://Assets/Icons/75px-BCS_AcidPoolIcon.png")
			elif (keyword == Card.Keyword.STRONG_ACID_POOL):
				image.texture = load("res://Assets/Icons/75px-BCS_AcidPoolIcon.png")
			elif (keyword == Card.Keyword.ARMOR):
				image.texture = load("res://Assets/Icons/74px-BCS_ArmouredIcon.png")
			elif (keyword == Card.Keyword.ARMOR_PIERCING):
				image.texture = load("res://Assets/Icons/75px-BCS_ArmourPiercingIcon.png")
			elif (keyword == Card.Keyword.CAMO):
				image.texture = load("res://Assets/Icons/75px-BCS_CamoIcon.png")
			elif (keyword == Card.Keyword.DEFENDER):
				image.texture = load("res://Assets/Icons/75px-BCS_DefenderIcon.png")
			elif (keyword == Card.Keyword.DETECT):
				image.texture = load("res://Assets/Icons/71px-BCS_DetectIcon.png")
			elif (keyword == Card.Keyword.DOOMED):
				image.texture = load("res://Assets/Icons/75px-BCS_DoomedIcon.png")
			elif (keyword == Card.Keyword.DOUBLE_ATTACK):
				image.texture = load("res://Assets/Icons/75px-BCS_DoubleAttackIcon.png")
			elif (keyword == Card.Keyword.IMMOBILE):
				image.texture = load("res://Assets/Icons/73px-BCS_ImmobileIcon.png")
			elif (keyword == Card.Keyword.MUST_POP):
				image.texture = load("res://Assets/Icons/75px-BCS_MustPopIcon.png")
			elif (keyword == Card.Keyword.ON_FIRE):
				image.texture = load("res://Assets/Icons/64px-BCS_OnFireIcon.png")
			elif (keyword == Card.Keyword.PICK):
				image.texture = load("res://Assets/Icons/75px-BCS_PickIcon.png")
			elif (keyword == Card.Keyword.REGROW):
				image.texture = load("res://Assets/Icons/73px-BCS_RegrowIcon.png")
			elif (keyword == Card.Keyword.REVIVE):
				image.texture = load("res://Assets/Icons/75px-BCS_ReviveIcon.png")
			elif (keyword == Card.Keyword.SHIELD):
				image.texture = load("res://Assets/Icons/75px-BCS_ShieldIcon.png")
			elif (keyword == Card.Keyword.SPLASH_DAMAGE):
				image.texture = load("res://Assets/Icons/75px-BCS_SplashDamageIcon.png")
			elif (keyword == Card.Keyword.STUNNED):
				image.texture = load("res://Assets/Icons/75px-BCS_StunnedIcon.png")
			elif (keyword == Card.Keyword.TEMPORARY_AMMO):
				image.texture = load("res://Assets/Icons/75px-BCS_TemporaryAmmoIcon.png")
			elif (keyword == Card.Keyword.TEMPORARY):
				image.texture = load("res://Assets/Icons/63px-BCS_TemporaryIcon.png")
			elif (keyword == Card.Keyword.TRIPLE_ATTACK):
				image.texture = load("res://Assets/Icons/75px-BCS_TripleAttackIcon.png")
			elif (keyword == Card.Keyword.UNDEAD):
				image.texture = load("res://Assets/Icons/63px-BCS_UndeadIcon.png")
			elif (keyword == Card.Keyword.ON_ATTACK):
				image.texture = load("res://Assets/Icons/75px-BCS_OnAttack.png")
			elif (keyword == Card.Keyword.ON_DAMAGED):
				image.texture = load("res://Assets/Icons/75px-BCS_OnDamagedIcon.png")
			elif (keyword == Card.Keyword.ON_DESTROYED):
				image.texture = load("res://Assets/Icons/75px-BCS_OnDestroyedIcon.png")
			elif (keyword == Card.Keyword.ON_LEAK):
				image.texture = load("res://Assets/Icons/75px-BCS_OnLeaked.png")
			elif (keyword == Card.Keyword.ON_PLAY):
				image.texture = load("res://Assets/Icons/75px-BCS_OnPlaceIcon.png")
			elif (keyword == Card.Keyword.ON_POPPED):
				image.texture = load("res://Assets/Icons/75px-BCS_OnPopIcon.png")
			elif (keyword == Card.Keyword.ON_RELOAD):
				image.texture = load("res://Assets/Icons/75px-BCS_OnReloadIcon.png")
			elif (keyword == Card.Keyword.ON_REPLACE):
				image.texture = load("res://Assets/Icons/75px-BCS_OnReloadIcon.png")
			elif (keyword == Card.Keyword.ON_TURN_END):
				image.texture = load("res://Assets/Icons/75px-BCS_OnTurnEndIcon.png")
			elif (keyword == Card.Keyword.ON_TURN_START):
				image.texture = load("res://Assets/Icons/75px-BCS_OnTurnStartIcon.png")
			elif (keyword == Card.Keyword.ZERO_GOLD):
				image.texture = load("res://Assets/Icons/75px-BCS_NoGoldIcon.png")
			elif (keyword == Card.Keyword.UNIQUE):
				image.texture = load("res://Assets/Icons/75px-BCS_UniqueIcon.png")
			image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			image.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			icons.add_child(image)
		if (card.keywords == answer.keywords):
			style.bg_color = Color8(108, 169, 101)
		elif (yellow):
			style.bg_color = Color8(200, 182, 83)
		else:
			style.bg_color = Color8(120 ,124, 127)
	category_panel.add_theme_stylebox_override("panel", style)

func floats_match(a: float, b: float) -> bool:
	return a == b or (is_nan(a) and is_nan(b))
