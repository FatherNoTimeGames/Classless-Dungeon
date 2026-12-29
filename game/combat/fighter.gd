class_name Fighter
extends RefCounted

var data: UnitProfile
var cfg: CombatTuning
var progress: CombatProgress
var enemy: bool
var id: String
var position: Vector2
var rules: Array[TacticalRule] = []
var hp: float
var mana: float
var stamina: float
var block_bonus := 0.0
var learned := {}
var cooldowns := {}
var gcd_until := 0
var regen_after := 0
var swing_due := 0
var holding := false
var manual_cast := false
var manual_swing := false
var auto_enabled := false
var auto_rule := ""
var pending: CombatAbility
var modifier_rule := ""
var cast: CombatAbility
var patient := ""
var cast_due := 0
var cast_rule := ""
var last_ally := ""
var next_check := 0
var last_decision := ""

func _init(unit: UnitProfile, tuning: CombatTuning, hostile := false) -> void:
	data = unit
	cfg = tuning
	id = data.id
	enemy = hostile
	position = unit.spawn
	progress = CombatProgress.new(data,cfg)
	for rule in data.preset:
		rules.append(rule.duplicate(true))
	hp = max_hp()
	mana = max_mana()
	stamina = cfg.max_stamina

func max_hp() -> float:
	if enemy:
		return data.health
	var bonus := cfg.medium_per_level * progress.skill("medium") if data.armor == "medium" else 0.0
	return 50.0 + progress.stats.vit * 10 + progress.level * 5 + bonus

func max_mana() -> float:
	return 0.0 if enemy else 50.0 + progress.stats.int * 10

func free_mana() -> float:
	return mana - (cast.mana if cast else 0.0)

func free_stamina() -> float:
	return stamina - (pending.stamina if pending else 0.0)

func learn(a: CombatAbility) -> bool:
	if a.point_cost <= 0 or a.id in learned or progress.points < a.point_cost:
		return false
	if progress.skill(a.required_skill) < a.required_level:
		return false
	progress.points -= a.point_cost
	learned[a.id] = true
	if a.behavior == "bulwark":
		block_bonus += a.magnitude
	next_check = 0
	return true

func regen(ms: int, seconds: float) -> void:
	if enemy or hp <= 0:
		return
	mana = minf(max_mana(),mana + seconds * (1.0 + cfg.mana_per_wis * progress.stats.wis))
	if ms >= regen_after:
		stamina = minf(cfg.max_stamina,stamina + seconds * cfg.stamina_regen)

func accuracy() -> float:
	return data.accuracy if enemy else float(progress.skill(data.weapon.skill))

func critical() -> float:
	return data.crit if enemy else minf(75, 3 * progress.stats.lck)

func mitigation(magic: bool) -> float:
	if enemy:
		return data.resistance if magic else data.mitigation
	if magic:
		return minf(40,progress.stats.wis * 1.5)
	var protection := 0.0
	for rating in data.ratings:
		protection += rating * 0.5
	if data.armor == "heavy":
		protection += cfg.heavy_per_level * progress.skill("heavy")
	return minf(75,protection)

## Conditional rates in roll order, after Accuracy. Full suits only in this fixture.
func defenses(acc: float) -> Dictionary:
	var adjustment := acc * cfg.accuracy_effect
	var dodge := data.dodge
	var parry := 0.0
	var block := 0.0
	var reduction := 0.0
	if not enemy:
		var p := progress
		dodge = cfg.dodge_per_agi * p.stats.agi
		if data.armor == "light":
			dodge += cfg.light_per_level * p.skill("light")
		parry = minf(25,p.stats.dex * cfg.parry_per_dex + p.skill("parry") * cfg.parry_per_level)
		block = cfg.block_base + cfg.block_per_level * p.skill("block")
		reduction = cfg.block_reduction + p.stats.str * cfg.reduction_per_str + block_bonus
		if data.support == "shield":
			block += cfg.shield_chance
			reduction += cfg.shield_reduction + cfg.shield_per_level * p.skill("shield")
	return {"dodge":clampf(minf(75,dodge)-adjustment,5,95),"parry":maxf(0,parry-adjustment),
		"block":minf(cfg.block_cap,block),"reduction":minf(60,reduction)}

func scale_damage() -> float:
	if enemy:
		return 1.0
	var w := data.weapon
	var factor: float = (progress.stats[w.primary]*0.7 + progress.stats[w.secondary]*0.3)/10
	return factor * (1.0 + cfg.two_handed_bonus if data.support == "two_handed" else 1.0)
