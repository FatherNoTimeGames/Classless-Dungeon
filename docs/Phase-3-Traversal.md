# Phase 3 — Missing Wages

[Status](STATUS.md) · [Prototype checks](First-Playable-Review.md#build-sequence-and-checks) · [The Bellworks](bellworks/README.md) · [Controller controls](Phase-2-Combat.md#play-the-drill)

**Question.** Can a level-one party discover a mission route, fight, recover the ledger and extract without player steering? Automated runs pass this check. On a handheld, check whether the sign, branch decision and return path are clear enough to explain without opening the log.

## Play the mission

Open [game/project.godot](../game/project.godot) in Godot 4.8. Press F5, then **Start**, **Space** or tap **Begin**. See [touch and mouse controls](Touch-Controls.md) for the equivalent direct interactions. The launch scene is [mission.tscn](../game/expedition/mission.tscn). The first departure uses Objective exploration and a notification for Marked Fire. The isolated [rescue drill](Phase-2-Combat.md) retains its own alert choice.

1. Watch the party enter through Cart Gate, engage the Brute, read the north sign and face the Caster. The ledger requires a safe interaction. The exit is a separate destination.
2. Open **Select / Tab → Party Tactics**. Set Exploration to Thorough using left or right. Change it before the ledger interaction finishes to affect this run's fork. Confirmed travel legs finish before the next decision. Start pauses travel or combat. Management menus keep the existing clock state.
3. Check the Route journal for the Archive detour and the return to the office. Scroll past the chronological entries for candidates, scores and tie counts. Compare the retained items, combat seconds and each party member's practice with a direct run.
4. For an intervention, change Marked fire in missions to Pause. When the circle appears, select the threatened character, add Move to, place the destination outside the ring and confirm. Start resumes. The [room controls](Phase-2-Combat.md#play-the-drill) still apply during combat.

**One adjustment.** Select MissingWages in the launch scene, expand Floor Plan and change Look Seconds from 1.8 to 3.0. This gives more time to read newly observed signs before departure. Revert to 1.8 to reproduce the timing below.

## Findings

The [tablet playtest feedback](Phase-3-Playtest-Feedback.md) records subsequent ability, threat, UI, pacing and scope concerns. The schematic view and baseline timings below describe the current implementation, not the revised presentation or pacing target.

The first test starts a fresh trio with default rules, seed 1 and no purchases. The party handles both encounters at normal rates. The optional leg adds 24.07 seconds. Both routes earn 35 character XP per encounter and 40 on completion, reaching level 2 with 10 XP toward the next level. Individual practice follows actual actions.

| Exploration | Visited rooms in order | Elapsed | Combat | Extracted |
| --- | --- | ---: | ---: | --- |
| Objective | 06 → 07 → 02 → 03 | 62.77 s | 22.76 s | Keen Edge Sword |
| Thorough | 06 → 07 → 02 → 01 → 02 → 03 | 86.84 s | 22.76 s | Iron Sword and Keen Edge Sword |

The [100-seed sample](../game/tests/routes.gd) used the Objective setting, seeds 0–99 and a fresh party on every attempt. All 100 completed without a downed member or Taunt. The tank reached Shield 2 in every run. Mean duration was 62.09 seconds, including 21.15 seconds of combat. Total times ranged from 58.56 to 66.58 seconds. Review travel pacing on device before tuning. No higher-difficulty content is implied by these results.

## Implementation boundaries

- **Confirmed.** [RouteKnowledge](../game/expedition/navigation.gd) receives only observed passages, signs, charted geography and current conditions. It searches reachable frontiers through visited rooms. The map remembers room names, centers and observed connections for the current session, scoped by layout ID. New runs clear active exits, clues, visits, encounters, objective and chest state. Known passage closures override remembered geography. Navigation tie rolls use a separate random stream. A blocked search reports a reason.
- **Provisional.** The office has visible Archive and North Lift signs so the first visit has a meaningful fork. Objective favors disclosed destinations. Thorough prioritizes remaining branches before following an exit sign. Balanced considers adjacent signed opportunities when the lowest party Health fraction is at least 35%, 65% or 85% for High, Normal or Low risk tolerance. These are test weights. Collection can be turned off independently of the route. The test chest contains a T0 Iron Sword. The T1 reward carries the proposed +2 DEX. Items are result records for the Hub phase.
- **Movement.** [Expedition](../game/expedition/expedition.gd) moves the party down straight passages using their widths, room centers and character speeds. Actors regroup before turning. Contact requires a living member within eight metres and the group inside the encounter room. The rectangular arenas have clear sight lines. Combat uses room-local metres, rejects out-of-bounds orders and returns survivors to dungeon coordinates on clearance. This prototype has no interior obstructions, cross-room pursuit or pathfinding around movable obstacles. The travel map uses schematic party markers. Pause orders operate in combat. Map steering is deferred.
- **Continuity.** Fighters, XP, rules, Health, Stamina, Mana and cooldowns persist between fights. Threat and pending attacks clear. Useful recovery casts can resolve in safe rooms before travel. These generate no threat or practice pending a decision on out-of-combat eligibility. Combat rates exclude travel, recovery and pauses. The small meter appears during combat. Party performance remains accessible through the menu.
- **Outcomes.** Head for exit skips outstanding interactions after the current leg or encounter and seeks an exit. Reaching it with the ledger completes the mission. Withdrawal before recovery retains collected items and earned XP. Abandonment and wipe lose expedition items and keep earned XP. Reopening results cannot award anything twice. **Replay mission starts a fresh roster.** Only tactics, preferences and session geography survive this replay. Day advancement, durable roster and inventory, equipment changes, recovery and Hub autosaves belong to Phase 4. Additional missions are gated by the [two-run review](First-Playable-Review.md#recommended-playtest).

## Verification and authoring

From the repository root, run the following with Python 3 and Godot 4.8 available.

```sh
python3 docs/bellworks/sync.py --check
cd game
sh tests/check.sh
godot --headless --script tests/routes.gd
```

[Traversal tests](../game/tests/traversal.gd) cover all four mission bindings on the shared map, bad references, unreachable routes, hidden objective relocation, observed signs, a seeded tie, backtracking, session memory, resource continuity, controller edits mid-run, tactical intervention, extraction and failures. At simulated 30 and 120 FPS the full run logs matched. The encounter-transition regression renders each stage change, including regrouping in both newly cleared but not yet surveyed rooms. The chart renderer displays the current chamber without mutating discovery state. Earlier tests skipped these brief frames and missed a missing-chart-entry error that could stop execution under the editor debugger. The [layout script](../game/tests/layout.gd) includes departure, sign, Caster, fork and extraction traces. These are drawing-command approximations. The transition fix also passed the full suite in a disposable project with every normally enabled GDScript warning elevated to an error; the production warning settings remain unchanged. Physical controller response, actual display rendering and handheld performance remain unverified.

Edit [layout.json](bellworks/layout.json) and [missions.json](bellworks/missions.json), then run `python3 docs/bellworks/sync.py` to refresh the packaged [Godot copy](../game/content/bellworks.json). [FloorPlan](../game/expedition/floor_plan.gd) validates connections, closures, ports, reachability and the playable mission data before travel. Only Missing Wages has playable actor and interaction bindings. Retain the [prototype-only replacement requirement](bellworks/README.md).
