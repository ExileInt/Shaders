# HLSL Shader Repository Roadmap

The numbers are fixed identifiers, not the order of work. The phases determine the order.

An effect is not ready until it has a shader, material, demo scene, GIF, and short description. It is better to finish 6 effects than to start 23.

## 1. Requirements

### Tools

- [ ] Unity 6.7 LTS with URP
- [ ] Git and a GitHub account
- [ ] Rider, Visual Studio, or VS Code with HLSL support
- [ ] Unity Recorder (Package Manager) for recording
- [ ] FFmpeg for converting MP4 to GIF
- [ ] RenderDoc for frame inspection (from Phase 3 onward)

### Unity Project

- [ ] An empty URP project stored outside the repository
- [ ] Clone the repository into the project's `Packages/` folder
- [ ] Use linear color space with HDR, Depth Texture, and Opaque Texture enabled in the URP asset
- [ ] A Volume with Bloom and tonemapping

### Shared Demo Scene (Create Once, Use Everywhere)

- [ ] Neutral background and floor
- [ ] One directional light and one Reflection Probe
- [ ] Model set: sphere, cube, torus, and one more complex model
- [ ] Dense plane (approximately 100 x 100 vertices) for waves
- [ ] Fixed camera and script for rotating objects
- [ ] Script for animating material parameters in a loop

### Assets

- [ ] Seamless noise (value/Perlin and Voronoi)
- [ ] CC0 textures and normal maps
- [ ] Color ramp for toon shading
- [ ] Source and license list. Paid Asset Store assets must not be added to the public repository

### Repository

- [ ] `README.md` with a gallery
- [ ] `LICENSE` (for example, MIT for code)
- [ ] `package.json` so the repository can be installed as a package
- [ ] `.meta` files beside every asset. Without them, materials lose their shaders

## 2. Folder Structure

```text
repo/
├── README.md
├── ROADMAP.md
├── LICENSE
├── package.json
├── Runtime/
│   ├── Common/                 Noise.hlsl, SDF.hlsl
│   ├── Effects/
│   │   ├── 01_Dissolve/        .shader, .mat, .cs, README.md
│   │   └── 02_Hologram/
│   └── Demo/                   Shared models, textures, and scripts
├── Samples~/                   Demo scenes for import
└── Media~/                     GIFs; Unity does not import these
```

## 3. Shader List

First release: Effects 01, 02, 03, 05, 07, and 08.

### Phase 1: Surface

- [ ] **01 Dissolve**
  - Teaches: noise, `clip`, edge mask, shadow progression
  - Requires: noise, HDR color, Bloom
  - Done when: the shadow dissolves together with the object
  - GIF: object disappears and returns
- [ ] **02 Hologram**
  - Teaches: Fresnel, transparency, `frac`-based bands, time
  - Requires: normals, view direction, blending
  - Done when: its own interior cannot be seen through it
  - GIF: model rotation with flickering
- [ ] **03 Toon**
  - Teaches: N·L, thresholds or ramp, rim lighting, shadow receiving
  - Requires: ramp, URP main light
  - Done when: transitions are sharp but free of jagged edges (`fwidth`)
  - GIF: light orbiting around the model
- [ ] **04 Snow and Triplanar Mapping**
  - Teaches: world-space normals, projection without UVs, material blending
  - Requires: two texture sets, noise
  - Done when: snow stays on top after the rock is rotated
  - GIF: snow amount slider and rock rotation

### Phase 2: Vertices

- [ ] **05 Wind-Blown Grass**
  - Teaches: world-space displacement, height mask, C# data
  - Requires: blade or tuft mesh, player position
  - Done when: the roots stay fixed, the shadow moves, and grass bends near the player
  - GIF: sphere passes through the grass
- [ ] **06 Waves with Normals**
  - Teaches: Gerstner waves, normal calculation, object boundaries
  - Requires: dense plane, Reflection Probe
  - Done when: lighting matches the shape of the waves
  - GIF: comparison without and with recalculated normals

### Phase 3: Depth and Scene Color

- [ ] **07 Heat Distortion**
  - Teaches: scene color capture, screen UV offset
  - Requires: Opaque Texture, noise, a rectangle above the heat source
  - Done when: distortion fades toward the top and the rectangle has no visible edges
  - GIF: background with a pronounced wave pattern shimmering above a campfire
- [ ] **08 Energy Shield**
  - Teaches: depth difference, Fresnel blending, distortion, dissolve, and impact effects
  - Requires: Depth Texture, Opaque Texture, impact points and timestamps from C#
  - Done when: it glows at the ground contact edge and a wave originates at the impact location
  - GIF: impact, wave, and dissolve
- [ ] **09 Stylized Water**
  - Teaches: absorption, foam, refraction, reflection
  - Requires: both scene textures, noise, shoreline, and rock
  - Done when: a rock in front of the water does not blur in the refraction
  - GIF: shoreline with moving foam
