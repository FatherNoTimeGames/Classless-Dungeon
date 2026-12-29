[Home](Home.md) > [Combat Resolution](Combat-Resolution.md)

# Combat Resolution

> **Review note:** Guaranteed-hit/Unavoidable meanings, ordinary-cap overrides, and the leashing immunity exception are defined below. Early cap-ability placement and stacking beyond the named exceptions still require review. See [Open Questions](Open-Questions.md).

This page owns damage classification, hit resolution, avoidance, damage calculation, and periodic-effect resolution. Numeric tuning remains provisional.

## Damage Classification Tags

Every damage-dealing ability, spell, auto-attack, and periodic damage effect has an innate damage classification used by the engine for broad effects, conversion effects, mitigation routing, and combat log clarity.

The two damage classifications are:

- **Physical**
  - Includes Slash, Pierce, and Blunt damage.
  - Includes physical DoTs such as Bleed unless authored otherwise.
  - Normally mitigated by Armor.
- **Magical**
  - Includes Fire, Frost, Lightning, Holy, Nature, Dark, and generic magic damage.
  - Includes magical DoTs such as Burn unless authored otherwise.
  - Normally mitigated by Magic Resistance.

Rules:

- **Engine-facing, not tooltip-facing.** The engine may use `physical` and `magical` tags, but player-facing tooltips should say “physical damage” or “magic damage,” not raw tag names.
- **Mixed damage is allowed.** An ability or weapon may deal both physical and magical damage through Split Calculation or authored hybrid damage pockets. In that case, each damage pocket carries its own classification. A mixed-damage source may therefore satisfy both physical and magical effects for the relevant portion of its damage.
- **Conversion effects change classification.** An effect such as “All physical damage you deal converts to magic damage” changes the affected damage pocket’s classification from physical to magical for mitigation, tagging, and broad matching.
- **Default conversion behavior:** converted damage is mitigated as magic damage. Specific elemental resistances do not apply unless the converted damage also has an authored element. Generic magic damage is mitigated by blanket Magic Resistance only.
- **Mitigation exceptions are re-evaluated after conversion.** For example, Bleed normally ignores Armor because it is a physical DoT. If Bleed is converted to magic damage, it no longer uses the Armor exception unless the converting effect explicitly preserves it or the status is separately authored to ignore Magic Resistance. This is a tuning-sensitive interaction and should be tested before broad conversion effects are finalized.
- **Heals, buffs, debuffs, utility, threat, and resource effects are not damage classifications** unless they deal damage. A heal may be magical in flavor, but it does not count as “magic damage” unless an ability explicitly deals damage.
- **All Light healing against undead:** The `undead` trait makes every Light Magic healing ability deal Holy damage, including on allied undead. Use the school's 70 WIS / 30 INT damage-scaling split, then resolve one damage critical roll, target Anti-Crit, Holy/Magic Resistance mitigation, and damage threat. Friendly undead can receive critical damage from allied Light heals. [Healing & Undead](Healing-&-Undead.md) owns this conditional outcome and the remaining targeting/authoring questions.
- **V1 authoring requirement:** every damaging V1 ability should be tagged with its innate classification, either `physical`, `magical`, or both if it has mixed damage pockets.

Examples:

- *Severing Arc* deals Slash/Pierce damage and applies Bleed. Its damage classification is physical.
- *Fireball* deals Fire damage and applies Burn. Its damage classification is magical.
- *Radiant Rebuke* deals Holy damage. Its damage classification is magical.
- A staff auto-attack may deal Blunt/Magic damage. Its physical pocket is physical, and its magic pocket is magical.
- “All physical damage you deal converts to magic damage” would convert the physical portion of a staff auto-attack, but would not retroactively change already-magical damage pockets unless the effect explicitly says all damage converts.

## Damage Types & Split Calculation

Damage and mitigation are split into **Physical** and **Elemental** categories.

