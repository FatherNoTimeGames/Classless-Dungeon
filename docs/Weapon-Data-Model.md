[Home](Home.md) > [Weapon Data Model](Weapon-Data-Model.md)

# Weapon Data Model

This page defines the authored properties of every weapon item. Weapons are the primary source of auto-attack damage and the vehicle for physical and magical damage type expression. All values below are **provisional starting points** for prototype tuning and live in `TuningConfig` per [Derived Stats](Derived-Stats.md).

## Authored Properties (Per Item)

Every weapon item carries the following authored fields:

- **Weapon Type:** Determines which Weapon Skill levels on use (e.g., Sword, Dagger, Bow, Club, Staff). See [Skill List](Skill-List.md).
- **Use Case:** 1H or 2H. The full loadout determines the [support skill](Skill-List.md#support-skills).
- **Base Damage Range:** The raw damage window before stat scaling (e.g., 10–15). Authored per item. Starting points below.
- **Damage Type Split:** The percentage breakdown of physical and/or magical damage types (e.g., 70% Slash / 30% Pierce, or 70% Blunt / 30% Magic). Resolved via Split Calculation (see [Combat Resolution](Combat-Resolution.md)). A weapon may deal magical damage on auto-attack, but auto-attacks never apply status effects.
- **Stat Scaling Profile:** A 70/30 split determining which stats drive damage. Defaults to the weapon type's canonical split from [Skill List](Skill-List.md), but individual items may deviate. Every weapon always uses a 70/30 stat scaling profile; only which stats occupy the 70 and 30 slots may vary.
- **Auto-Attack Speed:** Seconds per swing on the independent auto-attack timer. Does not interact with the GCD. Authored per item; defaults below.

**Normal family-set exclusion:** Weapons carry no armor Set Family Tag and do not contribute to normal armor-family bonuses. Their current identity comes from the base shell + blocks. Possible hand-authored special weapon pairs are a later bespoke-content consideration; no membership or bonus rules are designed yet (see [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md) → Set Bonuses via Base Families).

## Damage Type and Scaling Defaults

A weapon skill's split is the default guide for how most weapons of that type scale. Item deviations are allowed, but they should be rare. If every sword, club, or staff wildly changes its scaling, the weapon type stops feeling like a coherent archetype and the growth formula becomes harder to read.

The weapon skill's split directly determines its growth contribution; the equipped item's authored profile determines actual weapon damage. Magic spells instead use their school skill's split directly for damage and growth. A weapon's differing profile does not change that school split. See [Skill List](Skill-List.md).

Damage type split is separate from stat scaling split. For example, a Club may scale STR/WIS while dealing Blunt/Magic damage.

### Provisional Default Profiles

| Weapon | Default Stat Scaling | Default Damage Type Split | Notes |
|---|---|---|---|
| Sword | 70 STR / 30 DEX | 70% Slash / 30% Pierce | Standard versatile martial weapon. Specific items may vary. |
| Axe | 70 STR / 30 VIT | 70% Slash / 30% Blunt | Heavy martial weapon. |
| Club | 70 STR / 30 WIS | 70% Blunt / 30% Magic | Shamanic bruiser identity. Mundane non-magical clubs may be authored as 100% Blunt, but the common club archetype should usually carry some magic. |
| Dagger | 70 DEX / 30 AGI | 100% Pierce or weighted Pierce/Slash | Fast precision weapon. Exact default split to be tuned per item family. |
| Polearm/Spear | 70 DEX / 30 STR | 70% Pierce / 30% Slash | Reach weapon. |
| Whip | 70 DEX / 30 LCK | 100% Slash or Slash/Pierce | Mid-range physical weapon. LCK scaling does not make it magical. |
| Unarmed/Fists | 70 STR / 30 AGI | 100% Blunt | Baseline physical combat. |
| Staff | 70 WIS / 30 INT | 100% Magic | Melee-delivered magical weapon. Monk-style physical effects come from abilities, not the default staff damage split. Rare staffs may deviate to profiles such as AGI/WIS or DEX/WIS. |
| Bow | 70 DEX / 30 STR | 100% Pierce | Sustained ranged physical weapon. |
| Crossbow | 70 DEX / 30 AGI | 100% Pierce | Burst ranged physical weapon. |
| Throwing | 70 DEX / 30 LCK | Pierce/Blunt or authored physical split | Ranged physical weapon. LCK scaling does not make it magical. |
| Wand | 70 INT / 30 WIS | 100% Magic | 1H [magical sidearm](Skill-XP.md#casting-with-a-focus) with its own ranged attacks. |

### Caster equipment variants

**Confirmed direction.** Offer magical variants across most weapon families and prioritize off-hand gear normally used by physical builds, especially shields. Hybrid characters should be able to retain their preferred fighting style while investing in magic. Keep the standard profile recognizable and give alternate profiles distinct item names. Existing proficiency and school growth rules still apply.

**Confirmed direction.** Magical variants retain their conventional combat functions and support hybrids through scaling and bonuses. [Off-hand practice](Skill-XP.md#off-hand-practice) requires no special casting property. Tradeoffs for magical benefits remain open. Exact coverage, availability and prototype scope remain open. See [casting and weapon practice](Skill-XP.md#combined-casting-and-weapon-practice).

- **Confirmed.** INT-oriented Staves give offensive casters a two-handed option. This changes the item’s attack profile while preserving the Staff skill’s 70 WIS / 30 INT growth. Exact item values and availability are open. **Deferred.** Revisit DEX/WIS and other monk-style Staff profiles in a later design pass.

- **Confirmed.** A WIS-oriented Wand provides a one-handed ranged option for support builds. It uses the existing Wand skill. A 70 WIS / 30 INT weapon damage profile is provisional. [Wand skill growth](Skill-List.md) remains 70 INT / 30 WIS under the existing growth rule. Spell scaling remains school-specific.
- **Confirmed.** A Scepter is a melee mace variant. Maces use the current Club skill. The Scepter’s exact scaling and damage split remain open.
- **Design direction.** Reserve new ranged weapon skills for distinct ways to play. A different primary attribute alone fits an item variant. See [off-hand equipment](Gear-Slots-&-Silhouette.md) for Tomes.

### Deviation Rules

- **Common items** should usually follow the weapon type's default stat scaling and damage type split.
- **Notable or relic-tier items** may deviate more boldly.
- **Scaling deviations** should be rare enough that a player can still understand what the weapon type means.
- **Damage type deviations** can be more expressive than scaling deviations, because they create tactical resistance/vulnerability interactions without directly changing the growth archetype.
- **LCK-scaling weapons** do not automatically deal magical damage. They deal their authored physical or magical damage type.
- **Staff auto-attacks** may be melee in delivery while being magical in damage type. Delivery range and damage classification are separate concepts.

## Damage Formula (Auto-Attack)

```text
auto_attack_damage = base_damage × (0.7 × primary_stat/10 + 0.3 × secondary_stat/10)
```

- `base_damage` is the midpoint of the item's authored range.
- `primary_stat` and `secondary_stat` are the item's Effective stat values (Inherent + gear + buffs), per the Inherent vs. Effective split.
- The 0.7 / 0.3 weights are fixed. Only which stats they point to varies per item.
- Abilities multiply or modify this result (e.g., Strong Strike applies a 1.2× multiplier to the next auto-attack).

**Normalization note:** Auto-attack speeds are tuned so that DPS (damage per second) is roughly comparable across weapon types at the auto-attack layer. Weapon identity lives in rhythm, proc frequency, crit opportunity, damage type, and ability synergy — not in raw auto-attack DPS gaps.

**XP normalization baseline:** A qualifying auto-attack awards `target_auto_attack_xp_per_second × effective_attack_interval_seconds`, then distributes that budget through [Skills & Proficiencies](Skills-&-Proficiencies.md) Hand Share XP. Use the effective interval after speed modifiers so the theoretical total rate is neutral to haste. This avoids a different XP-cost curve for every weapon skill. The numerical target rate and dual-wield XP-event boundary remain tuning/design work. Activated abilities use their separate common-award/bounded-cooldown structure.

## Default Auto-Attack Speeds (Provisional)

| Weapon | Speed (s/swing) | Feel |
|---|---|---|
| Dagger | 0.8 | Rapid pokes |
| Unarmed | 0.9 | Flurry of fists |
| Wand | 1.0 | Quick zap |
| Whip | 1.2 | Fast lash, mid-range |
| Throwing | 1.2 | Quick toss |
| Sword | 1.4 | Steady rhythm |
| Bow | 1.5 | Draw-and-release |
| Club | 1.6 | Heavy, deliberate |
| Axe | 1.6 | Heavy, deliberate |
| Polearm/Spear | 1.6 | Measured thrust |
| Staff | 1.8 | Wide, sweeping |
| Crossbow | 2.0 | Mechanical wind-up |
| Greatsword (2H) | 2.4 | Slow, devastating |

Individual items may deviate (e.g., a "Swift Rapier" at 0.7s, a "Colossal Maul" at 2.8s).

## Default Base Damage Ranges (Provisional)

| Weapon | Base Range | Notes |
|---|---|---|
| Dagger | 6–10 | Fast, low per-hit |
| Unarmed | 5–9 | Baseline filler |
| Whip | 8–13 | Mid-range; ~25% damage penalty applied separately |
| Throwing | 8–13 | ~25% damage penalty applied separately |
| Sword | 10–15 | Versatile middle ground |
| Bow | 12–18 | Sustained ranged |
| Club | 12–18 | Heavy blunt/magic melee |
| Axe | 13–19 | Heavy slash/blunt |
| Polearm/Spear | 12–18 | Reach |
| Staff | 10–16 | 100% Magic default; spells do the real damage; monk-style physical effects come from abilities |
| Crossbow | 18–26 | Burst ranged; slow |
| Greatsword (2H) | 18–26 | Slow, big per-hit; Two-Handed adds 10–15% on top |
| Wand | 6–10 | Caster filler; 100% Magic; intentionally low DPS compared to spells |

## Auto-Attack Simulation Rules

Every unit has a default **Auto-Attack** using their equipped weapon, or the Unarmed/Fists skill if unarmed.

- **Universal Toggleable Ability:** Auto-Attack is a universal ability. It can be assigned to the hotbar like any other ability.
- **Toggle Behavior:** Right-clicking an enemy with mouse, or using the controller engage input, toggles Auto-Attack on against that target. Disengaging, losing range, or gaining Stealthed toggles Auto-Attack off.
- **Cost:** 0 Stamina, 0 Mana.
- **GCD:** Auto-attacks do **not** trigger or respect the GCD. They run on the weapon's independent auto-attack timer.
- **Damage:** 100% of the equipped weapon's base damage range, scaled by that weapon's authored 70/30 stat profile. Formula: `base_damage × (0.7 × primary_stat/10 + 0.3 × secondary_stat/10)`. (Provisional; see [Weapon Data Model](Weapon-Data-Model.md).)
- **Status Effects:** Auto-attacks deal the weapon's authored damage type(s) but do **not** apply status effects. Status effects come exclusively from abilities, consumables, and explicit effects. A weapon may deal Fire damage on auto-attack without applying Burn; Burn comes from a Fire Magic ability.
- **Movement:** Movement does **not** cancel or pause the auto-attack timer while Auto-Attack is enabled.
- **Skill XP:** A qualifying auto-attack awards an interval-normalized per-action XP budget distributed by equipped hands, including Unarmed/Fists. An executed attack that misses through hit/evasion resolution still earns XP; a failed, cancelled, or ineffective action does not. See [Skill XP](Skill-XP.md) for eligibility and hand-share allocation. The old encounter-wide contribution threshold no longer gates these awards.
- **Stealth Interaction:** Any Auto-Attack that deals damage breaks Stealthed. Gaining Stealthed disables Auto-Attack. Auto-Attack remains disabled while the unit is Stealthed. Removing Stealthed does not automatically re-enable Auto-Attack.

## Auto-Attack Rules

- Auto-Attack is a universal toggleable ability. It can be assigned to the hotbar.
- Right-clicking an enemy with mouse, or using the controller engage input, toggles Auto-Attack on against that target.
- Auto-attacks fire on the weapon's independent timer. They do **not** trigger or respect the GCD.
- Movement does **not** cancel or pause the auto-attack timer while Auto-Attack is enabled.
- Auto-attacks **break** Stealthed targeting state when they deal damage.
- Gaining Stealthed disables Auto-Attack. Auto-Attack remains disabled while Stealthed. Removing Stealthed does not automatically re-enable Auto-Attack.
- Auto-attacks deal the weapon's authored damage type(s) but do **not** apply status effects. Status effects come exclusively from abilities, consumables, and explicit effects.
- Auto-attacks cost 0 Stamina and 0 Mana.
- Qualifying auto-attacks award interval-normalized XP per action, distributed by equipped hands, including Unarmed/Fists. Executed attacks that miss through hit/evasion resolution still earn XP; failed or cancelled actions do not. See [Skills & Proficiencies](Skills-&-Proficiencies.md). No encounter-wide contribution threshold applies.

## Two-Handed Interaction

The Two-Handed Support Skill grants a **10–15% damage bonus** on top of the weapon's normalized base damage. This is a modest per-swing increase; the greatsword's primary identity is its slow auto-attack speed and big base damage range, not a large multiplier. The 2H bonus stacks with ability multipliers (e.g., Strong Strike's 1.2×).

## Spell Damage Scaling (Boundary Note)

Spells do not use a weapon item for damage scaling. Their damage uses the caster's Effective stats through the magic school's canonical 70/30 split, which also determines that school's `accumulated_skill_bonus` growth contributions. Ability data supplies magnitude and coefficients; explicit stat-replacement effects require separate authoring. This supersedes the older per-spell-profile/growth-only wording. See [Skill List](Skill-List.md) and [Healing & Undead](Healing-&-Undead.md).

Staff and Wand auto-attacks are special cases: they use the weapon damage model, but their default damage type is 100% magical. This does not make them spells. They are still weapon auto-attacks, subject to auto-attack rules, and they still do not apply status effects.
