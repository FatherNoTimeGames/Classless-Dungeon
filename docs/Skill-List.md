[Home](Home.md) > [Skill List](Skill-List.md)

# Skill List

This page catalogs trainable character and player-owned skills in **Classless Dungeon**. Character skills represent foundational training in a weapon type, support stance, armor type, magic school, or utility discipline. They level through combat or field use, grant character benefits, and when eligible provide permanent `accumulated_skill_bonus` growth to linked stats. Player-owned skills are listed separately and have independent progression rules.

Character skills with stat growth use a **70/30 primary/secondary Growth Split**, feeding `accumulated_skill_bonus`. For weapon skills, this split determines growth and describes the most common damage-scaling profile for that weapon type. Actual weapon damage uses the equipped item's authored 70/30 profile. Most items should follow their type's common profile; deviations should be rare so the weapon type remains readable and its growth supports its usual damage scaling.

For **magic schools**, the skill's split directly determines both stat-growth contributions and spell damage scaling, independently of the equipped weapon's profile. Light Magic damage therefore uses 70 WIS / 30 INT; this includes every Light healing ability when it deals Holy damage to undead. Ability data still supplies magnitude and coefficients. Explicit stat-replacement effects, such as Blood Magic's planned Bleed-scaling ability, require separate authoring. Armor, support, and utility splits retain their growth role; their individual effects need explicit authoring. See [Core Stats & Progression](Core-Stats-&-Progression.md), [Weapon Data Model](Weapon-Data-Model.md), and [Healing & Undead](Healing-&-Undead.md).

## Weapon Skills (Melee)

Melee weapon skills govern close-quarters physical tools and caster staves. They dictate auto-attack delivery, physical damage types (Slash, Pierce, Blunt), and stat scaling.

| Skill | Growth split | Description and requirements | Notes |
| --- | --- | --- | --- |
| Sword | 70 STR / 30 DEX | Versatile melee (Slash/Pierce). |  |
| Axe | 70 STR / 30 VIT | Heavy melee (Slash/Blunt). |  |
| Club | 70 STR / 30 WIS | Bruiser melee; Blunt/Magic default, with authored mundane Blunt variants. | Damage defaults are owned by [Weapon Data Model](Weapon-Data-Model.md). |
| Dagger | 70 DEX / 30 AGI | Fast, precision melee (Pierce). |  |
| Polearm/Spear | 70 DEX / 30 STR | Reach melee (Pierce/Slash). |  |
| Whip | 70 DEX / 30 LCK | Mid-range melee (Slash). High utility and critical synergy. *(Design Note: Deals ~25% less base damage to balance LCK scaling; subject to prototype tuning).* |  |
| Unarmed/Fists | 70 STR / 30 AGI | Baseline melee (Blunt). *(Inherent to all characters).* |  |
| Staff | 70 WIS / 30 INT | 2H, melee-delivered 100% Magic default. | Earlier Blunt/Magic descriptions concern variant history, not a second default. See [Weapon Data Model](Weapon-Data-Model.md) / E17 in [Open Questions](Open-Questions.md). |

### Staff abilities

