[Home](Home.md) > [Skills & Proficiencies](Skills-&-Proficiencies.md)

# Skills & Proficiencies

This page defines character proficiencies and distinguishes them from player-owned skills. A character skill represents foundational training in a weapon type, support stance, armor type, magic school, or utility discipline (full catalog: [Skill List](Skill-List.md)). Character skills level through use, grant combat benefits, and feed permanent stat growth via `accumulated_skill_bonus` (see [Core Stats & Progression](Core-Stats-&-Progression.md)).

**Terminology:** Proficiency means mastery through skill level, not another progression resource or a requirement to equip acquired gear. Automatic armor mastery benefits use the same equipped-coverage weights as armor XP; numerical strength and partial-suit handling remain open in [Armor Data Model](Armor-Data-Model.md). This is separate from permanent stat growth already earned through skills. Armor XP uses the role-neutral, weighted per-action rule in [Skill XP](Skill-XP.md).

## Skill Ownership

- **Character skills:** Progression belongs to an individual recruit. The proficiency, cap, growth-split, and catch-up rules below apply to these skills.
- **Player-owned skills:** Progression belongs to the player independently of the party roster. Their abilities are meta progression passives, and they do not interact with character training, including Training Grounds, idle training, or paid catch-up. [Salvaging](Salvaging.md) is the first example: it is available in the Hub and between fights, has no direct battle use or consequence, and grants no character stat-growth bonus. XP, caps, and unlock rules are defined separately.

Player-owned skills support shared player-facing systems, such as the inventory, with operations useful during dungeon expeditions and outputs that feed other systems. They do not represent the player personally performing character actions such as applying bandages. Salvaging's inventory-cleanup purpose is the reason for its ownership.

First Aid remains character-owned. Its detailed mechanics are not yet designed; it is not inherently restricted to out-of-combat use and should be meaningfully distinct from other healing. Crafting remains Hub NPC progression. [Hub Intel](Hub-Intel.md) remains a Hub-side system, now linked to player-owned [Cartography](Cartography.md) through upgrade prerequisites and the shared [Encyclopedia](Encyclopedia.md). Additional player skills should have a distinct functional purpose; expanding the category alone is not a reason to move existing skills.

## Skill Caps and Thresholds

