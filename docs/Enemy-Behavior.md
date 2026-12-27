[Home](Home.md) > [Enemy Behavior](Enemy-Behavior.md)

# Enemy Behavior

This page owns archetype behavior, elite/boss crowd control, phases, telegraphs, and unresolved behavior choices.

## Enemy Archetypes

- **Brute:** High Health and Armor, low MR, slow swings. Tests physical mitigation, Armor Shred, and kiting.
- **Swarm:** Low Health, high Dodge, fast attacks. Tests Accuracy, AoE, and multi-target threat.
- **Caster:** Ranged, high MR, telegraphed avoidable AoEs. Tests Magic Resistance, interrupts, and positioning.
- **Artillery:** Slow, long range, heavy hits. Tests line-of-sight breaking and priority targeting.
- **Support:** Buffs allies or debuffs players. Tests priority targeting and CC.
- **Elite:** A base archetype with one unique mechanical twist and higher rank offsets.
- **Boss:** See below.

## Bosses & Elites

Non-boss enemies, including elites, share the same leash-distance rule and setting regardless of type. Boss leash boundaries are intended to follow their arenas; exact arena reset triggers remain open. Reset protection and the return sequence are owned by [Threat & Targeting](Threat-&-Targeting.md).

### CC Threshold & Stagger

[Status Stacking & Control](Status-Stacking-&-Control.md) defines target-wide control instances, longer-duration Stun replacement, Fear source changes, autonomous Charm, and authored override relationships. These rules remain subject to the enemy's CC susceptibility and threshold/recovery rules below.

Trash mobs are CC-susceptible unless authored otherwise. Elites and Bosses use a threshold system so CC is rewarding but never a stun-lock.

- **CC Meter:** Fills when CC effects land, by authored CC Weight (provisional examples: 2s Stun = 20 points, 5s Slow = 10 points, Knockback = 15 points).
- **Stagger:** At 100 points, the boss Staggers (provisional: 3s stun, +20% damage taken) and the meter resets.
- **Immunity windows:** During Stagger recovery or authored phases, the boss is fully CC-immune. Floating text ("Immune: Stun") appears per readability rules.
- **Transparency:** The CC Meter must be inspectable, per Transparency Over Mystery. Its visible UI and relationship to Cartography/Intel boss-information unlocks remain open; Perception's environmental-detection direction supersedes the older Perception-reveal proposal.

### Phases

Bosses have authored phase thresholds (e.g., 70% / 40% Health) that change behavior or introduce abilities, each with its own consistent authored telegraph. Phases do not modify existing telegraphs. Phase changes are telegraphed and logged; the invariant rule is defined in [Combat Feedback](Combat-Feedback.md).

### Enrage Timers — PARKED

**Not locked.** Enrage timers are tabled for later discussion. In a single-player game they risk punishing tactical, deliberate play, which conflicts with our pacing identity. Alternatives to evaluate later: escalating phase pressure, stacking authored debuffs over long fights, optional challenge modifiers, or nothing at all. Revisit during boss content design.
