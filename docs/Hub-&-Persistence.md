[Home](Home.md) > [Hub & Persistence](Hub-&-Persistence.md)

# Hub & Persistence

The Hub is the between-expedition base for party management, equipment, training, information gathering, recovery, and trade. [Calendar](Calendar.md) owns the day-based loop; [Recovery & Injuries](Recovery-&-Injuries.md) owns the agreed recovery framework. The first playable uses [Hub autosaves](#hub-autosaves).

See [Hub interface](Interface-Design.md#hub-interface) for the illustrated settlement direction and service NPC presentation. The prototype scope below remains unchanged.

## Core Functions

- **Party Management:** Hire, dismiss and arrange the active party before departure. See [opening party progression](Classless-Characters.md#opening-party-progression) for the first companion and hire. See [Classless Characters](Classless-Characters.md).
- **Equipment Management:** Equip and unequip gear and manage the shared party inventory. See [Equipment & Build Synergy](Equipment-&-Build-Synergy.md).
- **Ability Mastery:** Learn discovered abilities and spend the relevant owner's general-use Ability Points. Character purchases are also available mid-run through the Character Sheet; the Hub is not an exclusive character-learning gate. See [Abilities & Spells](Abilities-&-Spells.md).
- **Training Grounds:** Recruits left behind can passively gain Skill XP in a chosen weapon or armor skill. See [Skills & Proficiencies](Skills-&-Proficiencies.md).
- **Hub Intel Upgrades:** [Cartography](Cartography.md) levels qualify [Hub Intel](Hub-Intel.md) improvements. The first enemy-focused purchase pair offers Attack Types versus combined Weaknesses/Resistances; both remain learnable. Later forecasts include mission rosters, abilities/boss information, and mechanics. Cartography directly unlocks [Encyclopedia](Encyclopedia.md) recording independently of purchasing Intel. Intel's owner, leveling, later pairs, and relationship between Ability Points and existing Gold costs remain open.
- **Vendor / Trade:** Buy and sell equipment and manage the Hub economy. Specific trade interactions remain to be designed; no multiplayer trading system is specified. See [Loot Overview](Loot-Overview.md).
- **Calendar:** Each expedition costs one day; the player can also manually pass days. Recovery and scheduled availability use this shared clock. See [Calendar](Calendar.md).
- **Triage:** Treat extracted downed characters, injuries, and eligible persistent curses over short, predictable periods. Routine treatment initially costs time only; improvements are purchased separately, without patient-treatment XP. See [Recovery & Injuries](Recovery-&-Injuries.md).
- **Player-Owned Progression:** [Salvaging](Salvaging.md) and [Cartography](Cartography.md) belong to the player independently of recruits or Hub crafter NPCs, with meta progression passives and no character-training interaction. Salvaging is available in the Hub/between fights; Cartography passively develops map and Encyclopedia knowledge during expeditions. Their detailed progression rules have separate owners.

## Expedition planning

The [expedition preparation interface](Interface-Design.md#expedition-preparation) supports launch from every preparation tab. Players may review the current [Party Tactics and role assignments](Tactical-Directives.md#party-tactics-and-role-assignments) before dispatch. Returning to the Hub preserves changes made in the dungeon.

## Hub autosaves

**Confirmed for the first playable.** Autosave committed Hub changes and save once the complete expedition result has been applied. Load back into the Hub. This lets players resume planning across sessions without serializing a live battle. **Deferred.** Saving or resuming an expedition in progress.

Save character identity, progression (including fractional growth and practice), learned abilities and spent points, roster, equipped items and shared inventory. Preserve individual Directive lists, player presets, Party Tactics, role assignments, discovered geography, the calendar and recovery deadlines. Keep each item instance in one location. Save the player's discoveries separately from each mission's current enemies and loot.

**Proposed implementation.** Keep one versioned campaign checkpoint using stable IDs. Write a replacement separately, validate it and retain the last good checkpoint if saving fails. Show failed saves and allow retry. Finish pending Hub writes before departure. Loading after an interruption mid-run returns to the last successful Hub checkpoint. Unsaved progress from that run is lost. Explicit abandonment and a wipe are resolved outcomes and use the [failure rules](Recovery-&-Injuries.md#failed-expeditions).

Apply the result once, including its unique run ID, retained progress, purchases, permitted loot, [calendar advance](Calendar.md#day-advancement) and recovery. Save this state as one unit. Reopening the results view or retrying a failed write must never apply that result again. Load by validating references and rebuilding derived values. Exclude temporary combat state, pending commands, threat, uncommitted edits and unextracted items.

**Acceptance checks**

- Equip the reward, edit a nested healer rule, save a preset, restart and launch again. Verify the equipped item exists once, the rule priorities survived, and stored map knowledge does not reveal fresh loot.
- Start on Day 5 and wipe after a skill gain, an ability purchase and a loot pickup. Reload on Day 6 with the skill and purchase intact and the pickup gone. Pass two days with a restart between them. Confirm recovery on Day 8.
- Compare withdrawal and completion. Keep extracted items in both and award completion only for success. Simulate a failed write and retry, then reopen results and verify a single day advance and no duplicate XP or rewards.

## Party Swapping

Change the active party in the Hub between expeditions. The [earlier direct-control rules](Classless-Characters.md#direct-control--the-party) remain under review. During the management prototype every party member follows [Tactical Directives](Tactical-Directives.md).

Five characters is the active-party limit, not the total roster limit. One or more benched characters can support alternative builds, Hub training, and treatment absences. [Classless Characters](Classless-Characters.md) owns this small-roster direction; no exact total roster cap is selected.

## Mission Progression Reference

At mission launch, use the average character level of the active party as the initial progression reference for enemy presets. Apply the chosen Easy/Normal/Hard profile, with progression calibrated around Normal. Retain that baseline for the full mission, including later spawns.

Party changes affect the next mission's launch calculation. Reserve hires do not affect the active-party average. Gear, passive effects, temporary statuses, player skills, and Encyclopedia material rewards do not directly enter this level-based reference. Historical snapshots, immediate Hub-swap resets, and 0.5 gear/passive damping are retired.

See [Enemy Generation](Enemy-Generation.md) for the accepted plan and open tuning work. Encyclopedia records retain general enemy knowledge rather than exact values from an earlier mission.

## Training Grounds

Assign recruits outside the active expedition party to a chosen weapon or armor skill. They gain Skill XP while the active party is away. Training rates and the interaction of idle training with permanent combat-earned growth bonuses require a separate design decision. Paid catch-up limits and earned-versus-bought growth rules remain in [Skills & Proficiencies](Skills-&-Proficiencies.md) and [Derived Stats](Derived-Stats.md).

## Prototype Scope

- **V1:** Basic equipment management, shared inventory, selling and buying from a static five-item vendor, the salvage backend hook, and the [full functional Tactical Directives editor](Tactical-Directives.md#prototype-scope). See [Prototypes](Prototypes.md) for companion test scope.
- **V2:** Expanded Directive vocabulary, the progression-based enemy generator, crafting bench, crafter NPCs, recipes, factions/contracts, vendor refresh, and salvage UI.
- **V3:** Advanced reforge and the later signature layer.

See [Prototypes](Prototypes.md) for the authoritative build scope. Listing a planned Hub function here does not automatically add it to V1.

## Related Pages

[Classless Characters](Classless-Characters.md), [Enemy Generation](Enemy-Generation.md), [Hub Economy & Crafting](Hub-Economy-&-Crafting.md), [Open Questions](Open-Questions.md)
