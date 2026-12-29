[Home](Home.md) > [Status Effects Schema](Status-Effects-Schema.md)

# Status Effects Schema

## Inspector Fields and Optional Modules

This page defines the data fields and behavior rules used when authoring status effects in **Classless Dungeon**. Status effects are runtime state modifiers applied by abilities, equipment, enemies, traps, environmental effects, and other systems.

Authored buff examples live in [Status Catalog](Status-Catalog.md). Authored debuff and enemy-neutral examples live in [Status Catalog](Status-Catalog.md).

When creating a new `StatusEffect` Resource in the Godot Inspector, fields should appear in this order. Fields indented beneath a parent field only appear when the specified condition is met. Optional feature modules are hidden by default and only appear when added to the `features` array.

- `id` (StringName): Unique internal identifier used by the combat engine, Tactical Directives, and specific targeting. Example: `debuff_bleed`.
- `display_name` (String): Player-facing name shown in tooltips, combat log, and UI panels.
- `description` (String): Tooltip description explaining what the status does in plain language.
- `category` (Enum: Buff, Debuff, Neutral): Determines UI color coding and sorting.
  - *Buff*: Beneficial effect, shown in green.
  - *Debuff*: Detrimental effect, shown in red.
  - *Neutral*: Neither clearly beneficial nor harmful, shown in grey. Examples: Marked, Channeling, Detected, Mounted.

- `tags` (Array[StringName]): Machine-readable labels used for broad categorization and querying by abilities, dispels, affix blocks, and Tactical Directives. Examples: `control`, `silence`, `dot`, `hot`, `bleed`, `burn`, `poison`, `physical`, `magical`, `curse`, `disease`, `undispellable`, `stealth`, `marked`, `aura`, `defense`, `armor`, `movement`.
  - *Note:* `tags` are engine-facing metadata. Player-facing tooltips should not name raw tags. Tooltips should use natural game language that maps to those tags, with a bubble around the word that corresponds with the tag, such as “[Bleed] stacks,” “[Burn],” “[physical] damage,” or “[magic] damage.” Specific Status Effects still have canonical `id` values; tags are used when an effect intentionally applies to a category.
- `duration_type` (Enum: Timed, Until Removed, Until Trigger): Defines how the status ends.
  - *Timed*: Ends after a set duration expires.
  - *Until Removed*: Persists until removed by a dispel, ability, rule, or global state rule such as Stealth breaking.
  - *Until Trigger*: Persists until a defined break condition is met.
    - *Note:* If this is selected, at least one `Breaks` field must be included in the `features` array, otherwise the status will persist indefinitely.

- `duration` (Float): Base duration in seconds. *(Shows if `duration_type == Timed`)*

- `instance_scope` (Enum: Target, Source): Defines whether matching effects share one target-wide instance or are grouped separately by source unit. DoTs use Source; control types use Target. Source-owned groups can each contain stacks. See [Status Stacking & Control](Status-Stacking-&-Control.md).
- `stack_mode` (Enum: None, Refresh, Stack, Independent, Replace If Longer): Defines how multiple applications interact within the selected scope.
  - *None*: New applications are ignored while the status is active.
  - *Refresh*: New applications reset the duration to full.
  - *Stack*: New applications add stacks up to a maximum.
  - *Independent*: Multiple separate instances exist simultaneously.
  - *Replace If Longer*: Replace the existing instance only if the incoming effective duration exceeds its remaining duration. Used by Stun; equal/shorter applications have no effect.

- `max_stacks` (Int): Maximum number of stacks per group. DoTs normally share a common baseline cap, with its value still unselected; authored passives may increase a specific DoT's cap for their owner. *(Shows if `stack_mode == Stack`)*
- `refresh_duration_on_stack` (Bool): Whether a stacking reapplication refreshes the group's shared duration. Enabled for the standard DoT model, including successful reapplications at the cap: refresh duration without adding stacks or granting an extra tick. Periodic tick timing is independent of this refresh. *(Shows if `stack_mode == Stack`)*
- `max_instances` (Int): Maximum number of simultaneous independent instances. *(Shows if `stack_mode == Independent`)*

- `modifiers` (Array[StatModifier Resource]): Array of stat or system modifiers applied while the status is active. Each modifier defines a target stat or system value, an operation (`add`, `multiply`, `set`), and a value.
  - Stat examples: `armor_rating`, `maximum_health`, `movement_speed`, `dodge_chance`, `critical_strike_chance`, `magic_resistance`.
  - System examples: `damage_taken_from_source`, `magic_damage_taken`, `physical_damage_taken`.
  - Warding uses `magic_resistance`, operation `add`, value +5 percentage points. It adds to the WIS-based blanket pool; it does not use a `magic_damage_taken` multiplier. The WIS contribution caps at 40%, while generic magic resistance and each element's combined resistance cap at 75% (see [Derived Stats](Derived-Stats.md)).
  - Source-specific modifiers may reference the runtime `source_unit` to create effects like "takes +10% damage from the caster."

