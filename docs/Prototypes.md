[Home](Home.md) > [Prototypes](Prototypes.md)

# Prototypes

This page tracks the scope, goals, and feature sets for each major prototype build of **Classless Dungeon**. Prototypes are designed to validate specific pillars of the game before moving on to content expansion.

## Playable format

**Confirmed direction.** Build a management version of the full game to work out the mechanics together. Prepare the party in the Hub, then watch every member, including the player character, traverse the dungeon and fight using [Tactical Directives](Tactical-Directives.md#default-behavior-and-orders). The player can pause, issue orders and let routine behavior resume. The party should be able to attempt a run without constant input. Success depends on preparation and execution.

**Version boundaries.** [Automatic exploration and collection](Tactical-Directives.md#management-only-directives) serve the management version. [Configurable auto-pause](Combat-Timing-&-Actions.md#auto-pause) serves both versions. Keep the existing Salvaging milestones below while deciding when to expose management controls.

**Target loop.** Recruit, equip and plan in the Hub. Observe movement, pulls, targeting, threat, resource use and recovery across encounters. Resolve loot and progression, return to the Hub, revise the plan and run again. Expand toward this loop in stages. Use the same rules for autonomous actions and player orders. Keep position, range, timing and line of sight independent of how the world is drawn.

**Presentation.** Use [simple 2D placeholders](Art-&-Audio-Direction.md#production-direction) and a working UI based on the [full-game interface direction](Interface-Design.md). Show intent, targets, cast timing, warnings, resources and order destinations. Let the player inspect which rule fired, why a higher priority rule was skipped and what changed. Keep the [Recruitment Lab](../tools/recruitment-lab/README.md) for isolated comparisons.

**Deferred.** Revisit perspective and direct-control feel once the interconnected mechanics are substantially worked out. Neither is a test objective for this version.

Features listed under "Benched" are excluded from that build's Godot scope. Some have only a documented direction; their implementation details remain open.

Smart drop weighting is removed from all prototype scopes. Drop selection does not adapt to the party's current builds. See [Loot Generation](Loot-Generation.md).

**Provisional T0 availability:** T0 equipment comes from crafting and vendors, with higher-level [Salvaging](Salvaging.md) intended to recover shells from composed gear. Ordinary enemy and chest equipment drops begin at T1. This remains open to tuning. V1 can supply T0 through its authored vendor stock; crafting starts in V2.

**Agreed salvage/crafting split:** V1 tests item destruction and scrap output through a debug operation. V2 introduces player-facing [Salvaging](Salvaging.md), basic recipe discovery, crafting, and crafter progression. V3 adds advanced reforge/composition features. Crafter NPC implementation is not required in V1. Advanced Salvaging recovery milestones remain unassigned.

**Cross-system design:** Salvaging includes item analysis as the primary recipe-discovery route and uses provisional per-source-item XP with equal individual/batch totals. Basic discovery belongs to V2; advanced recovery and full recipe coverage remain to be scoped. [Cartography](Cartography.md), [Encyclopedia](Encyclopedia.md), [Hub Intel](Hub-Intel.md), and [Dungeon & Mission Design](Dungeon-&-Mission-Design.md) define exploration/knowledge progression and multiple routes/entrances. Their complete implementation milestones remain open; documenting these systems does not automatically add them to an existing prototype.

### Injury Test Dependency

**Deferred.** Exclude injury implementation from the first playable and revisit its scope in a later update. Implement and verify party mechanics and the downed state before introducing the initial minor-injury test pool. Schedule that pool at the end of the version containing those mechanics, or in a subsequent version. The party/downed milestone's exact version number is not yet assigned; this dependency does not add injuries or downing to V1 automatically.

The agreed initial entries are **Bruised Ribs** (maximum Health −10%, maximum Mana −10%) and **Concussion** (damage dealt −10%, healing done −10%), with equal selection weight (50% each). Separate injury instances add their penalties, with combined injury reductions capped at 50% per affected combat value as an initial safeguard. Equal weights and comparable practical severity remain the goal for the expanded pool. [Recovery & Injuries](Recovery-&-Injuries.md) owns the definitions, treatment, and remaining decisions. These are test baselines, not a completed final injury catalog. Major injuries remain outside this test commitment.

## V1 Prototype: The Math & Mechanics Sandbox

**Confirmed staged ability review.** Before starting Godot, review the first-playable ability subset directly with the user and settle its roster, each ability's purpose and essential behavior/values, and deliberate prototype simplifications. Review each remaining V1 batch before implementing that batch. Use [Ability List](Ability-List.md) and the review queue in [Ability Tag Assignments](Ability-Tag-Assignments.md) to resolve missing data, tags, timing, XP boundaries, and provisional skill placements. Record prototype choices separately from final-game progression.

**Goal:** Prove the core combat math, RTwP feel, resource flow, and basic loot loop.
**Party control.** Apply the [management format](#playable-format) from the first encounter. Start with role presets and the complete functional [Tactical Directives editor](Tactical-Directives.md#prototype-scope), including nested conditions and in-expedition editing. Keep the vocabulary limited to supported first-playable content.

### First playable management loop

See the [scope and architecture review](First-Playable-Review.md) for the confirmed staging, approved opening ability subset, and playtest checks. The [encounter sheet](First-Playable-Fixture.md) is approved as provisional starting tuning. Later batches require review before implementation.

**Confirmed scope.** Complete a repeatable expedition with limited content before expanding individual systems. Can the player use what happened in one run to make a meaningful change for the next?

1. Review the starting party, equipment, abilities and assigned [Directives](Tactical-Directives.md) in the [Hub](Hub-&-Persistence.md).
2. Dispatch the party. Observe autonomous traversal, engagement and combat in a limited section of the shared dungeon.
3. Allow tactical pause and explicit orders. On completion or expiry, resume the character’s routine. A run must be possible without intervention.
4. Show earned loot, shared [character XP](Core-Stats-&-Progression.md#character-xp) and individual [practice](Skill-XP.md). Preserve rewards into the Hub. Advance the [day counter](Calendar.md#day-advancement) once on every expedition conclusion. Show [expedition results](Combat-Feedback.md#expedition-results) and support [adjustable XP rates](Tuning-&-Validation.md#expedition-xp-rates).
5. Review the outcome, adjust the party and dispatch again. Keep the same characters and earned progress. Verify [Hub autosaves](Hub-&-Persistence.md#hub-autosaves) by restarting between runs.

**Expansion check.** Complete two consecutive runs. Let the first proceed without navigation input. On the second, trace a decision to a Directive, verify an override and resumption, then confirm that a Hub change affects the next run. A lost fight must also provide a way back to planning. Review the results before adding breadth.

**Confirmed starting party.** Use three predetermined level-one characters. This covers healing and threat competition while comparing two Sword users with different equipment. These are starting roles in a classless system.

| Role | Equipment | Practice to inspect |
| --- | --- | --- |
| Tank | Sword, Shield, Heavy Armor | Sword and Shield |
| Healer | Wand, Focus, Light Armor | Light Magic, Wand and Focus |
| Damage | Greatsword, Medium Armor | Sword and Two-Handed |

Check equal [character XP](Core-Stats-&-Progression.md#character-xp) alongside individual skill gains. Review support and armor practice for these loadouts separately from the eight authored ability tables below. The roster does not require full purchase trees for every equipped skill.

**Proposed content, open for review.** Begin in the payroll wing of [The Bellworks](bellworks/README.md). Use the Archive turn for the [autonomous navigation check](Tactical-Directives.md#autonomous-exploration). A forgiving Ironclad Brute pull exercises threat and healing without requiring the tank to hold aggro. Follow the [opening difficulty ramp](Dungeon-&-Mission-Design.md#opening-difficulty). Start with normal level-one functions. Shield purchases must be earned before routine use; dedicated test access may be used separately for later fixture tests. The Ember Caster then tests positioning and whether resources spent earlier matter. Use [existing enemy fixtures](Enemy-Catalog.md), simple markers and one equippable reward. Compare a hands-off run with ordering the healer clear of a telegraph. Keep starting builds reproducible but allow an equipment change between runs. Review the ability subset, encounter values, recovery and reward rules. This is a subset of V1.

### In Scope (Must Build)
*   **RTwP Combat Core:** Global Cooldown (1.2s), independent Auto-Attack toggle (hotbar bindable), Hit Resolution (Accuracy/Dodge/Parry/Block/Armor/MR), Threat generation, and Pause Commands.
*   **Stealth & Movement:** Auto-attack suppression, stealth-breaking rules (breaks on damage dealt/taken), and movement continuity.
*   **Skills & Abilities:** 8 scoped Character Skills (Sword, Bow, Shield, Heavy Armor, Light Armor, Fire Magic, Light Magic, Perception). The eight skill tables have 23 named entries and a pending Perception detection slot. Review Taunt and the later Shield Charge separately for V1 threat and Stun tests. Perception's detection direction and V1 test requirements need review; three slots per skill is a planning structure, not a claim that every ability is authored.
*   **Resources:** Stamina and Mana pools, regeneration, and cantrip/heavy-hitter cost balancing. (Dodge/Parry/Block cost 0 Stamina).
*   **Status Effects:** Periodic effects (Burn, Bleed), mitigation modifiers (Fortify, Aura of Warding), and control states (Stun, Slow, Stealthed, Marked). Burn/Bleed use source-owned stacks with duration refresh and independent tick timing; Stun uses longer-remaining-duration replacement. The earlier refresh-only DoT simplification is superseded. Stack caps and damage-per-stack behavior still need authoring in [Status Stacking & Control](Status-Stacking-&-Control.md); its future consumer, Fear, and Charm directions do not add those abilities to V1 scope.
    *   **Mark Target test placement:** Retain early personal Mark access for status testing. Final-game placement is personal mid progression and party-wide upgrade late progression in its eventual owning skill. The party upgrade's prototype milestone is still unassigned; [Status Stacking & Control](Status-Stacking-&-Control.md) owns overlap and version rules.
*   **V1 Enemy Dummies:** Four hand-authored test enemies (Ironclad Brute, Ember Caster, Skittering Swarm, Pack Alpha) with fixed flat stats for deterministic math validation. The progression-based generator is not used in V1; these fixed derived-value fixtures are a testing exception to the shared-stat enemy framework.
*   **Loot Drop Engine:** Bounded procedural generation. Enemies drop 1–2 T1/T2 items assembled from the 3 V1 seed blocks (Keen Edge, Emberbrand, Warden's Focus) and a small pool of basic base shells. Pure random rolls from the curated pool.
*   **Basic Hub Economy:**
    *   **Hub Vendor:** Static list of 5 fully authored items purchasable with Gold. No restock schedule, paid refresh, or recipes. T0 shells may appear in authored stock; they are not craftable in V1.
    *   **Gold:** Earned by selling items at flat tier-based prices; spent at the vendor. No other Gold sinks in V1.
    *   **Salvage (Backend Hook Only):** A debug operation destroys an item and increments a global "Scraps" integer to test the data hook for V2. No player-facing salvage interface or per-item breakdown. The test output amount does not establish the final tier-based yields.

### Benched (Wait for V2/V3)
*   Hub Crafting Bench & Salvage UI.
*   Factions, Contracts, and Reputation.
*   Tiered Pity Timers (V1 uses basic drop rates).
*   Recipe discovery/purchasing, Crafter NPC implementation, and crafter leveling.
*   Signature blocks and Signature sets.
*   Base Shell Variants (V1 uses a single level bracket of base shells).

---

## V2 Prototype: The AI & Hub Loop

**Goal:** Extend autonomous party behavior, prove the deterministic crafting loop, and test long-term Hub progression.
**Party control.** Continue the [management format](#playable-format). The player can customize Tactical Directives for every party member and issue temporary orders during pause.

### In Scope (Must Build)
*   **Tactical Directives:** Build on the V1 editor. Expand coverage of conditions, actions, threat evaluation and autonomous ability use.
*   **Progression-Based Enemy Generator:** Shared actor attributes and combat formulas with authored enemy presets. Average active-party character level at mission launch supplies the initial progression reference; Easy/Normal/Hard adjust challenge and rewards around Normal. Freeze the selected baseline for the whole mission, including later spawns. Historical snapshots, roster resets, and gear/passive damping are retired. Curves, traits, difficulty values, and rewards remain tuning work in [Enemy Generation](Enemy-Generation.md).
*   **Hub Crafting Bench:**
    *   Forge T0 Base Shells using Scraps + basic Materials.
    *   Forge Affix Blocks using Scraps + specific Expedition Materials.
    *   Deterministic composition (snapping blocks to shells).
*   **Crafter NPCs:** Static Blacksmith, Tailor, and Woodworker NPCs with Crafting XP and progression-gated production capabilities. [Hub Economy & Crafting](Hub-Economy-&-Crafting.md) retains the prior level/quality examples and the open mapping to component variants, composed-item quality, and paired Ability Point purchases.
*   **Factions & Contracts:** Factions A, B, and C. Expedition contracts that reward specific Expedition Materials and Reputation.
*   **Recipe System:** Basic recipe discovery through Salvaging analysis supplies knowledge for NPC crafting. Gold purchases are a secondary source. Exact V2 recipe coverage and analysis rules remain to be authored.
*   **Pity Timers:** Bad luck protection on the general expedition loot table. Count individual eligible equipment drops; a tier-or-higher result resets that tier's counter. Provisional T2/T3 streak thresholds are 5/10 below-tier drops, forcing the next eligible equipment item once reached. Respect tier-availability gates; full semantics and open persistence/eligibility work live in [Loot Generation](Loot-Generation.md).
*   **Vendor Refresh:** [Calendar](Calendar.md)-based natural restocks (initially every three days) and Gold-paid "Scout Fee" forced refreshes. Paid fees escalate until the natural restock resets them; exact costs remain for testing. Full calendar/recovery implementation milestones still require scoping; the agreed [Recovery & Injuries](Recovery-&-Injuries.md) framework does not expand V1 automatically.
*   **Base Shell Variants:** Introduction of higher-tier base shells (e.g., Cold-Iron, Shadowweave) for higher-level zones.
*   **Player-Facing Salvaging:** Inventory interface for breaking down loot into Crafting Scraps, player-owned skill progression, and basic recipe discovery through analysis. Follow the confirmed Hub/between-fights access rule and per-source-item XP baseline. Advanced shell/block recovery milestones remain unassigned.

### Benched (Wait for V3)
*   Signature blocks and Signature sets.
*   Full skill/ability expansion (V2 still relies heavily on the V1 skill matrix, plus a few new additions to test AI).
*   Advanced crafting/reforge mechanics.

### Idle Functionality Review Checkpoint

Full-party automation starts in V1 under the [management format](#playable-format). Use V2 to evaluate how well average party level predicts difficulty across different skill histories, permanent growth and equipment strengths. Whether to retain autonomous runs as a separate release option remains open.

---

## V3 Prototype: Content, Polish & Endgame

**Goal:** Full game loop, advanced mechanics, endgame build diversity, and art/audio integration.

### In Scope (Must Build)
*   **Signature Layer:** Introduction of manually authored Signature blocks, Signature sets, and Bespoke items.
*   **Full Skill & Ability Expansion:** Rolling out the remaining weapon types (Axe, Dagger, Whip, etc.), magic schools (Frost, Lightning, Shadow, Blood, Dark, Nature), and utility skills.
*   **Advanced Crafting:** Reforge mechanics, hub-side composition tweaking.
*   **Full Enemy Roster:** Boss mechanics, CC thresholds, enemy Tactical Directives, and vulnerability/resistance matrices.
*   **Art & Audio Pass:** [Selected visual direction](Art-&-Audio-Direction.md#production-direction) after art testing, telegraph readability, combat log audio cues, and atmospheric sound design.
*   **Item Levels & Scaling:** Finalizing the mathematical curves that tie base shell stats to the enemy threat curve.

## Prototype Scope Notes

The V1 loot/economy scope is the minimum needed to validate drops, equipment, and combat math. V2's Hub loop adds the crafting UI, recipe system, material inventory, and crafter implementation together. Factions/contracts require their own interfaces, reputation tracking, and reward tables. Pity and rotating vendor stock should be tuned using playtest data from the basic drop loop.

The former appended loot scope is consolidated into the version lists above. Its V1 inventory salvage button, fixed +10-scrap example, and V1 crafter-presence statements are superseded; the retired proposals are recorded in [Open Questions](Open-Questions.md). The advanced crafting/reforge scope in V3 does not defer V2's basic crafting loop.
