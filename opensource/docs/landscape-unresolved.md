# Project identities and redirects

[Directory](../REPOSITORIES.md) · [Clone guide](../repos/README.md) · [Research workflow](reference-corpus-workflow.md)

The original list dates from 2026-11-01. On 2026-12-16 we checked repository
identities against GitHub and read the default branch HEAD of each listed remote.
A similar title alone is insufficient. Use the author, language, platform and
purpose to distinguish projects. Review licenses separately.

## Recovered leads

| Original lead | Matching reference | Evidence for the match |
| --- | --- | --- |
| xirho | [zephyrtronium/xirho](https://github.com/zephyrtronium/xirho) | Generalized IFS plotter in Go. The [GTK interface](https://github.com/diamondburned/xirho-gtk) is a separate project. |
| fernery | [two-twelve/fernery](https://github.com/two-twelve/fernery) | Haskell command-line generator for ferns and other IFS images. |
| Fyre | [davidt/Fyre](https://github.com/davidt/Fyre) | Builds histograms from iterated chaotic functions. |
| web-fractals | [kiwijuice56/web-fractals](https://github.com/kiwijuice56/web-fractals) | The repository names Godot and both 2D and 3D web views. |
| rflsgen | [dimitri-justeau/rflsgen](https://github.com/dimitri-justeau/rflsgen) | R interface to [flsgen](https://github.com/dimitri-justeau/flsgen). Both are landscape references. |
| fractals-py-cuda | [EskoSalaka/Fractals-py-cuda](https://github.com/EskoSalaka/Fractals-py-cuda) | Project name, Python and CUDA agree. |
| mraster | [richmit/mraster](https://github.com/richmit/mraster) | C++ raster library. Included as a supporting tool. |
| Oxidizer | [dak180/oxidizer](https://github.com/dak180/oxidizer) | The maintainer identifies this copy as a **mirror** of the [SourceForge project](https://sourceforge.net/projects/oxidizer/). |

## Redirects and old paths

Four GitHub names from the previous helper redirect to other names. Two were
duplicate destinations. The helper now uses one row per canonical repository.
Existing folders remain in place. Historical paths in older evidence still identify
the checkout used at the time.

| Earlier name | Current name | Preferred destination below `repos/` |
| --- | --- | --- |
| YaEnergy/FractalExplorer | [Kiaticara/FractalExplorer](https://github.com/Kiaticara/FractalExplorer) | `renderers/interactive-cpp/FractalExplorer` |
| fractos/fractos | [fractos/fractos.github.io](https://github.com/fractos/fractos.github.io) | `browser-webgpu/fractos` |
| leoraclet/fractals | [leoraclet/fractals-generator](https://github.com/leoraclet/fractals-generator) | `renderers/interactive-cpp/fractals-generator` |
| NeKon69/MandlebrotSetSFML | [NeKon69/CUDA-FractalExplorer](https://github.com/NeKon69/CUDA-FractalExplorer) | `renderers/deep-zoom/CUDA-FractalExplorer` |

The old `renderers/interactive-cpp/fractals` and `renderers/deep-zoom/MandlebrotSetSFML`
copies may contain unique commits or edits. Leave them intact. The current helper
refuses an update if a checkout still points to a former owner or project name.

## Leads still outside the clone set

| Lead | What would settle it |
| --- | --- |
| sterling | A project page or author. [SterlingButters/Dash-Fractal-Explorer](https://github.com/SterlingButters/Dash-Fractal-Explorer) is already listed under its own identity. |
| Original Mandelbulber | A separately maintained pre-2.0 upstream. Keep version 2 distinct. |
| CrystalPalace, recursive-fractal-engine | A WebXR or WebGL2 project page and matching source owner. |
| MilkDrop preset converter | An exact tool name and source path. The projectM engine alone does not identify the converter. |
| openPlaG, FuzzyGraph, another_fractal_generator, gruff | An author, release, or source link matching the original description. |
| FractGen | The original Qt/KDE source. A JavaScript port is a separate project. |
| Terrain generator in Rust, Fract for Android | The specific author and application. The directory has several alternatives. |
| rafael-fuente/NumbaShader, s-macke/par-fractal | Verifiable upstream identities. Keep the existing paulrobello/par-fractal entry independent. |
| Mandelbulb 3D (MB3D) | A source distribution with verifiable license terms. |
| Shadertoy, GLSL, p5.js sketches, Fractal Explorer | A particular work and its author. A platform, language or shared title does not identify one repository. |

For a new match, record the evidence here, add the [directory row](../REPOSITORIES.md)
and follow the [maintenance checks](../repos/README.md#maintain-the-directory).
