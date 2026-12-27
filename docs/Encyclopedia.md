[Home](Home.md) > [Encyclopedia](Encyclopedia.md)

# Encyclopedia

The in-game Encyclopedia is a shared player reference that can be opened at any time. It contains the dungeon map, enemy records, and game-wide catalogs. Entries unlock as their subjects are encountered. [Cartography](Cartography.md) directly governs recording and map capabilities; [Hub Intel](Hub-Intel.md) supplies pre-mission forecasts.

## Contents and Entry Discovery

| Category | Intended contents | Discovery / progression |
| --- | --- | --- |
| Dungeon map | Explored terrain, routes, entrances/exits, and unlocked enemy/chest markers. | Fixed geography and cleared fog persist across missions. Placements, objectives, and active entrances/exits vary; marker detail/update rules remain open. |
| Enemies | Identity, general stat profiles, abilities, resistances/weaknesses, attack types, boss information/mechanics, observed drops, and later full drop pools. | Encounter creates an entry. Cartography directly unlocks recording; Intel controls pre-mission forecasts. Retained encounter history supports eligible retroactive updates. Archetype-level stat summaries remain a provisional readability direction. |
| Items | Information about encountered items. | Entry unlocks on encounter. |
| Abilities | Information about encountered abilities. | Entry unlocks on encounter. |
| Skills | Information about encountered skills. | Entry unlocks on encounter. |
| Effects | Information about encountered effects, including statuses. | Entry unlocks on encounter. |
| Other game-wide lists | Additional authored information catalogs as needed. | Follow the encounter-based discovery principle; exact categories remain open. |

Item, ability, skill, and effect catalogs are informational. Seeing an entry does not learn an ability, grant a skill level, unlock a passive, or discover a crafting recipe. Those gameplay permissions belong to their owning systems. Recipe discovery through [Salvaging](Salvaging.md) is a separate progression event.

Define what counts as an encounter for each category. Intel roster previews, vendors, observed enemy abilities, and recovered components must not silently create inconsistent discovery rules.

## Enemy Knowledge

- Encountered enemies are added even before detailed combat knowledge is available.
- Record enemy attack types and resistances/weaknesses as Cartography's corresponding recording categories become available. Retain encounter history so eligible newly unlocked fields can populate for previously encountered enemies without a forced revisit.
- Later progression supports ability/boss information, detailed mechanics, and full drop-pool disclosure. The working sequence is owned by [Cartography](Cartography.md). Intel upgrades govern mission forecasts rather than recording permissions.
- Field unlocks reveal information; they do not change enemy behavior or the party's combat capabilities.
- Existing live-combat readability requirements still apply: actionable telegraphs and resolution feedback must remain readable. Persistent reference-field gates must be reconciled with observed ability/effect entries.
- Recorded enemy stats should be general, potentially summarized by archetype for readability. They are not exact cached mission values; generated enemy numbers still vary with mission progression, selected difficulty, and enemy presets.
- Individual enemy entries can retain unlocked enemy-specific capabilities, resistances/weaknesses, and drop information alongside those general profiles. Exact profile granularity and labels remain open.
- Define exact evidence for retroactive population, stat-summary disclosure stages, and disclosure of unseen items in unlocked drop tables.

## Observed Drops and Complete Loot Information

Early enemy records remember items, components, and materials actually observed dropping from those enemies. This supports recipe hunting before complete drop-pool information is unlocked.

Later progression reveals the full available pools and quality information. Since ordinary equipment is assembled, describe available base shells, affix pools, materials, quality rules, and any specifically authored drops. Do not present a generated composition as a fixed named-item drop probability unless its drop rule actually defines one.

Exact observation/provenance rules, conditional pool presentation, odds disclosure, and treatment of unseen item entries remain open. Observed-drop knowledge does not automatically discover a crafting recipe; that remains [Salvaging](Salvaging.md) progression.

## Automatic Lore and Progress Rewards

Lore accompanies information discovery automatically. An encountered enemy can begin with an obvious physical description; recording its attack types adds a related lore blurb, and later knowledge updates can add further context to the entry. Lore is complementary information, not a separately earned reward or a separate Lore skill.

Encyclopedia progress should provide a **small material-gain benefit**. It is tertiary but meaningful: it supports the existing resource loop without making completion a requirement. Reward direction:

- Ordinary exploration earns most of the benefit.
- Rewards accumulate across progress milestones rather than depending on complete collections.
- Total benefit has a modest ceiling; focused completion can remain optional.
- Normal combat difficulty does not assume these rewards, and the material benefit is excluded from the party-level enemy-scaling reference.
- Lore pages, illustrations, titles, and other aesthetic/story unlocks are not the mechanical reward model. Automatic entry text remains complementary.

Exact milestones, eligible materials and sources, chance versus quantity, values, stacking, and the ceiling remain open. No damage bonus, XP bonus, or additional progression skill is adopted.

## Availability and Presentation

The player can consult unlocked entries and the map in the Hub or during missions. UI navigation and simulation pause behavior remain to be specified. Access to the Encyclopedia does not bypass fog of war or field-unlock permissions.

## Related Pages

[Cartography](Cartography.md), [Hub Intel](Hub-Intel.md), [Dungeon & Mission Design](Dungeon-&-Mission-Design.md), [Enemy Generation](Enemy-Generation.md), [Skills & Proficiencies](Skills-&-Proficiencies.md), [Salvaging](Salvaging.md), [Combat Feedback](Combat-Feedback.md)
