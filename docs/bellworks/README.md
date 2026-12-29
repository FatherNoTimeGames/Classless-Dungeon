# The Bellworks

[Prototype plan](../Prototypes.md#first-playable-management-loop) · [Dungeon rules](../Dungeon-&-Mission-Design.md) · [Floor plan data](layout.json) · [Mission data](missions.json)

**Prototype only.** The Bellworks floor plan and four overlapping mission concepts are accepted for prototype use. Room dimensions, gates, encounters, rewards and exact mission rules remain tunable test fixtures. Replace this AI-designed layout and its mission content before release under the [production rules](../Art-&-Audio-Direction.md#production-direction).

The foundry once hauled ore in from the west and shipped finished bells downriver. A freight lift serves the payroll office. A hoist serves the casting floor. Those four access points let the same room serve as a destination, an approach or a way home.

![Full floor plan and four example routes through the foundry](map.svg)

The large plan shows all physical connections. Small plans omit closed passages. White traces show one valid route through each goal, including stretches used twice. These are designer checks. The party gets only [player-visible information](../Tactical-Directives.md#autonomous-exploration). No forced waypoints or hidden bearings.

[Play Missing Wages](../Phase-3-Traversal.md). The JSON records above are the editable sources. After changing either file, run `python3 docs/bellworks/sync.py` from the repository root and commit the refreshed Godot copy with the source.

## Expedition cards

### 1. Missing Wages

Enter Cart Gate (06), recover the ledger from the Ledger Office (02) and leave by North Lift (03). The brief identifies the office by name and a sign at the Weigh House points toward it. Start with a forgiving Brute at the scales (07) and an Ember Caster in the office. The party can take the payroll box in the Archive (01) off the direct route. Use the box for the optional chest and give an equippable completion reward even if the party skips it.

**Check.** A level-one party can finish without Taunt. Inspect both kinds of XP and equip the reward in the Hub. On a replay, compare an objective-focused party with a thorough one at the Archive junction. The latter should be able to explore a dead end and backtrack.

### 2. Under the Bell

Enter through the previous exit (03). The office is now a passage. At the familiar Weigh House (07), a raised shutter opens east into Crane Hall (08). Follow fresh tracks into the Bell Pit (13) and clear the nest. Leave by River Dock (19). Either the Quench Hall (14) or Spillway (18) reaches the dock.

**Check.** Start with existing map knowledge, a changed encounter at the scales and no remembered chest marker. Use the [Pack Alpha and two Swarms](../Enemy-Catalog.md) as the first boss candidate. Check whether the first purchases have made threat recovery useful. Compare Taunt with an alternative purchase. Tune the pack if one particular purchase becomes mandatory.

### 3. Dry Passage

Enter East Hoist (10) and restart the pump (15). Water blocks the direct crossing from Quench Hall (14), so approach from the Sluice (20). River Dock (19) is a junction this time. Exit at Cart Gate (06). After restarting the pump, return by the service tunnels or cross the Bell Pit, where the boss has been replaced by a pair of Swarms.

**Check.** The blocked crossing stays closed throughout this mission. Record how the party revises its plan when it discovers the flood. Compare the exposed service route through the Flue (17) and Furnace (12) with the route through the pit. Test known risk against remaining resources.

### 4. Cut the Alarm

Enter River Dock (19), reach the Casting Floor (09) and take the Chain Walk (04) to the Belfry (05). Clear the guards and silence the bell. Retrace the Chain Walk and leave at East Hoist (10). The party can see the exit before finishing its objective.

**Check.** Verify that the party remembers the way out, waits until the objective is complete to extract and does not repeatedly explore the same spur. Use the two guards to test whether the tank can peel an attacker off the healer without changing party focus.

## Replacement and validation

- Room coordinates are centres in provisional metres. X increases east and Y south. Rectangles connect through straight two-way passages between facing walls. Passage widths and room dimensions are tuning values. The SVG is schematic.
- Each mission selects one entry and exit from the portals. Other portals remain traversable rooms. Closed links apply only to that mission. Encounter and chest lists describe initial placements. A goal action is a test description, with interaction timing and failure rules still open.
- Build the first playable around mission 1. Open the second route once the party can complete a run, change equipment and repeat. Reserve missions 3 and 4 for broader navigation tests. The extra missions do not expand the first playable requirement.
- Keep the layout and mission records together under their layout ID. A replacement dungeon gets its own ID, room records and mission bindings. Keep discovered geography scoped to its layout. Movement, threat, combat, loot and Directive rules must work without any Bellworks-specific room checks.
- For every replacement, validate portal membership, room references, traversable connections and reachability from entry through objective to exit with closures applied. Test the same behaviors on the new map. Connectivity checks do not establish navigation clearance, enemy pursuit or encounter balance in Godot.
