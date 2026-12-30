# Dissolve

One shader, two looks. The difference is only in the material settings.

## Directional

![A sphere burning away from the bottom up with a glowing edge](../../../Media~/01_Dissolve_Directional.gif)

An object burns away from the bottom up. Useful for deaths, teleports, spawning or setting a piece of paper on fire.

Material: `M_Dissolve_Directional`, `Noise Strength` around 0.1.

## Noise

![A sphere burning away from random points with a glowing edge](../../../Media~/01_Dissolve_Noise.gif)

An object burns away from random points. Useful for disintegration, corrosion, melting ice or fading illusions.

Material: `M_Dissolve_Noise`, `Noise Strength` 1.

## How it works

1. The object-space position along `_Direction` is remapped to 0-1.
2. It is blended with 3D value noise. `_NoiseStrength` decides which one dominates.
3. Pixels below the threshold are removed with `clip`.
4. A thin band just above the threshold gets an HDR color, which Bloom turns into a glow.
5. The shadow pass uses the same function, so the shadow dissolves too.

```hlsl
float pattern = lerp(height, noise, _NoiseStrength);
return pattern - lerp(-_EdgeWidth, 1.0, _Amount);
```

## Parameters

| Property | Effect |
|---|---|
| `_Amount` | 0 is fully visible, 1 is fully gone |
| `_Direction` | Object-space direction of the dissolve |
| `_NoiseStrength` | 0 is a straight cut, 1 is pure noise |
| `_NoiseScale` | Higher values give smaller, denser holes |
| `_EdgeWidth`, `_EdgeColor` | Width and HDR color of the glowing band |
| `_HeightMin`, `_HeightMax` | Range of the mesh along `_Direction` |

## Setup

Assign one of the materials to a renderer. Add `DissolveAnimator` to play the effect in a loop. The glow needs HDR and Bloom.

## Limitations

- The height range must be set by hand for each mesh.
- The surface does not receive shadows.
- Only the main light is supported.

## What I learned

- Shadows are drawn in a separate pass. They only follow the effect when that pass runs the same dissolve function as the color pass.
- One shader can produce many different effects. Often only the material parameters need to change, not the code.
