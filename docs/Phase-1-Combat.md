# Phase 1 — Ironclad Brute combat laboratory

[Status](STATUS.md) · [Opening encounter sheet](First-Playable-Fixture.md) · [Build sequence](First-Playable-Review.md#build-sequence-and-checks) · [Godot project](../game/project.godot)

**Implemented and tested in Godot 4.8 stable.** Can the same team produce a repeatable fight, explain its decisions and respond to a changed Directive? The first encounter passes those checks. See the [Phase 2 controller room](Phase-2-Combat.md) for the graphical test.

## Run the encounter

Import `game/project.godot` into Godot 4.8 and press F6 with `laboratory.tscn` open. F5 starts [Missing Wages](Phase-3-Traversal.md). The scene runs one simulation, prints a summary in the editor Output panel and exits. A window may briefly appear. The command line provides a detailed trace.

From the repository root, with Godot 4.8 on PATH, run the following commands. Import first on fresh checkouts so Godot indexes the project classes.

```sh
cd game
godot --headless --import
godot --headless res://laboratory.tscn
godot --headless res://laboratory.tscn -- --seed=1 --trace
godot --headless --script tests/verify.gd
godot --headless --script tests/sample.gd
```

The optional shell command `sh tests/check.sh` imports, checks for engine errors, runs the regression suite and verifies the default scene. Set the environment variable `GODOT` to a full executable path if needed. The sample is a separate 200-encounter comparison.

**Try this change.** In the Inspector, open the [Brute resource](../game/content/brute.tres). Expand Party, the second member (healer), Preset, the third rule (triage), then Condition. Change `hp_below` from 70 to 85, save and run with the same seed. Watch when Mending Light first appears and how much Wand practice the healer earns. Restore 70 for regression tests. Alternatively, select the laboratory root and change Combat Seed without modifying the shared fixture.

## Reading the results

In the baseline seed 1 run the tank secures the target at 1.4 s. The Wand hits at 2.4 s, raising the healer to 9.69 threat against the tank's 6.64. This crosses the ranged switch threshold. The Brute switches before the first heal, so extending healing grace alone would not prevent that switch. The healer later starts Mending Light at 9.8 s, restores 30 HP at 11.3 s and generates 45 healing threat. The Brute falls at 14.0 s. All three gain 35 character XP. The tank earns 130 Sword and 130 Shield practice. The greatsword user earns 90 Sword and 90 Two-Handed practice.

The trace prints one JSON object per event alongside the readable report. Compare timestamps, decision rule IDs, skipped rules, targets, combat rolls, effective results, reservations, spending, threat changes and practice awards. Time is in simulation milliseconds. The displayed practice total includes skill levels already earned. The progression object tracks the remainder separately.

### Threshold comparison

[Sample script](../game/tests/sample.gd) used seeds 0–99 twice, changing only the general triage threshold. Emergency and tank thresholds stayed at 25% and 60%. These are independent fresh fights without purchases, travel or prior injuries. The same seed reproduces the same inputs on this build. Changing the chosen actions can change which rolls occur.

| Observation | 70% baseline | 85% comparison |
| --- | ---: | ---: |
| Victories | 100/100 | 100/100 |
| Mean encounter duration | 12.46 s | 12.93 s |
| Runs with any effective heal | 68 | 94 |
| Runs where the Brute changed away from tank | 97 | 100 |
| Runs activating healing grace | 11 | 27 |
| Runs reaching Shield level 2 | 86 | 94 |
| Mean Wand XP | 98.68 | 90.95 |

The group survives frequent target changes here, consistent with the forgiving opening. Compare the next encounter with and without Taunt before tuning the threat ramp. Higher healing priority reduced Wand practice and extended average combat time. Keep the existing baseline for now.

### Isolating weapon speed

The [regression suite](../game/tests/verify.gd) runs both melee users for 16.8 seconds from a common start against a stationary, high-Health target. It removes the normal pickup delay, incoming attacks and travel. Each style earns 168 base XP before hand shares. Strong Strike adds different amounts.

| Starting Stamina | Sword swings | Greatsword swings | Sword modifier XP | Greatsword modifier XP |
| --- | ---: | ---: | ---: | ---: |
| 100 (normal) | 12 | 7 | 120 | 84 |
| 1,000 (test only) | 12 | 7 | 144 | 84 |

With normal resources the combined budgets are 288 and 252, or 144 and 126 per hand skill. The faster weapon earns 14.3% more practice in this controlled case. The swing normalization works. The gap comes from separate awards for consumed modifiers. Longer fights, Stamina regeneration and Dual Wield still need testing before changing that rule.

## Integration notes

- [Content definitions](../game/data/encounter.gd) validate the scenario and references. The Inspector exposes the tuning, party, weapons, abilities and rules. Keep profile resources read-only in combat. [Fighter](../game/combat/fighter.gd) owns the mutable state and duplicates each preset rule for editing.
- [Battle](../game/combat/battle.gd) advances in 10 ms steps, in roster order followed by the enemy. The controller scene accumulates elapsed time and calls `step()` repeatedly, without using animation timing for combat. Pause freezes the simulation. Move To now uses the shared command queue.
- [Directive evaluation](../game/combat/directives.gd) filters subjects and nested all/any conditions, ranks eligible allies and reports skipped priorities. The evaluator uses readiness checks, event wakeups and a 100 ms fallback. Interrupts can only replace lower rules. A missed opener holds routine ally attacks until pickup.
- [Resolution](../game/combat/resolution.gd), [threat](../game/combat/threat.gd) and [progression](../game/combat/progress.gd) are separate from presentation. Practice is credited before defeat XP. A shared campaign, expedition save and mission rewards belong to later stages.

**Implementation assumptions and limits.** The party begins in weapon range on an open floor. The Brute starts on the tank and moves at a provisional 2 m/s. Use a 2 m threat distance boundary. Full armor suits use one type per character. The test includes one enemy, all living allies count as observers, and the attack connects at execution without projectile travel. Skill and character level transitions above 20 are outside this fixture. The original Phase 1 build only modeled the opening action types and purchases. It had no dungeon navigation, line-of-sight obstacles, roster UI, order queue, save writer, status engine or character respec. For subsequent Caster, order and editor tests see [Phase 2](Phase-2-Combat.md#verification).