- **Physical Types:** Slash, Pierce, Blunt.
- **Elemental Types:** Fire, Frost, Lightning, Holy, Nature, Dark.
- **No Damage-Type Immunities During Combat:** Enemies of every rank may have high Resistances or Vulnerabilities, but do not have 100% immunity to a damage type while fighting. CC/status immunity and thresholds remain allowed. **Explicit reset exception:** When an enemy is pulled beyond its allowed pursuit area, leashing makes it temporarily Untargetable and immune to damage while it clears threat, heals, and returns to spawn. This is disengagement/reset protection, not combat damage-type immunity; see [Threat & Targeting](Threat-&-Targeting.md).
- **Hybrid Weapons & Split Calculation:** Many weapons deal hybrid damage (e.g., a Sword might deal 70% Slash / 30% Pierce). To prevent hybrid weapons from trivializing the damage type system, the combat engine uses **Split Calculation**. The base damage is divided into separate "pockets" based on the weapon's percentages, and enemy resistances/vulnerabilities are applied to each pocket individually. This makes hybrid weapons reliable "generalist" tools, while 100% pure-damage weapons (like a 100% Blunt Hammer) serve as specialized "boss-killers" against vulnerable enemies.
- **Mitigation:** Physical damage is mitigated by **Armor** (gained from gear and Heavy Armor proficiency). Elemental damage is mitigated by **Magic Resistance** (governed by the WIS stat).

## Accuracy and Mitigation

To ensure fairness and eliminate "gearing taxes", Accuracy and armor mitigation are decoupled from the core stat array.

