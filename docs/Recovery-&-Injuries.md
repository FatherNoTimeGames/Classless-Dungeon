[Home](Home.md) > [Hub & Persistence](Hub-&-Persistence.md) > [Recovery & Injuries](Recovery-&-Injuries.md)

# Recovery & Injuries

This page owns the agreed downing, resurrection access, return-to-Hub recovery, and injury direction. [Healing & Undead](Healing-&-Undead.md) owns healing outcomes and undead interactions. [Calendar](Calendar.md) owns day advancement. Initial treatment rules and two injury entries are specified below as tuning baselines; further injury entries, resurrection ability data, upgrade costs, and curse-specific treatment details still need authoring.

## Design Goal

Support repeated dungeon runs from a Hub, with consequential, recoverable setbacks. Minor-injury penalties should be concerning enough to influence deployment and treatment decisions rather than be routinely ignored. Recovery should be short and predictable. A small reserve roster is expected for build flexibility, Hub training, and covering treatment absences; routine setbacks should not require a large reserve roster or make replacing experienced characters the focus of play. See [Classless Characters](Classless-Characters.md).

## Downing and Resurrection

- A party character reaching **0 HP** enters a downed state.
- Downed characters are excluded from enemy targeting and take no further damage while downed. Enemies choose among the remaining valid active targets.
- Entering the downed state clears the character's accumulated threat from enemy threat tables. Resurrection does not restore that cleared threat; subsequent threat follows the normal rules in [Threat & Targeting](Threat-&-Targeting.md).
- Resurrection can occur in or out of combat, but must occur inside the dungeon. Individual abilities still need their own targeting, costs, cast times, and use restrictions.
- A character still downed when the run ends is extracted into a Hub recovery state and cannot deploy until recovery is complete. The initial recovery duration is two days, as specified below.
- Characters returning without being downed regain full Health and resources. This restoration does not remove persistent curses or untreated injuries.

