# First playable scope and architecture review

[Status](STATUS.md) · [Confirmed loop](Prototypes.md#first-playable-management-loop) · [Implementation principles](Coding-Principles.md)

**Design review of 03a3e88.** The question is whether a player can explain a party decision, change something in the Hub and see the consequence on a second expedition. The confirmed scope now includes the full Directive editor, the provisional opening encounter baseline and Hub autosaves. Technical choices below remain recommendations for implementation. Existing milestone commitments still live in Prototypes. See the [simulation report](Phase-1-Combat.md) and [controller room report](Phase-2-Combat.md) for implementation and test results.

## Recommended playtest

1. Select **Missing Wages** on the mission board. Show location, objective and guaranteed reward. Inspect the three level-one adventurers, their equipment, presets and roles. Launch from any preparation tab.
2. Observe a hands-off run through [the payroll wing](bellworks/README.md). The tank initiates. At the Weigh House, watch the Brute acquire a target and the healer react. At the Ledger Office, see who stands in the Ember Caster's marked area. The group must have a reasonable chance to finish without manual rescue or Taunt. Recover the ledger and exit through North Lift.
3. On return, explain one choice with the matched rule and skipped alternatives. Check the outcome, loot, day, shared XP, each character's practice and stat changes. Equip a reward and preview its numerical effect. Use the editor to change the healer’s threshold or priority, then inspect the new rule on the next run.
4. Run the same mission with the same team. Verify the equipment change against a stat breakdown before the first attack. Pause on a telegraph, order the threatened member clear, resume and watch their preset take over again. Compare the combat log and results. Repeat the test with the optional Archive branch enabled.

**Separate the causes.** Progress, gear, route and manual intervention can all change run two. For a balance comparison restore the same pre-encounter snapshot and seed, then change one variable. For the continuous two-run test preserve actual earned progress. Never infer a gear effect solely from a faster clear.

**Expansion gate.** A controller-only player must be able to complete the loop, explain one decision and its consequence, and recover from a failed run without restarting. Review failures, iteration cost and readability on handheld before adding Under the Bell. No assumption of a long-term grind follows from replaying this fixture.

## Scope boundary

| Area | First playable recommendation | Follow-up |
| --- | --- | --- |
| World | One mission, two fixed encounters, one optional chest, simple clues, objective and exit interactions | Second route and boss after the loop. Additional routes, Intel, difficulty scaling and content later |
| Party | Fixed [starting trio](Prototypes.md#first-playable-management-loop), complete functional [Directive editor](Tactical-Directives.md#prototype-scope) (confirmed), change roles and supported Party Tactics during a run, reversible manual orders | Expand the supported conditions, targets and actions as content grows |
| Combat | Independent swings and GCD, ordinary defenses, threat, Mana, Stamina, healing, one telegraph, downing and wipe | Other V1 ability tables, status suites, stealth, interrupts against enemy casts and remaining enemy fixtures follow separately |
| Progression | Both XP streams, adjustable rates, attribute growth, Ability Points, one purchasable pair, Hub refunds and a direct equipment comparison | Extend trees and tune growth after observing real histories |
| Interface | Functional Hub, Character Sheet, HUD, pause queue, one results view with three tabs, compact meter with expansion into the same statistics | Lifetime and multi-run analysis, broader configuration, final presentation can follow |
| Persistence | [Hub autosaves](Hub-&-Persistence.md#hub-autosaves) for party changes and settled results | Mid-expedition saving and resumption deferred |
| Economy | Fixed mission reward, optional collectible, shared inventory and retained versus lost items | Complete V1 drop generator, five-item vendor and debug salvage separately. Keep faction work, crafting, injuries, direct control and free roam outside this cut |

**Resolved scope decision.** Bring the full functional editor into the first playable. Reuse the same registered target, condition and action definitions for authored presets and custom rules. Keep the initial vocabulary small and include nested conditions, preset management, independent character lists, validation, persistence and controller editing. This tests player-authored behavior without delaying it until V2.

## Findings that affect the build

- **The map has five reachable rooms for Missing Wages.** The direct route is 06 → 07 → 02 → 03. The Archive detour is 02 → 01 → 02. This fork tests optional exploration after reaching the objective room. Test unknown-objective navigation separately. The [mission record](bellworks/missions.json) contains goal IDs and free-text actions. The sign, interaction rules and completion reward appear in the brief. Author explicit clue, interaction and reward data before wiring the mission. A room number known to the game must never become a hidden bearing for the party.
- **A wipe can strand all three characters.** Include the existing [Pass Day](Calendar.md#return-and-treatment-timing) action if using normal downed recovery. A Day 5 wipe returns on Day 6, recovery ends Day 8, and passing days awards no XP. The recovery timer is sufficient here. Keep injuries deferred. The alternative of immediate recovery would require an explicit test exception.
- **The reward needs a legal item.** The [seed affixes](Affixes-&-Modularity.md) have a weapon Minor but no armor or jewelry Minor. Propose a T1 Sword with Keen Edge (+2 DEX), matching the existing sword's base stats. This gives a predictable comparison without rigging normal drops. Use a separately tracked chest item to test withdrawal and loss. Validate the eligible pool before enabling procedural drops.
- **The starting team reaches beyond the eight V1 tables.** Track Two-Handed, Medium Armor, Wand and Focus from their first qualifying use. A missing purchase table must not prevent practice. The Recruitment Lab offers growth checks but uses synthetic training histories. The expedition must generate those histories from real actions.
- **Fixtures still need numbers.** [Enemy Catalog](Enemy-Catalog.md) specifies some resistances and traits. It lacks enough values to predict survival. A connected map, a working damage formula or a passing lab test alone cannot establish playable balance.

## Ability review before Godot work

**Confirmed staging.** Follow the [staged review requirement](Prototypes.md#v1-prototype-the-math--mechanics-sandbox). Review the opening subset before starting Godot. Review each remaining V1 batch before its implementation, incorporating playtest evidence as it becomes available. Keep the [ability review queue](Ability-Tag-Assignments.md#review-queue) intact. The batches organize review, without approving individual ability values or changing the existing V1 content target.

1. Basic attacks, healing and threat management (opening subset below, including the Shield 2 passive).
2. Additional defensive abilities, mitigation and survivability.
3. Status effects, crowd control and additional combat abilities.
4. Utility, perception and exploration.

Review dependencies earlier when an opening encounter requires them.

| Action | Existing behavior to preserve | Proposed test decision |
| --- | --- | --- |
| Auto-Attack | Sword, Greatsword and Wand are independent weapon attacks. Use [authored profiles](Weapon-Data-Model.md) | Start with 1.4, 2.4 and 1.0 second intervals respectively. Try the low end of the Two-Handed bonus, 10% |
| Strong Strike | Reserve 10 Stamina, consume on next swing, 1.2× guaranteed hit, normal mitigation, one pending slot | Wand compatibility confirmed. Reject duplicate readiness. Cancel releases the reservation. Preserve elapsed GCD. Never grant an extra swing |
| Mending Light | 15 Mana, single target, effective healing generates 1.5× threat. No practice for a fully wasted heal | Living allies only for this test. Try a 1.5 s cast, 12 m range, 30 HP at reference stats, trigger below 70% HP. Use [confirmed cast locks and reservations](Combat-Timing-&-Actions.md#cast-bars--casting-states). Use free Wand attacks between casts when safe |
| Taunt | Optional Shield 2 purchase, usable without a shield once learned | Confirmed instant single-target delivery, normal GCD, threat highest +1 and immediate switch. Provisional 10 m, 10 Stamina, 8 s cooldown. The [forced-target debuff](Threat-&-Targeting.md#early-threat-access) has an adjustable duration defaulting to 0 s. |
| Reinforced Bulwark | Other Shield 2 purchase, improves mitigation | Test +10 percentage points to Block mitigation within existing limits. Both options cost 1 AP each for this trial |

**Deliberate simplifications for review.** Only implement the Light starter in the first test. The full game grants each school's starter. The universal Strong Strike is confirmed for all three loadouts, including the healer’s Wand. Test its Stamina use and Wand/Focus XP when healing demand is low. Keep Bulwark Slam and Bellow out of routine level-one access. The opening team must function without purchases. Other trees still accrue XP. One pair cannot test the eventual cost of competing trees.

**Approved provisional tuning baseline.** Use the [first-playable encounter sheet](First-Playable-Fixture.md) with starting attributes and gear, mitigation and defensive coefficients, attack ranges, regeneration, cast costs and interruption/refund points, enemy Health, damage, cadence, telegraph radius and lead time, grace refresh, between-fight recovery, skill thresholds and award values. Keep the GCD at its existing provisional 1.2 s. Establish whether the selected attack can finish before the next event. Give the player time to walk out of the hazard at base speed. Use a controlled targeting case to exercise healer movement without hard-coding the party role into enemy AI. The Brute has been simulated. The rest of the mission and controller playtesting remain ahead.

## Proposed Godot architecture

Use one Godot 4 project under `game/`, typed GDScript, native scenes, [Resources](https://docs.godotengine.org/en/stable/tutorials/scripting/resources.html) and a small headless test runner. Start with the installed Godot 4.8 stable build as a candidate. No third-party runtime dependency is needed for this cut. Reconsider an add-on when a measured need justifies its maintenance and license review.

| Owner | Responsibility | Boundary to test |
| --- | --- | --- |
| Content definitions | Inspector-editable actor, skill, ability, gear, preset and mission definitions with stable IDs, tuning fields and schema validation | Treat loaded definitions as shared and read-only at runtime. Two actors using the same definition must have independent resources, cooldowns and orders |
| Directive framework | Registered target, condition and action definitions, nested condition trees, editable ordered rule lists and presets | Shared evaluator and editor metadata. New supported abilities need no editor-specific code. Validate compatible combinations, edit isolation and committed changes during runs |
| Campaign | Day, stable character IDs, ownership, progression, loadouts, roles, tactics, learned map and completed run IDs | Start a run from campaign state. Apply one result once. Prevent reopening results from awarding XP or advancing a day again |
| Expedition | Clock, current actors, positions, mission state, knowledge, per-enemy threat, transient loot, command queues and random streams | Isolate a run from UI, art, and later encounters. Explicitly separate the encounter from the expedition |
| Action resolution | One validation and execution path for orders, presets and enemies. Resolve timers, movement, targeting, effects and XP | A manual order changes priority. All sources obey the same costs and legality. Keep a pending attack modifier separate from the three-order queue |
| Presentation | Actor scenes, camera, HUD and one primary window. Read current state and submit player intent | Replace sprites and themes using the [existing check](Coding-Principles.md#replaceable-presentation). Refreshing a view cannot roll a result or execute a command |
| Combat records | Record accepted actions and outcomes once, then derive logs, explanations, compact meter, expanded performance and results | Link events by actor, action, source rule or order, target and simulation time. Reconcile all views to the same run totals |

Keep these responsibilities in ordinary scripts grouped by feature. A single session scene can own the running state. Avoid a global singleton per subsystem. Use the [Hub checkpoint](Hub-&-Persistence.md#hub-autosaves) as the persistence boundary. Test the two-run loop both continuously and with a restart.

### First implementation step

**Recommended.** Use the same simulation for headless tests and the eventual controller scene. Start with a fixed-seed Brute encounter using the [approved trio](First-Playable-Fixture.md#starting-party). Give the simulation the initial combatants, rules, positions and seed. Advance it in fixed steps and collect timed decisions, costs, outcomes and XP. A minimal test runner supplies inputs directly. The later scene sends orders to that same simulation and reads its results.

Verify repeatability with the same seed and inputs. At 60% ally Health, isolate a single heal rule and change its threshold from 50% to 70%. Confirm the decision changes when Mana, range and timing allow. Trace an interrupted heal and a consumed Strong Strike. Check the independent weapon and activated awards and record the effect of attack speed before changing tuning. Defer the graphical editor, save writer and route traversal to their respective build steps.

### Navigation and clock

- Validate existing Bellworks JSON as a fixture, then map it into the same typed definitions used by Inspector-authored content. Keep one editable source per map. Validate portal IDs, closures, references and reachability. Attach encounters and objectives by data, never by checking a room number in gameplay code.
- Use a discovered room graph for exploration decisions. For exact positions use a separate walkable floor and [2D navigation](https://docs.godotengine.org/en/stable/tutorials/navigation/navigation_introduction_2d.html). Restrict travel to revealed connections and sensed frontiers. Validate range and line of sight in world units. Project the ground plane into the angled view only for display and input. A screen-space D-pad direction should select the visible neighbor.
- Use fixed simulation steps and stable actor ordering. Keep the proposed 0.1 s Directive fallback distinct from swing, cast and movement timing. React to qualifying events between fallback checks. Separate random streams for navigation, combat and loot. Record the seed, fixture revision, settings and ordered inputs. Compare repeated runs on the same build, and check results at different rendering rates.
- Tactical pause stops simulation time including casts, resource waits, cooldowns and rate denominators. UI remains interactive. Management screens preserve the pause state. On resume, process confirmed orders, discard unfinished input, and check interruptibility and readiness before cancelling an action. Define ties explicitly and test an order arriving at a cast boundary.
- Proposed tie policy for review: preserve already resolved effects, apply confirmed commands before newly due deliveries at the same unprocessed step, then process actions in stable order. Use timestamps precise enough to distinguish near-completion cases. A cancelled action must never deliver its pending effect.

### Progression and results

Award qualifying practice once per resolved action. Propose applying practice and any crossed skill thresholds before character XP from the same defeat. Keep this order testable because permanent growth depends on training history. Use separate XP multipliers and record both. Keep earned progress and purchases distinct from unextracted loot. A result carries final character changes, retained items, completion rewards and the outcome. Commit this result once and bind the UI to its snapshot.

Use separate totals for effective healing, overhealing, generated threat and forced aggro changes. For an initial DPS/HPS/TPS comparison, divide by the same elapsed combat seconds for all members and exclude pauses and travel. Sum encounter combat time for the expedition. Display no rate before the first combat tick. Treat threat set by Taunt separately from ordinary generation. These definitions remain proposals. Store summaries for history and retain detailed events for the current review. Lifetime retention and history limits remain open.

### Build sequence and checks

| Step | Question and evidence needed to continue |
| --- | --- |
| 1. Headless encounter | Can we explain each outcome? Run the trio against a Brute with a fixed seed. Verify swing timing, modifier costs, threat, effective healing and XP. Exercise the evaluator with nested conditions and priority changes. Test a missed opener followed by a successful tank pickup |
| 2. Controller combat room | Can the player intervene? With the Ember Caster, pause, move the healer outside the telegraph, resume and inspect a return to routine. Check that cancelling Mending Light releases reserved Mana, preserves the elapsed GCD, releases movement and attack locks, and grants no XP or heal. Check the same encounter hands-off. Exercise the full editor with controller input, including a committed change while paused. Test camera focus, queued order expiry, auto-pause and the sprite swap |
| 3. Mission traversal | Can the group complete the objective without steering? Verify the sign, optional detour, backtracking, exit and unreachable-target feedback. Moving a hidden objective must leave decisions unchanged until evidence appears |
| 4. Two-run loop | Can a Hub change be verified on return? Test resupply, equipment, growth, results and re-entry with the same characters. Check that character rule edits and saved presets persist across the expedition return. Exercise success, withdrawal, abandonment and wipe. Restart from the Hub, load and relaunch. Check the [save and retry cases](Hub-&-Persistence.md#hub-autosaves) |
| 5. Handheld playtest | Can a player explain what happened with the D-pad and buttons alone? Compare the meter with the log. Check that a large menu preserves pause, selecting a target preserves focus, and an interrupted action explains why it stopped |

**Numerical checks.** Over 16.8 s beginning with the first swing due after one interval, 12 Sword attacks and 7 Greatsword attacks each budget 16.8 times the common auto XP rate before the equal weapon/support split. Compare activated awards separately. If Strong Strike is consumed on every swing, it yields 12 versus 7 additional ability awards. Record that difference before changing balance. A heal restoring 20 of a possible 30 HP generates 30 threat in total, or 15 per enemy against two engaged enemies. For the provisional half-Accuracy rule, 15 Accuracy versus 25% Dodge gives 82.5% to pass the initial hit roll. Apply subsequent defenses separately.

## Decision order

1. Staged ability review and the opening subset/encounter tuning baseline are approved. Treat agreed tuning as replaceable fixtures. Later ability batches require their own reviews.
2. Hub autosaves are confirmed. Resolve routine fixture and implementation details within the approved design.
3. Phase 1 began on request. Use the build checks to determine when to expand. Review cost and playtest evidence before revising any release target.
