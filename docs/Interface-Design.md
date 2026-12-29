# Interface Design

## Design direction

**Confirmed.** Design the character sheet and other player-facing interfaces around the intended full game from the management prototype onward. Establish the information hierarchy, screen organization, navigation, inspection and management workflows now. Use neutral controls and [replaceable placeholders](Coding-Principles.md#replaceable-presentation) to test whether players can read the interface, follow controller focus and complete tasks. Defer pixelated UI testing, visual theme and decorative artwork. The final UI style remains open. Preserve [controller-first readability](Art-&-Audio-Direction.md) and accommodate the eventual direct-control game without making its controls a prototype requirement.

The prototype exposes the systems that are actually playable at its current milestone. The full interface design is not authorization to implement deferred systems. Temporary simulation controls and diagnostic tools should remain separate from normal player workflows.

**Party-based CRPG working direction.** Plan the interface around a shared overhead or angled view of the party and nearby combat. Keep the battlefield readable while checking party status, selecting targets and issuing paused orders. Use the same character and party management screens in the Hub and during expeditions. Preserve autonomous play in the [management prototype](Prototypes.md#playable-format). The final camera, 2D or 3D presentation and direct controls remain open.

**Confirmed window model.** Use console-style navigation with one primary window open at a time. Opening another primary window closes the previous one, including service interfaces. Keep contextual tooltips, item details and confirmations within the current window. Navigation and contextual inspection must work on controller. **Confirmed for the prototype.** Opening or switching management windows preserves the current pause state. Players can pause or resume explicitly. Automatic pause on opening selected windows remains a possible later setting.

**Confirmed character-label options.** Wherever a party character is identified, support displaying their name, assigned role, or both where space and clarity permit. Apply the same options across floating indicators, party lists, and compact and full performance views. Role labels reflect current assignments and do not imply a class. Retain a way to distinguish characters with identical or missing roles. The default, whether individual views can override the shared preference, and compact handling of multiple roles remain open.

## Principal screens

**Confirmed direction.** The first playable management loop uses these principal interfaces:

- **Hub:** party preparation, shared inventory, equipment, trading and mission selection as their systems become available.
- **Character Sheet:** a consistent view of an individual character, accessible from preparation and during expeditions. Includes equipment and build information, progression, ability purchases and inspection of combat statistics. Context determines which actions are available, according to the owning mechanics pages.
- **Expedition:** dungeon view, party status, autonomous combat, pause and orders. [Party Tactics and role assignments](Tactical-Directives.md#party-tactics-and-role-assignments) persist and can be changed during play. Individual presets and the [full functional editor](Tactical-Directives.md#prototype-scope) are available from the first playable.
- **Expedition Results:** outcomes, XP, loot and other results defined by [Combat Feedback](Combat-Feedback.md#expedition-results).

Use a separate diagnostic inspector where needed to investigate simulation decisions. Player-facing explanations of stats and combat events should remain useful in the full game.

## Hub interface

**Confirmed direction.** Present the full-game Hub as an illustrated settlement with selectable locations and direct menu access to its services. Keep D-pad navigation available without requiring traversal. In the management prototype, use the same functional navigation with a neutral background and only implemented services. Keep the illustration replaceable.

**Confirmed design goal.** Make service NPCs feel like characters with their own identities and progression. Their interfaces should communicate the individual behind a service and make relevant NPC-owned skills inspectable. Respect the existing separation of recruit, player and Hub NPC progression in [Hub Economy & Crafting](Hub-Economy-&-Crafting.md). **Confirmed.** Present a service NPC's character-like skills and progression sheet as a tab on their normal service interface. Reuse Character Sheet components as appropriate. Keep the service itself immediately accessible. Exact tab contents, skill purchases and detailed NPC progression remain open.

### Mission selection

**Confirmed.** Use a mission-first listing inspired by Monster Hunter's quest selection, rather than grouping all missions under dungeon names. Each entry identifies the mission objective, dungeon/location, and clear reward information. Distinguish assured completion rewards from possible loot. Preserve intelligence restrictions on undiscovered information. Selecting a mission opens expedition preparation.

Faction functionality is planned for a later milestone. Reserve a place for it in the selection flow without adding faction contracts or reputation to the first playable. See [Factions](Hub-Economy-&-Crafting.md#factions) and [Mission design](Dungeon-&-Mission-Design.md).

### Expedition preparation

**Confirmed.** Keep individual Tactical Directives in each character's Character Sheet Tactics tab. The Party tab of expedition preparation provides a Character Sheet button and a Tactical Directives button on each character row. The latter opens that character’s Tactics tab directly. Both use the existing Character Sheet. Present shared [Party Tactics and role assignments](Tactical-Directives.md#party-tactics-and-role-assignments) separately from individual rules.

Keep Launch Expedition available across every expedition preparation tab. Use the current persistent party configuration, including any changes since the last run. Do not require players to visit each tab before launching. Existing mission eligibility and launch rules still apply. The exact tab contents remain open.

## Expedition HUD

**Confirmed.** Provide a controller-accessible Party interface during expeditions with each member's Character Sheet and Tactical Directives shortcuts. Provide access to the same Party Tactics controls and role assignments used in preparation. Edit shared settings and roles on the fly, including during tactical pause. Individual rules can be edited there using the same editor as in the Hub. Changes persist into later encounters and the Hub according to [Party Tactics](Tactical-Directives.md#party-tactics-and-role-assignments). Respect normal ability, equipment, and roster restrictions. Exact shortcut bindings remain open.


**Confirmed for the prototype.** Give every party member the same status display and selection behavior, including the starting character. All members follow Tactical Directives. Omit a dedicated player-only health and resource panel. Use this equal treatment as the [working direction](Design-Principles.md) for subsequent interface design.

**Controller-first controls.** Use Dragon Age, Final Fantasy XII, Kingdom Hearts and Tactics Ogre: Reborn as control references. Prioritize D-pad navigation throughout the interface. Start toggles [tactical pause](Combat-Timing-&-Actions.md#pause-commands) and Select opens the game menu. The camera follows the selected party member. Highlighting or targeting an ally or enemy leaves the camera with that member so browsing targets keeps the battlefield stable. Selection keeps Tactical Directives running. Support party selection, inspection, [paused commands](Combat-Timing-&-Actions.md#pause-commands) and targeting entirely by controller. Direct player control is deferred. **Prototype touch pass.** Direct touch and mouse share the same command and editor logic without requiring a virtual gamepad. See [Touch and mouse controls](Touch-Controls.md) for gestures, camera behavior and current coverage.

**Confirmed revision, pending implementation.** Travel and combat use the same continuous dungeon view, with shared party representations, selection, HUD and camera follow; there is no separate schematic travel view. This does not change the existing autonomous exploration or discovery rules, nor does it rule out a separate optional map later. The latest combat log message immediately above the party strip opens the full Combat Log when tapped or clicked; retain controller-accessible navigation. See the [tablet playtest findings](Phase-3-Playtest-Feedback.md).

**Prototype.** Always display the floating name, health and relevant resources of each visible ally and enemy, including undamaged enemies. Show cast bars while casting and buffs and debuffs on selection. Test a crowded melee with a full-health enemy casting behind the tank. Keep [combat telegraphs](Combat-Feedback.md#telegraphs--readability) readable.

**Full game.** Allow separate ally and enemy settings for names, health and resources. Each offers Always, When damaged and Never. Default to Always for allies and When damaged for enemies. Show cast bars while casting and buffs and debuffs on selection. Hovering or selecting temporarily reveals the full display regardless of visibility preferences. Controller users must have equivalent inspection access.

**Proposed controller layout.** Use D-pad directions to navigate menus, move between units by screen position and place ground orders. In a list, use up/down for rows and left/right for adjacent tabs or fields. On the field, highlight a unit first and confirm party selection explicitly. During a command, narrow navigation to valid targets. X inspects and Y opens the Character Sheet. Bumpers cycle party members in observation mode or valid targets during targeting. Keep sticks optional for fine positioning and camera movement.

**Test.** Follow the healer, pause, target a wounded tank, inspect the target, confirm a heal and resume using only digital inputs. Verify the camera remains with the healer. Repeat with two overlapping targets and a ground movement order.

**Open.** Choose indicator placement and test the remaining button mappings. See [pause rules](Combat-Timing-&-Actions.md#pause-commands) for confirmed A, B and Start behavior.

### Party intent

**Confirmed.** During tactical pause, show the entire party’s current intent by default, including autonomous actions and confirmed orders. Offer a selected-member-only view. During live combat, default to the selected member for these aids to reduce clutter. Keep the usual party and enemy status indicators visible according to the HUD settings.

Let players independently toggle target lines, movement paths, current ability icons, numbered destinations for queued movement orders and [Directive explanations](Combat-Feedback.md#tactical-directive-explanation). Preserve [combat telegraphs](Combat-Feedback.md#telegraphs--readability) in every view. Focus changes affect the display only.

**Test.** Pause while a healer casts on the tank and a damage dealer moves out of a hazard. Queue another move. Check that the current target, current path, queued destination and hazard remain distinguishable. Switch to the selected-member view, then resume and verify that the orders remain intact.

### Enemy intent

**Confirmed.** During tactical pause, use the same indicator behavior and visual conventions as the party for an enemy’s current target, cast and cast target. Preserve all live telegraphs. Keep future actions, planned movement destinations and enemy decision logic hidden from the player. Developer diagnostics remain separate.

**Provisional.** Try darker variants of each matching party color. Check contrast against dark floors and use a shape or outline cue so allegiance remains clear when colors are hard to distinguish. Test a hostile heal alongside a party heal in the same melee.

### Tactical pause queue

**Confirmed.** Warn when a selected ability costs more resources than the character currently has. Allow confirmation despite this warning. Prevent confirmation if required equipment is missing.

**Proposed layout.** Show each party member's current autonomous action and remaining cast time separately from their queued orders. Use the D-pad to navigate party rows and order slots. Add an order in an empty slot or replace or remove an existing order. Follow the [command rules](Combat-Timing-&-Actions.md#command-rules) for capacity, waiting and interruption.

## Character Sheet

**Partially confirmed.** Detailed page hierarchy, layout, navigation and management interactions remain to be designed. Respect [gear slots](Gear-Slots-&-Silhouette.md), [shared inventory and Hub rules](Hub-&-Persistence.md), [ability purchases and refunds](Abilities-&-Spells.md), [character progression](Core-Stats-&-Progression.md), [skill progression](Skill-XP.md), and [derived stats](Derived-Stats.md). Purchased abilities are known without being equipped; the hotbar and tactical directives are separate ways of accessing them.


### Skills & Abilities

**Confirmed.** Combine skills and ability purchases in one Character Sheet tab. A scrollable skill list selects a detail view showing level, XP, passive bonuses, mastery and associated ability options. Passive-only skills use the same detail view without a purchase list. This keeps progression and its resulting choices together even as the number of skills grows. Ability Points belong to the selected character's shared purchase pool, not the selected skill. See [ability purchase and refund rules](Abilities-&-Spells.md).

**Confirmed.** Show the full authored ability list, effects, required skill levels and Ability Point costs from level one, including choices the character cannot yet purchase. A skill-level unlock changes purchase eligibility rather than concealing a future option. Show the current purchase state distinctly.

**Playtest clarification (pending implementation).** Ability inspection must explain what each ability actually does, clearly distinguish Active from Passive, and show the relevant numerical effect, target/range, resource cost, cooldown, cast or trigger timing, and requirements where applicable. Keep learned abilities inspectable after purchase; include starting/universal abilities even if they cost no AP and are not associated with a trainable skill. Read descriptions and values from the same authored ability data used by the simulation where practical. For example, explain Reinforced Bulwark’s automatic Block mitigation bonus, Taunt’s unique threat adjustment and target switch, and Strong Strike’s next-attack effect and Stamina cost. Passive effects never need a Directive or manual order. Keep this information available through contextual action inspection in the Directive and order pickers as well as the sheet. The flat prototype sheet does not satisfy this tab requirement; see [playtest feedback](Phase-3-Playtest-Feedback.md).

**Confirmed direction.** The default skill view groups trained skills in the order Weapon, Magic, Armor, Passive and other relevant categories, followed by a separate Untrained section. Interpret untrained as a level-one skill with zero XP; once any XP is earned it appears in its normal category. Untrained skills remain inspectable, including their future ability choices. See the [skill catalog](Skill-List.md).

**Confirmed.** Categories can collapse. Weapon support skills appear with Weapon; skills with active utility functions can use a provisional Utility category. Refine classification as the catalog grows.

**Confirmed.** Individual ability purchases and refunds in the Hub take effect immediately without an additional confirmation dialog. Purchases during expeditions require confirmation because they cannot be reversed there. Reset All Ability Points always requires confirmation. Display the selected character and cost or returned points when applicable. The [ability rules](Abilities-&-Spells.md#ability-point-refunds) govern when purchases and refunds are allowed.

**Open.** Decide how to arrange independent ability purchases and indicate availability. The remaining Character Sheet tab arrangement is provisional.


### Equipment Management

**Confirmed.** Provide two complementary workflows: select an equipment slot on the Character Sheet to browse compatible items, or select an item in the shared inventory to compare it against equipment worn by any party member. Both use the same equipment rules and show predicted changes to attributes, derived stats, armor coverage and mastery benefits, and set bonuses where applicable.

**Confirmed.** In the Hub, compatible equipment currently worn by another party member is available for direct transfer. Identify the current wearer and allow a transfer without a separate manual unequip operation. Respect [equipment access and compatibility](Equipment-&-Build-Synergy.md#equipment-access), [gear slots](Gear-Slots-&-Silhouette.md), and [Hub restrictions](Hub-&-Persistence.md). The presentation of the source character's resulting loadout and the exact transfer interaction remain open.

**Confirmed equipment inspection.** Use the same contextual tooltip or dropdown for equipment inspection and comparison in inventory, loot and other equipment lists. Reveal it on selection, controller inspection or mouse hover. Compare with one character at a time, with controls to cycle characters in place. Preserve the same gear compatibility and predicted stat delta rules across contexts.

## Shared Inventory

**Agreed direction, subject to usability testing.** Use a sortable list with item icons, names, tier, and wearer when equipped. Show the party's owned items including equipped gear by default, with a filter to hide equipped gear. Provide category and slot filters, tier and equipped-status filters, and sorting by name, tier, value and acquisition order. Select an item to inspect its properties or compare equipment through the Character Sheet workflows above.

Support an item lock or favorite protection against accidental destructive actions; exact interaction remains open. Support multi-selection for batch selling and, when its player-facing functionality is in scope, [Salvaging](Salvaging.md). The shared view does not expand where gear changes or destructive operations are legal. Preserve the [loot collection rules](Loot-Overview.md#collecting-loot) and distinguish owned inventory from unextracted expedition rewards.

## Expedition results

**Confirmed direction.** Present Summary, Loot and Party Performance tabs. Place Next immediately to the left of Return to Hub. Next advances to the following tab. Return to Hub is accessible on every tab. The Loot tab uses the shared equipment inspection and comparison behavior. The Party Performance tab opens the shared performance view already focused on the expedition being reviewed. See [Combat Feedback](Combat-Feedback.md#expedition-results) for the underlying data.

## Party Performance

**Confirmed.** Provide a live Party Performance window accessible through the regular UI throughout the Hub and expeditions. Reuse the same window within Expedition Results with its scope set to that run. Support party-wide aggregate views, individual views and comparisons of two or three selected characters. Support totals, averages, per-second rates, lifetime and individual expedition views. Data and aggregation rules belong to [Combat Feedback](Combat-Feedback.md#party-performance-records). Do not require separate windows for individual comparisons.

**Confirmed for the prototype.** Offer a toggleable compact performance meter on the expedition HUD, independent of the current primary window. Default to damage per second. Provide controller-accessible filters or tabs for healing per second, threat generation per second and other supported metrics. Use the same data and aggregation as the full Party Performance window. Include a clearly accessible Expand button that opens the full performance window with the compact meter's selected metric and scope. Use the functionality of common WoW combat meters (Details!, Recount, Skada) as references for live rankings and configurable metric and time scope. Keep the interface original. **Confirmed revision:** sort compact meter entries from greatest to least on the currently selected metric (DPS, HPS, TPS, etc.). Exact compact placement and other metric choices remain open.

## Tactical Directives editor

The [first-playable editor scope](Tactical-Directives.md#prototype-scope) includes controller-friendly creation, editing, nested conditions, ordering, toggles and preset management.

**Confirmed.** The Settings button opens these action picker options in order.

1. **Hide unlearned abilities** removes all actions the character has yet to learn from the picker, including both level-locked and unlocked but unpurchased actions.
2. **Allow selection of unlearned abilities** lets players plan ahead by selecting visible unlearned actions. When disabled, visible unlearned actions can be inspected but cannot be selected.

Both settings use the same definition of unlearned. Hiding takes precedence in the picker. These settings affect new selections only. The Character Sheet retains full visibility and existing rules and presets stay visible in their original positions.

Apply the [existing compatibility checks](Tactical-Directives.md#default-behavior-and-orders) to manually authored rules. Show unmet requirements, skip unavailable actions and restore eligibility when all requirements are met. Changing either setting never grants an ability or changes combat permissions.

**Open.** Choose both defaults.
