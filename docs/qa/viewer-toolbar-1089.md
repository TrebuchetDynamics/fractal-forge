# Viewer toolbar: overflow, focus and hold actions

Flutter 3.47.9 release web, Playwright Chromium with semantics enabled and
SwiftShader. These are simulated viewports, not physical device, native
integration or screen reader results. Following the [QA capture rule](../../.gitignore#L127),
the images and `focus.webm` stay in the run's `toolbar-evidence.zip` outside Git.

## Mandelbrot: scroll to the last tool and back

Each series has `start`, `middle`, `end` and `return` captures. Scroll over the
strip, first partway, then to the end, then back to the beginning.

| Series | Viewport | Start | Middle | End | Return |
| --- | --- | --- | --- | --- | --- |
| `ltr` (English) | 360 × 780 | Right | Both | Left | Right |
| `rtl` (Arabic) | 360 × 780 | Left | Both | Right | Left |
| `rail` (English) | 780 × 360 | Down | Both | Up | Down |

Each 8 × 16 sample in the horizontal margins had 16 bright pixels with a
chevron and zero without. At 1024 × 768 all nine tools fit and both samples
were empty. On the rail, Edit's top edge moved from y=184 to 104 to 16 and
back to 184. The ten-target row, trackpad flings, gesture cancellation,
pinned Report, reduced motion and saved layout changes are widget checks.

## Discover a hold

- Without history, Undo is dimmed with no dot or Redo description. Activate
  Edit, then Undo. The dot appears and the description becomes “Hold or
  Shift+Enter: Redo”. Holding Edit instead opens Controls.
- `focus.webm`: Tab from Edit through Color, Mix, Fullscreen, Kaleidoscope and
  Fourier to Text overlay, then Shift+Tab to Fourier. The focus ring moves
  with the tool and the strip scrolls to reveal the last buttons.
- Press Enter on Edit: its focus tooltip clears so the first-use example is
  readable. Rotate to landscape and Tab to Color: the tooltip sits beside
  the rail, leaving Mix visible. Widget regressions also check rail clearance
  in English and Arabic with 56-pixel targets and 3× text.
