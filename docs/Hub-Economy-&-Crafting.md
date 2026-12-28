[Home](Home.md) > [Hub Economy & Crafting](Hub-Economy-&-Crafting.md)

# Hub Economy & Crafting

This page owns Gold, salvage outputs and their crafting use, materials, recipes, deterministic composition, crafters, vendor stock, and faction direction. [Salvaging](Salvaging.md) owns the player skill, access rules, and recovery progression. Numeric prices, yields, and thresholds are tuning baselines.

**Prototype scope:** V1 tests salvage item destruction/scrap output through a debug operation. V2 introduces player-facing Salvaging, basic recipe discovery, crafting, and crafter progression. Crafter NPC implementation is not required in V1. V3 adds advanced reforge/composition features. Advanced Salvaging recovery milestones remain open. See [Prototypes](Prototypes.md).

## The Economy

### Gold

Gold is the primary currency for Hub-side progression and convenience purchases.

**Earning gold:**
- Completing expedition objectives.
- Finding hidden caches in expedition zones.
- Selling unwanted items to the Hub Vendor at a flat, tier-based price (e.g., T1 = 10g, T2 = 25g, T3 = 75g, T4 = 200g, T5 = 500g). Exact values are tuning candidates.

**Spending gold:**
- **Hub upgrades:** Stash expansion, new expedition zone unlocks, Hub Intel upgrades (see [Hub & Persistence](Hub-&-Persistence.md)).
- **Skill catch-up training:** Instantly training a secondary skill up to 50% of the character's highest skill level (see [Skills & Proficiencies](Skills-&-Proficiencies.md) → Hub Catch-Up Mechanics).
- **Hub Vendor refresh:** Paying a "Scout Fee" to force an immediate restock of the vendor's inventory.
- **Secondary recipe purchases:** Buying block recipes and base shell recipes; analysis through [Salvaging](Salvaging.md) is now the primary discovery route. Exact vendor coverage remains open (see Recipes below).

Gold is **not** used to buy crafting materials directly. Materials come from gameplay (expedition drops and salvage).

**Routine triage:** Treatment initially costs time only, with no admission or treatment fee. Triage improvements are purchased separately; their currency, costs, and availability remain to be authored. See [Recovery & Injuries](Recovery-&-Injuries.md).

### Salvage

Unwanted composed items (T1–T5) can be broken down into **Crafting Scraps**, a generic crafting currency. [Salvaging](Salvaging.md) is a player-owned skill available in the Hub and between fights during dungeon runs. It is unavailable during combat, including paused combat. Its abilities are meta progression passives, and it does not interact with character training.

- Salvage is the primary way to clean up inventory and turn duplicate or off-spec drops into crafting progress.
- The scrap yield is tier-based (e.g., T1 = 5 scraps, T3 = 30 scraps, T5 = 100 scraps). Exact values are tuning candidates.
- Basic salvage returns generic scraps rather than specific Expedition Materials. Higher Salvaging levels are intended to unlock retaining the T0 shell and/or extracting affix blocks for later composition. Exact outputs and recovery thresholds remain open in [Salvaging](Salvaging.md).
- T0 base shells can also be salvaged, but their yield is low (they are already nearly raw materials).
- Obsolete loose blocks can be recycled with generous partial material recovery toward newer recipes. Crafted items/blocks can grant ordinary qualifying-source Salvaging XP; recovery leaves a meaningful net material cost to training through repeated crafting and recycling. No salvaged-material tag or separate material currency is required. Exact rates and eligibility for recipe-ingredient recovery are owned by [Salvaging](Salvaging.md).

### Expedition Materials

Specific materials drop from enemies, chests, and expedition objectives. These are tied to zones and enemy types, not to character builds.

- *Examples:* Goblin Ears, Ember Cores, Shadowweave Threads, Iron Ingots, Bone Fragments.
- Expedition materials are used in crafting (forging base shells and affix blocks) and in faction contract turn-ins (see [Hub & Persistence](Hub-&-Persistence.md)).
- Material drop rates and quantities are tuning candidates.
- **No node gathering.** There are no mining nodes or herb bushes in expedition zones. Materials come from combat and exploration rewards, not from stopping to pick plants. This preserves combat pacing (see [Design Principles](Design-Principles.md) → Deliberate Pacing).

### Recipes

Recipes unlock crafting knowledge. Item analysis integrated into [Salvaging](Salvaging.md) is the **primary discovery route**. Gold purchases from the Hub Vendor and faction reputation rewards remain secondary sources; their coverage and balance against discovery remain open.

- A recipe teaches a Hub crafter NPC how to forge a specific base shell or affix block.
- Discovering or buying a recipe does not craft the item. The player still needs Crafting Scraps, Expedition Materials, and the appropriate NPC crafting capability.
- Gold remains a progression currency through recipes and other Hub purchases; Expedition Materials and salvage outputs supply crafting inputs. Seeing an Encyclopedia entry does not itself unlock a recipe.
- Recipe prices scale with block tier and complexity. Exact prices are tuning candidates.

### Improving Stat Recipes

A stronger stat-modifier recipe replaces the weaker recipe output when unlocked and craftable. For example, the Strength recipe advances from +2 to +4 without retaining two redundant normal crafting entries. Straightforward stat upgrades retain ingredient types; quantities remain tunable. Distinct effect recipes and equipment families can still require their own materials.

Existing equipment and previously crafted loose blocks do not change. Recycle obsolete blocks through [Salvaging](Salvaging.md) for a generous partial contribution toward new crafting. Recipe replacement does not grant a free equipment upgrade. Stronger progression variants can retain their block cost; quality/composition budget is a separate axis. See [Affixes & Modularity](Affixes-&-Modularity.md).

## Hub Crafting (Deterministic Composition)

