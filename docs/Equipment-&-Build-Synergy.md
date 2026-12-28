[Home](Home.md) > [Equipment & Build Synergy](Equipment-&-Build-Synergy.md)

# Equipment & Build Synergy

This pillar defines how items are authored, how they plug into the combat math, and how loot interacts with the classless build system. Equipment is the primary reward loop and the primary vehicle for build expression.

## Design Principles

- **Authored-Composed Loot.** Drops randomly select and combine authored shells and affix blocks within legal budgets. Component values are fixed by their definitions, without an additional random strength roll. Crafting deterministically produces the selected components/composition. Flat values, percentages, and mechanical effects are all supported. No drop-rate chase. (See [Affixes & Modularity](Affixes-&-Modularity.md).)
- **Future Handcraft Freedom.** Once the game is mostly built and functional, bespoke items or sets may be authored outside the block system to satisfy a specific build idea. This is a design-freedom principle, not a mechanical rule.
- **Damage Scaling Lives on the Item.** Every weapon uses a 70/30 stat split authored per item. The skill's Growth Split is canonical and independent. (See [Skill List](Skill-List.md) and [Derived Stats](Derived-Stats.md).)
- **Lean Silhouette.** 9 slots total. Each slot's contribution must register as meaningful under the Relative Delta Rule. (See [Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md).)
- **GCD and Auto-Attack Are Orthogonal.** The GCD governs activated abilities, consumables, and items. Auto-attacks run on an independent per-weapon timer. Neither system affects the other. (See [Combat Overview](Combat-Overview.md).)

## Equipment Access

Any character can equip equipment the player has found or crafted without character-level, attribute, class, or proficiency thresholds. Physical slot/hand compatibility still applies. Equipping gear does not grant unlearned abilities or remove an action's weapon/setup requirements. Proficiency improves effectiveness rather than granting permission to equip.

Shared equipment helps developing recruits close part of the general-level gap while veterans retain learned abilities, personal Ability Points, proficiency, and accumulated growth. Validate this catch-up effect alongside mixed-level party scaling; do not assume gear alone measures character mastery.

## Related Pages

[Gear Slots & Silhouette](Gear-Slots-&-Silhouette.md), [Weapon Data Model](Weapon-Data-Model.md), [Armor Data Model](Armor-Data-Model.md), [Affixes & Modularity](Affixes-&-Modularity.md), [Loot Generation](Loot-Generation.md)
