# Fractal reference directory

<!-- Third-party: fractal-reference-directory, see THIRD_PARTY_NOTICES.md -->

[Start here](README.md) · [Compare with Forge](MATRIX.md) · [Find and clone a project](repos/README.md) · [Record provenance](docs/reference-corpus-workflow.md)

Each project link opens the GitHub default branch revision observed on **2026-12-16**.
The helper reads these tables directly. It clones the current branch tip, which can move.
Use the link for the recorded revision and record the actual commit you study.

**Study focus** suggests what to investigate. It does not imply a tested feature.
**License** is GitHub’s repository-level detection at collection time. **Review** means
GitHub returned NOASSERTION. **Unknown** means no identifier was returned.
Check the license for each source file and asset before reuse, even for a named license.
**Large** includes the original optional toolkits and projects whose reported repository
size reached 150,000 KiB at collection time. Actual transfer sizes vary.

### Browse by topic

- **Rendering** · [Native renderers and GPU pipelines](#renderers) · [Deep zoom](#deep-zoom) · [Formula collections](#formula-catalogs)
- **Interactive viewers** · [Desktop classics](#desktop-classics) · [Browser and WebGPU](#browser-webgpu) · [Mobile](#mobile) · [Apple Metal](#apple-metal)
- **Procedural graphics** · [Flames and iterated function systems](#flames-ifs) · [L-systems](#lsystems) · [Terrain and noise](#terrain)
- **Numerical experiments** · [Dynamical systems](#dynamics) · [Specialized plots and generators](#specialized)
- **Supporting tools** · [Small command-line examples](#cli-small) · [Research toolkits](#research-toolkits)

Some topics span categories. To find perturbation examples across both renderer
groups, run `./opensource/scripts/clone-all.sh --search perturbation` from the app root.

## apple-metal

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [mmar/mandelbrot-explorer](https://github.com/mmar/mandelbrot-explorer/tree/e945eb7e9e89e69f8d161fdf0a115ec6b998a747) | `apple-metal/mandelbrot-explorer` | standard | 0BSD | Metal interaction across macOS and iOS |
| [haawa799/Metal-Mandelbrot-Fractal](https://github.com/haawa799/Metal-Mandelbrot-Fractal/tree/d3246552a09ed78a17846358682ac0476eb895b3) | `apple-metal/Metal-Mandelbrot-Fractal` | standard | MIT | Swift host and Metal compute kernel |
| [Misfits-Rebels-Outcasts/RealityKit-Terrain-Shader](https://github.com/Misfits-Rebels-Outcasts/RealityKit-Terrain-Shader/tree/03a3db4b51849994710ae8470f80a62c93ca73e5) | `apple-metal/RealityKit-Terrain-Shader` | standard | Unknown | Terrain surface and geometry shaders |
| [markusmoenig/ShaderMania](https://github.com/markusmoenig/ShaderMania/tree/3ccba32e925bd17c9147cb498cfb17d335d37fd8) | `apple-metal/ShaderMania` | standard | MIT | Editing Metal shaders on Mac and iPad |

## browser-webgpu

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [davidbau/mandelbrot](https://github.com/davidbau/mandelbrot/tree/af077effb1f7bb695b83c6b30a6e190fd699433c) | `browser-webgpu/davidbau-mandelbrot` | standard | Unknown | Early HTML canvas interaction |
| [trebeljahr/fractal-garden](https://github.com/trebeljahr/fractal-garden/tree/06f1bc7e0bb8a4feb258036f1d9901441343768c) | `browser-webgpu/fractal-garden` | standard | MIT | Compare 2D zoom, 3D movement and L-systems |
| [egapym/fractal-laboratory](https://github.com/egapym/fractal-laboratory/tree/7630a316b76ede10e264b5803921228376565033) | `browser-webgpu/fractal-laboratory` | standard | GPL-3.0 | Browser controls for changing recurrence formulas |
| [Nooshu/FractalAI](https://github.com/Nooshu/FractalAI/tree/3504d2a7d994e53b402764c3bf191f55f3d5f398) | `browser-webgpu/FractalAI` | standard | Review | Browser generator controls and defaults |
| [zz85/FractalLab](https://github.com/zz85/FractalLab/tree/81359312280292b98d503086eddbba73bf19394c) | `browser-webgpu/FractalLab-zz85` | standard | Review | Interactive WebGL shader controls |
| [mimecuvalo/fractals-js](https://github.com/mimecuvalo/fractals-js/tree/fc6f52e17a369b0a8ea17667931bdf92ed12f0e2) | `browser-webgpu/fractals-js` | standard | MIT | Switching between Julia and Mandelbrot |
| [fractos/fractos.github.io](https://github.com/fractos/fractos.github.io/tree/544149b38e0b9af5fd45e7c6f6f0b1b30d7fd6bb) | `browser-webgpu/fractos` | standard | Unknown | Historical redirect to a personal site. No generator located |
| [Shinigami92/Fractr](https://github.com/Shinigami92/Fractr/tree/1075ba7c552bdff29ce3184fa6cd0a4e03b920d2) | `browser-webgpu/Fractr` | standard | MIT | 3D navigation in WebGPU |
| [Syntopia/FragmentariumWeb](https://github.com/Syntopia/FragmentariumWeb/tree/3ad70fafffb0516dbf576b37955817a7bb253562) | `browser-webgpu/FragmentariumWeb` | standard | MIT | Porting a ray marcher to the browser |
| [gamazama/GMT-fractals](https://github.com/gamazama/GMT-fractals/tree/adbfa1fa268837b9b63bd8b7671016fe4b83238e) | `browser-webgpu/GMT-fractals` | large | GPL-3.0 | GPU exploration in a web interface |
| [leungjch/magnetic-fractals-rust-wasm](https://github.com/leungjch/magnetic-fractals-rust-wasm/tree/2a387146418843b09b73fa111830572f48f2645d) | `browser-webgpu/magnetic-fractals-rust-wasm` | standard | Unknown | Magnetic basins in a Rust simulation |
| [bertbaron/mandelbrot](https://github.com/bertbaron/mandelbrot/tree/9094d330e7bb70d2343abbdada8bbc2e79788b79) | `browser-webgpu/mandelbrot` | standard | GPL-3.0 | Lightweight browser Mandelbrot exploration |
| [cslarsen/mandelbrot-js](https://github.com/cslarsen/mandelbrot-js/tree/9b2ca5134a566bc5eb6e95dacb38e41ad408949d) | `browser-webgpu/mandelbrot-js` | standard | Unknown | Mandelbrot pixels on a canvas |
| [JMaio/mandelbrot-maps](https://github.com/JMaio/mandelbrot-maps/tree/80a983c854643506f485946e8055b0fab74b77af) | `browser-webgpu/mandelbrot-maps` | standard | GPL-3.0 | Map a parameter selection to a Julia view |
| [lovasoa/mandelbrot](https://github.com/lovasoa/mandelbrot/tree/231ca7f3f4e4dd5a3751e3143d1da102344842a7) | `browser-webgpu/mandelbrot-svelte` | standard | BSD-3-Clause | Svelte controls for a Mandelbrot canvas |
| [Ngalstyan4/mandelbrot-wasm-rust-rayon](https://github.com/Ngalstyan4/mandelbrot-wasm-rust-rayon/tree/ea09c8e29d81e4b1f651a4991fb608b82dfe88e5) | `browser-webgpu/mandelbrot-wasm-rust-rayon` | standard | Unknown | Rust and Rayon workers in WebAssembly |
| [Desarso/mandelbrot-webgpu](https://github.com/Desarso/mandelbrot-webgpu/tree/9832d0777e48acfeb14be9048893c30553a4b7c9) | `browser-webgpu/mandelbrot-webgpu` | standard | GPL-3.0 | Precision management in WebGPU |
| [Xhst/multibrot-set](https://github.com/Xhst/multibrot-set/tree/3a26a16aa9901e515ca837ef4bb6e9dcc597b51a) | `browser-webgpu/multibrot-set` | standard | MIT | Multibrot powers and Julia parameters |
| [xSNOWM4Nx/react-fractal-renderer](https://github.com/xSNOWM4Nx/react-fractal-renderer/tree/37073c288e8c09960f4849a1e446374232cb5b7d) | `browser-webgpu/react-fractal-renderer` | standard | MIT | Integrating a renderer with React |
| [ColinEberhardt/wasm-mandelbrot](https://github.com/ColinEberhardt/wasm-mandelbrot/tree/57e3a2f7fa1b0196b5f1f2082ba95466ddcbcd60) | `browser-webgpu/wasm-mandelbrot` | standard | Unknown | Compare WebAssembly toolchains on one image |
| [kiwijuice56/web-fractals](https://github.com/kiwijuice56/web-fractals/tree/4855d126285e9c15715bd0664aa5c8dea372ea02) | `browser-webgpu/web-fractals` | standard | MIT | Compare 2D and 3D views in Godot on the web |
| [kiwijuice56/web-mandelbox](https://github.com/kiwijuice56/web-mandelbox/tree/06210542d0190c6b4654cf8ffb1cb2880a51f748) | `browser-webgpu/web-mandelbox` | standard | MIT | Mandelbox camera controls in Godot |
| [kiwijuice56/web-sierpinski](https://github.com/kiwijuice56/web-sierpinski/tree/fd78506b63ab2dab6886ca1f6a7be5e5c5a06d89) | `browser-webgpu/web-sierpinski` | standard | MIT | Sierpinski and Menger geometry in Godot |
| [ikelaiah/webgl-fractal-explorer](https://github.com/ikelaiah/webgl-fractal-explorer/tree/7e4bbe79c7785ff36fd37a61ca0e68f8a70da3c5) | `browser-webgpu/webgl-fractal-explorer` | standard | MIT | 2D WebGL exploration |
| [thaapasa/webgpu-fractal](https://github.com/thaapasa/webgpu-fractal/tree/e37f1877d67499b3bd06cbdbb9d45504c99ac282) | `browser-webgpu/webgpu-fractal` | standard | MIT | WebGPU pipeline setup |
| [0xAdriaTorralba/YetAnotherFractalExplorer](https://github.com/0xAdriaTorralba/YetAnotherFractalExplorer/tree/421fd1c5178b14612f67c31b0f573a4d03a2b15b) | `browser-webgpu/YetAnotherFractalExplorer` | standard | Unknown | Browser layout for an interactive viewer |

## cli-small

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [esimov/asciibrot](https://github.com/esimov/asciibrot/tree/2fef8df4c1471ca39da873430516a8a1819827f2) | `cli-small/asciibrot` | standard | MIT | Mapping iteration counts to text |
| [MicheleFiladelfia/fractals-cli](https://github.com/MicheleFiladelfia/fractals-cli/tree/89b53ec15a0e93d788a3ab675a258747fee37091) | `cli-small/fractals-cli` | standard | MIT | Cross-platform CLI options |
| [crapp/geomandel](https://github.com/crapp/geomandel/tree/075b286dfcc42269ee53a92af972653948947911) | `cli-small/geomandel` | standard | GPL-3.0 | Geometry controls in a small renderer |
| [esimov/gobrot](https://github.com/esimov/gobrot/tree/df1cb854c604ab8b0301c003c55839b3113b326d) | `cli-small/gobrot` | standard | MIT | Minimal Mandelbrot image generation in Go |
| [nsf/gomandel](https://github.com/nsf/gomandel/tree/64151d3afd2b59b35d4737d34fd288be74c3625a) | `cli-small/gomandel` | standard | Unknown | Small Go rendering baseline |
| [cies/haskell-fractal](https://github.com/cies/haskell-fractal/tree/4eb8fe1d7b75ddb3b49ce17027e36a079dcff3eb) | `cli-small/haskell-fractal` | standard | Review | Functional image construction in Haskell |
| [skeeto/mandel-simd](https://github.com/skeeto/mandel-simd/tree/1e9cf34e93cfaa60fba487e722dec2cc33e89ca3) | `cli-small/mandel-simd` | standard | Unlicense | SIMD lane utilization at escape boundaries |
| [sverrirab/mandelbrot-go](https://github.com/sverrirab/mandelbrot-go/tree/e4e8adc43eaaa633a99be7120a3373fb9a1cd2ac) | `cli-small/mandelbrot-go` | standard | MIT | Serving Mandelbrot tiles from Go |
| [albertnadal/MandelbrotGoLang](https://github.com/albertnadal/MandelbrotGoLang/tree/1467a950589a75981f924d42e633aa66a9295916) | `cli-small/MandelbrotGoLang` | standard | Unknown | Partitioning work across machines |
| [ProgrammingRust/mandelbrot](https://github.com/ProgrammingRust/mandelbrot/tree/2ba847967eebf95800716fe7c03d780b5130a8f8) | `cli-small/ProgrammingRust-mandelbrot` | standard | MIT | Splitting an image into Rust worker bands |
| [msinilo/rust_mandelbrot](https://github.com/msinilo/rust_mandelbrot/tree/4fe06a7bdf94d5abd43f8391975bf6fea7969f55) | `cli-small/rust_mandelbrot` | standard | Unknown | Rayon scheduling during zoom |

## deep-zoom

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [munrocket/deep-mandelbrot](https://github.com/munrocket/deep-mandelbrot/tree/15a48448c53c5eb8d54b5e81147e5b958130928e) | `deep-zoom/deep-mandelbrot` | standard | Review | Exponent range in deep WebGPU zooms |
| [byronbuzz/DeepGPU-Zoomer](https://github.com/byronbuzz/DeepGPU-Zoomer/tree/eab9420ba9264174762d8f8f2f85bb11641e2af5) | `deep-zoom/DeepGPU-Zoomer` | standard | GPL-3.0 | WebGPU zoom across Mandelbrot and Julia sets |
| [IsaMorphic/FractalSharp](https://github.com/IsaMorphic/FractalSharp/tree/a6b464f0dfc85180eaa6f0e32c3d6168d5c2f6da) | `deep-zoom/FractalSharp` | standard | LGPL-3.0 | Extensible rendering interfaces in C# |
| [MathsTown/KFMovieMaker](https://github.com/MathsTown/KFMovieMaker/tree/302a4596d9e1493409cc0dfc2bc595652e16d7ea) | `deep-zoom/KFMovieMaker` | standard | AGPL-3.0 | Turning Kalles Fraktaler output into video |
| [flutomax/nanobrot](https://github.com/flutomax/nanobrot/tree/868dc9aea15aee56c863423eca886e51afa6a7e2) | `deep-zoom/nanobrot` | standard | AGPL-3.0 | Pascal fractal rendering |
| [SkwalExe/rsfrac](https://github.com/SkwalExe/rsfrac/tree/6a8f4e3769511fe972890804cd7a7dbafaa0f88b) | `deep-zoom/rsfrac` | large | GPL-3.0 | Terminal rendering and navigation |
| [rust-fractal/rust-fractal-core](https://github.com/rust-fractal/rust-fractal-core/tree/3316a52ad0451d4878c986bf777b9d78a4c2587f) | `deep-zoom/rust-fractal-core` | standard | GPL-3.0 | Rust perturbation and reference data |
| [rust-fractal/rust-fractal-gui](https://github.com/rust-fractal/rust-fractal-gui/tree/c6f2e8c87d0aef042abf2da46eecc5d83b80efa7) | `deep-zoom/rust-fractal-gui` | standard | GPL-3.0 | GUI controls for the Rust rendering core |

## desktop-classics

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [lobis/fractal-explorer](https://github.com/lobis/fractal-explorer/tree/fdb1ba4e3eb26b3c297a911a5bc94eff76974815) | `desktop-classics/fractal-explorer-lobis` | standard | Unknown | Interactive linked complex planes |
| [williamfiset/FractalExplorer](https://github.com/williamfiset/FractalExplorer/tree/7c0e4df687dc7863a6b57c6651fb3a2abbbdbc8c) | `desktop-classics/FractalExplorer-williamfiset` | standard | GPL-2.0 | Exploration controls and parameter entry |
| [LegalizeAdulthood/fractalnow](https://github.com/LegalizeAdulthood/fractalnow/tree/01efc6763d33b8d3a2436e6fd37b48da6ea501f6) | `desktop-classics/fractalnow` | standard | LGPL-3.0 | Command-line and GUI rendering workflows |
| [GBillotey/Fractalshades](https://github.com/GBillotey/Fractalshades/tree/b31d02e3cc850b5b8cc898d53e2423d3ba6e96a9) | `desktop-classics/Fractalshades` | standard | MIT | Python arbitrary-precision exploration |
| [LegalizeAdulthood/fractint](https://github.com/LegalizeAdulthood/fractint/tree/b846dc501526d1726d8fe88817e53cdfc46e6768) | `desktop-classics/fractint` | standard | Unknown | Fractint source mirror and file conventions |
| [LegalizeAdulthood/fractint-legacy](https://github.com/LegalizeAdulthood/fractint-legacy/tree/1f20710f66c6c81931fb9bcc93792b61d36eae78) | `desktop-classics/fractint-legacy` | standard | Unknown | Archived DOS release history |
| [mfeemster/fractorium](https://github.com/mfeemster/fractorium/tree/5f272d91c7a66b7f891443fb9e45604d3d05abcf) | `desktop-classics/fractorium` | standard | GPL-3.0 | Flame editing with GPU previews |
| [3Dickulus/FragM](https://github.com/3Dickulus/FragM/tree/af85d351eb115a74072505328fdd486f24524328) | `desktop-classics/FragM` | standard | GPL-3.0 | Compare a Fragmentarium derivative with its parent |
| [Syntopia/Fragmentarium](https://github.com/Syntopia/Fragmentarium/tree/f0ff279de356d8d429db98e038ad5e18d21e8945) | `desktop-classics/Fragmentarium` | standard | Unknown | Interactive GLSL parameter controls |
| [mimecorg/fraqtive](https://github.com/mimecorg/fraqtive/tree/02914797f47d26c4098f4a3a945716b13998a8cc) | `desktop-classics/fraqtive` | standard | GPL-3.0 | Mandelbrot family navigation and antialiasing |
| [fract4d/gnofract4d](https://github.com/fract4d/gnofract4d/tree/f63418bf068d1edc99155f4c0903c0a6e73dd96e) | `desktop-classics/gnofract4d` | standard | Review | Formula selection and parameter editing |
| [LegalizeAdulthood/iterated-dynamics](https://github.com/LegalizeAdulthood/iterated-dynamics/tree/1874ec377bdb8a62119aaf9975b1444bf087d478) | `desktop-classics/iterated-dynamics` | large | GPL-3.0 | Legacy parameter and image compatibility |
| [PaulTheLionHeart/manpwin](https://github.com/PaulTheLionHeart/manpwin/tree/4ebb5da21a3a862c7edd06b35c30a561a8ac0250) | `desktop-classics/manpwin` | standard | Unknown | Fractint conventions on Windows |
| [chrizbee/NewtonFractal](https://github.com/chrizbee/NewtonFractal/tree/80b3d7267d4ef701d3142773ea12e82ef8c74958) | `desktop-classics/NewtonFractal` | standard | GPL-3.0 | Qt interaction for Newton basins |
| [nextbreakpoint/nextfractal](https://github.com/nextbreakpoint/nextfractal/tree/96bb010d40ee2d75f9078a347704c071ac17508e) | `desktop-classics/nextfractal` | standard | GPL-3.0 | Fractal authoring on desktop |
| [xaos-project/XaoS](https://github.com/xaos-project/XaoS/tree/1350f4595eb98f36260c042317ca89cc5cee71fb) | `desktop-classics/XaoS` | standard | GPL-2.0 | Reusing pixels during continuous zoom |

## dynamics

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [JuliaDynamics/Attractors.jl](https://github.com/JuliaDynamics/Attractors.jl/tree/41248aef215d24cf10a889586301cf5fa4b4981d) | `dynamics/Attractors.jl` | large | MIT | Attractor identification and basins |
| [JuliaDynamics/ChaosTools.jl](https://github.com/JuliaDynamics/ChaosTools.jl/tree/f8c0eef7e13ba611e6e3398d1110892727f9ca39) | `dynamics/ChaosTools.jl` | standard | MIT | Numerical measures of chaos |
| [JuliaDynamics/DynamicalSystems.jl](https://github.com/JuliaDynamics/DynamicalSystems.jl/tree/f5d5ad3ad6a6dc16a9a9ec3a7072071b3670b381) | `dynamics/DynamicalSystems.jl` | large | Review | Julia packages for dynamical systems |
| [davidt/Fyre](https://github.com/davidt/Fyre/tree/484c774e4a14ecc493258c218d9aaef9af7c0683) | `dynamics/Fyre` | standard | GPL-2.0 | Chaotic map histograms and exposure |
| [CSchoel/nolds](https://github.com/CSchoel/nolds/tree/f121feebf6b2cbd67a8cb855bd0fe8c39add3ad9) | `dynamics/nolds` | standard | MIT | Dimension and divergence estimates in Python |
| [neurospin/pymultifracs](https://github.com/neurospin/pymultifracs/tree/ad254f31500a71374eb28c85a0905d9fa2ae2c28) | `dynamics/pymultifracs` | standard | MIT | Wavelet analysis of multifractal signals |
| [gboeing/pynamical](https://github.com/gboeing/pynamical/tree/1afd603ebcb535f0a0268da2866753cbc1aff37a) | `dynamics/pynamical` | standard | MIT | Discrete maps and bifurcation diagrams |
| [JuliaDynamics/RecurrenceAnalysis.jl](https://github.com/JuliaDynamics/RecurrenceAnalysis.jl/tree/b2592f73dd718ab7febf4a86e955cc35e6fc7a85) | `dynamics/RecurrenceAnalysis.jl` | standard | MIT | Recurrence plots from sampled trajectories |

## flames-ifs

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [xyrus02/apophysis-7x](https://github.com/xyrus02/apophysis-7x/tree/1cefa4099927e296d365412bd0b91b96f85606ca) | `flames-ifs/apophysis-7x` | standard | GPL-3.0 | Archived Apophysis flame editing workflow |
| [jmbhughes/barnsley](https://github.com/jmbhughes/barnsley/tree/75bdffa98d08cbe56fb3a64053b7070e4980ba32) | `flames-ifs/barnsley` | standard | Unknown | Rust IFS transformations |
| [scottdraves/electricsheep](https://github.com/scottdraves/electricsheep/tree/d63a51aee34b642eea3a9d5e300af84ebd0fa91f) | `flames-ifs/electric-sheep` | standard | Unknown | Distributed flame animation |
| [froggeric/Emberweft](https://github.com/froggeric/Emberweft/tree/fe3051ec8ee00e6419c0e2f10833e0f0b68a2e2d) | `flames-ifs/Emberweft` | large | Review | Apple GPU flame rendering in Swift |
| [two-twelve/fernery](https://github.com/two-twelve/fernery/tree/3854d2a208e83163eb44cd6d8d7cde01ab4e372f) | `flames-ifs/fernery` | standard | MIT | Reproducible fern drawings from the terminal |
| [scottdraves/flam3](https://github.com/scottdraves/flam3/tree/1cdfc77275821182ad3c057e629c75a240dd52d3) | `flames-ifs/flam3` | standard | GPL-3.0 | Flame parameters and transformations |
| [alexnardini/FLAM3_for_SideFX_Houdini](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/tree/209246f1ac4f6def68b3aaa80103dfe126d90d9a) | `flames-ifs/FLAM3_for_SideFX_Houdini` | large | GPL-3.0 | A flame renderer inside Houdini |
| [tkoz0/flame-fractal-renderer](https://github.com/tkoz0/flame-fractal-renderer/tree/c4bd75f9fabc6004051ab22b87839830a5382340) | `flames-ifs/flame-fractal-renderer` | standard | AGPL-3.0 | C++ templates for flame rendering |
| [AstridFox/flamelet](https://github.com/AstridFox/flamelet/tree/57abbd7dcc3274d920210fa1c102f17c1a5c325c) | `flames-ifs/flamelet` | standard | Review | Browser flame previews |
| [gijzelaerr/fr0st](https://github.com/gijzelaerr/fr0st/tree/25a6d0ee2f29f03393263bced340f9952f952af0) | `flames-ifs/fr0st` | standard | GPL-3.0 | Flame editing in Python |
| [JeremyIV/fractal-editor](https://github.com/JeremyIV/fractal-editor/tree/5e1acfa69fd077aff443472fa0371364a0d3f6eb) | `flames-ifs/fractal-editor` | standard | Unknown | Editing affine symmetry on a canvas |
| [tariqksoliman/Fractal-Inferno](https://github.com/tariqksoliman/Fractal-Inferno/tree/304f27c7691fd45d90f88ef78f11a93145f5a881) | `flames-ifs/Fractal-Inferno` | standard | MIT | Interactive browser flame generation |
| [ChrisSteinbach/fractal-viewer](https://github.com/ChrisSteinbach/fractal-viewer/tree/105f285303b6ce9c157de3fe996b41fc55c8da3b) | `flames-ifs/fractal-viewer` | large | ISC | 3D chaos game point clouds |
| [TFMV/FractPunk](https://github.com/TFMV/FractPunk/tree/7269b21801f865973a0f0dac544b18653ba5426e) | `flames-ifs/FractPunk` | standard | MIT | Procedural artwork in Go |
| [jonas-lj/IFS-Fractals](https://github.com/jonas-lj/IFS-Fractals/tree/27874e922dd1b0ab34d537c9d33fd5e438996913) | `flames-ifs/IFS-Fractals` | standard | MIT | Affine transforms in a Java IFS |
| [bezo97/IFSRenderer](https://github.com/bezo97/IFSRenderer/tree/f3ed7b0ae0c4c1ebd01f8cf71e8c198ab1db15f7) | `flames-ifs/IFSRenderer` | standard | GPL-3.0 | Editing transforms for 3D IFS |
| [bradparks/JWildfireSwan](https://github.com/bradparks/JWildfireSwan/tree/a9f0ecffc4d41173cbad8d37d65cbb40264b7e43) | `flames-ifs/JWildfireSwan` | standard | LGPL-2.1 | Accelerated flame previews in TypeScript |
| [Imafikus/music-fractals](https://github.com/Imafikus/music-fractals/tree/eb629c580e97d128cdc3b0dd1972a97eda44c1f2) | `flames-ifs/music-fractals` | large | Unknown | Audio amplitude as an animation input |
| [dak180/oxidizer](https://github.com/dak180/oxidizer/tree/e5858f7630ac3c1f8ff3262bb882b4b93a8a6d42) | `flames-ifs/oxidizer` | standard | GPL-2.0 | Historical flame editor mirror |
| [bitsed/qosmic](https://github.com/bitsed/qosmic/tree/fbbc5c80c71049bb33e6e4ae0c4e38109f3e2804) | `flames-ifs/qosmic` | standard | GPL-3.0 | Editing flam3 images in Qt |
| [zephyrtronium/xirho](https://github.com/zephyrtronium/xirho/tree/663c28964fbc08cd55abdef9b17c9a4a092e1efc) | `flames-ifs/xirho` | standard | Zlib | Generalized IFS plotting in Go |
| [diamondburned/xirho-gtk](https://github.com/diamondburned/xirho-gtk/tree/34f8a1a9a21b47a7a83e2ce536d8166305f98ce8) | `flames-ifs/xirho-gtk` | standard | GPL-3.0 | GTK controls for the xirho engine |

## formula-catalogs

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [fract4d/formulas](https://github.com/fract4d/formulas/tree/2b3e04ba5bfb08c0b77193bba18a10de66b939a7) | `formula-catalogs/fract4d-formulas` | standard | MIT | Formula names and coloring definitions |
| [BrutPitt/glChAoS.P](https://github.com/BrutPitt/glChAoS.P/tree/f3b604a6885f7e80567c2bffe91f7dd2ef2be4b7) | `formula-catalogs/glChAoS.P` | standard | BSD-2-Clause | GPU attractor particles and density shading |
| [thargor6/JWildfire](https://github.com/thargor6/JWildfire/tree/33449bbf646ab772aabb3f91718fa63baf62b57e) | `formula-catalogs/JWildfire` | large | Unknown | Flame variations and parameter animation |
| [buddhi1980/mandelbulber2](https://github.com/buddhi1980/mandelbulber2/tree/39dc094953e3cbb38e8eb4f51c96e91b598a23e0) | `formula-catalogs/mandelbulber2` | large | GPL-3.0 | Distance estimates for 3D formulas |
| [pedrotrschneider/shader-fractals](https://github.com/pedrotrschneider/shader-fractals/tree/3a83e482186b2bcdc079436c684f1aa12129843b) | `formula-catalogs/shader-fractals` | large | MIT | GLSL examples across 2D and 3D |

## lsystems

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [nylki/aframe-lsystem-component](https://github.com/nylki/aframe-lsystem-component/tree/df91c09d8a80fbeba5b2b551ea81b0d1901b5402) | `lsystems/aframe-lsystem-component` | standard | MIT | Branching turtle graphics in 3D |
| [FdelMazo/cl-aristid](https://github.com/FdelMazo/cl-aristid/tree/d26c642212548165a4ab4aee39644b231ff6e797) | `lsystems/cl-aristid` | standard | MIT | Common Lisp grammar evaluation |
| [pysrc/fractal](https://github.com/pysrc/fractal/tree/718eaa8238e0597c779798dacd1bee9569c47edf) | `lsystems/fractal-python` | standard | MIT | Recursive drawing examples in Python |
| [MrToph/L-System](https://github.com/MrToph/L-System/tree/cae312025bd5aa5a70151b703f9816d548fe4700) | `lsystems/L-System` | standard | MIT | Drawing L-system output in D3 |
| [nylki/lindenmayer](https://github.com/nylki/lindenmayer/tree/94939c5f9de8de886665f382b4ea55b75192f3bf) | `lsystems/lindenmayer` | standard | MIT | Context-sensitive and parametric rewriting |

## mobile

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [SJopez/Chaos-Viewer](https://github.com/SJopez/Chaos-Viewer/tree/bb2aa57c274b825bbe1c396f200c73ad3095e988) | `mobile/Chaos-Viewer` | standard | GPL-3.0 | Kotlin color and navigation controls |
| [d3xvn/fractals](https://github.com/d3xvn/fractals/tree/302a38bbd81893cbec1b77d3dc43861469b38642) | `mobile/d3xvn-fractals` | standard | Unknown | Flutter fragment shaders for Julia sets |
| [dzung-nm/fractals](https://github.com/dzung-nm/fractals/tree/4edf7ce3b6aa738c0e7b4133e2c6272177d56331) | `mobile/dzung-nm-fractals` | standard | MIT | Flutter interaction across two complex planes |
| [searles/FractviewAndroid](https://github.com/searles/FractviewAndroid/tree/31664cc8756aa93f8c836d9bec1f0676f715d64a) | `mobile/FractviewAndroid` | standard | Unknown | Configurable Android viewer controls |
| [dbrant/mandelbrot-android](https://github.com/dbrant/mandelbrot-android/tree/eccd240884e431daea897cde821414d4e74f93fe) | `mobile/mandelbrot-android` | standard | GPL-2.0 | Native Mandelbrot rendering on Android |
| [MathBunny/mandelbrot-fractal-generator](https://github.com/MathBunny/mandelbrot-fractal-generator/tree/dc1a491fa3343fe4406b595a3f0d070c4a883332) | `mobile/mandelbrot-fractal-generator` | standard | Unknown | Android Mandelbrot engine structure |
| [withad/Mandelbrot-Maps-on-Android](https://github.com/withad/Mandelbrot-Maps-on-Android/tree/9a101ceb116d2e3a81c6f785a6911aca9067574c) | `mobile/Mandelbrot-Maps-on-Android` | standard | Review | Linked parameter and Julia maps on phones |
| [Puzzaks/fractals](https://github.com/Puzzaks/fractals/tree/2041c711adc06a7b3687de857b81558c29a441ed) | `mobile/Puzzaks-fractals` | standard | Unlicense | Mandelbrot customization in Dart |

## renderers

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [NeKon69/CUDA-FractalExplorer](https://github.com/NeKon69/CUDA-FractalExplorer/tree/8c175b1450f31e524240a89ffc11fa55f4f37941) | `renderers/deep-zoom/CUDA-FractalExplorer` | standard | MIT | User formulas in a CUDA explorer |
| [dirkwhoffmann/DeepDrill](https://github.com/dirkwhoffmann/DeepDrill/tree/512c1c744275bc96c6e44aec9f46df15ed288224) | `renderers/deep-zoom/DeepDrill` | standard | GPL-3.0 | Reference orbits and series approximation |
| [mattsaccount364/FractalShark](https://github.com/mattsaccount364/FractalShark/tree/6c64ebf9b515fcef0c5ed55f60b3a9f91f6136aa) | `renderers/deep-zoom/FractalShark` | standard | GPL-3.0 | GPU reference orbits at deep zoom |
| [bernds/GAPFixFractal](https://github.com/bernds/GAPFixFractal/tree/35d62bcc1a6ccdb5f654e677eef9c8ceda89dd17) | `renderers/deep-zoom/GAPFixFractal` | standard | Unknown | Fixed-point arithmetic and hybrid formulas |
| [smurfix/kf2](https://github.com/smurfix/kf2/tree/a5ec69a7b94a0a648e4548f5934cf3fd2d3298a4) | `renderers/deep-zoom/kf2` | standard | AGPL-3.0 | Perturbation, approximation and glitch checks |
| [Yilmaz4/MV2](https://github.com/Yilmaz4/MV2/tree/d13ac77b6b8cfd440957698c4b736beb9965b052) | `renderers/deep-zoom/MV2` | standard | GPL-3.0 | Mandelbrot zoom video and smooth coloring |
| [ArnavKucheriya/DoomsDay_Fractals](https://github.com/ArnavKucheriya/DoomsDay_Fractals/tree/b4eb26e986354ee441deab2186ba056dd1949a67) | `renderers/interactive-cpp/DoomsDay_Fractals` | standard | MIT | Mandelbrot and Julia interaction in C# |
| [Kiaticara/FractalExplorer](https://github.com/Kiaticara/FractalExplorer/tree/37c0beb66708b75b281afda8098ec9c1031a0ea0) | `renderers/interactive-cpp/FractalExplorer` | standard | Unknown | Complex arithmetic in interactive shaders |
| [Greece4ever/Fractals-Explorer](https://github.com/Greece4ever/Fractals-Explorer/tree/07f33315064ef60cdc97e356a6dba251e598d7e6) | `renderers/interactive-cpp/Fractals-Explorer` | standard | Unknown | Compare desktop and WebGL coordinates |
| [leoraclet/fractals-generator](https://github.com/leoraclet/fractals-generator/tree/c2aaa1e691dbe7fc5d9e6d29a6ab9bc7022dc5aa) | `renderers/interactive-cpp/fractals-generator` | standard | MIT | Real-time palette changes during zoom |
| [Constantor/fractals3d](https://github.com/Constantor/fractals3d/tree/2dd48a3994b93179ea3726cafedc1ff1ddef0453) | `renderers/interactive-cpp/fractals3d` | standard | GPL-3.0 | Desktop 3D navigation |
| [Krish2882005/FractaVista](https://github.com/Krish2882005/FractaVista/tree/71157d168fe188fcf6a83a24930dc4d2ca3b5b6b) | `renderers/interactive-cpp/FractaVista` | standard | MIT | Preview quality versus export sampling |
| [bernardocrodrigues/giulia](https://github.com/bernardocrodrigues/giulia/tree/9b4a073a6383b21b2e655b391c01e84a0b9fb744) | `renderers/interactive-cpp/giulia` | standard | Unknown | Julia exploration at two precision levels |
| [kiwijuice56/cuda-mandelbox](https://github.com/kiwijuice56/cuda-mandelbox/tree/6febd1370f64c8c74ec3c73be108f82b6c24fe48) | `renderers/rust-wgpu/cuda-mandelbox` | standard | MIT | CUDA Mandelbox ray marching |
| [loicvdb/Simple-Fractal-Path-Tracer](https://github.com/loicvdb/Simple-Fractal-Path-Tracer/tree/772df2e486b7a0ea3838f1eb0a222ce0a5bc53c5) | `renderers/rust-wgpu/fractal-path-tracer` | standard | Unknown | Path tracing in Processing |
| [Shapur1234/Fractl](https://github.com/Shapur1234/Fractl/tree/c78f5c5587e9cdd85fca6c3b250fe8cc4eb08c27) | `renderers/rust-wgpu/Fractl` | standard | GPL-3.0 | Threaded CPU and GPU rendering paths |
| [paulrobello/par-fractal](https://github.com/paulrobello/par-fractal/tree/68de5ede876857d8ffa8c48b862ff12273a6b2be) | `renderers/rust-wgpu/par-fractal` | standard | MIT | Rust GPU rendering and post-processing |

## research-toolkits

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [cinder/Cinder](https://github.com/cinder/Cinder/tree/5bf90ffbd9566715293e622384d9a3493c121957) | `research-toolkits/Cinder` | large | Review | Native creative coding workflows |
| [patriciogonzalezvivo/glslViewer](https://github.com/patriciogonzalezvivo/glslViewer/tree/3ccc51bebaa2179707fd4f0e3449af96398e2fe9) | `research-toolkits/glslViewer` | large | BSD-3-Clause | Command-line shader preview and uniforms |
| [richmit/mraster](https://github.com/richmit/mraster/tree/92e0565938655e7dd3c7c94acb33437ffc4177f8) | `research-toolkits/mraster` | standard | BSD-3-Clause | C++ raster buffers for offline comparisons |
| [nannou-org/nannou](https://github.com/nannou-org/nannou/tree/02860f42c400aa32403824dc2fc7d327b8c9ad7c) | `research-toolkits/nannou` | large | Unknown | Rust sketch architecture |
| [openframeworks/openFrameworks](https://github.com/openframeworks/openFrameworks/tree/a17d46876eca615cce476ebea28a8d098fa30a47) | `research-toolkits/openFrameworks` | large | Review | Graphics and event loops in C++ |
| [processing/p5.js](https://github.com/processing/p5.js/tree/019d019ca60cecd88fbd28836428f8bc67797995) | `research-toolkits/p5.js` | large | LGPL-2.1 | Interactive sketch controls in JavaScript |
| [processing/processing](https://github.com/processing/processing/tree/f480ef6ee34b9b7178b7f21f4f1a52cf49475642) | `research-toolkits/Processing` | large | Review | Archived sketch environment before Processing 4 |
| [processing/processing4](https://github.com/processing/processing4/tree/60b5ec530ead2ea63bcfb7b3ca67ef46a2c7f65d) | `research-toolkits/processing4` | large | Review | Processing 4 sketch and graphics APIs |
| [Psychtoolbox-3/Psychtoolbox-3](https://github.com/Psychtoolbox-3/Psychtoolbox-3/tree/1c35a67202990a227a017a8d38a317d81070b6db) | `research-toolkits/Psychtoolbox-3` | large | Unknown | Display calibration and color management |

## specialized

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [openfluids/chaos-atlas](https://github.com/openfluids/chaos-atlas/tree/e60a84c8252baffda4103a7ea45275e6e718904e) | `specialized/chaos-atlas` | standard | Apache-2.0 | Compare attractors, bifurcations and Lyapunov plots |
| [TheodorUtvik/ChaosGame](https://github.com/TheodorUtvik/ChaosGame/tree/09a5c719ffdde4863dd12aedf0f68ee441393ba8) | `specialized/ChaosGame` | standard | Unknown | Chaos game sampling and point placement |
| [Carbonfreezer/cinefractal](https://github.com/Carbonfreezer/cinefractal/tree/8b8ceb378338c132be9d1d73b134a97f93422bf0) | `specialized/Cinefractal` | standard | MIT | Python interface to a Rust animation engine |
| [yalue/cudabrot](https://github.com/yalue/cudabrot/tree/7c8fd891dcbba4693e264a33b1006746166669d7) | `specialized/cudabrot` | standard | Unknown | CUDA orbit density accumulation |
| [SterlingButters/Dash-Fractal-Explorer](https://github.com/SterlingButters/Dash-Fractal-Explorer/tree/76b3bdc5fbf85cbae2decf1cbf4c6bb75e899f53) | `specialized/Dash-Fractal-Explorer` | standard | Unknown | Mandelbrot interaction in a Dash app |
| [chakravala/Fatou.jl](https://github.com/chakravala/Fatou.jl/tree/031128439e2fde694fd39e1e982f4e3aa95c7072) | `specialized/Fatou.jl` | standard | MIT | Julia language tools for Newton basins |
| [maxbrodeur/fractal-generator](https://github.com/maxbrodeur/fractal-generator/tree/d47cafdbfff8ffbe2213c69a052bf051ce51313c) | `specialized/fractal-generator-maxbrodeur` | standard | Unknown | Browser controls for fractal geometry |
| [joaocarvalhoopen/Fractal_Buddhabrot](https://github.com/joaocarvalhoopen/Fractal_Buddhabrot/tree/e5d6f3d690d060705a42359e6bce69d3f3fd39d3) | `specialized/Fractal_Buddhabrot` | standard | Unknown | Compare Go and Python Buddhabrot output |
| [xtrinch/fractal_generator](https://github.com/xtrinch/fractal_generator/tree/7a1c0cc4b3ac46dcd0ee1708fca8938956e16b91) | `specialized/fractal_generator-xtrinch` | standard | MIT | Java desktop renderer layout |
| [JuliaDynamics/FractalDimensions.jl](https://github.com/JuliaDynamics/FractalDimensions.jl/tree/08d931a1055b855e7011ab2fc59f165f692c974b) | `specialized/FractalDimensions.jl` | standard | MIT | Dimension estimates on sampled data |
| [jtcass01/FractalLab](https://github.com/jtcass01/FractalLab/tree/2ab9dc1653ee2ddd6b7b626bcf91a55c9d249dab) | `specialized/FractalLab-jtcass01` | large | MIT | Exploratory rendering in Python |
| [MarkoLeskovar/FractalRenderingApp](https://github.com/MarkoLeskovar/FractalRenderingApp/tree/eb9c55c906912febf1426518e06f6a78536e706e) | `specialized/FractalRenderingApp` | standard | MIT | Python controls for coupled fractal views |
| [EskoSalaka/Fractals-py-cuda](https://github.com/EskoSalaka/Fractals-py-cuda/tree/e71559189d5310f0686867af2bcebca48dcc7329) | `specialized/Fractals-py-cuda` | standard | Unknown | Python control of CUDA rendering |
| [wswright/jfx-fractal](https://github.com/wswright/jfx-fractal/tree/1714f284da64ae190d4e3c69949131fd3103f916) | `specialized/jfx-fractal` | standard | Unknown | JavaFX fractal interaction |
| [ibanlegi/julia-fractal-optimization](https://github.com/ibanlegi/julia-fractal-optimization/tree/a118b279a5f8c08e0b188a28a9d523dd09b5ced4) | `specialized/julia-fractal-optimization` | large | GPL-3.0 | Runtime and energy tradeoffs |
| [ambron60/l-system-drawing](https://github.com/ambron60/l-system-drawing/tree/0521da3c15d007c0fd4e48841be8c31efb50fccd) | `specialized/l-system-drawing` | standard | MIT | Drawing L-system productions in Python |
| [RokerHRO/lyapunov](https://github.com/RokerHRO/lyapunov/tree/9f0d75703961a967a899dda05d8c809ec6138ddd) | `specialized/lyapunov` | large | GPL-2.0 | Lyapunov parameter sweeps in 2D and 3D |
| [parisolab/mathmod](https://github.com/parisolab/mathmod/tree/1552f9851a3c4c2c03ffa7dcd62d89a9149a9edc) | `specialized/MathMod` | standard | Review | Parametric and implicit surfaces |
| [makspll/Newton-Fractals](https://github.com/makspll/Newton-Fractals/tree/40a2824b57feb83692b2d5547a2cb55774fce377) | `specialized/Newton-Fractals` | standard | Unknown | Newton basin exploration in Haskell |
| [SeoDecre/newton-fractals](https://github.com/SeoDecre/newton-fractals/tree/b21537e815c5876b05d6591281fab44edf6ebc44) | `specialized/newton-fractals-seodecre` | standard | Unknown | Root convergence and basin boundaries in C |
| [mcalus3/open-fraksl](https://github.com/mcalus3/open-fraksl/tree/dc73fb549202932236a99b1af2e43dc50cac5208) | `specialized/open-fraksl` | standard | GPL-3.0 | Parameters in a web generator |
| [prathamhole14/parallelbrot](https://github.com/prathamhole14/parallelbrot/tree/fb9c3e44a0e791e154818168fcda91edeb407694) | `specialized/parallelbrot` | standard | MIT | CPU and GPU work distribution |
| [AaryaDevnani/ProceduralTreeGeneration](https://github.com/AaryaDevnani/ProceduralTreeGeneration/tree/81ad2d40bed2937e63cb53a7b6a698428543a5d5) | `specialized/ProceduralTreeGeneration` | standard | Unknown | OpenGL trees generated from grammar rules |
| [projectM-visualizer/projectm](https://github.com/projectM-visualizer/projectm/tree/b4b1343485664a801a61d57306965dd05804e7d5) | `specialized/projectM` | large | LGPL-2.1 | Music visualization and preset handling |
| [rytheranderson/pyfracgen](https://github.com/rytheranderson/pyfracgen/tree/02b8e348bba3fc8f6120b8ce2804f400e91ea21b) | `specialized/pyfracgen` | standard | MIT | Python image generation across fractal families |
| [TheTeaCat/romanesgo](https://github.com/TheTeaCat/romanesgo/tree/6b53c86cbed60fab0276715cd23dc86ffb80abf5) | `specialized/romanesgo` | standard | MIT | Compact renderer design in Go |
| [TheJanusStream/symbios-ground](https://github.com/TheJanusStream/symbios-ground/tree/ebeb578eb36be1e42fbc5021faed7db5c0f12f1f) | `specialized/symbios-ground` | standard | MIT | Procedural ground generation in Rust |
| [karlek/wasabi](https://github.com/karlek/wasabi/tree/414057b35d02cce4c2abda1b11f7c163b2379fb5) | `specialized/wasabi` | standard | Unlicense | Buddhabrot sampling and exposure |
| [CarlosManuelRodr/wxChaos](https://github.com/CarlosManuelRodr/wxChaos/tree/f10cde053fa487614ae8df64bc3aad979f778a5d) | `specialized/wxChaos` | large | GPL-3.0 | wxWidgets and SFML event handling |
| [spbooth/xmountains](https://github.com/spbooth/xmountains/tree/950353a2a94ca07457fa85b5aa307b2e9f4c7e0b) | `specialized/xmountains` | standard | Review | Scrolling landscape generation in X11 |
| [XWHQSJ/Fractal](https://github.com/XWHQSJ/Fractal/tree/228f8bcb17f8058d4fc4458f2767e0e4526b26e1) | `specialized/XWHQSJ-Fractal` | standard | MIT | EasyX graphics in C++ |
| [rustygentile/yapybrot](https://github.com/rustygentile/yapybrot/tree/9765c4f0f6a0634fbec21d580a1d0ec464fb98d3) | `specialized/yapybrot` | standard | MIT | Python and native rendering boundaries |

## terrain

| Project | Local path | Set | License | Study focus |
| --- | --- | --- | --- | --- |
| [Auburn/FastNoiseLite](https://github.com/Auburn/FastNoiseLite/tree/785f37a9ad76e283586a379675085f2063ae03f7) | `terrain/FastNoiseLite` | standard | MIT | Compare noise across multiple languages |
| [dimitri-justeau/flsgen](https://github.com/dimitri-justeau/flsgen/tree/d1d3958347178b856fa70fca7802374976303d57) | `terrain/flsgen` | standard | GPL-3.0 | Generating landscapes with target metrics in Java |
| [qiao/fractal-terrain-generator](https://github.com/qiao/fractal-terrain-generator/tree/438f061a64e66c679047a045348810a850a1217a) | `terrain/fractal-terrain-generator` | standard | Unknown | JavaScript terrain subdivision |
| [qknight/libnoise](https://github.com/qknight/libnoise/tree/9ce0737b55812f7de907e86dc633724524e3a8e8) | `terrain/libnoise` | standard | LGPL-2.1 | Composable noise modules in a C++ fork |
| [Razaekel/noise-rs](https://github.com/Razaekel/noise-rs/tree/77de33887620c2a7e7263b1d30ef46afbfe705b6) | `terrain/noise-rs` | standard | Apache-2.0 | Procedural texture sampling in Rust |
| [dimitri-justeau/rflsgen](https://github.com/dimitri-justeau/rflsgen/tree/30e699ff294ebf3149742344cc11f31f36518e8c) | `terrain/rflsgen` | standard | Unknown | R interface to landscape constraints |
