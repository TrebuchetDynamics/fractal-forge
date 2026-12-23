# Color panel: paired captures and input checks

Flutter 3.47.9 release web, Playwright Chromium with semantics enabled,
SwiftShader, simulated 360 × 780 viewport at DPR 1. These are browser checks,
not physical device or screen reader results. The capture descriptions below
follow the [repository rule for QA images](../../.gitignore#L127).

## Mandelbrot at rest → holding Color

| Pair | Reproduction query | At rest | After hold |
| --- | --- | --- | --- |
| Bright | `?t=mandelbrot&z=200&x=-1.74975915&p.colorScheme=0&p.iterations=450` | Cyan and yellow filaments against black, Fire palette. | The same filaments remain visible above the panel. Fire is checked; Ocean is next to it. |
| Moonlit | `?t=mandelbrot&z=500&x=-0.743643887037158&y=0.131825904205330&p.colorScheme=61&p.iterations=400` | A grayscale spiral on the left and a bright ridge on the right. | The spiral stays in place. Grayscale relief 3 is checked beside Psychedelic relief 3. |

In both pairs, holding Color left the camera and palette unchanged. The panel
pointed to the outlined Color button. The first changed RGB row was y=531;
no pixel changed in the top 64%. Selecting Ocean (0 → 1) or Psychedelic relief 3
(61 → 60) changed the artwork without changing zoom or pan. The PNG pairs
matched across both runs (SHA-256 prefixes, rest → hold): Bright
`9c0b2e9b1f50` → `cc20444e0274`; Moonlit `5b9c1a7f181c` → `4ecb8ff7fa1b`.

## Hit tests

| Position in logical pixels | Input | Result |
| --- | --- | --- |
| Above, (180, 453) | Drag (+60, −30) | Camera panned; panel stayed open. |
| Beside, (10, 608) | Wheel −140, also while holding the mouse button | Zoom changed from 200 to 230.05 or 500 to 575.14; releasing the button kept the panel open. |
| Outside, (180, 260) | Click | Panel closed; camera and viewer route stayed put. |

The same checks at 1200 × 800 used (600, 473), (10, 628) and (600, 260).
On Zeta critical strip at 375 × 667, holding Color showed “No palette choices
for this fractal.” without changing state. Close returns to the viewer; use
Mandelbrot for named palettes.

Flutter widget checks cover 56-pixel targets, reduced motion, RTL, 3× text,
Back with a catalog route underneath, and comparison ownership using the real
comparison renderer in a fixture. The full overlay matrix, native screenshot
suite, Number Walls download journey and hardware GPU testing were not run.
