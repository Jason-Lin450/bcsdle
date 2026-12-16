class_name Card

enum Type {
	MONKEY,
	BLOON,
	POWER
}
enum CardPack {
	CLASSIC,
	LEAD_STORM,
	CAMO_STORM,
	NONE
}
enum Token {
	PRIMARY,
	MILITARY,
	MAGIC,
	SUPPORT,
	BASIC_BLOON,
	ADVANCED_BLOON,
	LARGE_BLOON,
	BASIC_POWER,
	ADVANCED_POWER,
	EXOTIC_POWER,
	NONE
}
enum Tribe {
	DART,
	TACK_SHOOTER,
	SUPER,
	MINER,
	FACTORY,
	MORTAR,
	ALCHEMIST,
	BANANA_FARM,
	BOMB_SHOOTER,
	BOOMERANG,
	SNIPER,
	NINJA,
	AGENT,
	DRUID,
	PRIESTESS,
	WIZARD,
	VILLAGE,
	NONE
}
enum Rarity {
	COMMON,
	UNCOMMON,
	RARE,
	SUPER_RARE,
	ULTRA_RARE,
	NONE
}
enum CostType {
	GOLD,
	BLOONTONIUM
}
enum Keyword {
	ACID_POOL,
	STRONG_ACID_POOL,
	ARMOR,
	ARMOR_PIERCING,
	CAMO,
	DEFENDER,
	DETECT,
	DOOMED,
	DOUBLE_ATTACK,
	IMMOBILE,
	MUST_POP,
	ON_FIRE,
	PICK,
	REGROW,
	REVIVE,
	SHIELD,
	SPLASH_DAMAGE,
	STUNNED,
	TEMPORARY_AMMO,
	TEMPORARY,
	TRIPLE_ATTACK,
	UNDEAD,
	ON_ATTACK,
	ON_DAMAGED,
	ON_DESTROYED,
	ON_LEAK,
	ON_PLAY,
	ON_POPPED,
	ON_RELOAD,
	ON_REPLACE,
	ON_TURN_END,
	ON_TURN_START,
	ZERO_GOLD,
	UNIQUE
}
var card_name: String
var type: Type
var card_pack: CardPack
var token: Token
var tribe: Tribe
var rarity: Rarity
var cost_type: CostType
var keywords: Array[Keyword]
var cost: int
var attack: float
var delay: float
var ammo: float
var charges: int
var version: float
var image: CompressedTexture2D

func _init(
	card_name_value: String,
	type_value: Type,
	card_pack_value: CardPack,
	token_value: Token,
	tribe_value: Tribe,
	rarity_value: Rarity,
	cost_type_value: CostType,
	keywords_value: Array[Keyword],
	cost_value: int,
	attack_value: float,
	delay_value: float,
	ammo_value: float,
	charges_value: int,
	version_value: float,
	image_value: CompressedTexture2D
):
	card_name = card_name_value
	type = type_value
	card_pack = card_pack_value
	token = token_value
	tribe = tribe_value
	rarity = rarity_value
	cost_type = cost_type_value
	keywords = keywords_value
	cost = cost_value
	attack = attack_value
	delay = delay_value
	ammo = ammo_value
	charges = charges_value
	version = version_value
	image = image_value
