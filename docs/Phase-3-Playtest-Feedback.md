# Phase 3 — Tablet playtest feedback

[Status](STATUS.md) · [Current build](Phase-3-Traversal.md) · [First-playable scope](First-Playable-Review.md)

**Reported 2026-12-29, after the touch-pass transition fix.** These are hands-on player observations and requested revisions, not claims that the implementation has been corrected. This checkpoint is documentation only.

## Findings to investigate

| Finding | Current evidence and desired check |
| --- | --- |
| The character sheet has no distinct Skills & Abilities tab. Ability information is too sparse to understand Reinforced Bulwark, Taunt, Strong Strike or other abilities without outside documentation. | The current sheet is a flat list of purchase options and skills with earned practice, not the confirmed [combined Skills & Abilities tab](Interface-Design.md#skills--abilities). Treat this as a missing confirmed feature, not a new scope request. Restore the grouped skill browser and detail view, make all authored skills and abilities inspectable (including starting/universal and already learned abilities), and expose their actual effects and requirements. |
| The tank purchased Reinforced Bulwark, but it was not in Tactical Directives or Issue order. | The approved [ability](Ability-List.md#4-shield-support) is passive and both action pickers deliberately exclude its behavior. Confirm that buying it increases the displayed and actual Block Mitigation, and make its passive status and effect unmistakable on the sheet. Do not turn it into an activated ability without a design decision. |
| Taunt did not appear in Issue order, and no Taunt was evident in the combat log. The player could not tell whether it had been used. | Verify which ability was purchased, remaining AP and the selected character. Inspect learned abilities, enabled rules, stamina, cooldown, range, target conditions, action-picker filtering and actual execution. A learned active ability should remain available to select even after use, with the appropriate eligibility feedback. Check both manual and autonomous use after Shield 2, including across the next encounter. |
| The log displayed “power skipped” for the tank and at another point for the DPS. | The opening preset uses the internal rule ID `power` for Strong Strike; Taunt's rule ID is `recover`. Follow the actual action and skip reason in the event stream. The player-facing log should name the ability and explain the reason, not require knowledge of implementation IDs. Verify that useful Taunt eligibility failures and actual uses are visible. |
| Taunt did not appear to help with threat. DPS averaged higher threat than the tank. | Reproduce using a learned Taunt and compare event-by-event live enemy threat tables and target switches with the performance meter. The current meter counts generated threat from damage/healing, not threat set by Taunt; the figures alone do not prove Taunt failed. Check resource contention between Strong Strike and Taunt, rule priority, forced-target duration (currently zero), and sustained tank threat versus DPS during and after a successful Taunt. Distinguish an implementation bug, unclear feedback and an actual balance problem before tuning. |

The [approved Taunt behavior](Threat-&-Targeting.md#early-threat-access) remains unchanged: immediately set the taunter's threat to highest +1 and switch the affected enemy's target. Do not change DPS damage, tank threat multipliers or Taunt duration solely to make the meter ranking look right.

## Confirmed interface and pacing requests

The authoritative changes are recorded in the following design pages; implementation is pending.

- [Interface Design — expedition HUD](Interface-Design.md#expedition-hud): tapping/clicking the latest combat log message immediately above the party strip opens the full Combat Log. Preserve the controller path.
- [Interface Design — Party Performance](Interface-Design.md#party-performance): rank the compact meter greatest to least by its selected metric.
- [Interface Design — expedition HUD](Interface-Design.md#expedition-hud): replace the separate schematic travel presentation with one continuous dungeon view across travel and combat.
- [Dungeon & Mission Design — travel pacing](Dungeon-&-Mission-Design.md#travel-pacing): target roughly half the current travel time.

## Scope review

**Player assessment:** the build feels very sparse relative to what was discussed, even considering its early stage. Do not dismiss that as a request for cosmetic polish. Before expanding the prototype, review the agreed first-playable experience against what can actually be played, distinguishing complete functionality, partial test fixtures, missing confirmed behavior and legitimately deferred systems. Compare the skill/ability progression, orders, automation, party feedback, dungeon presentation and content density, and UI flows with the documented commitments. Identify a prioritized gap list and proposed next playable checkpoint for approval; no new content count or expansion of release scope is assumed by this feedback.

## Suggested follow-up checks (not yet performed)

1. Check that a new level-one character can browse the full currently authored skill/ability list, understand both active and passive effects, and see what changes after purchase; no external documentation or raw IDs should be needed. Check touch, mouse and controller access.
2. Reproduce the reported character's purchase and menu behavior, including whether Taunt itself was learned. Verify passive bonuses and active ability availability without conflating the two.
3. Run the same tank/DPS pairing with and without Taunt. Compare generated threat, threat adjustments, actual target history and resource/eligibility messages. Verify manual Taunt as well as the default Directive.
4. Check descending meter order and direct combat-log access with touch, mouse and controller-compatible navigation.
5. Compare measured travel-only times and verify that the party enters and leaves combat in the same view with uninterrupted selection and camera follow.
6. Present the scope-gap review before deciding how to sequence corrections, richer prototype work and the existing Phase 4 Hub milestone.
