# Pixel Hexagons: Audio Reactive Visuals in TouchDesigner

By Manahil Karim. A recreation of Ken Knowlton and Lillian Schwartz's pixel mosaic films from Bell Labs (*Pixillation*, 1970), rebuilt in TouchDesigner. A GLSL shader draws warped hexagon rings, which are quantised into flat colour bands, pixelated into a dot mosaic and turned into a 3D grid of blocks. The bass warps the hexagons, and every kick drum makes the grid explode.

## Files

| File | What it is |
|---|---|
| `hexagons.glsl` | Pixel shader for the GLSL TOP (paste into `glsl1_pixel`) |
| `ramp1_keys.tsv` | Colour palette for the Ramp TOP (paste into `ramp1_keys`) |
| `set_ramp.py` | One-line Textport command that fills `ramp1_keys` |

## Network overview

1. **2D pixel chain:** noise1 → glsl1 (hexagons) → limit1 (Quantize Round, step 0.1) → lookup1 (with ramp1) → res1 96×96 Nearest → res2 720×720 Nearest → multiply1 (with circle1 → transform1 dot grid, scale 1/96, Extend Repeat) → null1
2. **3D grid:** grid1 (96×96, size 9.6) → scatter (Noise SOP) → geo1 instancing a box per point, coloured by the image, depth from res3; cam1, light1 → render1
3. **Audio:** audiofilein1 → audiofilter1 (low pass) → analyze1 (RMS Power) → bass → math1 → trigger1 → explode
4. **Output:** comp1 (null1 + render1) → moviefileout1

## GLSL uniforms (glsl1 > Vectors)

| Name | Value |
|---|---|
| `uScale` | `4` |
| `uTime` | `absTime.seconds` |
| `uWarp` | `0.3 + op('bass')[0] * 2` |

Kick burst: scatter Amplitude = `op('explode')[0] * 4`

## References

- [Music-Film-Computers, Computer History Museum](https://computerhistory.org/exhibits/music-film-computers/)
- [Pixillation (1970), Lillian F. Schwartz, The Henry Ford](https://www.thehenryford.org/collections/explore/artifact/519817)
- [BEFLIX, Ken Knowlton](https://en.wikipedia.org/wiki/BEFLIX)

Built with help from Claude (AI assistant) for the shader and troubleshooting.
