[Home](Home.md) > [Ability Tag Assignments](Ability-Tag-Assignments.md)

# Ability Tag Assignments

This page maps existing ability content to the role-separated vocabulary in [Ability Tags & Authoring](Ability-Tags-&-Authoring.md) and records the ability-review queue. [Ability List](Ability-List.md) owns costs, thresholds, and behavior; [Combat Resolution](Combat-Resolution.md) owns attack resolution. This is the design catalog. Only the [Phase 1 subset](Phase-1-Combat.md) has executable definitions so far. Final schema field names remain open.

**Coverage:** The eight skill tables contain 23 named entries and one unfilled Perception starting slot. Strong Strike appears twice but is one shared behavior; adding universal Auto-Attack gives **23 distinct named abilities in that count**. Shield Charge is additionally mapped as a later unlock. The placeholder and later concepts below are not complete abilities. The three unassigned candidates are outside that count.

## Identity and Effect Assignments

Skill scope is the ability's authored identity for skill-scoped effects, not an equipment requirement or XP destination. Damage/status entries describe individual effects; they are not one flat list copied to every child effect. Passive buff-function metadata does not require a runtime status.

`Unassigned` means the source does not settle the field. It is a review item, not permission to infer a value from a name or skill. Applied status ids reference [Status Catalog](Status-Catalog.md).

### Universal Abilities

| Ability | Kind | Skill-scope identity | Function/effect metadata |
| --- | --- | --- | --- |
| Auto-Attack | Toggle with timed attacks | Unassigned; universal action, not every weapon skill simultaneously | `damage`; damage pockets, classification, types, and scaling come from the equipped weapon. No ordinary status application. |
| Strong Strike | Activated next-attack modifier | Universal weapon baseline; exact affix identity remains E24 | Single pending `damage` modifier on the next executed auto-attack; reserve 10 Stamina on readiness, spend/clear on execution, apply 1.2x damage and `guaranteed_hit`. Includes magical weapon auto-attacks such as Wand shots. Cannot stack or form a future-modifier FIFO. Not an immediate second damaging attack or a new status. |

### Weapon and Support Abilities

