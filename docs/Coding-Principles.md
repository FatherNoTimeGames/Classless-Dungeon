[Home](Home.md) > [Coding Principles](Coding-Principles.md)

# Coding Principles

Use Godot 4. Prioritize sustainable solo development, artist-friendly authoring, and maintainability over premature optimization or unnecessary complexity.

## Platform Priority

Complete and validate each higher-priority platform before adapting to the next.

| Priority | Platform | Requirements |
| --- | --- | --- |
| 1 | Steam Deck / controller | Design input, UI, and performance budgets for handheld play. Pause commands and Directive editing must work smoothly with gamepad. Personal APK builds for Bluetooth-controller testing on low-end Android are permitted but must not drive design. |
| 2 | Desktop keyboard/mouse | Add keyboard/mouse support without assuming mouse precision in the underlying UI. |
| 3 | Mobile touch | Adapt after PC parity. Support low-spec hardware. No mobile-exclusive mechanics. |
| 4 | Console | Defer until the core Steam Deck loop is proven. |

**Prototype exception.** The [touch pass](Touch-Controls.md) is implemented before the Hub phase to support tablet playtesting. Production remains controller-first.

## System Boundaries

- **Isolated interfaces:** Equipment changes must not require changes to combat-core code.
- **Data-driven content:** Store characters, Directives, items, enemies, skills, abilities, statuses, affix blocks, and universal abilities such as Auto-Attack in external data. Code defines behavior; data defines values. Adding a supported skill or changing a debuff duration must not require gameplay-script edits.
- **Single responsibility:** Each script/node handles one concern. Keep scripts near or below 300 lines as a guideline; split unrelated concerns. Prefer clarity over rigid DRY adherence.
- **Safe iteration:** Validate missing/malformed data, log actionable errors, and use safe defaults. Do not crash the editor or corrupt saves.

## Replaceable presentation

**Confirmed direction.** Build the prototype so the artist can replace placeholder visuals as the project develops. Keep combat, targeting and controller behavior independent of the current art. Use ordinary Godot scenes and shared resources where practical.

- Give each actor a stable ground position and a separate visual child. Configure sprite offsets and overhead indicator anchors with the visual. Sprite dimensions and animation frames must never determine range, collision or combat timing.
- Keep UI commands and focus navigation independent of icons, fonts and panel textures. Use a shared Theme for styling and allow layout adjustments when assets change.
- **Prototype check.** Replace a placeholder with a taller sprite and change a command panel's styling. Verify the actor's feet stay planted, indicators clear the head, combat range and timing stay unchanged, and the same D-pad sequence still queues the command. The [pixelated UI test](Interface-Design.md#design-direction) remains deferred.

## Modding and Extension

- Export all tuning: GCD, threat multipliers, injury thresholds, attack speeds, armor, block mitigation, and affix budgets.
- Use enumerated effects, registered behaviors, and explicit fields. Avoid opaque authored function references where a documented data interface suffices.
- Document public extension hooks in inline comments with inputs, outputs, usage, and examples, including Directive conditions, statuses, and affix effects.
- Version Resource schemas. Breaking changes require migrations or clear deprecation notices.
- Prepare for open-source release and avoid proprietary dependencies.

## Content Authoring

- **Inspector first:** Use custom Resources for skills, equipment, enemies, Directive presets, statuses, affix blocks, and universal abilities. Supply typed fields, validation, tooltips, and drag-and-drop references.
- **Visual tools:** Use lightweight EditorPlugins for relational/hierarchical data: Directive slots, skill dependency graphs, affix libraries, and status builders. Do not require raw JSON for routine authoring.
- **JSON fallback:** Support bulk import/export, version-control diffs, and modder access. Inspector/visual tools remain canonical.
- **Actionable validation:** Show Inspector warnings or console messages with fixes. Preserve the source's example: “Skill ‘Fireball’ references nonexistent stat ‘MAGIK’. Valid: STR, INT, AGI, VIT.” The actual validation list must come from the registry; the example is illustrative.
- **Hot reload:** Reflect data changes in-editor without a full restart where possible.
- **Content without code:** A new enemy, skill, ability, status, affix, or gear type should need no GDScript edits when its underlying behavior already exists. A need to edit code for supported content indicates an authoring-system gap.
