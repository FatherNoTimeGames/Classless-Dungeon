# Touch and mouse controls

[Status](STATUS.md) · [Interface design](Interface-Design.md) · [Play Missing Wages](Phase-3-Traversal.md)

**Confirmed prototype direction.** Use direct touch interaction rather than a virtual controller. All input methods invoke the same menu, order and Directive logic. Keep the controller-first game intact while making the current management prototype testable on a touchscreen or with a mouse.

## Play

Open the project in Godot 4.8 and run it. Touch-capable mobile platforms start with the on-screen controls visible; a touch or mouse click also reveals them. Controller or keyboard navigation switches back to the original prompts.

| Interaction | Result |
| --- | --- |
| Begin / Pause / Resume | Start an expedition or toggle tactical pause. |
| Menu / Back | Open the game menu or return to the previous page. Opening a management window preserves pause state. |
| Tap a party portrait or character | Select and follow that character. |
| Tap an enemy | Highlight it without changing the followed party member. |
| Tap the same character again, or hold its nameplate | Inspect the character. |
| Sheet / Inspect | Open the selected member's sheet or inspect the highlighted unit. |
| Tap a menu row; tap minus or plus | Activate an enabled row or adjust its value. |
| Swipe a list; mouse wheel | Scroll without executing a row. Hold a row to focus and read its details. |
| Drag a Directive's right-hand grip | Reorder that rule. Drop within the list to commit; dropping outside cancels. |
| Drag empty combat field / pinch | Detach from follow and pan or zoom. |
| Recenter | Restore automatic follow and fit. Selecting a party member or switching to controller navigation also restores follow. |
| Tap a valid target or use target arrows | Preview the target; confirm separately. |
| Tap or drag on the ground in Move to mode | Preview the destination without issuing an order. Confirm using Queue move. |
| Tap the compact meter or Performance | Open full party performance for the current fight or mission. |

**Adjustable for testing.** Under Menu → Display and alerts, choose Compact, Standard or Large UI scale. This changes menu row height, menu text, portrait text and nameplate size, not the base viewport resolution. The default is Standard. Preferences persist with the existing playbook.

## Implementation and limits

[RoomPointer](../game/room/pointer.gd) handles pointer gesture state and hit-testing. [RoomInput](../game/room/input.gd) delivers real pointer and controller events; [RoomHUD](../game/room/hud.gd) shares drawn regions with the pointer. Both paths reuse the same validated order submission and editor operations. Disable duplicate synthetic touch/mouse events. A gesture interrupted by a page or encounter change cannot activate the old control. Ground previews temporarily hold the camera steady; confirmation or cancellation releases the preview lock, without changing a previously manual camera. Invoking an order still requires an explicit confirmation.

**Provisional:** the 12-logical-pixel drag threshold, 0.55-second long press, three UI sizes, and zoom limits are test values. The travel chart remains a fitted schematic and is not steered directly. Zoom and pan apply to the combat view. No direct avatar control, new combat mechanics or gameplay automation changes are introduced.

**Verification:** [touch tests](../game/tests/touch.gd) exercise a complete expedition and rescue drill, direct targeting, pause semantics, camera gestures, explicit confirmation, arena bounds, cancellation, nested Directives and reordering, scrolling, UI scale and controller handover. Run `sh tests/check.sh` from the game folder. The five optional touch layout traces from `tests/layout.gd` are approximate previews, not device screenshots. Physical touch/S Pen, Android export, actual font rendering, small-screen readability and handheld performance remain to be tested. Apply these interactions to future Hub screens as they are implemented.
