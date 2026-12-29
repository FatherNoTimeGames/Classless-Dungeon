[Home](Home.md) > [Enemy Catalog](Enemy-Catalog.md)

# Enemy Catalog

The four V1 test enemies use hand-authored flat values and bypass the progression-based generator. These entries preserve the existing test goals and qualitative properties; unspecified stats are not invented.

## V1 Enemy Sandbox (Hand-Authored)

For V1, the four test dummies below are **hand-authored with fixed flat values**, bypassing the generator. Deterministic numbers make math validation and debugging straightforward. The shared-stat, progression-based generator integrates in V2 alongside real zones. These fixed derived-value test fixtures remain an explicit V1 testing exception, not the generated-enemy architecture.

### 1. Ironclad Brute
- High HP, 40% Armor, 0% MR, low Dodge, slow swings, heavy Blunt damage.
- Tests: player Armor mitigation, Armor Shred, Fire magic bypassing Armor, kiting.

### 2. Ember Caster
- Low HP, low Armor, 30% MR, ranged Fire, telegraphed avoidable AoE.
- Tests: player Magic Resistance, interrupts, gap-closing, moving clear of a telegraphed area before impact. Targets still inside follow the [area hit rules](Combat-Resolution.md#hit-resolution) and get no Dodge roll.

### 3. Skittering Swarm
- Very low HP, 0% Armor, 30% Dodge, fast Pierce attacks, applies Bleed.
- Tests: Accuracy vs. Dodge, AoE clearing, healing through DoTs, Dodge-stripping utilities.

### 4. Pack Alpha (Mini-Boss)
- Moderate HP and mitigation, spawns with 2 Swarms, CC-immune until 30% of Max Health is dealt (threshold variant).
- Tests: threat holding via Bellow, mitigation buffs under pressure, add-management and target swapping.