**Confirmed reveal order.** Weapon and support skills share the first threshold at level 2 and the final threshold at mastery. For pairs two through four, support always has the lower threshold. This makes the order predictable and gives players a chance to save points for the next weapon choice. Each skill uses its own level, so different training histories can change the actual order. [Practice rates](Skill-XP.md#hand-share-xp) stay the same.

**Confirmed direction — diminishing mastery.** At the soft cap, all ability choices for that skill have been revealed. Unpurchased choices still cost Skill Points. Higher levels continue to improve proficiency and grant permanent growth contributions and Skill Point credit at diminishing returns until the character reaches the point cap. Proficiency and growth can continue beyond that budget. This keeps long-term practice valuable while giving players a reason to try other skills. Individual combat bonuses retain their own limits.

**Confirmed endgame goal.** On entering the hardest content, a character should have an established party role and core abilities, with room to refine gear and try complementary skills. Aim for a dedicated specialist to reveal and afford a primary mastery choice shortly before endgame, allowing practice before the hardest fights. Versatile builds should remain viable with later mastery. A specialist can concentrate points in complete trees or spread purchases across weapon, support, armor and utility skills.

**Provisional entry target.** Aim for an ordinary character to have earned about 70% of the [character point budget](Abilities-&-Spells.md#skill-points) by this stage, counting spent and available points together. At the test cap of 90 this is 63 points. Two fully revealed trees could cost 60, leaving three points for everything else. The earlier single-tree affordability restriction is retired because several disciplines compete for the same pool. Measure this outcome through actual training histories. Entry grants no automatic points.

**Provisional.** Consider 20 for both the character and skill soft caps in V1. Test weapon pairs at 2, 5, 9, 14 and 20 and support pairs at 2, 4, 8, 13 and 20. The previous 50 remains a comparison point. Exact caps and endgame timing remain open. These are independent milestones because [character XP](Core-Stats-&-Progression.md#character-xp) is shared and [skill XP](Skill-XP.md) depends on use. Compare a specialist and a hybrid over the same expeditions. Keep widening gaps between [ability choices](Abilities-&-Spells.md#threshold-choice-structure).

**Open.** Choose the threshold, post-mastery rates and any ultimate limit. Review [Accuracy, Parry and Block](Combat-Resolution.md), [armor benefits](Armor-Data-Model.md), paid catch-up and capped-share redistribution. A soft cap alone does not stop a skill earning XP. See [validation](Tuning-&-Validation.md#mastery-pacing).

Use the shared starting-function, paired-choice, and per-owner Skill Point model in [Abilities & Spells](Abilities-&-Spells.md) wherever practical, including player skills and Hub crafting skills. Starting abilities enable use and XP gain; later thresholds reveal pairs for purchase. Choosing one ability does not permanently exclude the other. Skill Point earning rates relative to ability availability remain open.

## Leveling Through Use & Hub Catch-Up

Skills level up through active use in combat, governed by [Skill XP](Skill-XP.md). To prevent players from feeling "locked in" to a single weapon type when facing specific enemy resistances, the game provides **Hub Catch-Up Mechanics**.
- **Idle Training:** Recruits left behind in the Hub can be assigned to the Training Grounds to passively gain Skill XP in a chosen weapon/armor while the active party is in the dungeon.
- **Resource Buy-In:** Players can spend a significant amount of gold/resources to instantly train a secondary skill. To preserve the value of active gameplay, this instant training is **capped at 50% of the character's highest skill level**. The final tiers of mastery must still be earned in the dungeon. Bought skill levels grant proficiency benefits and reveal threshold abilities; learning those abilities still requires Skill Points unless explicitly granted. Bought levels do **not** grant the permanent `accumulated_skill_bonus` described in [Core Stats & Progression](Core-Stats-&-Progression.md). The veteran growth advantage is earned through combat only.

## Skill-Driven Stat Growth

Stat growth is directly influenced by a character's active skill investments. Equipping and using specific skills feeds the `accumulated_skill_bonus`, which grants permanent, targeted stat growth bonuses per level (see [Core Stats & Progression](Core-Stats-&-Progression.md) for the formulas).
- *Example:* Using the *Sword* skill (which scales 70 STR / 30 DEX) permanently increases the character's inherent STR and DEX growth every time they level up, even if they later swap to a different weapon.

## Weapon Types vs. Use Case

Weapon proficiencies are split by **Weapon Type** (e.g., Sword, Axe, Club, Staff) and **Support Skill** (e.g., Two-Handed, Dual Wield, Shield, Focus, Fencer).
- A Greatsword trains both *Sword* and *Two-Handed*. These are proficiency tracks, not minimum skill requirements to equip it; see [Equipment & Build Synergy](Equipment-&-Build-Synergy.md).
- This allows a character who has mastered the *Two-Handed* use case via Axes to easily swing a 2H Sword later, as they already possess the grip and stance training.
- **Caster Weapons & Auto-Attack Delivery:** A weapon's type determines its auto-attack delivery and typical stat profile:
  - *Wand:* 1H, ranged auto-attack, INT-oriented by default with a [WIS-oriented variant](Weapon-Data-Model.md). The pure-caster sidearm.
  - *Staff:* 2H, melee auto-attack, hybrid profiles authored per item/subtype (e.g., 70 WIS / 30 INT for battlemage damage; 70 WIS / 30 VIT for monk-style durability). Gives hybrid archetypes a melee weapon that still feeds magical kits.
  - All other types follow their physical form (bows/crossbows ranged; swords/axes/hammers/clubs melee).

## Cross-Category Synergies

Abilities that perform general functions are designed to be as universally applicable as logically possible.
- The **Unlock Path** determines ability discovery.
- The **Ability Logic** determines *where* it can be used.
- *Example:* If a character unlocks *Parry Mastery* via the *Sword* skill, its counter-attack benefit still applies when parrying with a Club. The ability's logic applies universally, regardless of the skill tree that unlocked it.

## Information Gathering: Cartography, Hub Intel, and Perception

The [Encyclopedia](Encyclopedia.md) is always accessible, with entries unlocked through encounters. [Cartography](Cartography.md) directly unlocks recording, retains encounter history for eligible retroactive population, and develops map knowledge. Its levels qualify [Hub Intel](Hub-Intel.md) upgrades, which control pre-mission forecasts rather than recording permission. Intel's first enemy-focused purchased pair offers Attack Types versus combined Weaknesses/Resistances. Later information includes mission rosters, abilities/boss information, and boss mechanics. Exact Intel ownership, leveling, thresholds, and the relationship between Skill Points and existing Gold upgrades remain open in [Hub Intel](Hub-Intel.md).

- **Perception (character-owned):** Detects traps, false walls, and similar environmental features. Instant enemy-stat inspection is removed. Detailed detection abilities, XP, and how discoveries enter the shared map remain open. Earlier Mark Target/Weak Point Analysis entries require review against this detection direction; they are not silently removed.
- **Hub Intel (Hub-owned):** Provides progression-gated information before departure; it is no longer permanently restricted to general information.
- **Cartography (player-owned):** Clears fog, records unlocked knowledge, develops map markers, and unlocks alternative entrance selection at higher levels. It grants information capabilities rather than character stat-growth bonuses.

## Unarmed / Fists

Every character inherently possesses the **Unarmed / Fists** skill. This ensures that even if a character is disarmed or chooses not to equip a weapon, they always have an active skill to train, guaranteeing continuous `accumulated_skill_bonus` growth for their physical stats.

## Related Pages

[Skill XP](Skill-XP.md), [Skill List](Skill-List.md), [Core Stats & Progression](Core-Stats-&-Progression.md)
