# Unity HLSL Shaders

A growing collection of hand-written HLSL shaders for Unity's Universal Render Pipeline. I use it to learn real-time rendering and to catalogue visual effects I can reuse in games.

**Status:** in progress. See the [roadmap](ROADMAP.md) for planned effects.

## Gallery

Effects will appear here as they are finished.

<!--
Paste this table when the first effects are ready. Each image links to the effect's own page.

<table>
  <tr>
    <td align="center" width="33%">
      <a href="Runtime/Effects/01_Dissolve"><img src="Media~/01_dissolve.gif" alt="A sphere burning away with a glowing edge" width="260"></a><br>
      <b>Dissolve</b><br>Noise, alpha clip
    </td>
    <td align="center" width="33%">
      <a href="Runtime/Effects/02_Hologram"><img src="Media~/02_hologram.gif" alt="A flickering blue hologram" width="260"></a><br>
      <b>Hologram</b><br>Fresnel, blending
    </td>
    <td align="center" width="33%">
      <a href="Runtime/Effects/03_Toon"><img src="Media~/03_toon.gif" alt="A toon-shaded model with a moving light" width="260"></a><br>
      <b>Toon</b><br>Light ramp, rim light
    </td>
  </tr>
</table>
-->

## Requirements

- Unity 6.7 LTS
- Universal Render Pipeline
- **Depth Texture** and **Opaque Texture** enabled in the URP Asset
- HDR and Bloom for glowing effects

## Installation

1. In Unity, open **Window > Package Manager**.
2. Select **+ > Install package from git URL**.
3. Paste this repository's HTTPS clone URL, ending in `.git`.

## Structure

| Folder | Contents |
|---|---|
| `Runtime/Effects` | One folder per effect: shader, material, script and notes |
| `Runtime/Common` | Shared HLSL functions such as noise and SDFs |
| `Samples~` | Demo scenes, imported from the Package Manager |
| `Media~` | GIFs used in the documentation |

## License

Code is released under the MIT License. Third-party assets are listed with their sources and licenses in the effect that uses them.
