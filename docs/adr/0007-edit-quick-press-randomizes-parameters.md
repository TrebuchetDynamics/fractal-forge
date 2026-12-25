# A quick press on Edit randomizes the parameters; hold opens Controls

Accepted (owner decision, 2026-12-06): in the viewer toolbar, a quick press on the Edit button (`ViewerTool.controls`, key `viewerControlsButton`) randomizes the parameters of the current fractal. A hold (long press, Shift+Enter, or the screen-reader long-press action) opens the Controls panel. The Color button follows the same pattern: a quick press randomizes the palette and a hold opens the palette settings. The tooltip and the screen-reader label of Edit are "Randomize parameters. Long press for controls" (`tooltipRandomizeParamsWithControls`), naming the primary action first and explaining how to open Controls.

The owner wants one press to give a new shape. The viewer is for exploration first, and the exact values are the secondary need.

This behaviour was added in commit `8e5d7cd6` (2026-11-11). Issue #197 (a playtest finding: "a tap on Edit opened nothing") swapped the two actions in commit `a29009cc` (2026-12-02), and this record restores them. A report that a tap on Edit does not open Controls describes the intended behaviour. It is not a defect, and it is not a reason to swap the actions again.

Presentation ([#1077](https://github.com/TrebuchetDynamics/fractal-forge/issues/1077)): the viewer toolbar uses icons without permanent captions. Edit uses the sliders icon and Color uses the palette icon. This does not change the localized tooltips, screen-reader names, gestures or keyboard actions.

## Considered Options

- A tap opens Controls and a hold randomizes (issue #197). Rejected by the owner: it makes the frequent action the slow one.
- A tap opens a menu with both actions. Rejected: two presses for the frequent action.
- A tap randomizes and a hold opens Controls (this decision).

## Consequences

Controls stay reachable without a hold: the Controls button in the viewer header (`viewerEditParametersAction`). Randomize parameters also stays in the random options opened by holding Mix and in the Controls panel.

A person who expects Edit to open a panel sees the fractal change. If this needs a remedy, improve how the hold is taught (a hint, a tooltip text, the first-run tips). Do not change which action the quick press does.

`test/fractal/fractal_viewer_screen_widget_test.dart` (`Edit tap randomizes and Edit hold opens Controls`), `test/fractal/fractal_view_controls_test.dart` and `test/fractal/viewer_mobile_toolbar_test.dart` pin the two actions and the label. A change that makes them fail needs a new decision record from the owner that replaces this one, not an edit of the tests.

Tests and journeys that need the Controls panel hold Edit (`openViewerControlsHud` in `integration_test/helpers/ui_test_helpers.dart`) or use the header Controls button.

## Amendment 2026-12-12

Accepted in [issue #602](https://github.com/TrebuchetDynamics/fractal-forge/issues/602): Randomize parameters now keeps `iterations` and `bailout` as well as the current palette. If no parameter can be randomized, it applies a randomly chosen built-in preset (including its view), excluding any preset that would leave the state unchanged after preserving those settings. With fewer than two built-in presets, the state stays unchanged. This applies to Edit, Tools and the Controls panel; Number Wall keeps its own randomization. This amendment does not change the tap and hold actions or the Edit label.

## Amendment 2026-12-21

At the owner's request ([issue #1019](https://github.com/TrebuchetDynamics/fractal-forge/issues/1019)), a quick Edit should change the picture without a jump even when there is no shape parameter to shuffle. This replaces the previous rule for fewer than two built-in presets: glide to a bounded camera sample near the **default preset view**, not the current view, so repeated presses cannot drift away. Trajectory views are not sampled. If no sample is available, the view stays put.

With two or more presets, glide to a randomly chosen distinct preset, moving its camera and numeric parameters together. If preserving palette and quality makes every preset identical to the current state, use the same bounded camera fallback. Edit, Tools and the Controls panel keep the palette, `iterations` and `bailout`; Number Wall keeps its own randomization. The tap and hold actions and the Edit label are unchanged.

## Amendment 2026-12-23

[Issue #1076](https://github.com/TrebuchetDynamics/fractal-forge/issues/1076) removes the Tools menu referenced in the earlier amendments. The tap-accessible route to Controls is now the viewer header (`viewerEditParametersAction`), even when Edit is hidden. Hold Mix for random options. The original Edit decision stands: a quick press randomizes, a hold opens Controls.

## Amendment 2026-12-24

The owner reported that Edit moved the camera instead of changing parameters. This supersedes the camera and preset fallbacks in the December 12 and 21 amendments for viewer parameter actions. Quick Edit must keep pan, zoom, rotation and the deep anchor fixed throughout the animation. Hold still opens Controls.

Randomize shape parameters first. If none can change, vary iterations and bailout within the module's allowed ranges, respecting explicit exclusions. Preserve the palette. Keep the current state if nothing can vary. At deep zoom, keep the Burning Ship power that supports the current zoom. Number Wall retains its dedicated randomizer. General scene randomization and looper camera sampling remain separate.
