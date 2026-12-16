# Google Play listing assets

The current delivery files and their order are defined in [assets.json](assets.json). See [README.md](README.md) for publishing and capture provenance.

| Asset | Campaign dimensions | Encoding |
|---|---|---|
| Feature graphic | 1024×500 | Opaque RGB PNG |
| App icon | 512×512, at most 1024 KB | Opaque sRGB 32-bit RGBA PNG |
| Phone screenshots | 1080×1988 | RGB PNG |
| Tablet screenshots | 1600×2734 | RGB PNG |

Google Play screenshots must be between 320 and 3840 pixels on each side, with the long side no more than twice the short side. Use actual app captures and up to eight images per device group. This campaign supplies seven phone images and four tablet images.

Delivery images are composed by `scripts/compose-store-screenshots.py` from full
1080×1920 / 1600×2560 device captures. The composer trims the Android status and
navigation bars and adds a 240 px (phone) or 300 px (tablet) caption band, giving the
1988 px and 2734 px delivery heights. App pixels are never rescaled or retouched, and
the composed aspect ratios stay inside Play's 2:1 limit.

Title: at most 30 characters. Short description: at most 80. Full description: at most 4000. All fields must be nonempty.

Source: [Google Play preview assets](https://support.google.com/googleplay/android-developer/answer/9866151).


## Promo video

[Download the Mandelbrot deep zoom](play-promo.mp4) or view the
[first frame](play-promo-first-frame.png). This campaign uses a 24-second,
1920×1080 (16:9), 30 fps H.264 MP4 with no audio. The single continuous scene
contains only app-rendered fractal pixels, without app chrome or overlays.
See [provenance, scene description and regeneration](PLAY_PROMO.md).

Google Play takes a YouTube video URL, not the MP4. Follow the
[owner upload checklist](PLAY_UPLOAD_CHECKLIST.md#listing-only-assets).

## App-derived icon replacement

The owner selected **A · Aurora** on 2026-12-15. Fractal Forge rendered this custom Zig-Zag Julia preset at 2048×2048. The preparation script rotated the capture 45° clockwise, cropped a 1444×1444 square and downsampled it for each size. [Provenance](../../assets/fractal-forge-icon-source.json) owns source/output hashes; the raw capture, state, preset and mask proof are retained under `assets/icon/zig_zag_julia/`.

`assets/icon/ic_launcher_512.png` is a full-square opaque sRGB 32-bit RGBA PNG, 512×512 and below 1024 KB, without baked outer shadow or rounded mask. Screenshots and feature graphics remain RGB. The validator now allows fully opaque RGBA for icons only, with transparency/dimension/size regressions. Android adaptive foreground/background remain separate launcher assets.

Aurora is local. The previous icon-only Play edit for **B · Open Spiral** was committed and verified from a fresh edit across all 15 locales live at the time. Uploaded SHA256: `c22c4fde194800588d21ad3ef2047749bb6335ce4b3fff605c00b1a054396c41`. Live text/video and all inspected non-icon image groups are unchanged. Public review/propagation and actual installed-device appearance are not claimed; no app binary or release track changed. See [the accepted scope and actual authority](../engineering/spec.md#app-derived-zig-zag-julia-icon).
