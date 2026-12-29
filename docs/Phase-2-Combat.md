# Phase 2 — Controller combat room

[Status](STATUS.md) · [Build checks](First-Playable-Review.md#build-sequence-and-checks) · [Starting numbers](First-Playable-Fixture.md) · [Combat simulation](Phase-1-Combat.md)

**Question.** Can the player interrupt a healer, move her out of marked fire and understand when her routine resumes? The automated controller sequence passes. A handheld playtest still needs to establish whether the controls and alerts make that choice clear.

## Play the drill

Open [game/project.godot](../game/project.godot) in Godot 4.8, open [room.tscn](../game/room/room.tscn) and press F6. F5 starts [Missing Wages](Phase-3-Traversal.md). Start begins the **Rescue drill**. With the original presets and seed 1, the party pauses three seconds in. Look for Mira's cast and the orange circle.

1. Choose **Mira · Healer → Add order → Move to**. Press left twice. The destination should say **Outside blast**.
2. Confirm with A and press Start. Mira loses her current cast and starts moving. Look for the next Mending Light and check the interruption reason in the combat log.
3. Replay and press Start at the warning without adding an order. Alternatively, change Marked fire to Notify in Display and alerts to run hands-off. Compare the healer's Health and effective healing in Party performance and the log.
4. While paused, open Party, choose the healer's Tactical Directives and adjust the third rule's HP threshold. Apply the edit. Replay, then restore the original list through Presets → Load Healer. Save your own preset first if you want to keep it.

| Controller | Keyboard | Function |
| --- | --- | --- |
| Start | Space | Begin, pause or resume at any command depth |
| Select | Tab | Open or close the room menu, preserving the clock state |
| D-pad | Arrow keys | Highlight, navigate, change values or move the marker in one-metre steps |
| A / B | Enter / Escape | Confirm or go back one level |
| X / Y | X / Y | Inspect the highlighted unit or open the selected member's sheet |
| LB / RB | Q / E | Follow another member, cycle valid targets or snap a marker to a unit |

**Try one adjustment.** Open [room.tscn](../game/room/room.tscn), select CombatRoom and change Drill Health from 0.74 to 1.0. Replay with F6 and check whether Mira is still casting at the warning. Restore 0.74 for the regression run. The [Ember profile](../game/content/ember.tres) controls the tell duration and radius.

## What the comparison showed

**Provisional setup.** A fresh healer starts too far from the tank to be threatened reliably by the first mark. The drill starts the tank at 74% Health and brings the party closer. The mark still targets the current threat leader's ground position. **Full health** uses the regular formation and the same Caster. **Weigh House** runs the original Brute test. All three start fresh. Names, the training formation and the first-mark alert default are testing choices.

| Seed 1 rescue drill | Two steps left | Hands-off |
| --- | ---: | ---: |
| Healer caught in first blast | No | Yes |
| Healer final HP | 94.37 | 84.24 |
| Effective healing | 60 | 60 |
| Victory | 8.60 s | 8.81 s |

At 3.00 s, Mending Light has 1.10 s left and the blast is 2.00 s away. The confirmed move cancels the cast on the first resumed tick, releases the 15 Mana reservation and leaves the global cooldown intact. No heal or Light Magic XP is credited for that cast. The healer moves two metres, returns to her rules and casts again. Moving changes the subsequent combat rolls. These results demonstrate the intervention and cannot establish an average advantage.

## Implementation and limits

- **Simulation.** [Battle](../game/combat/battle.gd) is shared with the console test. [Marked Fire](../game/combat/marked_fire.gd) snapshots a position, skips Dodge and checks Parry, Block and Fire resistance. A single area event trains each eligible observer once. The Caster suspends ordinary swings during the tell and can deliver a due swing on release.
- **Orders.** [Queues](../game/combat/orders.gd) follow the [command rules](Combat-Timing-&-Actions.md#command-rules). Start discards unfinished targeting and preserves confirmed queues. Stop clears the member's queue and releases Hold. An explicit attack gets a swing even if ordinary attack is disabled. Retreat travels five metres and holds in this open room. The capacity, distance and resource timeout are [tunable](../game/data/tuning.gd). The timer runs in simulation time. The room has no walls, pathfinder or usable inventory.
- **Directives.** [Rule editor](../game/room/rule_editor.gd) uses the [same evaluator](../game/combat/directives.gd) as authored rules. Supported predicates include target HP, available Mana or Stamina and enemy targeting. All and Any can contain further groups. The validator accepts up to 32 nested levels. Rule count is unlimited by default. Set Directive Limit to 10 to test the first ten enabled rules without removing the rest. Leave it at 0 for normal play. The picker initially shows and allows unlearned actions for planning. They remain ineligible in combat. Change either setting from the rule list.
- **Persistence.** [Playbook](../game/room/playbook.gd) stores applied lists, numbered preset copies, Main Tank assignment and display and alert options in `user://room_tactics_v1.json`. Replays reload those choices. Progression, purchases and orders last one encounter. Campaign saves and expedition returns belong to the Hub phase.
- **Presentation.** [Room](../game/room/room.gd) uses [controller input](../game/room/input.gd), [menus](../game/room/menus.gd), [field](../game/room/field.gd) and [HUD](../game/room/hud.gd) independently of combat resolution. The camera follows selection and fits the group into available space. The [miniatures](../game/room/miniature.gd) are replaceable placeholders. The Inspector exposes a healer texture, offset, plate height and panel color. A, S, +, II and ! denote attack, readied strike, heal, hold and hostile activity. The compact meter and performance table cover this fight only. The sheet exposes the opening purchases and earned practice. Hub, exploration, loot, equipment management and long-term statistics remain outside this room.

## Verification

From the repository root, run the following with Godot 4.8 on PATH.

```sh
cd game
sh tests/check.sh
godot --headless --script tests/layout.gd
```

The suite checks the original laboratory, launches the main scene and injects controller button events into the [room tests](../game/tests/room.gd). It compares the full rescue trace with a taller healer sprite and a different command panel color. It also exercises queued replacement and removal, cooldown and resource waits, target invalidation, rule editing, preset persistence, the eleventh rule, camera selection and Shield purchases.

The optional [layout trace](../game/tests/layout.gd) writes four room, five mission and five touch SVG previews to the OS temporary folder. These approximate the draw calls at 1280 × 800. Actual font rendering, gamepad hardware, crowded nameplates and handheld performance still need device testing. The [touch controls](Touch-Controls.md) provide equivalent touch and mouse workflows for the rescue drill. The [mission traversal report](Phase-3-Traversal.md) covers the integrated test.