Resurrection restores a character during a run; Hub recovery treats a character extracted while downed. See the provisional [failed expedition rules](#failed-expeditions) for party wipes.

## Failed expeditions

**Confirmed withdrawal and abandonment.** A party can voluntarily withdraw by reaching a valid mission exit before completing its objectives. Keep all collected loot and earned XP, but grant no unearned completion rewards. Abandoning the run without reaching an exit forfeits all loot and XP earned during that expedition. The player keeps pre-expedition progression.

**Proposed accounting test.** Characters can [level and spend points mid-run](Abilities-&-Spells.md#mid-run-leveling). Track gains separately from pre-run progression so that abandonment removes character XP, skill XP and their resulting levels, growth and new Ability Points consistently. Verify purchased abilities remain legal after forfeiture. Preserve the player’s current Party Directives and role assignments. Handling purchases made with previously banked points, equipment and resource changes, and injury or time costs remains open.

**Provisional.** On a total party wipe, retain earned character XP and individual skill XP, including levels already gained. Lose some or all loot collected during that expedition but not extracted. Unsuccessful objectives grant no completion XP or completion rewards. Preserve the existing roster and equipment brought into the dungeon.

**Open.** Determine which expedition loot is lost, any other resource consequences, and how the existing recovery and calendar rules apply. The voluntary abandonment rule is separate from the provisional wipe rule. For the first playable, test a whole-party downing and return to planning with retained progression. Do not implement further penalties until they have been reviewed.

### Resource State

Downing preserves remaining Mana and Stamina, subject to applicable maximums. Normal regeneration of both resources pauses while downed and resumes after resurrection. Ordinary resurrection restores Health without adding Mana or Stamina; particular abilities can explicitly provide additional resource restoration. The restored Health amount and each resurrection ability's costs remain to be authored. [Resources](Resources.md) owns these resource rules.

### Ongoing Effects from a Downed Source

DoTs and HoTs already applied to other targets continue when the source goes down. Their durations, tick timing, ownership, and dynamic scaling remain unchanged. They generate no new threat for that source while downed; subsequent ticks resume normal threat generation after resurrection, without restoring cleared threat or banking threat from the downed interval. [Status Stacking & Control](Status-Stacking-&-Control.md) owns this periodic-effect rule.

## Persistent Curses

Some debuffs, such as curses, persist until removed. An appropriate ability can remove them in the dungeon or Hub. Triage provides a time-based alternative, with duration depending on the curse. Exact durations and treatment eligibility remain open. Eligible curse treatment can proceed concurrently with other treatment, as described below.

## Minor Injuries

- **Confirmed trigger:** A character's first downing in a run always causes one minor injury. It persists after resurrection; if the character is extracted while downed, its treatment can run alongside Hub recovery.
- **Per-run cap:** A character can acquire at most **one new minor injury per run**. Repeated downing/resurrection during that run cannot add more minor injuries.
- **Accumulation across runs:** Existing untreated injuries do not prevent acquiring that run's new minor injury. A character entering a run with one injury and then being downed can leave with two. The per-run cap limits new injuries, not the total a character can carry. No total concurrent-injury cap is selected.
- **Selection:** Choose the injury randomly from a shared authored pool, with equal weight for each injury type. The two initial entries therefore each have a 50% chance. Equal selection weight remains the goal as the pool expands; injuries should be balanced for comparable practical severity across builds, rather than making some rolls substantially worse. It is not selected according to the damage or attack that caused the downing.
- Minor injuries are **named conditions with exactly two negative numerical effects each**. Initially, penalties modify specific combat values directly rather than core attributes. They do not impose action locks, remove abilities, or disable equipment access. Their penalties persist until treated; resurrection and ordinary resource restoration do not automatically cure them.
- **Separate instances, additive penalties:** Receiving the same named injury on a later run creates another distinct injury instance, not a stack on one shared condition. Matching penalties add together; instances remain distinct for display and treatment tracking.
- **Cumulative penalty ceiling — initial baseline:** Combined injury-derived reductions are capped at **50% for each affected combat value**, after adding the active injury-instance penalties for that value. Different injury names affecting the same value share that ceiling. This caps the numerical reduction, not the number of recorded injury instances, and does not define an overall cap for unrelated debuffs or other modifiers.
- **Arithmetic illustration only:** Considering just the Health component, two separate injury instances each applying a 5% maximum-Health penalty produce a combined 10% penalty, rather than two multiplicative reductions. Each injury also has its second negative effect. This explains addition; it does not author an injury or select its magnitude.
- Further injury entries and effect pairs and total concurrent-injury limit if any remain open. Test the initial magnitudes, practical severity across builds, and the 50% per-value injury ceiling. Accumulating minor injuries does not establish an automatic major-injury escalation rule.
- Do not use overkill damage as the baseline rule for injury severity.

Major injuries, escalation, limb loss, and prosthetics require separate discussion. No escalation threshold, permanent-injury rule, equipment-slot loss, or prosthetic benefit/penalty is selected.

## Initial Minor-Injury Catalog

These two entries are agreed for the initial injury test pool. Their values remain open to playtesting; each instance applies both listed effects, with matching penalties from separate instances added as described above.

| Injury | First effect | Second effect |
| --- | --- | --- |
| Bruised Ribs | Maximum Health −10% | Maximum Mana −10% |
| Concussion | Damage dealt −10% | Healing done −10% |

Both entries have equal selection weight (50% each) and use the ordinary one-day minor-injury treatment baseline. Five Bruised Ribs instances reach −50% maximum Health and −50% maximum Mana; additional instances remain recorded but cannot increase those injury reductions beyond the ceiling. Concussion uses the same per-value ceiling for damage dealt and healing done. Other effects retain their separate modifier rules.

**Implementation timing:** Introduce this pool at the end of the prototype version in which party mechanics and the downed state are implemented, or in a subsequent version. Those mechanics must be working first. The exact version number remains unassigned; this does not automatically add injuries to V1. See [Prototypes](Prototypes.md).

## Triage and Progression

Triage treats return-to-Hub recovery, injuries, and eligible persistent curses. Treatment is short and predictable, with remaining time visible in calendar days. Manually advancing days can progress recovery.

Treatment starts counting from its start day in the Hub. Recovery for a character extracted while downed starts on arrival, which begins the new day after the expedition. Newly started recovery receives no credit for the expedition day that just elapsed. A treatment taking `N` days and starting on day `D` completes on day `D + N`. See [Calendar](Calendar.md) for the complete timing example.

Triage improvements are **purchased**. Treating patients does not award Triage progression XP; progression must not encourage intentionally harming characters. Purchase currency, upgrade availability, and the broader Hub progression structure remain open in [Open Questions](Open-Questions.md).

## Routine Treatment Cost

**Initial baseline — open to testing:** Routine triage costs time only. Downed recovery, minor-injury treatment, and eligible curse treatment have no admission or treatment fee. Their costs are the specified recovery time and the character's unavailability during treatment.

Triage improvements are purchased separately. Their currency, prices, and availability remain to be authored. Routine treatment fees can be reconsidered if playtesting demonstrates a need; none are adopted. This does not change authored costs for resurrection or curse-removal abilities outside triage.

## Initial Treatment Durations

These are agreed initial tuning baselines, open to playtesting:

- **Minor injury:** One day of treatment.
- **Recovery after returning downed:** Two days. Returning downed is sufficiently preventable to warrant a longer recovery than a minor injury.
- **Persistent curse:** Duration authored for each curse rather than one universal value.

Eligible treatments run concurrently. A character beginning two-day downed recovery and one-day minor-injury treatment together completes both after two days, not three. Existing injury count does not itself add consecutive days; total injury limits and duplicate-injury behavior remain separate decisions.

## Deployment and Concurrent Treatment

- A character with a minor injury can deploy with its penalty until treated.
- A cursed character can deploy unless that particular curse explicitly prevents deployment.
- A character assigned to triage is unavailable for expeditions during treatment. A character extracted while downed must complete recovery before deploying again.
- Eligible downed recovery, minor-injury treatment, and curse removal progress concurrently during one triage stay. Their durations are not added together. When treatments start together, completing all of them takes the longest individual duration.
- Concurrent treatment does not make curses automatically removable or erase injuries on Hub return. Each condition still requires its applicable treatment.

## Patient Capacity

**Initial baseline — open to change:** Triage has no limit on the number of characters treated simultaneously. Each patient follows the concurrent-treatment and duration rules above; patients do not wait for another character's treatment to finish. Capacity remains a playtesting decision, not a permanent commitment to unlimited patients.

## Treatment Cancellation

- Optional minor-injury or curse treatment can be canceled to release a character from triage, provided their remaining conditions permit deployment.
- Canceling treatment **resets its unfinished progress**. Restarting that treatment requires its full applicable duration; completed days are not banked between treatment attempts.
- Treatments already completed remain completed. Canceling a longer treatment does not restore an injury or curse already removed by a completed concurrent treatment.
- An unfinished condition retains its penalty. Cancellation cannot bypass mandatory recovery after returning downed; the character remains ineligible to deploy until that recovery is complete.
- Show the progress that will be lost before the player confirms cancellation. There is no treatment payment to refund under the time-only routine-treatment baseline; unfinished progress still resets.

This supports committing to treatment while allowing a player to field an eligible injured or cursed character when needed. Benched characters can cover an absence; a large reserve roster is not required.

Upgrade costs/availability, authored curse durations, and treatment upgrades remain separate open entries.

## Remaining Decisions

- Extend the named catalog beyond the two agreed initial entries while retaining equal selection weight and aiming for comparable practical severity. Test their magnitudes and the 50% per-value injury ceiling; decide a total concurrent-injury limit, if any. Duplicate injuries remain separate instances with additive penalties.
- Resurrection ability roster and authored costs, restrictions, Health/resource restoration, and interruption behavior.
- Clarify persistent-curse exceptions to downed-target buff/debuff cleanup and the behavior of an aura provider going down. Source-owned DoT/HoT continuation and threat are settled above; minions and other source-owned effect types remain separate decisions.
- Test the initial one-day minor-injury and two-day downed-recovery durations, unlimited patient capacity, and time-only routine treatment. Define upgrade costs/availability, curse-specific durations/eligibility, and treatment upgrades.
- Major-injury escalation and limb loss/prosthetics remain deferred. Exact wipe consequences remain open under the provisional failure rule.
- Engineering and the Tinkerer: explore a relationship analogous to [Cartography](Cartography.md) and [Hub Intel](Hub-Intel.md) in a separate discussion; no ownership or progression structure is selected.
- Assign a version number to the party/downed milestone and its end-of-version-or-later injury test. Other calendar/recovery implementation milestones and any eventual permanent-death rules remain open.

## Related Pages

[Hub & Persistence](Hub-&-Persistence.md), [Calendar](Calendar.md), [Healing & Undead](Healing-&-Undead.md), [Open Questions](Open-Questions.md)
