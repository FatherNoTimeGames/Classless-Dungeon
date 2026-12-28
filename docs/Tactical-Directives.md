[Home](Home.md) > [Tactical Directives](Tactical-Directives.md)

# Tactical Directives

Tactical Directives are preset or player-authored behavior rules for party members. This is the system previously referred to as AI Directives. Its purpose is to execute the player's strategy predictably and explainably.

## Default behavior and orders

**Confirmed.** A role preset is a starting set of Tactical Directives. The same rules and ten-slot limit govern both default and customized behavior. This lets companions contribute immediately and lets players inspect and adjust the behavior they already know.

[Recruitment](Classless-Characters.md) supplies the starting preset. Once editing is available, players can modify that recruit’s set, build a new one from scratch or apply another preset. Changing presets does not teach abilities or bypass equipment requirements.

**Orders.** An explicit order temporarily overrides routine behavior. Once the order finishes or expires, the companion resumes autonomous behavior. See [party control](Classless-Characters.md) and [pause commands](Combat-Timing-&-Actions.md).

**Open.** Define the initial preset roster and rules. Decide how to handle a missing ability or incompatible equipment when changing presets, including what happens when requirements are met later. Test whether the party can handle an ordinary pull while the player concentrates on their own role.

## Established Rules

- Each character has **10 active directive slots**.
- The slot limit creates choices about which situations to automate and which to handle through pause commands.
- The 10-slot hotbar is a separate quick-access interface. Every known ability remains available through the pause Command Menu.
- Pause commands temporarily override Directives, obey normal combat legality, and return the unit to normal Directive behavior after completion or expiry.
- Characters' roles emerge from equipment, skills, abilities, and programmed behavior rather than class labels.
- Legal, correctly authored rules must execute reliably. Combat logs explain which rule matched and why an action succeeded or failed.

See [Classless Characters](Classless-Characters.md), [Combat Overview](Combat-Overview.md), and [Combat Feedback](Combat-Feedback.md).

## Authoring and Modularity

Directive presets and conditions/actions are data-driven content authored through Godot Resources and an eventual lightweight visual editor. Behaviors use documented interfaces and registered structured handlers, consistent with [Coding Principles](Coding-Principles.md).

## Prototype Scope

See [Prototypes](Prototypes.md) for the distinction between running presets and editing rules.

## Related Pages

[Combat Timing & Actions](Combat-Timing-&-Actions.md), [Combat Feedback](Combat-Feedback.md), [Open Questions](Open-Questions.md)