- **Accuracy (Chance to Hit):** Based on **Skill Level** plus modifiers. A character with Level 30 *Sword* has 30 Accuracy; a character with Level 30 *Fire Magic* has 30 Accuracy when casting direct Fire spells. Apply the [Accuracy adjustment](Derived-Stats.md#accuracy-influence) against Dodge and eligible Parry rolls.
- **Status Application:** To eliminate "Double-RNG", statuses do not have a separate proc chance. If an ability explicitly states it applies a status "On Hit" (e.g., a Fireball applying Burn), the status is guaranteed to apply as long as the attack successfully bypasses the target's Dodge.

## Hit Resolution

Hit chance should be important, but it should not become the primary gate for all tactical utility. Accuracy is not a static value; it is a measure of a character's mastery with their equipped tools.

- **Accuracy (Attacker):** Derived directly from the attacker's active Skill Level (e.g., Level 15 *Sword* = 15 Accuracy when swinging a sword; Level 15 *Fire Magic* = 15 Accuracy when casting direct Fire spells). See [Skills & Proficiencies](Skills-&-Proficiencies.md).
- **Accuracy Modifiers:** Gear, statuses, or abilities may grant flat Accuracy bonuses that add to the Skill Level-derived value.
- **Avoidance (Defender):** The target's Dodge Chance, derived from **AGI** and **Light Armor proficiency**. Protects against both physical attacks and projectile magic. Area/ground effects use the existing no-Dodge baseline, explicitly recorded as `unavoidable` unless they have a stronger authored resolution policy. A projectile spread needs its per-projectile policy defined rather than inferred from its cone-shaped spread; see [Ability Tag Assignments](Ability-Tag-Assignments.md).
- **Resolution Formula:** Final Hit Chance = 100% + [Accuracy adjustment](Derived-Stats.md#accuracy-influence) − capped Defender Dodge Chance.
- **Ordinary clamping:** Attacks using the normal hit roll are clamped between **5% and 95%**. Explicit `guaranteed_hit` and `unavoidable` resolution policies bypass that roll and its clamp as described below. Ordinary attacks have no automatic guarantee.
- **No Double-RNG:** If an ability explicitly states it applies a status "On Hit", the status is guaranteed to apply as long as the initial hit roll succeeds. There is no secondary proc roll.
- **Magic vs Physical:** Ordinary projectile magic uses the same Accuracy-vs-Dodge roll, with Accuracy derived from the magic school skill. Area magic bypasses that roll under the no-Dodge baseline, but `unavoidable` alone does not bypass Parry or Block. Magic Resistance still applies. Additional bypasses must be explicit rather than inferred from being a spell or an area. See [Core Stats & Progression](Core-Stats-&-Progression.md) and [Ability Tags & Authoring](Ability-Tags-&-Authoring.md).

Example:

```text
Attacker Accuracy (Sword Skill Level 15 + 0 modifiers): 15
Target Dodge (AGI + Light Armor): 25%
Provisional Accuracy adjustment: 15 × 0.5 = 7.5 percentage points
Chance to pass the initial hit roll: 100% + 7.5% - 25% = 82.5%
```

## Defensive Rolls

When an incoming attack successfully bypasses a target's Dodge (Avoidance), it is evaluated against secondary mitigation layers in the following strict order: Parry, Block, and finally Armor/Resistance.

- **Dodge (Primary Avoidance):** Governed by **AGI** and **Light Armor proficiency**. If Dodge triggers, the attack is fully avoided. (See [Derived Stats](Derived-Stats.md) for exact formulas and caps).
- **Parry (Secondary Avoidance):** Use [Parry proficiency, DEX and attacker Accuracy](Derived-Stats.md#parry). Apply the Accuracy adjustment once when Parry is reached, including when `unavoidable` skips Dodge. The ordinary hit-roll clamp applies only to the hit roll.
  - *Normal cap:* 25%. Parry Mastery's authored +5-percentage-point cap increase raises it to 30% when applicable; it does not itself increase the calculated Parry Chance. Its early cap-component placement is under review. See [Derived Stats](Derived-Stats.md).
  - *Effect:* If Parry triggers, it **fully mitigates** the incoming damage. Parry itself grants no counter-attack or GCD reset by default. A character may unlock a passive ability (via [Abilities & Spells](Abilities-&-Spells.md)) that grants a free counter-attack upon a successful Parry. The counter-attack is a **free instant attack** that bypasses both the GCD and the auto-attack timer.
- **Block (Partial Mitigation):** Available with or without a shield. Use [Block proficiency, STR and equipment](Derived-Stats.md#block).
  - *Block Chance Cap:* Apply the [provisional chance soft cap](Derived-Stats.md#block).
  - *Block Mitigation:* STR determines the inherent amount. Shield benefits apply only while equipped.
  - *Permanent Soft Cap:* 60% Block Mitigation from permanent sources such as Shield skill, gear affixes, and passives.
  - *Absolute Hard Cap:* 75% Block Mitigation. Temporary long-cooldown abilities may exceed the 60% soft cap, but never the 75% hard cap.
  - *Effect:* If Block triggers, it mitigates incoming damage by the unit's current Block Mitigation value. Block does **not** prevent "On Hit" status application: the weapon still made contact, so On-Hit statuses apply at full strength and duration.
- **Attack resolution tags:** These internal tags select explicit defensive bypasses. Every affected ability's tooltip must state the actual bypasses in natural language; enemy attacks also communicate them through consistent authored telegraphs. No progression mechanic modifies telegraphs.
  - `guaranteed_hit`: bypasses the Accuracy/Dodge hit roll, Parry, and Block. Tooltip: **"Guaranteed hit. Cannot miss, be dodged, parried, or blocked."** Strong Strike applies this to the next auto-attack that actually executes.
  - `unavoidable` (formerly written `Unavoidable`): bypasses only the Accuracy/Dodge hit roll, including the ordinary 5–95% clamp. Parry and Block remain possible. Tooltip: **"Cannot miss or be dodged. Can still be parried or blocked."** The previous all-three bypass meaning is retired.
  - `unblockable` (formerly written `Unblockable`): bypasses Block only. Tooltip: **"Cannot be blocked."** It does not independently bypass the hit/Dodge or Parry checks.
  - A guarantee concerns attack resolution after valid execution. It does not bypass resource/range/target legality, force an auto-attack to occur, guarantee a critical strike, ignore Armor/Resistance/absorbs, or override status immunities/CC thresholds. Those require their own authored effects and wording.
  - Periodic ticks retain their separate no-attack-roll rule below; do not copy attack tags onto every tick or reinterpret a hit guarantee as guaranteed status success.
- **Armor (Physical Mitigation):** Applied after avoidance rolls. Governed by equipped Armor pieces and **Heavy Armor proficiency**.
  - *Full five-slot formula:* `(Total Armor Rating / 2) + (Heavy Armor Skill Level × 0.5 × Heavy coverage shares / 7)`. Cap: 75%. Mastery and XP use matching weights: Chest/Legs 2 each, Head/Hands/Boots 1 each. Apply the same coverage principle to Light Armor Dodge and each type's armor Anti-Crit term. Numerical coefficients remain provisional; partial-suit handling is deferred. See [Armor Data Model](Armor-Data-Model.md).
  - *Effect:* Reduces incoming Physical damage (Slash, Pierce, Blunt) by the calculated percentage.
- **Magic Resistance (Magical Mitigation):** Applied against magical damage, including elemental types (Fire, Frost, Lightning, Holy, Nature, Dark) and generic magic effects with no specific element.
  - *Blanket Mitigation:* **WIS** contributes `WIS × 1.5` percentage points, capped at 40% from WIS. Blanket bonuses such as Warding's +5 percentage points add to this same Magic Resistance pool. It protects against all elemental types and generic magic.
  - *Specific Mitigation:* Specific elemental resistances (e.g., +20% Fire Resist) are not derived from stats. They are granted exclusively by specific gear affixes, passives, or status effects.
  - *Total Resistance Caps:* Generic magic uses blanket Magic Resistance, capped at **75%**. Each element uses the sum of blanket Magic Resistance and its specific elemental resistance, capped at **75%**. Add the applicable contributions before applying the final cap and reducing damage once; Warding is an additive resistance bonus, not a separate damage multiplier.
- **Critical Strikes:** Critical strike chance is governed by the attacker's **LCK** and applies universally. A defender's **Anti-Crit** (granted by armor proficiency) reduces incoming critical strike chance before the damage calculation occurs.

## Damage Calculation Order

After ordinary hit resolution or an explicit hit-roll bypass, the engine resolves damage in this strict order. Skip Parry and/or Block only when the attack's authored resolution policy bypasses those checks:

1. **Raw Damage:** Base weapon or spell damage + stat scaling + ability multipliers. Hybrid damage types use Split Calculation here (see [Core Stats & Progression](Core-Stats-&-Progression.md)).
2. **Critical Strike Check:** Attacker's LCK-derived crit chance vs defender's Anti-Crit. On crit, damage is multiplied by the critical multiplier (2.0×).
3. **Parry Check:** If triggered, damage becomes 0 and the attack ends.
4. **Block Check:** If triggered, damage is reduced by the defender's current Block Mitigation value.
5. **Mitigation Check:** Remaining damage is reduced by Armor % (physical types) or Magic Resistance % (elemental and generic magic types, adding specific elemental resistance only for the matching element).
6. **Flat Effects (last):** Shields/absorbs (see [Status Effects Schema](Status-Effects-Schema.md)) and any future flat damage modifiers apply after all percentage steps, because flat effects are order-sensitive.
7. **Final Damage:** Applied to the target's health pool.

_Note on order:_ Steps 2–5 are purely multiplicative, so their sequence does not change the final number (multiplication is commutative). The documented order exists for combat-log readability and to define where flat effects (step 6) slot in.

## Periodic Effects (DoTs, HoTs, and Shields)

Periodic effects are status effects that repeat over time, such as Burn, Bleed, healing-over-time effects, resource drains, resource gains, and shields. They are not attacks.

**DoT ownership and stacks:** Each source owns its own stack group on the target. Reapplication adds stacks up to the cap and refreshes that group's duration without restarting its tick timer. DoTs normally share one baseline cap, with its number unselected. Stack-consuming abilities normally use matching stacks from any source and scale from the consumed count and the user's applicable stats, independently of the DoT's damage. See [Status Stacking & Control](Status-Stacking-&-Control.md) for full rules and remaining decisions.

- **No Hit Roll:** Periodic ticks do not roll to hit. They cannot be dodged, parried, or blocked. The original application already happened.
- **Dynamic DoT/HoT Scaling:** Each damage-over-time or healing-over-time tick uses its source's current applicable stats and scaling modifiers. Buffs/debuffs affect active effects while present; their scaling benefits are not preserved after expiration. HoT stacking/refresh ownership and unspecified scaling policies for other periodic effects remain open.
- **Damage Tick Mitigation:**
  - Physical damage ticks normally use the target's Armor mitigation.
  - If the status has `ignores_armor = true`, physical damage ticks skip Armor.
  - Elemental damage ticks normally use the target's Magic Resistance for that element.
  - If the status has `ignores_magic_resistance = true`, elemental damage ticks skip Magic Resistance.
  - After percentage mitigation, flat absorbs and shields apply last, following step 6 of the Damage Calculation Order.
- **Critical Strikes:** If the status has `allow_crit = true`, each damage or healing tick can crit. Use the source unit's Critical Strike Chance; damage ticks apply target Anti-Crit, allied healing ticks ignore it, and actual healing ticks on non-allies apply it. Converted Light restoration uses the damage branch, including on allied undead. Resolve one critical roll. The baseline critical multiplier is 2.0×; explicit critical-damage modifiers apply to their authored effect/target scope, such as Ignite's 2.5× against Burning targets. Damage-only modifiers do not automatically modify critical healing. See [Derived Stats](Derived-Stats.md) and [Healing & Undead](Healing-&-Undead.md).
- **Threat:** Damage ticks generate threat normally: 1 damage = 1 threat. Healing ticks generate healing threat only for effective healing. Overhealing generates no threat.
- **Resource Ticks:** Resource drain and resource gain ticks do not use mitigation or crit by default. They are utility effects, not damage or healing. If a future effect needs to crit or mitigate, it must be explicitly authored as an exception.
- **Status Application Ticks:** If a periodic tick applies another status, that application is guaranteed subject to immunities and thresholds. There is no secondary proc roll.
- **Shields/Absorbs:** Shield statuses reduce incoming damage after percentage mitigation. They deplete according to their authored absorb amount and categories.

## Vulnerabilities & Resistances

- Enemies use the same Physical/Magical split as players ([Core Stats & Progression](Core-Stats-&-Progression.md)): Slash/Pierce/Blunt vs. Armor; Fire/Frost/Lightning/Holy/Nature/Dark and generic magic vs. Magic Resistance.
- **No combat damage-type immunities, regardless of rank.** Enemies may resist heavily or be vulnerable; CC and statuses may be fully immune. Temporary leashing/reset protection is a separate explicit exception, not an elemental resistance or a combat-phase mechanic. See [Threat & Targeting](Threat-&-Targeting.md) for its trigger and return-to-spawn behavior.
- **The boss-killer fantasy:** Archetype mitigation biases make pure-damage weapons meaningful. A Brute with high Armor and low MR is punished by magic; a Caster with high MR and high Dodge is punished by accurate physical bursts.
- Vulnerabilities and specific resistances are authored overrides on generated values, disclosed through [Cartography](Cartography.md)/[Hub Intel](Hub-Intel.md) progression and the [Encyclopedia](Encyclopedia.md). Live combat resolution feedback remains readable under [Combat Feedback](Combat-Feedback.md).