| Ability | Kind | Skill scope | Function/effect metadata |
| --- | --- | --- | --- |
| Severing Arc | Active | `sword` | Direct `damage`, `physical`, `slash` + `pierce`; applies `debuff_bleed`. Bleed is a separate `dot`/`physical` child effect that ignores Armor. Direct damage does not inherit that Armor bypass. |
| Parry Mastery | Passive | `sword` | `buff` raising normal Parry cap by 5 percentage points; on-Parry trigger creates a `damage` counter-attack. No direct Parry Chance increase is authored. Early cap-component placement and child damage profile/resolution/XP boundary remain under review. Its cross-compatible benefit is not restricted to holding a Sword. |
| Piercing Volley | Active | `bow` | Three projectile `damage` effects, `physical`, `pierce`, fired in a cone. Per-arrow hit policy and XP event boundary require review. |
| Hawk Eye | Passive | `bow` | `buff` to Accuracy and Critical Strike Chance with Bows. Exact equipment-versus-ability filter and percentage operations require review. |
| Skirmisher's Cut | Active | Unassigned | `damage`; authored low-cost attack with 0.8s GCD. Damage classification/type and equipment legality are unassigned, not automatically inherited from discovery. |
| Riposte | Active stance with triggered attack | Unassigned | Defensive `buff`; incoming-hit condition fully mitigates damage and triggers a `damage` counter-attack. Trigger count, child profile/resolution/timing/XP, and interaction with guaranteed hits require explicit authoring. |
| Fluid Motion | Passive | Unassigned | `buff` reducing Stamina cost of one-handed martial abilities by 15%; target ability-scope filter must remain distinct from what weapon is equipped. |
| Bulwark Slam | Active | `shield` | `damage`, `physical`, `blunt`; `interrupt`; increased `threat`. Shield/equipment requirements, interrupt hit gate, and XP routing remain to be authored. |
| Taunt | Active | `shield` | `threat` recovery. Discovery only requires Shield training. Instant single-target threat adjustment and optional timed forced-target debuff (default duration 0 s). See [execution rules](Threat-&-Targeting.md#early-threat-access). XP routing and remaining targeting legality details remain open. |
| Shield Charge | Active | `shield` | `mobility` dash; `damage`, `physical`, `blunt`; `cc` through `debuff_stun` on the first enemy hit. Stun remains subject to enemy CC thresholds/immunities. |
| Reinforced Bulwark | Passive | `shield` | `buff` to Block Mitigation, +10%; existing 60% permanent soft cap and 75% absolute cap still apply. |

### Armor Abilities

| Ability | Kind | Skill scope | Function/effect metadata |
| --- | --- | --- | --- |
| Bellow | Active | `heavy_armor` | Area `threat`, `debuff`, `cc`; applies `debuff_slow`. No damage classification is assigned because no damage is specified. Status hit gate and threat amount remain unassigned. |
| Fortify | Active | `heavy_armor` | `buff`; applies `buff_fortify`, +40 Armor Rating for 5s. No damage classification. |
| Unbreakable | Passive | `heavy_armor` | `buff` granting Knockback immunity and 50% shorter Stuns. These are defensive effect/category queries, not attack bypass tags. |
| Tumble | Active | `light_armor` | `mobility` roll through enemies. Distance and collision/invulnerability details are unassigned; passing through enemies does not imply damage immunity. |
| Feint | Active | `light_armor` | `buff`; applies `buff_stealthed` under global [Stealth](Stealth.md) rules. This remains the documented V1 placeholder pending redesign, not a new Stealth-skill discovery identity. |
| Evasion Mastery | Passive | `light_armor` | `buff` raising normal Dodge cap by 5 percentage points and Movement Speed by 5%. No direct Dodge Chance increase is authored. Early cap-component placement remains E11; fixed base movement does not itself prohibit explicitly authored movement modifiers. |

### Magic Abilities

| Ability | Kind | Skill scope | Function/effect metadata |
| --- | --- | --- | --- |
| Fireball | Active cantrip | `fire_magic` | Projectile `damage`, `magical`, `fire`; applies `debuff_burn`. Burn is a separate `dot`, `magical`, `fire` effect mitigated by resistance. |
| Magma Fissure | Active | `fire_magic` | Ground-area `damage` with `guaranteed_hit` preserving its authored Dodge/Parry/Block bypass. Damage classification/type, amount, duration, and tick-versus-single-hit behavior are unassigned; its discovery skill alone does not supply them. |
| Ignite | Passive | `fire_magic` | Conditional `buff` to critical damage against targets with Burn. Documented resulting critical multiplier is 2.5x, versus baseline 2.0x. No restriction to Fire damage is authored; discovery identity is not an effect filter. |
| Mending Light | Active cantrip | `light_magic` | Normal outcome: single-target `heal`, with 1.5x healing `threat` split across engaged enemies. Against undead, including allies: `damage`, `magical`, `holy`, scaled by 70 WIS / 30 INT, with normal damage critical/Anti-Crit rules, defenses, and threat. This outcome applies to all Light healing abilities. Legal-target/hit rules and V1 coverage remain open. See [Healing & Undead](Healing-&-Undead.md). |
| Radiant Rebuke | Active cantrip | `light_magic` | Projectile `damage`, `magical`, `holy`. The old phrase "Light damage" means the existing Holy type here, not an additional damage type. |
| Aura of Warding | Passive aura | `light_magic` | `buff`; applies `buff_aura_of_warding` to self/nearby allies. Adds 5 percentage points to the same blanket Magic Resistance pool as WIS, protecting against generic and elemental magic. Generic and per-element total resistance cap at 75%; WIS alone contributes up to 40%. E18 is resolved. No damage classification on the aura itself. |

### Perception Entries Requiring Design Review

| Ability / slot | Kind | Skill scope | Function/effect metadata |
| --- | --- | --- | --- |
| Level 1 detection ability — unfilled | Unassigned | Intended `perception` | No authored ability or final function tags. Detection of traps/false walls is the intended direction, not a completed action. |
| Mark Target | Active, early prototype placement | `perception` in the retained test catalog; final skill unassigned | `debuff` function applying the Neutral-category `neutral_marked`; +10% personal bonus, with a party-wide upgrade that preserves personal access. One chosen mark type per character; one personal and one party bonus add, while same-type copies do not. Final placement is personal mid progression, party upgrade late progression. A harmful effect's function does not change the status category. See [Status Stacking & Control](Status-Stacking-&-Control.md). |
| Weak Point Analysis | Passive, provisional placement | `perception` in the retained catalog | Conditional `buff`: +10% Accuracy / Armor Penetration against Marked or Analyzed targets. `neutral_marked` exists; Analyzed is not authored. Operations and skill placement remain open. |

## Resolution Policies and Tooltip Text

| Ability / effect | Resolution assignment | Required wording / reason |
| --- | --- | --- |
| Auto-Attack | Ordinary hit roll by default | Weapon attack remains dodgeable, parryable, and blockable unless an authored modifier changes that attack. |
| Strong Strike's next executed auto-attack | `guaranteed_hit` | "Your next auto-attack deals 1.2x damage and is guaranteed to hit. It cannot miss, be dodged, parried, or blocked." Costs/GCD and execution legality still apply. |
| Severing Arc's direct cone attack | `unavoidable`, following the existing area no-Dodge baseline | "Cannot miss or be dodged. Can still be parried or blocked." Its separately applied Bleed does not make the direct attack ignore Armor. |
| Magma Fissure | `guaranteed_hit` | "Cannot miss, be dodged, parried, or blocked." Migrated from the old all-three `Unavoidable` meaning to preserve its explicit existing behavior. Mitigation still applies. |
| Fireball / Radiant Rebuke | Ordinary projectile hit roll | No guarantee or defensive bypass is authored. |
| Shield Charge's impact | Ordinary hit roll | Its Stun applies to the first enemy hit, subject to CC rules. No defensive bypass is authored. |
| Piercing Volley | Unassigned pending projectile/area decision | Define whether the three arrows use ordinary individual projectile checks or the area no-Dodge rule. Cone-shaped spread alone cannot resolve the conflicting source descriptions. |
| Skirmisher's Cut / Bulwark Slam | Ordinary attack policy unless further authored | No bypass is specified. Missing damage/legality and interrupt-gating fields remain separate review items. |
| Riposte / Parry Mastery counter-attacks | Unassigned child-attack policies | A triggered or free attack is not automatically a guaranteed hit. |
| Bleed / Burn ticks | Periodic resolution, not attack tags | Ticks already cannot miss, be dodged, parried, or blocked under [Combat Resolution](Combat-Resolution.md); mitigation exceptions remain status-specific. |
| Heals, buffs, pure threat/status, and passive modifiers | Not assigned attack-bypass tags by flavor | Define any hostile status hit gate explicitly; guarantees never override CC immunity or thresholds. |

## Legality, Timing, and XP Review

Do not derive equipment requirements from the skill-scope column. Armor discovery does not automatically require that armor type, and a borrowed weapon ability keeps its original affix identity while training compatible equipped weapons. Missing requirements must be authored rather than defaulted to a same-skill equipment restriction.

- **Auto-Attack:** Equipped weapon or inherent Unarmed/Fists; independent weapon timer, no GCD, no cost. XP uses effective-interval normalization and the current hand-share baseline.
- **Strong Strike:** Standard GCD on readiness; reserve 10 Stamina and consume it on the next executed auto-attack. No personal cooldown. One pending modifier per character; Stun pauses it, explicit cancellation releases the reservation, and disabled Auto-Attack is not forced on. On consumption, grant its common GCD ability award and normal auto-attack award once each through ordinary hand shares. The former weapon-only exception is retired; see [Combat Timing & Actions](Combat-Timing-&-Actions.md), [Resources](Resources.md), and [Skill XP](Skill-XP.md).
- **Qualifying weapon actions:** Equipped-hand routing is confirmed in [Skill XP](Skill-XP.md), but the exact equipment legality and action-event boundaries still need authoring. Do not award a full budget per arrow, cone target, or child counter-attack without a specified rule.
- **Shield/support, armor-origin, magic, and utility actions:** Record XP routing explicitly. Holding a Sword does not make a heal or Fireball train Sword. Armor's role-neutral XP budget remains separate; an armor discovery identity does not create an extra armor XP bonus.
- **Timing exceptions:** Skirmisher's Cut specifies reduced 0.8s GCD; Parry Mastery's child counter-attack explicitly bypasses GCD and the auto-attack timer. Tumble's movement exception, Bulwark Slam's interrupt exception, and Riposte's child timing require reconciliation with the newer rare-exception direction. Most remaining cast times and personal cooldowns are not authored. No replacement values are selected here.
- **Passives:** They do not themselves execute a GCD action or generate repeatable action XP simply by remaining learned. Any triggered active child effect needs its own explicit timing and XP boundary.

## Review Queue

| Finding | Decision / authoring work | Existing owner |
| --- | --- | --- |
| A01 — Cap progression and stacking | Ordinary-cap overrides are +5 percentage points; separately declared absolute caps stay firm. Cap-only benefits belong later, while direct stat-plus-cap abilities may fit earlier. Review the two current Level 2 cap components; exact placement, possible direct chance bonuses, and multiple-cap stacking remain open. | E11 in [Open Questions](Open-Questions.md), [Abilities & Spells](Abilities-&-Spells.md) |
| A02 — Universal Strong Strike | XP routing/budgets and the pending modifier lifecycle are resolved in E13. Exact universal affix identity remains open in E24; cancellation/replacement and resource-change edge cases still need authoring. | E13 / E24 |
| A03 — Equipment and XP | Author compatible equipment and skill XP routing for each action; complete magic/support/utility rules. | [Ability Tags & Authoring](Ability-Tags-&-Authoring.md), [Skill XP](Skill-XP.md) |
| A04 — Timing | Review the named GCD exceptions, triggered attacks, missing cast/cooldown data, and mission cooldown pacing. | E20 |
| A05 — Projectiles and triggers | Set Piercing Volley's per-arrow policy, multi-hit XP boundaries, and Riposte's trigger count, child attack profile, and protection behavior. | [Ability List](Ability-List.md), [Skill XP](Skill-XP.md) |
| A06 — Missing effect data | Author damage amounts/profiles, ranges, durations, and target limits where absent. Magma Fissure's name/discovery skill does not establish Fire damage or periodic behavior. | [Ability List](Ability-List.md) |
| A07 — Modifier operations | Specify Hawk Eye's +10% Accuracy/Crit operations and effect filter; specify Weak Point Analysis's Accuracy/Penetration operations. Ignite's existing 2.5x outcome is preserved explicitly. | [Ability List](Ability-List.md), [Derived Stats](Derived-Stats.md) |
| A08 — Warding — Resolved | Add +5 percentage points of blanket Magic Resistance to the WIS pool; generic magic and each element's combined resistance cap at 75%. The WIS contribution alone caps at 40%. | E18 |
| A09 — Perception | Author the missing starting detection ability, reconsider Mark Target / Weak Point Analysis placement, and define or remove the unregistered Analyzed condition by decision. | [Skills & Proficiencies](Skills-&-Proficiencies.md), [Ability List](Ability-List.md) |
| A10 — Status gating | Define whether a parried attack applies its on-hit status and how pure hostile status/interrupt effects resolve. Review guaranteed-utility wording per effect: an interrupt that can fail its delivery check must not promise a guaranteed interrupt. No secondary random status-proc roll is introduced; existing immunity/threshold rules remain. | [Combat Resolution](Combat-Resolution.md), [Status Effects Schema](Status-Effects-Schema.md) |
| A11 — Status ownership — Partially Resolved | DoTs use source-owned groups that stack and refresh without restarting ticks. DoT/HoT ticks use the source's current applicable stats/modifiers. Consumers normally use any source's stacks and the user's stats. Marks retain source/duration, with one personal and one party contribution adding. Control reapplication follows [Status Stacking & Control](Status-Stacking-&-Control.md). Cap values, remaining control interactions, exact Mark upgrade/switching details, HoT stacking/refresh ownership, and unspecified scaling policies for other periodic effects remain open. | E19 |

Existing numerical values and ability effects remain unless a wording correction or resolution migration is stated above. Missing fields are not new requirements for V1 feature expansion; scope remains owned by [Prototypes](Prototypes.md).

## Later Concepts Outside the Complete Catalog

- **Ice Slide:** Frost Magic direction specifies a directional movement ability with 0 cast time. Threshold, cost, GCD, cooldown, legality, and remaining effects are not authored; do not infer off-GCD from instant cast.
- **Sanctified Light:** Named larger heal, deferred to a later threshold. Its cost, magnitude, and other data are not authored.
- **Nature Magic starting HoT:** Intended default heal-over-time spell, approximately 12–15 Mana; name and final data remain open. Use `heal`/`hot` functions and a separate status definition when authored, not a magic-damage classification.
- **Other skills:** Shared level-1 starting-function and paired-threshold rules still apply where practical. This page does not invent missing abilities for every skill or move future skills into V1.

## Related Pages

[Ability List](Ability-List.md), [Ability Tags & Authoring](Ability-Tags-&-Authoring.md), [Combat Resolution](Combat-Resolution.md), [Status Catalog](Status-Catalog.md), [Open Questions](Open-Questions.md)
