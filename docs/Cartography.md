[Home](Home.md) > [Cartography](Cartography.md)

# Cartography

Cartography is a **player-owned skill** focused on passively clearing dungeon-map fog of war and recording expedition knowledge. Its meta progression passives expand the map and [Encyclopedia](Encyclopedia.md), qualify the player for [Hub Intel](Hub-Intel.md) upgrades, and eventually allow alternative player-chosen dungeon entrances.

## Ownership and Main Function

- Progression belongs to the player independently of recruits and Hub NPCs. It does not interact with character training, character stat growth, or the party-level enemy-scaling reference.
- The [autonomous party](Tactical-Directives.md#autonomous-exploration) uses the same map knowledge available to the player. Cartography passively records exploration and clears fog of war on the dungeon map. Discovered geography persists across missions in the same fixed dungeon. Exact reveal range and discovery triggers remain open.
- Its abilities are meta progression passives that unlock information and map capabilities. They do not create character combat casts.
- The Encyclopedia remains accessible at any time. Cartography's passive map/recording behavior is separate from Salvaging's Hub/between-fights access restriction.
- Combat-capability unlocks here concern **knowledge about enemy capabilities**, not granting enemies new attacks or granting characters combat abilities.

## Shared Progression with Hub Intel

Cartography directly unlocks Encyclopedia recording capabilities. Hub Intel upgrades control information available before a mission; purchasing Intel is not a requirement to record eligible discoveries. Cartography levels remain prerequisites for improving Intel.

The following information groups preserve the working progression without imposing a fixed order on the first Intel purchases. Intel's first enemy-focused pair offers Attack Types versus combined Weaknesses/Resistances; both remain learnable. **These groups are not skill levels.** Cartography uses its own paired passive purchases from the player's Ability Point pool. Exact recording thresholds, Cartography pairs, later Intel pairs, and costs remain open; this table does not assign a single level to both early recording categories.

| Stage | Hub Intel presentation | Cartography / Encyclopedia capability |
| --- | --- | --- |
| Initial | No Intel information. | Basic passive fog clearing and encountered-enemy entries. Record observed drops as loot is encountered; advanced capability fields remain locked. |
| Early option A | General enemy attack types. | Cartography unlocks recording of attack-type information directly. |
| Early option B | General enemy damage-type resistances and weaknesses, bundled. | Cartography unlocks recording of that enemy information directly. |
| Later 1 | Specific enemies expected on the selected mission, shown at mission select. | Show enemies on the map in areas whose fog was cleared in previous missions. Current positions and map-memory rules require the dynamic-location design below. |
| Later 2 | Enemy abilities and boss information. | Show enemies on the map inside fog of war. The corresponding enemy-recording details must follow the Encyclopedia's field-unlock rules. |
| Later 3 | Detailed boss mechanics. | Expand earlier observed-drop records into complete available drop pools and quality information. |

Encounter history is retained from the start. New recording unlocks populate eligible information for previously encountered subjects without requiring another encounter solely to fill those fields. Exact observation/evidence requirements still need authoring. Recorded enemy stats use general profiles, potentially at archetype granularity, rather than frozen exact mission values. Precise presentation and the stat-disclosure stage remain open.

## XP Direction

Cartography XP should reward meaningful exploration and knowledge acquisition: newly discovered areas/features, distinct mission objectives, and new enemy knowledge. It must have useful progression opportunities beyond first-time terrain discovery. Exact events, first-discovery versus repeat rewards, awards, leveling curve, and cap remain open.

Fixed geography stays charted. Do not reset discovered fog solely to create repeat XP. Later marker and entrance perks must retain value across new dungeons, unexplored branches, and different missions.

## Additional Meta Passives

- Show treasure chests on the map outside fog of war first, then inside fog of war at a later unlock.
- At higher levels, allow the player to choose alternative entrances for a dungeon where the current mission permits them. Exact level, entrance-discovery, and mission-eligibility requirements remain open.
- Further passives can be authored later; these directions do not assign additional tiers or values.

## Persistent Geography and Current Mission Markers

Dungeon geography is fixed, while placements, objectives, and active entrances/exits vary by mission. Preserve terrain discovery and previously cleared fog across missions in that dungeon. Apply unlocked enemy/chest markers to the current mission's placements rather than replaying old coordinates. See [Dungeon & Mission Design](Dungeon-&-Mission-Design.md).

Previously charted areas do not prove that an old enemy or chest is still there. Define marker precision and update frequency, including whether positions are live or last-known during the current mission. Revealing an enemy or chest icon inside fog does not by itself define whether the surrounding terrain also becomes revealed.

Perception is character-owned detection of traps, false walls, and similar environmental features. Cartography handles the shared map and retained knowledge. Exact rules for recording detected features, persistent secret-route knowledge, and changing trap placements remain open.

## Remaining Decisions

- Exact qualifying exploration/knowledge events, repeat rewards, XP amounts, leveling curve, and cap.
- Numeric Cartography prerequisites and Intel upgrade costs.
- Cartography passive pairs and point income/costs; Intel's owner, leveling method, later pairs, and numeric prerequisites.
- Stable map-area identity, retained discovery, and changing mission placements/route availability.
- Initial visibility, exact evidence for retroactive population, stat disclosure, and recording triggers.
- Enemy/chest marker detail, update frequency, and terrain-reveal interaction.
- Entrance unlocks and mission restrictions.
- Recording environmental discoveries from character Perception in [Skills & Proficiencies](Skills-&-Proficiencies.md).
- Prototype milestones; this design does not automatically add the full system to V1 or V2.

## Related Pages

[Encyclopedia](Encyclopedia.md), [Hub Intel](Hub-Intel.md), [Dungeon & Mission Design](Dungeon-&-Mission-Design.md), [Skill List](Skill-List.md), [Hub & Persistence](Hub-&-Persistence.md), [Open Questions](Open-Questions.md)
