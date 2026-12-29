[Home](Home.md) > [Dungeon & Mission Design](Dungeon-&-Mission-Design.md)

# Dungeon & Mission Design

Follow the [release content rules](Art-&-Audio-Direction.md#production-direction) for dungeon layouts and art.

Dungeons should support multiple routes, possibilities, entrances, and exits. Different missions within the same dungeon should have distinct objectives and route experiences, with familiar rooms reused where appropriate. The [mission-first listing](Interface-Design.md#mission-selection) identifies the location and rewards.

**Prototype direction.** Use one large reusable dungeon. Blackrock Spire in World of Warcraft is the structural reference. Vary the entry, objective location and exit so expeditions can share some rooms while exploring different parts of the complex. Use [The Bellworks](bellworks/README.md) as a replaceable prototype design. Keep the actual geography separate from mission assignments.

## Opening difficulty

**Confirmed direction.** Level-one encounters should be forgiving enough that maintaining threat is unnecessary for success. Generate and display threat normally. Let the player experience initial skill gains, ability reveals and Ability Point purchases before threat control becomes important.

**Provisional pacing.** Ramp the danger quickly, aiming for meaningful threat management by the second expedition through the same dungeon. That expedition may contain the first boss. Test naturally earned threat tools, including the optional [Shield Taunt](Threat-&-Targeting.md#early-threat-access), before introducing encounters that punish uncontrolled targeting. The exact XP curve, boss placement and encounter values remain open.

Use the [party positioning target](Tactical-Directives.md#repositioning) when assessing ordinary encounter layouts and healing range.

## Dungeon and Mission Roles

When referring to an activity, mission, expedition, and dungeon run mean the same thing; each costs one day under [Calendar](Calendar.md). A contract is a separate objective. "Dungeon" also names the fixed location that supports multiple runs, as used below.

- A dungeon supports more than one mission rather than functioning as a single fixed route through its content.
- Multiple entrances/exits and route choices support different mission experiences.
- Higher-level [Cartography](Cartography.md) can unlock alternative player-chosen entrances. Exact discovery prerequisites and permitted entrances for each mission remain open.
- [Hub Intel](Hub-Intel.md) describes the selected mission's expected enemies and, at higher progression, boss capabilities and mechanics.

On reaching an available exit, evaluate [withdrawal or successful completion](Recovery-&-Injuries.md#failed-expeditions) using the objective state. Abandonment does not require an exit. Like a wipe, it forfeits this run’s loot and preserves earned XP.

## Fixed Geography and Variable Missions

The dungeon's physical geography is fixed. Placements, objectives, and available entrances/exits vary between missions. This permits different mission experiences within a familiar dungeon without rearranging its physical layout.

[Cartography](Cartography.md) retains discovered geography across missions in the same dungeon. The [Encyclopedia](Encyclopedia.md) holds that map knowledge. Current enemy/chest placements, objectives, and active entrances/exits are mission-specific state, not remembered spawn coordinates. Exact marker update rules and entrance-selection eligibility remain open.

## Travel pacing

**Provisional target from the tablet playtest.** Reduce the time spent traveling between encounters and interactions to roughly half the current prototype duration. Measure travel separately from combat; do not double combat speed or arbitrarily shorten casts, cooldowns or mission interactions to meet this target. The exact movement, regrouping and route pacing adjustments remain open to testing. See the [playtest findings](Phase-3-Playtest-Feedback.md) and [current baseline](Phase-3-Traversal.md#findings).

## Progression and Difficulty

Missions scale with party progression and offer Easy, Normal, and Hard with different expected rewards. Average active-party character level at launch supplies the initial progression reference; Normal is the baseline for balancing progression. Enemy presets use the shared actor stat framework, and the selected progression/difficulty baseline persists for the whole mission. Equipment and temporary effects do not directly raise this level-based reference. See [Enemy Generation](Enemy-Generation.md) and [Loot Generation](Loot-Generation.md).

## Remaining Decisions

- Stable room/route identity and mission-specific placement/availability authoring.
- Mission objectives and how each mission uses the dungeon's routes.
- Entrance/exit selection, unlocks, eligibility, and arrival/departure rules.
- Encounter and boss placement, including how the roster and Intel summaries are authored.
- Fog persistence and matching previously charted areas to the active mission.
- Prototype/content milestones.

## Free-roam expeditions

**Deferred idea.** Revisit a Monster Hunter-inspired free-roam mode after crafting and resource acquisition are better established. Decide whether exploring without an assigned mission offers meaningful resource or discovery opportunities. No change to the confirmed opening expedition loop or first playable scope.

## Multi-group raids

**Deferred idea.** Revisit encounters involving multiple parties after ordinary dungeon play is established. Decide who supplies and commands additional groups and how targeting, healing, threat and rewards work across parties. The [five-character party](Classless-Characters.md) remains the baseline. No raid milestone is assigned.

## Related Pages

[Cartography](Cartography.md), [Encyclopedia](Encyclopedia.md), [Hub Intel](Hub-Intel.md), [Enemy Overview](Enemy-Overview.md), [Loot Generation](Loot-Generation.md), [Hub & Persistence](Hub-&-Persistence.md), [Prototypes](Prototypes.md)
