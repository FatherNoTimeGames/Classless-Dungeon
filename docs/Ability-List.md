[Home](Home.md) > [Ability List](Ability-List.md)

# Ability List

This page catalogs the executable Abilities and Spells available to characters. Skill thresholds reveal abilities for purchase with the character's general-use Ability Points, except for granted starting abilities. Choice A/B entries describe learning order, not permanent exclusion; both remain learnable. [Abilities & Spells](Abilities-&-Spells.md) owns the acquisition rules.

[Ability Tag Assignments](Ability-Tag-Assignments.md) maps existing abilities to role-separated metadata and records remaining authoring/review work. [Ability Tags & Authoring](Ability-Tags-&-Authoring.md) owns the vocabulary. A discovery skill does not automatically set equipment requirements or XP routing. "Guaranteed hit" bypasses hit/Dodge, Parry, and Block; the narrower `unavoidable` policy bypasses only hit/Dodge and requires explicit tooltip wording.

**Staged V1 review.** The [opening subset](First-Playable-Fixture.md#actions-and-initial-presets) is approved for testing. Review the remaining abilities by batch before implementing each batch. Review missing behavior/values, timing, tags, XP boundaries, and provisional placements using the queue in [Ability Tag Assignments](Ability-Tag-Assignments.md). [Prototypes](Prototypes.md) records the checkpoint; prototype test access and final-game progression remain distinct.

## Universal Abilities

### Auto-Attack

- **Type:** Universal toggleable ability.
- **Cost:** 0 Stamina, 0 Mana.
- **GCD:** Does not trigger the GCD.
- **Behavior:** Auto-Attack fires on the equipped weapon's independent auto-attack timer. It can be assigned to the hotbar. Right-clicking an enemy with mouse, or using the controller engage input, toggles Auto-Attack on against that target.
- **Stealth:** Gaining Stealthed disables Auto-Attack. Auto-Attack remains disabled while Stealthed. Any Auto-Attack that deals damage breaks Stealthed.
- **Damage:** Uses the equipped weapon's authored base damage, damage type split, and 70/30 stat scaling profile. See [Weapon Data Model](Weapon-Data-Model.md).
- **Status Effects:** Auto-attacks do not apply status effects.
- **Skill XP:** Qualifying auto-attacks award interval-normalized XP per action, distributed by equipped hands. An executed attack that misses through hit/evasion resolution still earns XP. Failed, cancelled, or ineffective actions do not. See [Skills & Proficiencies](Skills-&-Proficiencies.md). No encounter-wide contribution threshold applies.

### Strong Strike

- **Type:** Universal weapon baseline.
- **Cost:** Reserve 10 Stamina when readied; spend it when the modified auto-attack executes. Explicit cancellation releases it; Stun pauses the pending modifier without releasing it.
- **GCD / Cooldown:** Triggers the standard GCD when readied. Strong Strike has no personal cooldown beyond the GCD. Modifier abilities with an authored personal cooldown start it on consumption, not on readiness; no second GCD is triggered by the attack.
- **Behavior:** Modifies the unit's next auto-attack to guarantee a hit and deal 1.2× damage. Uses `guaranteed_hit`: bypasses the hit/Dodge roll, Parry, and Block; normal damage mitigation still applies. **Confirmed:** Wands and other magical weapons are eligible. A Wand shot consumes the same Stamina reservation and retains its own damage profile and normal hand-share practice. Spell casts do not consume the modifier.
- **Tooltip:** "Your next auto-attack deals 1.2× damage and is guaranteed to hit. It cannot miss, be dodged, parried, or blocked."
- **Auto-Attack Interaction:** Strong Strike does not force an attack if Auto-Attack is disabled. It occupies the character's single pending-modifier slot until the next eligible auto-attack executes or it is explicitly cancelled. It cannot stack with another attack modifier or join a FIFO of future modifiers.
- **Skill XP:** When consumed by an executed attack, grant the common GCD-only ability award through normal Hand Share XP, alongside that auto-attack's normal interval-normalized award. Each budget is credited once; readied, unused, or cancelled modifiers earn nothing. The former weapon-only exception is removed. See [Skill XP](Skill-XP.md).
- **Status:** The V1 specification uses the single pending attack-modifier state rather than a Buffs List status; this is planned behavior, not an implementation-status claim.

## V1 Prototype Abilities

These are prototype test placements. Bulwark Slam, Bellow and Tumble remain available for testing. In [full-game progression](Abilities-&-Spells.md#discovery--default-spells) they are purchase candidates with thresholds to be assigned. Sword and Bow reference the same Strong Strike. See [full character skill progression](Abilities-&-Spells.md#threshold-choice-structure) for the purchase count. Perception’s starter is still open.

The following abilities are specified for the V1 Prototype to test the core combat math, resource systems, threat mechanics, periodic effects, stealth, and auto-attack behavior. Resource costs are calibrated against the Level 1 baseline pools (100 Stamina; ~80 Mana).

- **Damage Cantrips (5% of L1 Mana / ~4 Mana):** Highly spammable fillers that can be cast almost every GCD without draining the mana pool.
- **Healing Cantrips (~15-20% of L1 Mana / ~12-15 Mana):** Slightly less spammable to prevent heal-spamming and manage healing threat.
- **Heavy Hitters (30-40% of L1 Pool / 25-35 Stamina/Mana):** Cooldown-style abilities used 2 or 3 times per fight.
- **Damage Classification:** Every damaging V1 ability should carry an innate `physical` or `magical` classification tag, or both if it has mixed damage pockets. Auto-attacks inherit their classification from the equipped weapon's authored damage pockets. Periodic damage effects inherit their classification from the status definition in [Status Effects Schema](Status-Effects-Schema.md).
- **Cap-component review:** The current Level 2 placements of Parry Mastery and Evasion Mastery's cap increases require review. Cap-only increases belong later; an earlier combined stat/cap benefit must actually raise the affected stat. Existing counter-attack and movement effects are retained pending that review. No replacement threshold or direct chance-bonus value is authored yet.

### 1. Sword (Weapon)

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| Level 1 - Strong Strike (Universal) | (10 Stamina) Modifies next auto-attack. Guaranteed hit: cannot miss, be dodged, parried, or blocked. Deals 1.2x damage; normal damage mitigation applies. |
| Level 2 Choice A - Severing Arc (Active) | (25 Stamina) AoE cone in front. Deals Slash/Pierce split damage and applies `debuff_bleed` (Physical DoT; ignores Armor). Direct cone attack cannot miss or be dodged; it can still be parried or blocked. |
| Level 2 Choice B - Parry Mastery (Passive) | Raises the normal Parry Chance cap by 5 percentage points (25% → 30%) and grants a free instant counter-attack on successful Parry (bypasses GCD and auto-attack timer). Does not directly increase Parry Chance. Early cap-component placement is under review; no new threshold or chance bonus is selected. |

### 2. Bow (Weapon)

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| Level 1 - Strong Strike (Universal) | (10 Stamina) Modifies next auto-attack. Guaranteed hit: cannot miss, be dodged, parried, or blocked. Deals 1.2x damage; normal damage mitigation applies. |
| Level 2 Choice A - Piercing Volley (Active) | (25 Stamina) Fires 3 arrows in a cone. Each arrow deals Pierce damage. |
| Level 2 Choice B - Hawk Eye (Passive) | Increases Accuracy and Critical Strike Chance with Bows by 10%. |

### 3. Unassigned ability candidates

**Open.** The former [1-Handed proficiency](Skill-List.md#support-skills) has been retired. Preserve these concepts for review. Their discovery skills, purchase tiers and inclusion in V1 are undecided.

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| Candidate - Skirmisher's Cut (Active) | (8 Stamina) Low-cost attack. Triggers a reduced Global Cooldown (0.8s). |
| Candidate - Riposte (Active) | (20 Stamina) Enters a defensive stance for 1.5s. If hit, fully mitigates damage and triggers an automatic counter-attack. |
| Candidate - Fluid Motion (Passive) | Reduces the Stamina cost of all one-handed martial abilities by 15%. |

### 4. Shield (Support)

The first pair offers active threat recovery or passive defense. [Taunt discovery and use](Threat-&-Targeting.md#early-threat-access) are confirmed. Both purchases are part of the opening fixture once Shield reaches level 2.

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| V1 test access - Bulwark Slam (Active) | (20 Stamina) Blunt damage. Interrupts enemy casts and generates high Threat. |
| Level 2 Choice A - Taunt (Active) | (10 Stamina, 8 s cooldown; provisional) Instant, single-target, normal GCD. Recover attention immediately and set threat to highest +1. Configurable forced-target debuff duration defaults to 0 s. See [basic Taunt](Threat-&-Targeting.md#early-threat-access) for the complete behavior and test range. |
| Level 2 Choice B - Reinforced Bulwark (Passive) | Increases Block Mitigation by +10%. This counts toward the 60% permanent soft cap and 75% absolute hard cap. |

**Later Shield unlock — Shield Charge.** (30 Stamina) Dashes forward, dealing Blunt damage and applying `debuff_stun` (CC Threshold check) to the first enemy hit. Exact tier and paired option remain open. Retain as a candidate for V1 Stun testing.

### 5. Heavy Armor (Armor)

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| V1 test access - Bellow (Active) | (20 Stamina) AoE Threat generation. Applies `debuff_slow` to all enemies. |
| Level 2 Choice A - Fortify (Active) | (30 Stamina) Grants `buff_fortify`, increasing Armor Rating by +40 for 5 seconds. |
| Level 2 Choice B - Unbreakable (Passive) | Grants immunity to Knockback and reduces Stun duration by 50%. |

### 6. Light Armor (Armor)

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| V1 test access - Tumble (Active) | (15 Stamina) Rolls forward a set distance, passing through enemies. Spammable mobility tool. |
| Level 2 Choice A - Feint (Active) | (25 Stamina) Grants `buff_stealthed`. This disables Auto-Attack and hides the unit until Stealth breaks according to the global rules in [Combat Overview](Combat-Overview.md). *(V1 placeholder; likely to be redesigned in the full ability pass).* |
| Level 2 Choice B - Evasion Mastery (Passive) | Raises the normal Dodge Chance cap by 5 percentage points (75% → 80%) and grants +5% Movement Speed. Does not directly increase Dodge Chance. Early cap-component placement is under review; no new threshold or chance bonus is selected. |

### 7. Fire Magic (Magic)

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| Level 1 - Fireball (Active / Cantrip) | (4 Mana) Ranged projectile. Deals Fire damage and applies `debuff_burn` (Fire DoT; mitigated by Magic Resistance). Designed as a highly spammable filler (~5% of L1 pool). |
| Level 2 Choice A - Magma Fissure (Active) | (35 Mana) AoE ground-targeted circle. Cannot miss, be dodged, parried, or blocked; normal damage mitigation applies. Uses `guaranteed_hit` to preserve the existing all-three bypass formerly labeled `Unavoidable`. Heavy resource sink for massive payoff; damage profile and amounts still need authoring. |
| Level 2 Choice B - Ignite (Passive) | Critical Strikes against Burning targets use a 2.5x total multiplier: +0.5 to the baseline 2.0x. This states the existing numeric outcome explicitly; it is not a further 50% multiplication of critical damage. |

### 8. Light Magic (Magic)

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| Level 1 - Mending Light (Active / Cantrip) | (15 Mana) Single-target small heal. Generates **1.5x Threat**, split evenly across engaged enemies. Slightly less spammable than damage cantrips to manage healing threat. *(Note: The large heal, Sanctified Light, is tabled for a later threshold).* |
| Level 2 Choice A - Radiant Rebuke (Active) | (4 Mana) Ranged Holy projectile. Deals Holy damage. Standard spammable damage filler. |
| Level 2 Choice B - Aura of Warding (Passive) | Grants `buff_aura_of_warding`, increasing Magic Resistance for self and nearby allies by 5 percentage points. Adds to the same blanket pool as WIS, protecting against generic and elemental magic. Total resistance to generic magic or any individual element caps at 75%. |

**Undead interaction:** Every Light Magic healing ability, including direct heals, HoTs, and future healing spells, deals Holy damage to undead using the school's 70 WIS / 30 INT split. Allied healing spells can critically damage friendly undead, whose Anti-Crit applies normally. Damage defenses and threat apply. The Mending Light row above describes its normal healing outcome. Ordinary Light resurrection's planned reagent cost is separate from routine healing; Mending Light remains Mana-only. Legal-target/hit rules for the damage outcome and V1 test coverage still need review before implementing undead interactions. See [Healing & Undead](Healing-&-Undead.md).

### 9. Perception (Utility)

Perception's current direction is trap, false-wall, and similar environmental detection. Its Level 1 ability needs authoring. The two older Level 2 entries below remain provisional and require review against that direction.

**Mark Target placement:** Keep its early availability for prototype testing. Its final-game personal version belongs in mid progression, with the party-wide upgrade in late progression of its eventual owning skill. The Level 2 Perception entry below is the retained prototype placement, not the final unlock threshold.

| Unlock / choice and ability | Cost and behavior |
| --- | --- |
| Level 1 - Detection ability pending design | No replacement ability, cost, cooldown, or reveal rules have been authored yet. |
| Level 2 Choice A - Mark Target (Active) | (15 Stamina) Applies `neutral_marked`. Target takes +10% damage from the caster. |
| Level 2 Choice B - Weak Point Analysis (Passive) | Attacks against `Marked` or `Analyzed` targets gain +10% Accuracy and +10% Armor Penetration. |

---

### Design Notes & Future Expansions

*   **Strong Strike Upgrades:** The universal *Strong Strike* ability will eventually receive thematic upgrades at higher skill thresholds (e.g., *Mighty Cleave* for Sword, *Sniper's Focus* for Bow).
*   **Mark Target Upgrade:** The mid-progression personal ability increases damage from its applying character by 10%; the late-progression upgrade unlocks a party-wide version while preserving personal access. Each character supplies one chosen type. A personal bonus and a party bonus add (10% + 10% = 20% at current values); same-type copies do not add further bonuses. Exact owning skill, thresholds, upgrade name, costs, and switching details remain open. The party upgrade's prototype milestone remains unassigned. See [Status Stacking & Control](Status-Stacking-&-Control.md).
*   **Nature Magic HoT:** When Nature Magic is prototyped, its Level 1 default spell will be a Heal-over-Time (HoT) costing approximately **12-15 Mana**, following the same "slightly less spammable" healing cantrip rule as Mending Light.
*   **Periodic Effects:** V1 Burn and Bleed use the Periodic Effect rules in [Combat Overview](Combat-Overview.md) and the fields in [Status Effects Schema](Status-Effects-Schema.md). Bleed ignores Armor; Burn is mitigated by Fire Resistance and blanket Magic Resistance.
