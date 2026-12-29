[Home](Home.md) > [Salvaging](Salvaging.md)

# Salvaging

Salvaging is the first **player-owned skill**. It converts unwanted equipment into crafting resources, develops recovery options for existing components, and includes item analysis as the primary route for discovering crafting recipes. It supports inventory cleanup and NPC crafting progression.

## Ownership and Purpose

- The player owns the skill and its progression. Its level does not belong to a recruit, the directly controlled character, or a Hub crafter NPC.
- Party changes do not change the player's Salvaging level.
- Salvaging has no direct battle use or consequence. It grants no character combat benefits or permanent stat-growth bonus.
- Player-owned skill progression is excluded from the party-level enemy-scaling reference.
- Salvaging does not interact with the character training system, including Training Grounds, idle training, and paid catch-up training.
- Inventory management should remain lightweight. Salvaging should provide convenient cleanup rather than frequent mandatory processing.

Player ownership follows from its shared-inventory operation and usefulness during dungeon runs. Its outputs feed crafting without requiring the player to act directly on a character. Crafting itself remains tied to Hub NPC progression.

## Availability

Salvaging is available in the Hub and between fights during a dungeon expedition, when the party is out of combat. It is unavailable during combat, including while combat is paused. The earlier Hub-only restriction and proposed paused-combat access are superseded. Equipped-item handling remains open.

## Abilities — Meta Progression Passives

Salvaging abilities are player-level meta progression passives. They unlock recovery capabilities or modify the salvage process; they are not combat casts and do not occupy character hotbar or Tactical Directive slots.

Keeping a shell or extracting blocks is an inventory operation enabled by the relevant passive. Selecting recovery outputs does not turn the passive into an activated character ability. Use paired threshold choices purchased from the player's general-use Ability Point pool, following [Abilities & Spells](Abilities-&-Spells.md). Both options remain learnable. Exact passive names, pairs, thresholds, values, costs, and point income remain open.

## Item Analysis and Recipe Discovery

Item analysis is part of Salvaging, not a separate skill. Analyzing found equipment through Salvaging is the primary way crafting recipes are discovered. It feeds recipe knowledge to the NPC crafting system; manufacturing and crafter levels remain NPC-owned.

Item and component properties remain inspectable. Unlocking an informational [Encyclopedia](Encyclopedia.md) entry is separate from learning how to craft that item or block.

Define whether analysis occurs automatically during salvage or through a recovery option, what recipes can be learned from a source item, and whether discovery requires one or several qualifying items. Analysis, shell retention, and block extraction do not multiply that source item's Salvaging XP award.

## Recovery Options