**Provisional.** Support both [casting through a Staff](Skill-XP.md#casting-with-a-staff) and melee play. Explore two or three melee-oriented choices among ten, or give more abilities uses in both roles. Leave the mix open until melee and caster builds have meaningful choices at several tiers.

## Weapon Skills (Ranged)

Ranged weapon skills govern projectiles and caster wands.

| Skill | Growth split | Description and requirements | Notes |
| --- | --- | --- | --- |
| Bow | 70 DEX / 30 STR | Sustained ranged (Pierce). |  |
| Crossbow | 70 DEX / 30 AGI | Burst ranged (Pierce). |  |
| Throwing | 70 DEX / 30 LCK | Ranged projectiles (Pierce/Blunt). High utility and critical synergy. *(Design Note: Deals ~25% less base damage to balance LCK scaling; subject to prototype tuning).* |  |
| Wand | 70 INT / 30 WIS | 1H ranged magic filler. Auto-attack damage is 100% Magic. |  |

## Support Skills

**Confirmed.** 1H and 2H describe equipment. Weapon proficiency carries over between styles, so 1-Handed no longer has a separate tree, stamina benefit or VIT/AGI growth contribution. A sword user switching from Shield to Dual Wield retains Sword training and develops Dual Wield independently. This keeps specialist practice comparable across loadouts. The support skill for a 2H weapon is **Two-Handed**. See [practice examples](Skill-XP.md#hand-share-xp).

Support skills govern *how* a weapon is wielded. Their XP is allocated alongside the equipped Weapon Skill through Hand Share XP. Permanent training contributions follow the shared XP-cost-weighted rule in [Core Stats & Progression](Core-Stats-&-Progression.md); Two-Handed has no separate stat-growth multiplier.

| Skill | Growth split | Description and requirements | Notes |
| --- | --- | --- | --- |
| Shield | 70 VIT / 30 STR | Levels when wielding a Shield in the off-hand. Improves the equipped shield’s benefits and unlocks Shield-specific abilities. See [Block](Derived-Stats.md#block). |  |
| Focus | 70 WIS / 30 INT | Confirmed support skill for an equipped [off-hand Focus](Gear-Slots-&-Silhouette.md), including Tomes. Different Focus items share one skill line. | This fixed split supports Mana regeneration and complements Wand growth. Changing the equipped Focus leaves the split unchanged. [XP shares](Skill-XP.md), abilities and passive benefits remain open. |
| Fencer | 70 AGI / 30 DEX | Levels when wielding a 1H weapon (or Unarmed) with an **empty** off-hand. Grants baseline Dodge and Crit bonuses, and unlocks mobility/parry abilities. |  |
| Dual Wield | 70 DEX / 30 AGI | Levels when wielding two 1H weapons. Grants guaranteed off-hand strikes but applies a scaling damage penalty per hit. |  |
| Two-Handed | 70 STR / 30 VIT | Levels when wielding a 2H weapon. Grants a 10–15% damage bonus on top of normalized base damage, increases AoE weapon ability radius, and generates extra Threat. | Uses the shared permanent-growth rule; no extra growth multiplier. |

### Fencer and Focus

**Confirmed.** Fencer requires an empty off-hand. Equipping a Shield or Focus disables Fencer’s inherent benefits. A Focus supports magic, including hybrids that pair a one-handed melee weapon with spellcasting. The hybrid trades Fencer’s free-hand bonuses for magical support. Physical off-hand accessories are outside the Focus design.

[Learned abilities](Skills-&-Proficiencies.md) still use their individual requirements. [Fencer balancing](Tuning-&-Validation.md#off-hand-comparison) is deferred.

### Hand Share XP Reference

See [Skill XP](Skill-XP.md) for the confirmed weapon/support split, effective-interval auto-attack awards, action eligibility, and equipped-weapon routing. The former Two-Handed growth compensation is removed; the listed share calculations never included it.

For [casts with both hands empty](Skill-XP.md#support-practice), the second recipient is Unarmed/Fists. For melee XP, the current provisional baseline assigns fist-weapon/empty-hand Fencer shares and two empty hands Dual Wield shares. The generic support descriptions above do not override those allocations or settle which support effects activate in bare-hand configurations; E23 in [Open Questions](Open-Questions.md) retains that reconciliation.

## Defensive skills

**Confirmed direction.** Dodge, Parry and Block develop independently as passive skills. See [Parry](Derived-Stats.md#parry) for DEX scaling and [Block](Derived-Stats.md#block) for STR and shields. Detailed tuning remains open. See [direct and observed practice](Skill-XP.md#defensive-practice).

## Armor Skills

**Agreed direction — Unarmored.** Empty armor slots train this discipline during qualifying actions using their [normal shares](Skill-XP.md#equipped-coverage-shares). Completed combat-earned levels contribute to [permanent growth](Core-Stats-&-Progression.md#permanent-training-contribution--agreed-rule) like other armor skills. This gives a character missing gloves a training choice and supports dedicated unarmored builds. There is no extra XP or growth multiplier for removing equipment.

**Open.** Choose the stat split and inherent defenses. Explore a purchased passive with a larger benefit as more coverage is left empty, especially at zero pieces worn. Test whether specialization remains rewarding without making gear hunting redundant. Visual progression remains a design concern.

Armor skills govern survivability, mitigation layers, and avoidance. Heavy, Medium and Light Armor grant scaling Anti-Crit and feed the stat growth engine based on the physical demands of the armor type.

Armor XP comes from a separate, role-neutral budget for qualifying combat actions, divided by equipped type: Chest/Legs contribute 2 shares each and Head/Hands/Boots 1 each. Reuse action normalization; there are no type-specific or additional defensive-practice awards. Automatic armor mastery benefits use those same coverage weights; numerical strength and partial-suit handling remain open. The table describes skill identities, not combat-role restrictions. See [Skill XP](Skill-XP.md), [Armor Data Model](Armor-Data-Model.md), and [Open Questions](Open-Questions.md).

| Skill | Growth split | Description and requirements | Notes |
| --- | --- | --- | --- |
| Heavy Armor | 70 STR / 30 VIT | Grants scaling physical mitigation. | Current formula uses mitigation percentage points; older Armor Rating wording and mixed-coverage effects require the review in [Armor Data Model](Armor-Data-Model.md). |
| Medium Armor | 70 VIT / 30 AGI | Grants scaling Maximum Health. |  |
| Light Armor | 70 AGI / 30 WIS | Grants scaling Evasion (Bonus Dodge Chance). |  |

## Magic Schools

Magic schools govern elemental damage, healing, buffs, debuffs, and summoning. Hybridization occurs when a player combines a magic school with a weapon or support skill.

| Skill | Growth split | Description and requirements | Notes |
| --- | --- | --- | --- |
| Fire Magic | 70 INT / 30 WIS | Pure burst damage and DoTs. |  |
| Frost Magic | 70 INT / 30 AGI | Slows, crowd control, and damage. *(Design Note: Must include a 0-cast-time directional "Ice Slide" movement ability to facilitate kiting).* |  |
| Lightning Magic | 70 INT / 30 LCK | Volatile damage, chain effects, and shocks. *(Design Note: Deals ~25% less base damage to balance LCK scaling; subject to prototype tuning).* |  |
| Light Magic | 70 WIS / 30 INT | Healing, buffs, and Light damage. | Every Light healing ability deals Holy damage to undead, including allies, scaled by 70 WIS / 30 INT. Friendly undead apply normal target Anti-Crit and can receive critical damage. See [Healing & Undead](Healing-&-Undead.md). |
| Nature Magic | 70 WIS / 30 VIT | Physical buffs, armor generation, and HoTs. |  |
| Shadow Magic | 70 INT / 30 WIS | Debuffs, afflictions, curses, and dark damage. *(Disable / affliction / sneak-support identity.)* |  |
| Blood Magic | 70 VIT / 30 WIS | Lifesteal, sustain, health-as-a-resource mechanics, and DoTs (Bleeds). Direct effects deal **physical** damage; **Bleed ignores Armor**. *(Design Note: Must include an ability that changes DoT damage scaling for Bleed to VIT for this skill).* |  |
| Dark Magic | 70 INT / 30 VIT | Summoning minions, bone armor, soul manipulation, and dark damage. *(Minion / utility identity.)* | Necromantic healing is exclusive to undead, supporting minions and undead allies. Individual healing abilities still need authoring; see [Healing & Undead](Healing-&-Undead.md). |

## Utility Skills

Non-combat, tactical, or field-support skills that manipulate the battlefield, information, or party state outside of direct damage/mitigation.

| Skill | Growth split | Description and requirements | Notes |
| --- | --- | --- | --- |
| Perception | 70 DEX / 30 WIS | Detects traps, false walls, and similar environmental features. | Character-owned. Enemy-stat inspection is removed; detailed detection design and review of older marking/combat entries remain open. |
| First Aid | 70 WIS / 30 DEX | Medical support, including potential bandaging and treatment of physical ailments. | Character-owned. Detailed mechanics are not yet designed; not inherently restricted to out-of-combat use. Should be meaningfully distinct from other healing. |
| Beast Taming | 70 WIS / 30 AGI | Taming, commanding, and synergizing with animal companions. | Canonical Name: Beast Taming. Retain the `beast_taming` tag; the alternate "Animal Handling" label from the condensed export is not adopted. |
| Stealth | 70 AGI / 30 DEX | Physical concealment, sneaking, backstabs, and trap disarming. (Distinct from the magical cloaking of Shadow Magic). |  |

### Possible additional skills

**Candidate.** Anatomy could advance through attacks against a particular enemy family and grant an [automatic passive bonus](Abilities-&-Spells.md#threshold-choice-structure) against that family. No separate abilities need to be authored. Apply the [passive-only growth default](Core-Stats-&-Progression.md#permanent-training-contribution--agreed-rule). Enemy groupings, qualifying events, bonus and limits remain open.

**Leadership — provisional idea for later discussion.** The [adventurer under direct control](Classless-Characters.md#direct-control--the-party) earns Leadership XP. Leadership grants small passive bonuses to the party. Issuing a companion order does not change who the player controls. Leave XP triggers, effects, bonus size and whether bonuses persist under another leader open. Check whether the incentive discourages switching characters between expeditions.

**Deferred.** Revisit Poison Resistance as a possible skill later. Logistics illustrates potential catalog breadth only.

**Existing skills.** Perception and Stealth are already character skills. Cartography remains player-owned.

## Player-Owned Skills

These skills belong to the player independently of recruits. Their abilities are meta progression passives, and they do not interact with character training. Character growth splits, Hand Share XP, and character skill caps do not automatically apply.

Their scope is shared player-facing systems with useful in-dungeon operations. Salvaging processes inventory and discovers recipes for NPC crafting; Cartography develops the shared map and Encyclopedia and qualifies Hub Intel upgrades. First Aid, NPC crafting, and Hub Intel retain their existing ownership. Item analysis belongs within Salvaging. Material Processing is not adopted because it adds an unnecessary intermediate step.

| Skill | Purpose | Progression status |
| --- | --- | --- |
| [Salvaging](Salvaging.md) | Inventory processing in the Hub and between fights, component recovery/recycling, and primary recipe discovery through integrated item analysis. No direct battle use or consequence. | Per-source-item XP with equal batch/individual totals remains the provisional baseline for qualifying found and crafted sources. Crafted origin alone does not exclude XP. Recovery is generous but partial; exact rates, outputs, unlocks, and other eligibility remain open. |
| [Cartography](Cartography.md) | Passive fog clearing, direct Encyclopedia recording unlocks, enemy/chest map markers, Hub Intel prerequisites, and higher-level alternative entrances. | Retained encounters populate eligible newly unlocked fields. XP direction includes meaningful discoveries, distinct mission objectives, and new enemy knowledge; exact events/awards, numeric levels, and marker details remain open. |