- [ ] **19 Flow-Mapped River**
  - Teaches: two-phase motion, current direction, foam behind obstacles, wet shoreline
  - Requires: Effect 09, flow map (painted or curve-generated), rock, Reflection Probe
  - Done when: the current slows near the shore, flows around the rock, and texture reset is hidden
  - Wet shoreline: darker color and lower roughness in the band above the water
  - GIF: comparison of ordinary scrolling and a flow map
- [ ] **10 Magic Magnifying Glass**
  - Teaches: stencil testing and draw order
  - Requires: two shaders (glass and hidden objects)
  - Done when: hidden symbols are visible only through the glass
  - GIF: magnifying glass moves across a wall

### Phase 4: Full Screen

- [ ] **11 Scene Outline**
  - Teaches: edge detection from depth and normals
  - Requires: Full Screen Pass Renderer Feature, depth normals
  - Done when: edges inside a cube are also visible
  - GIF: toggling the effect in a scene
- [ ] **12 Pixel Art**
  - Teaches: pixelation, palettes, dithering
  - Requires: Full Screen Pass Renderer Feature, palette texture
  - Done when: pixel size and palette can be changed in the material
  - GIF: smooth pixel-size transition
- [ ] **13 Environment Scan**
  - Teaches: reconstructing world position from depth
  - Requires: Depth Texture, point and start time from C#
  - Done when: the wave is a sphere in world space rather than a circle on screen
  - GIF: scan passes through the scene

- [ ] **21 Ambient Occlusion**
  - Teaches: hemisphere sampling, world-position reconstruction from depth, edge-preserving blur
  - Requires: depth and normals, custom pass in Render Graph
  - Order: SSAO first, then GTAO
  - Done when: it darkens only ambient lighting and does not create outlines around objects
  - Reference: SSAO built into URP
  - GIF: no AO, with AO, and mask only
- [ ] **22 Screen-Space Reflections**
  - Teaches: ray marching through the depth buffer, fallback reflection source, fade at the screen edge
  - Requires: depth, normals, scene color, Reflection Probe
  - Done when: with no hit, it blends smoothly into the probe
  - Use: river 19 and wet floor
  - GIF: probe only, probe plus SSR, and the point where SSR fails

### Phase 5: State and Compute

- [ ] **14 Terrain Contamination**
  - Teaches: compute shaders, texture writes, world-to-UV mapping
  - Requires: RenderTexture with random-access writes, C# script, terrain
  - Done when: contamination persists and can be cleared
  - GIF: painting and clearing
- [ ] **15 Particle Swarm**
  - Teaches: buffers, Dispatch, indirect rendering
  - Requires: GraphicsBuffer, compute shader, shader that reads the buffer
  - Done when: it works without reading data back to C#; record particle count and frame time
  - GIF: swarm follows a target
- [ ] **16 GPU Grass**
  - Teaches: frustum culling, per-blade state
  - Requires: Effect 05, buffers, compute shader, indirect rendering
  - Done when: bent blades slowly return upright
  - GIF: trampled path through a large field

### Phase 6: Final Projects

- [ ] **17 Eye in the Sky**
  - Teaches: skybox, SDF, control of the entire world
  - Requires: raycasting, global values, fog, Volume
  - Done when: the eye tracks the player and gradually loses interest smoothly
  - GIF: detection and transformation of the world
- [ ] **20 Cup Pouring**
  - Teaches: combining several inexpensive tricks into one convincing effect
  - Requires: stream mesh along a parabola, liquid level from C#, surface waves, splash particles, sound
  - Components: narrowing stream, surface delayed by tilt, ripples and bubbles, Fresnel with reflection
  - Done when: the level rises only after the stream arrives, and the final segment falls after the pitcher is set down
  - Start with tea, then create clear water
  - GIF: full pouring loop
- [ ] **18 Ray-Traced Reflections**
  - Teaches: ray queries in compute, hybrid rasterization
  - Requires: ray-tracing-capable GPU, DirectX 12, acceleration structure, denoising
  - Use: areas where SSR from Effect 22 fails, such as the underside of a bridge over a river
  - Done when: there is a comparison of probe, SSR, and ray tracing, plus a timing measurement
  - GIF: switching between methods
- [ ] **23 Small Path Tracer**
  - Teaches: random paths, light sampling, frame accumulation
  - Requires: compute shader, ray queries or simple analytically calculated shapes, accumulation texture
  - Role: reference image for evaluating 18, 21, and 22, not an in-game effect
  - Done when: the image clears up while the camera is stationary, and movement resets the accumulation
  - GIF: from 1 sample to a clean image

## 4. Working on a Single Effect

- [ ] Record what the effect reads: its own surface, depth, scene color, C#, or state
- [ ] Build the simplest version and add one component at a time
- [ ] Check shadows, depth, and SRP Batcher behavior
- [ ] Record 3-6 seconds, preferably in a loop
- [ ] Save the GIF in `Media~/`
- [ ] Complete the description according to `EFFECT_TEMPLATE.md`
- [ ] Add a thumbnail to the gallery in `README.md`
- [ ] Credit the sources you used