**Management version.** Use the same recovery options for [collected loot](Loot-Overview.md#collecting-loot) as they become available. Any future processing rules must respect passive unlocks and out-of-combat availability. An automatic pause during combat does not open a salvage window.

| Option | Intended result | Status |
| --- | --- | --- |
| Basic salvage | Break unwanted equipment into generic Crafting Scraps. | Existing baseline; yields remain tunable. |
| Keep the shell | Recover the item's unmodified T0 shell, retaining its authored weapon/armor properties and applicable family tag without affix blocks. | Higher-level progression direction; unlock threshold open. |
| Extract blocks | Recover affix blocks for later item composition. | Higher-level progression direction; eligibility and unlock thresholds open. |
| Keep shell and extract blocks | Recover both kinds of components when the available options permit it. | Intended possibility; combined recovery rules open. |
| Recycle a loose block | Recover a generous partial amount of its material value toward crafting, including a stronger stat recipe. | Recovery direction agreed; exact outputs, rates, and unlock thresholds remain open. |

Recovery processes the source item once; retained components and scrap outputs must be accounted for in that operation. Exact combinations, quantities, recovery guarantees/chances, and treatment of unselected components remain to be designed. Basic salvage returns generic scraps rather than specific Expedition Materials.

Higher-level shell recovery adds a derived T0 source: a dropped composed item can become a recovered T0 shell. Ordinary enemy and chest equipment drops still begin at T1 under the provisional source baseline.

### Material Recovery and Crafted Sources

- Crafted equipment and crafted loose blocks can grant Salvaging XP under the same qualifying-source rules as found items. Crafted origin alone is not an XP exclusion.
- Material recovery is generous but partial. Repeated crafting and recycling must consume materials overall; do not fully refund a recipe or create a material profit through recovery, extraction, composition, or cost-reduction interactions.
- Recovering recipe ingredients is a distinct capability from basic gear salvage's generic Scraps. Exact eligibility, outputs, and unlocks remain open; this does not silently convert all basic gear salvage into specific Expedition Materials.
- Base an obsolete block's return on that block's own material value, not the newer recipe's value. Show the expected return before processing; exact amounts and rounding remain tuning work.
- Materials remain ordinary materials. No salvaged-material tag, separate currency, or resource-provenance system is adopted.
- Qualifying found and crafted sources use the same per-source-item XP baseline below. No crafted-origin tracking is required solely to exclude Salvaging XP. Recovery/component event boundaries remain authoring work.

This supports recycling old +2 blocks after a +4 recipe replaces them without upgrading owned components automatically. No separate direct block-upgrade system is selected.

## Progression and Open Work

**XP source:** Salvaging XP is earned through salvaging itself. It does not require or interact with character training.

**Crafted-source eligibility:** Crafted items and blocks can award Salvaging XP. Repeated crafting and salvage is resource-funded training, with generous partial recovery preserving a meaningful net material cost. Tune recovery, crafting costs, material availability, and both skills' XP awards together; no crafted-source XP exclusion is adopted.

### Per-Source-Item XP — Provisional Baseline

- Award one XP budget per qualifying source item processed, not per inventory click or output component.
- Processing the same items individually or in a batch gives the same total XP.
- Keeping a shell, extracting several blocks, and performing item analysis within one item's salvage operation draw from that item's single XP award.
- Numerical awards, eligibility, leveling curve, and cap remain open to tuning.

```text
batch_salvaging_xp = sum(salvaging_xp_for_source_item(item) for each qualifying source item)
```

**Progression direction:** Favor clear recovery capabilities and predictable outcomes over numerous small percentage bonuses. Basic salvage should be quick, with advanced recovery available when wanted. Detailed output rules remain open.

- Define qualifying salvage events, XP awards, the leveling curve, and any level cap independently of character skill growth and Hand Share XP.
- Define generous partial recovery rates/rounding and recipe-ingredient recovery unlocks; ensure combined recovery outputs retain a net crafting cost. Crafted sources use the ordinary qualifying-source XP rules.
- Set recovery unlock thresholds and item-tier requirements.
- Define recovery of Minor, Major, and Signature blocks, and whether extracted blocks require recipes for later use.
- Define analysis triggers, recipe-discovery granularity, thresholds, and repeat-item discovery rules.
- Choose combinations of scraps, retained shells, and extracted blocks; reconcile them with crafting costs and tier-based salvage yields.
- Define equipped-item handling and a lightweight inventory workflow within the confirmed Hub/between-fights access rule.
- Define passive pairs, thresholds, costs, and the player's Ability Point income under the shared purchase model.
- Assign advanced shell/block recovery to prototype milestones; basic prototype scope is agreed below.

## Prototype Scope

- **V1:** Debug-only item destruction and scrap output to validate the data operation. No player-facing Salvaging interface or crafter implementation is required.
- **V2:** Player-facing Salvaging, its player-owned progression, and basic recipe discovery through analysis, connected to basic crafting and crafter progression.
- **Advanced recovery:** Shell retention, block extraction, combined recovery, and full recipe coverage still need milestone assignments. V3's advanced crafting/reforge scope does not automatically assign every advanced Salvaging feature to V3.

See [Prototypes](Prototypes.md) for the complete roadmap. V1 debug output amounts do not define final tier-based yields.

## Related Pages

[Skill List](Skill-List.md), [Skills & Proficiencies](Skills-&-Proficiencies.md), [Hub Economy & Crafting](Hub-Economy-&-Crafting.md), [Loot Generation](Loot-Generation.md), [Affixes & Modularity](Affixes-&-Modularity.md), [Open Questions](Open-Questions.md)
