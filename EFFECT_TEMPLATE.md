# Effect name

![Short description of what the GIF shows](../../../Media~/00_effect.gif)

One or two sentences: what the effect looks like and where a game could use it.

## How it works

1. First ingredient and the data it reads.
2. Second ingredient.
3. How they are combined.

The key lines:

```hlsl
float mask = smoothstep(threshold, threshold + _EdgeWidth, noise);
```

## Data sources

| Source | Used for |
|---|---|
| Surface (normal, position, view direction) | |
| Scene depth | |
| Scene color | |
| Values from C# | |
| Stored state (texture or buffer) | |

Delete the rows this effect does not use.

## Parameters

| Property | Range | Effect |
|---|---|---|
| `_Amount` | 0-1 | |

## Setup

Required URP settings, renderer features and scripts.

## Limitations

What does not work yet, and why.

## What I learned

The one thing that was hardest or most surprising.

## References

Articles, videos and assets used, with licenses.