- `targeting_state` (Enum: Normal, Stealthed, Untargetable, Forced Target): Defines how the combat simulator and player UI handle targeting this unit.
  - *Normal*: Standard targeting rules apply.
  - *Stealthed*: Unit is hidden from enemy AI and player reticles unless detected. Stealthed statuses use the global Stealth rules in [Combat Overview](Combat-Overview.md); they do not need a per-status "break on attack dealt" field.
  - *Untargetable*: Unit cannot be targeted by single-target attacks or spells.
  - *Forced Target*: An explicit targeting override. For [Taunt](Threat-&-Targeting.md#early-threat-access), scope the timed debuff to the affected enemy and store the taunter reference. Do not apply a global override to unrelated enemies. A 0-second duration leaves no ongoing status; immediate threat effects resolve separately.

- `dispellable` (Bool): Whether the status can be removed by dispel effects. Dispel abilities and items can target this status in two ways:
  1. Broadly, by matching its `tags` (e.g., "dispel 1 `magic` `debuff`").
  2. Specifically, by referencing this status's `id` directly (e.g., an Antidote item targeting `debuff_poison`).

- `behavior_override` (Enum: None, Flee, Attack Source, Stun, Silence, Charm): Registered behavior type that overrides normal behavior while the status is active.
- `on_remove_behavior` (Enum): Registered behavior type triggered when the status is removed. Defaults to `Resume Directives` when no other active control overrides normal behavior. Re-evaluate remaining active controls before resuming normal behavior. *(Shows if `behavior_override != None`)*

- `visibility` (Enum: Visible, Hidden, Debug): Determines whether the status appears in UI panels.
  - *Visible*: Shown in target/party frames.
  - *Hidden*: Not shown in UI but still active in simulation.
  - *Debug*: Only visible in debug overlays.

- `vfx_reference` (Resource): Visual effect, overlay, or decal applied to the unit or environment while the status is active.
- `sfx_reference` (AudioStream): Sound effect played on application, tick, or removal.

- `features` (Array[Enum: Periodic, Shield, Breaks]): Array that controls which optional feature modules are active for this status. Adding a feature to this array reveals the corresponding fields in the Inspector.

### Periodic Feature

*(Shows if `features` includes `Periodic`)*

- `periodic_interval` (Float): Time in seconds between each periodic tick.
  - Duration refresh does not restart the tick timer. DoT groups retain their own source, stack count, expiration, and tick schedule.
- `periodic_action` (Enum: Damage, Heal, Resource Drain, Resource Gain, Apply Status): What happens each tick.
  - *Resource Drain* and *Resource Gain* ticks do not use mitigation or crit by default. They are utility effects, not damage or healing.
- `periodic_amount` (Float): Base amount used by the periodic action. *(Shows if action == Damage, Heal, Resource Drain, or Resource Gain)*
- `periodic_scaling` (Enum/Resource): Optional source used for scaling the periodic amount, such as caster stats, weapon damage, or a fixed ability value. *(Shows if action == Damage or Heal)*
  - DoTs and HoTs use dynamic source scaling by default: evaluate their source's current applicable stats and scaling modifiers each tick. Existing effects gain/lose the effects of buffs and debuffs as those effects begin/end. Reapplication does not snapshot boosted stats. HoT stacking/refresh ownership and unspecified scaling policies for other periodic effects remain open; see [Status Stacking & Control](Status-Stacking-&-Control.md).
  - Source downing does not clear DoTs or HoTs already applied to other targets. They continue their normal ticks and durations, generating no new threat for a downed source; normal threat resumes on subsequent ticks after resurrection. Target-downing cleanup and aura-provider behavior remain separate decisions. See [Status Stacking & Control](Status-Stacking-&-Control.md).

  **Periodic scaling sources:**
  - Physical DoTs, such as Bleed, usually scale from weapon damage or STR/DEX.
  - DoTs from magic schools use their school's 70/30 damage-scaling split; Burn uses Fire Magic's 70 INT / 30 WIS. Explicit stat-replacement effects require separate authoring.
  - Healing-over-Time effects usually scale from WIS.
  - See [Core Stats & Progression](Core-Stats-&-Progression.md) and [Derived Stats](Derived-Stats.md).

- `periodic_mitigation_class` (Enum: Physical, Elemental, None): How the tick is mitigated. *(Shows if action == Damage)*
  - *Physical*: Uses Armor mitigation by default.
  - *Elemental*: Uses Magic Resistance mitigation by default.
  - *None*: No percentage mitigation. Used for special true damage or non-combat effects.

- `periodic_element` (StringName): Which elemental type the tick deals. *(Shows if `periodic_mitigation_class == Elemental`)*
  Valid values: `fire`, `frost`, `lightning`, `holy`, `nature`, `dark`.

- `periodic_damage_tags` (Array[StringName]): Optional tags used for affix matching, vulnerabilities, and filtering. Examples: `bleed`, `poison`, `physical`, `magical`, `curse`. This does not replace mitigation class; it adds detail. Damage classification uses canonical `physical` / `magical`; normalize legacy `magic` in that role. Status/dispel categories and player-facing wording remain separate roles under [Ability Tags & Authoring](Ability-Tags-&-Authoring.md).

- `ignores_armor` (Bool): If true, physical damage ticks skip the target's Armor mitigation. *(Shows if `periodic_mitigation_class == Physical`)*
  This is used for effects like Bleed, where the damage is internal and not stopped by plate armor.

- `ignores_magic_resistance` (Bool): If true, elemental damage ticks skip the target's Magic Resistance mitigation. *(Shows if `periodic_mitigation_class == Elemental`)*
  This should be rare and intentionally authored.

- `allow_crit` (Bool): If true, damage or healing ticks can critically strike or critically heal. Defaults to true for Damage and Heal actions. *(Shows if action == Damage or Heal)*
  Ticks use the source unit's Critical Strike Chance. Damage applies target Anti-Crit; healing allies ignores their Anti-Crit, while actual healing of non-allies applies it. Determine the outcome before one critical roll: every Light healing effect damages undead using Holy damage and the school's 70 WIS / 30 INT split. Friendly undead can receive critical damage from allied Light heals, with normal target Anti-Crit. See [Healing & Undead](Healing-&-Undead.md); [Derived Stats](Derived-Stats.md) owns the critical multiplier.

- `periodic_resource_type` (Enum: Stamina, Mana): Which resource is drained or gained. *(Shows if action == Resource Drain or Resource Gain)*
- `periodic_apply_status` (StatusEffect Resource): Reference to the StatusEffect Resource applied each tick. *(Shows if action == Apply Status)*

### Shield Feature

*(Shows if `features` includes `Shield`)*

- `absorb_amount` (Float): Base amount of damage this shield can absorb before depleting.
- `absorb_categories` (Array[Enum/StringName]): Types or tags of damage this shield can absorb. Examples: `Physical`, `Elemental`, `fire`, `magic`, `dot`.
- `remove_on_deplete` (Bool): If true, the status is automatically removed when `absorb_amount` reaches zero.

### Breaks Feature

*(Shows if `features` includes `Breaks`)*

- `break_on_damage_taken` (Bool): Status is removed when the affected unit takes damage.
- `break_on_action_taken` (Bool): Status is removed when the affected unit takes any action, unless the status or action explicitly excludes certain actions.
- `break_on_cast` (Bool): Status is removed when the affected unit starts or completes a cast.
- `break_on_movement` (Bool): Status is removed when the affected unit moves.
- `break_on_health_threshold` (Bool): Status is removed when the affected unit's health crosses a threshold.
- `health_threshold_value` (Float): The health percentage that triggers removal. *(Shows if `break_on_health_threshold == true`)*
- `break_on_resource_threshold` (Bool): Status is removed when a resource crosses a threshold.
- `resource_threshold_value` (Float): The resource percentage that triggers removal. *(Shows if `break_on_resource_threshold == true`)*
- `resource_type` (Enum: Stamina, Mana): Which resource to monitor. *(Shows if `break_on_resource_threshold == true`)*
- `break_on_source_death` (Bool): Status is removed when the unit that applied it dies.
- `break_on_area_exit` (Bool): Status is removed when the affected unit leaves a defined area.

*Note:* There is intentionally no generic `break_on_attack_dealt` field in the current schema. Stealth is handled by the global `Stealthed` rules in [Combat Overview](Combat-Overview.md). If a future non-stealth effect needs a "consume on next attack" behavior, it should be added as a specific trigger then, not reintroduced as a broad stealth rule.

### Runtime Fields

*Note: These fields are not authored in the Inspector. They are populated by the combat engine at runtime.*

- `source_unit`: Unit that applied the status.
- `source_ability`: Ability, item, trap, or effect that applied the status.
- `source_timestamp`: Time of application, used for sorting and resolution order.

## Behavior Rules

Behavior overrides use registered behavior handlers rather than raw function references (Callables). The full behavior type list will grow as active abilities, enemy behaviors, and Tactical Directives are designed.

Current examples: `None`, `Flee`, `Attack Source`, `Stun`, `Silence`, `Charm`, `Resume Directives`.

[Status Stacking & Control](Status-Stacking-&-Control.md) owns Stun replacement, Fear source changes, autonomous Charm behavior, and authored control overrides. By default, an overridden effect's behavior is suppressed while its duration continues in simulation time. It resumes after the override only if still active and no longer overridden; otherwise it expires normally. Exceptions require explicit authoring. Stun's exact relationship to Frozen and the full override matrix remain open; the handler list is not an implicit priority order.

Authored status data should avoid opaque Callables. Use structured data fields, registered behavior types, documented behavior components, and explicit conditions/actions. Advanced modding may eventually support custom behavior scripts, but those scripts should implement a known interface rather than relying on arbitrary hidden function pointers.

## Enemy Statuses

- Enemies receive player-applied statuses per [Status Effects Schema](Status-Effects-Schema.md) (Burn, Bleed, Slow, Stun, Marked, etc.).
- Immunities are authored per enemy or rank. Failed applications show floating text.
- Enemy-applied statuses on players use the same schema and are dispellable per their authored rules.

## Related Pages

[Status Catalog](Status-Catalog.md), [Status Stacking & Control](Status-Stacking-&-Control.md), [Combat Resolution](Combat-Resolution.md), [Stealth](Stealth.md)