Hub crafting is the **deterministic** counterpart to random drops. Where drops are a surprise, crafting is a plan. The player decides exactly what they want to build and assembles it from known components.

### Crafting Flow

**Provisional T0 availability:** Unmodified base shells are obtained through crafting or vendors, with higher-level [Salvaging](Salvaging.md) intended to recover them from composed gear. Ordinary enemy and chest equipment drops begin at T1. Source restrictions and recovery thresholds remain open to tuning; see [Loot Generation](Loot-Generation.md).

1. **Forge a T0 base shell.** Cost: Crafting Scraps + basic Expedition Materials. Result: a clean shell such as a Cold-Iron Breastplate from its authored progression bracket. Its equipment quality is T0 because it has no blocks; a later progression bracket does not make an empty shell T3.
2. **Forge an affix block.** Cost: Crafting Scraps + specific Expedition Materials (e.g., Ember Cores). Result: a specific, fully authored affix block (e.g., the Emberbrand Major block). The player must know the recipe.
3. **Compose the item.** The player snaps the forged block onto the forged base shell. For example, one Emberbrand Major block uses 2 points and produces a T2 Standard Cold-Iron Breastplate of Embers. A T3 Refined composition would use 3 points. Composition produces the selected components without randomness.

### Static Hub Crafter NPCs

The Hub has three static crafter NPCs: a **Blacksmith** (weapons and heavy armor), a **Tailor** (light and medium armor, cloth, jewelry), and a **Woodworker** (staves, bows, crossbows, shields). These are **not** recruited party members. They are permanent Hub fixtures.

- The player does not swap them out. Crafting does not remove recruits from the party roster.
- Each crafter has a **Crafting Level** that increases every time the player uses them to forge a base, craft a block, or compose an item.
- Crafting remains NPC-owned progression. It currently has no in-dungeon operation requiring player-skill ownership. Player-owned [Salvaging](Salvaging.md) supplies crafting resources and recovered components to this system.
- Where practical, crafting skills use paired ability unlocks purchased with the crafter owner's general-use Ability Points, following [Abilities & Spells](Abilities-&-Spells.md). A crafter's points are separate from recruit and player pools. Point income, passive pairs, costs, and their relationship to existing crafting-level build permissions remain open; no new recipes or level gates are selected here.
- Crafting Level gates production capabilities, alongside recipes and purchased skill abilities. Its exact mapping to component progression variants and composed-item quality remains open.
- **Prior capability examples, retained for review:** Level 1 → T1/T2; Level 5 → T3; Level 10 → T4; Level 15 → T5. Earlier prose called these “bases and blocks,” conflating three axes. Empty shells remain T0 quality; affix cost classes remain Minor/Major; progression brackets determine magnitude. These examples do not define a new block class or a finalized capability table.
- Exact thresholds and their relationship to paired Ability Point purchases remain tuning/design work. Crafter production gates are separate from character equip permission.
- The three crafter specializations (Blacksmith / Tailor / Woodworker) are provisional. The exact split of which item types belong to which crafter will be finalized during Hub implementation.

### Why Crafting Matters

- **Endgame determinism.** Random drops are exciting for discovery and leveling. Crafting is how the player builds their final, optimized gear. The two systems complement each other: drops provide materials and inspiration; crafting provides control.
- **Every drop is useful.** Even an unwanted duplicate T2 sword becomes Crafting Scraps that contribute to later blocks or T4 equipment. T4 describes equipment quality, not a standalone affix cost class; everything feeds progress.
- **Systems mastery reward.** A player who understands the block system, the tag taxonomy, and the crafting flow can plan their build precisely. This is the [Design Principles](Design-Principles.md) → Engineering Satisfaction pillar in action.

## Hub Vendor

The Hub Vendor sells a rotating stock of **fully authored equipment**, including composed items and unmodified T0 base shells. It does not sell raw crafting materials.

- **T0 stock:** Vendors supply unmodified T0 equipment alongside crafting; higher-level [Salvaging](Salvaging.md) is also intended to recover existing shells. Exact stock and prices remain tuning decisions.
- **Restock schedule:** Natural restocks follow [Calendar](Calendar.md), initially every **3 days**, open to testing. Each expedition costs one day and manually passed days also count. This replaces the older example of every 2 completed expeditions.
- **Paid refresh:** The player can pay a Gold "Scout Fee" for an immediate restock. Use a fixed starting fee, increasing with subsequent paid refreshes until the next natural restock resets it. Paid refreshes leave the natural restock schedule unchanged. Exact prices, escalation steps, and usefulness remain to be tested; no scaling with party level or wealth is selected.
- **Inventory composition:** The vendor's stock is a curated, authored list of items appropriate to the player's current progression bracket. It is not randomly generated. The designer controls what can appear.
- **Secondary recipe purchases:** The vendor can sell block and base-shell recipes for Gold alongside primary discovery through [Salvaging](Salvaging.md). These are permanent unlocks, not consumables. Exact stock and acquisition balance remain open.

## Factions

Factions are **tabled** for now. They will be designed in [Hub & Persistence](Hub-&-Persistence.md).

**Current direction (not locked):**
- Three factions (working names: Faction A, Faction B, Faction C).
- Factions are tied to expedition regions and enemy types, not to build archetypes. A mage should not be excluded from Faction A because it favors warriors.
- Factions provide expedition contracts that reward Expedition Materials and reputation.
- Faction reputation unlocks unique base shells, exclusive affix blocks, and Hub upgrades.
- Each faction favors a different **universal utility category** that every build wants (e.g., mobility, survivability, resource efficiency), not a damage type or stat. This ensures every build benefits from every faction.
- Exact faction identities, names, reward tables, and reputation curves are deferred to [Hub & Persistence](Hub-&-Persistence.md).
