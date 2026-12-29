[Home](Home.md) > [Tactical Directives](Tactical-Directives.md)

# Tactical Directives

Tactical Directives are preset or player-authored behavior rules for party members. This is the system previously referred to as AI Directives. Its purpose is to execute the player's strategy predictably and explainably.

**Prototype scope.** The [management prototype](Prototypes.md#playable-format) runs the entire party through Directives. Direct-control rules apply to the later player-controlled experience.

## Party Tactics and role assignments

**Confirmed.** Players can change Party Tactics and individual role assignments at any time, including during combat, while paused and in the Hub. Keep each setting across encounters, expedition returns and future departures until the player changes it. Changing a duty within the active party is separate from [roster changes](Hub-&-Persistence.md#party-swapping). A one-time order temporarily overrides routine behavior. When the order ends, resume using the latest settings.

**Proposed test.** During a run, change Automatic to Pull and assign the wand user as Puller. Give the character a temporary movement order. Check that both changes survive the order, the next encounter and a return trip through the Hub. Verify the shield user still holds Main Tank. Test changing roles mid-pull separately. How to handle an action already underway and an absent assignee remains open.

**Confirmed direction.** Let players set shared expedition behavior separately from each character’s Tactical Directives. This gives the party one plan for travel, regrouping and initiating encounters. Individual rules decide how members act on that plan. [Recruitment roles](Classless-Characters.md#recruitment-and-starting-roles) still describe initial build and preset fit.

**Confirmed hybrid model.** Assignments provide basic responsibilities and coordination. Individual Directives govern how characters carry them out using their available equipment and abilities. Assignments can also provide references for other characters’ rules. The same member can pull and tank, or a ranged member can pull for a waiting tank.

**Open.** Consider separate assignments for leading movement, calling targets and primary healing. Decide how to handle unavailable assignees.

### Management-only directives

**Confirmed scope.** Automatic exploration and [loot collection](Loot-Overview.md#collecting-loot) belong to the management version. In direct play the player explores and collects loot personally. These automation settings are separate from [auto-pause](Combat-Timing-&-Actions.md#auto-pause), which applies to both versions.

### Autonomous exploration

**Confirmed.** Base route decisions exclusively on information available to the player. Use current observations, detected features, [charted geography](Cartography.md), mission clues and any [Hub Intel](Hub-Intel.md) actually disclosed. This preserves the value of exploration. An unknown objective supplies no automatic bearing. Follow clues or search until the party finds it. Apply [mission-specific changes](Dungeon-&-Mission-Design.md#fixed-geography-and-variable-missions) as they become known.

**Working strategies.** Objective-focused favors known paths to mission goals. Balanced investigates nearby opportunities along the way. Thorough explores accessible branches and optional encounters. Every strategy uses the same knowledge and movement rules.

**Confirmed direction.** Compare known routes using exploration strategy, risk tolerance, current party condition, visible opportunities, mission information and exploration history. Break ties between equally desirable routes with seeded randomness so test runs can be reproduced. This applies to navigation only. [Combat target ties](#target-selection) retain their fixed order. Relative weights remain open.

**Deferred.** Set aside advance route planning, waypoints, map-based movement and exploration commands, avoidance zones and rally points. Retain [tactical pause orders](Combat-Timing-&-Actions.md#pause-commands). The management prototype should let us test the party’s decisions without having to steer it through the dungeon.

**Proposed navigation check.** Record the visible alternatives, deciding factors and any tie-break at a fork. Give the party a dead end, a remaining reachable branch and a known return path. Verify that it backtracks and explores the remaining branch without getting stuck or repeatedly choosing the dead end. Repeat with the same seed and observations. A run that cannot progress should expose the reason.

**Proposed test.** Repeat a fork with identical visible clues, settings and random seed. Move an undiscovered objective between branches. The first choice should stay the same until the party learns something different. Then reveal a clue and check that objective-focused routing can respond. On a return visit, verify that the party remembers the corridor without assuming that the previous objective is still there.

### Encounter-specific automation

**Deferred.** Revisit whether players can automate responses to a particular boss ability after learning the encounter. The role of repeated dungeon runs in progression is undecided. Keep this idea outside the current prototype scope. The [two-run test](Prototypes.md#first-playable-management-loop) checks whether a player can learn from a run and adjust the party. It makes no commitment to grinding as a core activity.

### Engagement strategy

**Confirmed.** Engagement strategy is a [Party Tactics setting](#party-tactics-and-role-assignments). This determines where the party intends to fight. The Puller assignment determines who initiates. Either the tank or another character can initiate under either strategy.

- **Advance** brings the party forward to fight near the enemy.
- **Pull** holds the group back while the Puller draws the enemy toward it.
- **Automatic** lets the party choose between Advance and Pull for each encounter based on nearby enemies.

Both approaches follow [tank pickup](#pulling-and-tank-pickup). Normal [pursuit limits](Threat-&-Targeting.md#leashing) still apply.

**Proposed test.** Compare an isolated enemy with one near a visible patrol. Have Automatic favor Advance for the first and Pull for the second if withdrawal can isolate the target. Explain the choice using information available to the party. Exact criteria, fallback behavior and the default setting remain open.

### Risk tolerance

**Provisional.** Explore Cautious, Balanced and Aggressive as a separate Party Tactics setting governing acceptable risk. Test a ranged enemy that stops outside the tank’s reach. Can the Puller use cover to draw it closer without exposing the group to a patrol? The default, specific fallback actions and any individual overrides remain open.

### Pulling and tank pickup

**Confirmed direction.** The Puller initiates contact. When another member pulls from range, the Main Tank waits until it can intercept the intended enemy without attracting a larger group. The tank then gains aggro through ordinary actions. The other members, including the Puller after the opener, hold routine attacks until the tank has aggro. A tank pulling directly can meet both responsibilities in the same action. Use [actual targeting and threat](Threat-&-Targeting.md#threat--aggro-enemy-side) to check the result. A tank attack by itself does not guarantee a target switch.

**Proposed test.** Use the starting healer’s Wand for one shot, then stop firing and draw a melee enemy back to the waiting shield user. Verify that the greatsword user holds even after a tank miss. Repeat with the shield user initiating. Check that ordinary combat can begin without Taunt. Log who is waiting, why, and which enemy the tank has secured.

**Open.** Test a shared hold position for the group and an interception point within the enemy’s pursuit area. Decide when emergency healing or defense can override the wait, how to handle unexpected enemies and how to end a failed pull if the target stays at range or resets. Consider exposing pull progress to individual Directives.

### Party focus target

**Proposed test.** Let the shield user lead, pull and tank. Assign the greatsword user to call targets and the wand user to heal. With two enemies engaged, check that the tank can turn to protect the healer while the group finishes its original target. A temporary target switch should be distinguishable from deliberately changing the focus. This test needs multiple enemies and can follow the [initial solo pulls](Prototypes.md#first-playable-management-loop).

## Default behavior and orders

**Confirmed.** A role preset is a starting set of Tactical Directives. Presets and custom lists use the same [evaluation rules](#rule-evaluation). This lets companions contribute immediately and lets players inspect and adjust the behavior they already know.

[Recruitment](Classless-Characters.md) supplies the starting preset. From the first playable, players can modify that recruit’s set, build a new one from scratch or apply another preset. Changing presets does not teach abilities or bypass equipment requirements.

**Orders.** An explicit order temporarily overrides routine behavior under the [manual interruption rules](Combat-Timing-&-Actions.md#command-rules). While an order waits, no new autonomous action begins. Resume autonomous behavior when the order queue empties. See [party control](Classless-Characters.md) and [pause commands](Combat-Timing-&-Actions.md).

**Preset compatibility — confirmed.** Players can apply a preset even when a character lacks a required ability or item. Keep each affected Directive visible in its original position, show all unmet requirements and skip it during evaluation. Other eligible rules continue to work. When the character meets all requirements, restore eligibility in place. Preserve any explicit player-disabled state. Recheck compatibility after ability and equipment changes. This preserves the player’s plan and shows what the recruit still needs.

**Validation.** Apply a preset with a rule requiring both an unknown ability and missing gear. Learn the ability and verify that the gear warning remains. Equip the gear and verify that the rule becomes eligible without reapplying the preset. Unequip it and check that the rule becomes unavailable again.

**Open.** Complete the rules for the [starting roles](Classless-Characters.md). Test an autonomous pull first. Revisit companion support for direct play later.

## Default healer

**Confirmed.** Prioritize healing and maintain a safe distance. When healing demand is low, contribute damage while preserving enough Mana to respond to injuries.

- Cast an offensive spell only if the Mana remaining after its cost meets or exceeds the reserve. Healing can spend the reserve.
- Use [free auto-attacks](Weapon-Data-Model.md) when safe and in range, even at low Mana. A Wand can attack from range. A Staff user never closes to melee solely to auto-attack.
- Both loadouts can cast offensive spells. More elaborate responses to incoming damage can be explored through custom Directives.

**Open.** Set the reserve and healing thresholds during tuning. Normal [cast locks and cooldowns](Combat-Timing-&-Actions.md) still apply.

**Planned test.** Repeat a pull with each weapon. Check the healer’s position, try an offensive cast exactly at the reserve boundary and another that would cross it, then injure an ally. Verify that the healer can spend reserved Mana and record any delay from an earlier offensive cast.

## Rule evaluation

**Agreed direction.** Evaluate Directives from highest to lowest priority. Each rule identifies a subject, conditions and an action. Skip a rule if its conditions fail or its action is unavailable. Support simple and compound conditions from the start. For example, cast Mending Light on the Main Tank when their health is below a threshold and the healer has enough Mana to cast. Support nested condition groups from the first playable, using the same reusable condition definitions.

**Prototype decision.** Allow unlimited active Directives per character by default. This lets us observe how many rules different builds naturally use before deciding whether a limit creates worthwhile trade-offs. Retain a configurable test limit. The release policy remains open.

**Proposed comparison.** Run the same encounter with the same build and priorities, first unrestricted and then with ten active rules. Preserve the full list between trials. Arrange for only the eleventh rule to be eligible and verify its behavior in both runs. Record whether the limit created a meaningful decision or required a repetitive manual order.

### Evaluation timing

**Provisional pending testing.** Use hybrid evaluation without artificial reaction delay. Evaluate Standard rules when the character becomes available to act. Recheck Interrupts immediately on relevant combat events such as damage or a status change. Check positioning periodically and use the same interval as a fallback for missed changes. Start at 0.1 seconds of simulation time, independent of rendering. Every check respects [priority and action legality](#directive-types), including during cooldowns. Rechecking alone never grants another action.

**Validation plan.** Trigger a legal emergency heal just after a periodic check. Verify the Interrupt responds to the event before the next check. Suppress that notification in a second trial and verify the fallback catches the still-active condition at the next check. Test simultaneous notifications for duplicate actions. Compare response times and evaluation cost at different rendering rates and rule counts before fixing the interval.

### Directive types

**Confirmed.** Keep one ordered list. Use two rule types with the same subject, conditions and action. List position sets priority. The type determines when the rule can take over.

- **Standard** competes when the character is ready to choose a new action.
- **Interrupt** also checks during an ongoing autonomous action. The highest-priority eligible Interrupt immediately replaces a lower-priority cancellable action, including one started by another Interrupt. Remaining cast time never changes priority. This keeps the player’s rule order predictable. It cannot interrupt itself or a higher-priority action.

This changes the character’s own behavior. It grants no ability to disrupt an enemy cast. [Player orders](#default-behavior-and-orders) retain precedence. Normal [timing and legality](Combat-Timing-&-Actions.md#cast-bars--casting-states) still apply.

**Timing test.** During a three-second heal on a damage dealer, make a higher-priority emergency heal on the tank eligible at 2.7 seconds. Expect the first heal to be cancelled before delivery. Repeat at 0.3 seconds and 2.99 seconds with all other eligibility conditions held constant. A heal already delivered remains resolved.

**Proposed safeguards.** Before cancelling, check whether the new action could start immediately after cancellation. Preserve an ongoing cast that already performs the requested action on the same target. Test a healer finishing a routine heal as the same patient drops below the emergency threshold, then repeat with a different patient in danger. Log the originating and replacement rules.

**Open.** Decide how to handle Interrupts requiring repositioning.

### Target selection

**Confirmed.** Conditions and exclusions narrow the candidate group. Use a single targeting priority to choose among eligible candidates. A fixed target such as the Main Tank needs no ranking. Express additional priorities as separate ordered Directives so the player can inspect and rearrange each decision. If nobody qualifies, continue to the next rule.

**Confirmed target commitment.** Once a targeted action starts, its Directive keeps the selected target until the action completes, fails or is interrupted. A change in candidate ranking alone cannot restart or redirect the action. This applies to healing, attacks, crowd control and other targeted actions. A separate [higher-priority Interrupt](#directive-types) can still take over. Reevaluate candidates for the next action. This prevents fluctuating priorities from repeatedly cancelling casts.

**Target commitment test.** An Interrupt selects the lowest-health ally below 30% and starts healing the tank at 25%. The damage dealer falls to 15% during the cast. Finish healing the tank, then evaluate again. Repeat with a separate higher-priority Interrupt for allies below 20%. If eligible, that rule takes over immediately.

**Illustrative healer test.** Each row casts Mending Light. Assume all candidates are in range and the heal is legal. Thresholds are test values.

| Order | Eligible targets | Selection |
| --- | --- | --- |
| 1 | Allies below 25% health | Lowest health percentage |
| 2 | Main Tank below 60% health | Main Tank |
| 3 | Allies below 70% health | Lowest health percentage |

With the tank at 45% and the greatsword user at 20%, rule 1 selects the greatsword user. If the latter recovers to 35% and the tank remains at 45%, rule 2 selects the tank on the next evaluation. Show the matched rule and target in the log.

**Confirmed tie-breaking.** When selecting a new action, apply the following fixed order only to eligible candidates tied for first under the Directive’s targeting priority. This preserves predictable behavior without another player setting.

1. Keep the current target if it is among the tied candidates.
2. Otherwise choose the nearest of those candidates.
3. Resolve equal distances by party roster order for allies or stable internal ID order for enemies.

**Validation.** With two allies tied at 30% health, keep the current ally even if farther away. With neither targeted, choose the nearer ally, then check roster order at equal distance. Lower the other ally to 29% and verify lowest health takes precedence on the next evaluation. Repeat an equal-distance enemy tie with reversed candidate enumeration and verify the same enemy wins.

### Repositioning

**Design target.** In ordinary encounters the healer should generally be able to cover both the tank and damage dealers. If healing one routinely pulls the healer out of reach of the other, review party spacing, pursuit, ability ranges and encounter layout before adding player settings.

**Provisional direction.** Allow movement preferences per Directive with useful defaults. Test normal repositioning first. A healer can take a short step around an obstruction to restore [line of sight](Combat-Timing-&-Actions.md#positioning--facing) while keeping the tank in reach. Respect explicit Hold Position orders. The exact controls and limits on pursuit remain open.

**Proposed test.** Observe the starting trio through a routine pull without movement overrides. Separately test a distant ally and a blocked sight line. Record when the healer loses coverage, why and for how long. Treat repeated separation on routine pulls as a design issue.

## Established Rules

- The 10-slot hotbar is a separate quick-access interface. Every known ability remains available through the pause Command Menu.
- Pause commands temporarily override Directives, obey normal combat legality, and return the unit to normal Directive behavior when its queue empties.
- Characters' roles emerge from equipment, skills, abilities, and programmed behavior rather than class labels.
- Legal, correctly authored rules must execute reliably. Combat logs explain which rule matched and why an action succeeded or failed.

See [Classless Characters](Classless-Characters.md), [Combat Overview](Combat-Overview.md), and [Combat Feedback](Combat-Feedback.md).

## Authoring and Modularity

Directive presets and conditions/actions are data-driven content authored through Godot Resources and an eventual lightweight visual editor. Behaviors use documented interfaces and registered structured handlers, consistent with [Coding Principles](Coding-Principles.md).

## Prototype Scope

**Confirmed — first playable.** Include the complete functional player editor with a deliberately small initial vocabulary of targets, conditions and actions. Each rule exposes four components: target (subject and optional single targeting priority), condition (including nested groups), action and type (Standard or Interrupt). Priority follows list position. Use the existing rule evaluation and compatibility rules.

- Create, delete, duplicate, reorder, and individually enable or disable rules. Use unlimited slots by default.
- Select actions from the current ability catalog, with the existing unlearned-ability settings. New abilities using supported behavior should appear through their definitions without custom editor code.
- Allow configurable condition parameters and nested groups. Adding a condition or target with new behavior requires one reusable definition and evaluator, available to both presets and the player editor.
- Apply, save and load presets, retaining independent editable rule lists per character. Persist edits between expeditions. Do not change shared authored definitions or implicitly learn abilities.
- Use the same controller-friendly editor in the Hub and during expeditions. Preserve pause state and normal rules for interrupting existing actions. Validate drafts and explain incompatible combinations. Only committed edits affect evaluation at a subsequent valid evaluation point.

**Reason.** Directives are central to what the management prototype tests. Building the complete framework now permits testing player-authored behavior as well as combat balance. Limit authored content to the current playable slice, then extend the vocabulary without rebuilding the editor.

**Validation.** Create a nested-condition emergency heal with controller input, duplicate and reorder it, toggle it, save and apply a preset, and change a threshold during a paused expedition. Verify the next eligible evaluation reflects the change, an already delivered effect stays resolved, other characters' rules are unchanged, and the edited list survives the expedition return. Check missing abilities/equipment and explicit disable states separately.

See [Prototypes](Prototypes.md) for the build boundary and [Interface Design](Interface-Design.md#tactical-directives-editor) for the picker settings. Exact presentation and parameters remain subject to playtesting.

## Related Pages

[Combat Timing & Actions](Combat-Timing-&-Actions.md), [Combat Feedback](Combat-Feedback.md), [Open Questions](Open-Questions.md)
