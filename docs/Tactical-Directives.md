[Home](Home.md) > [Tactical Directives](Tactical-Directives.md)

# Tactical Directives

Tactical Directives are preset or player-authored behavior rules for party members. This is the system previously referred to as AI Directives. Its purpose is to execute the player's strategy predictably and explainably.

**Prototype scope.** The [management prototype](Prototypes.md#playable-format) runs the entire party through Directives. Direct-control rules apply to the later player-controlled experience.

## Party instructions and assignments

**Confirmed direction.** Let players set shared expedition behavior separately from each character’s ten Tactical Directives. This gives the party one plan for travel, regrouping and initiating encounters. Individual rules decide how members act on that plan. [Recruitment roles](Classless-Characters.md#recruitment-and-starting-roles) still describe initial build and preset fit.

**Open proposal.** Assign duties in the Hub. Allow one member to hold several duties. Test a front member who leads movement, a puller who initiates fights, a main tank who tries to keep enemies occupied, a target caller who sets the group’s focus and a primary healer whose readiness matters before a pull. Treat the assignments as references for existing rules. Decide which responsibilities need their own settings and how to handle missing or unavailable assignees.

**Proposed test.** Let the shield user lead, pull and tank. Assign the greatsword user to call targets and the wand user to heal. With two enemies engaged, check that the tank can turn to protect the healer while the group finishes its original target. A temporary target switch should be distinguishable from deliberately changing the focus. This test needs multiple enemies and can follow the [initial solo pulls](Prototypes.md#first-playable-management-loop).

## Default behavior and orders

**Confirmed.** A role preset is a starting set of Tactical Directives. The same rules and ten-slot limit govern both default and customized behavior. This lets companions contribute immediately and lets players inspect and adjust the behavior they already know.

[Recruitment](Classless-Characters.md) supplies the starting preset. Once editing is available, players can modify that recruit’s set, build a new one from scratch or apply another preset. Changing presets does not teach abilities or bypass equipment requirements.

**Orders.** An explicit order temporarily overrides routine behavior. Once the order finishes or expires, the companion resumes autonomous behavior. See [party control](Classless-Characters.md) and [pause commands](Combat-Timing-&-Actions.md).

**Preset compatibility — confirmed.** Players can apply a preset even when a character lacks a required ability or item. Keep each affected Directive visible in its original position, show all unmet requirements and skip it during evaluation. Other eligible rules continue to work. When the character meets all requirements, automatically re-enable the affected rule in place. Recheck compatibility after ability and equipment changes. This preserves the player’s plan and shows what the recruit still needs.

**Validation.** Apply a preset with a rule requiring both an unknown ability and missing gear. Learn the ability and verify that the gear warning remains. Equip the gear and verify that the rule becomes eligible without reapplying the preset. Unequip it and check that the rule becomes unavailable again.

**Open.** Complete the rules for the [starting roles](Classless-Characters.md). Test an autonomous pull first. Revisit companion support for direct play later.

## Default healer

**Confirmed.** Prioritize healing and maintain a safe distance. When healing demand is low, contribute damage while preserving enough Mana to respond to injuries.

- Cast an offensive spell only if the Mana remaining after its cost meets or exceeds the reserve. Healing can spend the reserve.
- Use [free auto-attacks](Weapon-Data-Model.md) when safe and in range, even at low Mana. A Wand can attack from range. A Staff user never closes to melee solely to auto-attack.
- Both loadouts can cast offensive spells. More elaborate responses to incoming damage can be explored through custom Directives.

**Open.** Set the reserve and healing thresholds during tuning. Normal [cast locks and cooldowns](Combat-Timing-&-Actions.md) still apply.

**Planned test.** Repeat a pull with each weapon. Check the healer’s position, try an offensive cast exactly at the reserve boundary and another that would cross it, then injure an ally. Verify that the healer can spend reserved Mana and record any delay from an earlier offensive cast.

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
