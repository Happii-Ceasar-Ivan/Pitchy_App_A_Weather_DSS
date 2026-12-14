Chosen: option A

# Pitchy 3D style test

Style lock before the UI redesign. Not the full icon set. Objects: sun, rain_cloud, storm_cloud. Same shapes in both options; only materials differ. Scene: `design/blender/pitchy_style_test.blend` (Blender 5.3).

## Render settings (both options)
- Engine: EEVEE (`BLENDER_EEVEE`), 128 render samples (`taa_render_samples`).
- Rendered at 1260 x 1260, downscaled with Lanczos to 420 x 420, saved as WebP RGBA quality 80 (method 6).
- Film > Transparent on. No ground plane, no baked shadow. Colour management: view transform Standard, look None.
- World: colour #C3D3E2, strength 0.2 (only lights the objects; background stays transparent).
- Camera: perspective, 50 mm, sensor 36 mm, at (0, -6.18, 1.66) = distance 6.4 from origin, 15 deg above, rotation (75, 0, 0) deg, looking at origin. Object centred; each object group is uniformly scaled so its widest side is 3.7 units (storm cloud group then x0.88 so the bolt keeps a margin). Padding is about 9% left/right and 8 to 13% top/bottom.

## Lights (same rig, all objects)
| Light | Type | Location (x, y, z) | Power | Colour | Size |
|---|---|---|---|---|---|
| Key (top-left, soft) | Area, disk | (-4.5, -4.5, 5.0) | 700 W | (1.0, 0.97, 0.93) | 4.0 m |
| Rim (behind-right, cool) | Area, disk | (4.5, 4.0, 2.5) | 1500 W | #8BB9D9 | 3.0 m |
| Fill (soft) | Area, disk | (4.0, -5.0, 0.5) | 180 W | #C3D3E2 | 6.0 m |

All three point at the origin.

## Materials (Principled BSDF)
Option A, soft clay: Roughness 0.65, Specular IOR Level 0.30, Sheen Weight 0.40, Sheen Roughness 0.5, Coat 0.
Option B, glossy toy: Roughness 0.12, Specular IOR Level 0.70, Coat Weight 0.60, Coat Roughness 0.05, Sheen 0. Blues and greys get saturation x1.2 (HSV); sun colours, white and bolt are unchanged.

| Part | Option A base colour | Option B base colour |
|---|---|---|
| Sun core | gradient bottom #FF9F1C to top #FFC857 (object-space Z) | same |
| Sun rays | #FF9F1C | #FF9F1C |
| Rain cloud | #F2F5F9 | #F2F5F9 |
| Rain drops | #8BB9D9 | #7BB3D9 |
| Storm cloud (body and base) | #4B6E8C | #3E688C |
| Lightning bolt | #FFF3B0, emission #FFF3B0 strength 0.6 | same |

Storm grey #33404F is not used: a separate dark base read as a flat disc. Bolt: solidify 0.22, bevel 0.06 (4 segments), scaled x1.25.

## File sizes
| File | Size |
|---|---|
| option_a/sun.webp | 14.8 KB |
| option_a/rain_cloud.webp | 12.0 KB |
| option_a/storm_cloud.webp | 9.0 KB |
| option_b/sun.webp | 16.3 KB |
| option_b/rain_cloud.webp | 13.5 KB |
| option_b/storm_cloud.webp | 10.0 KB |

## Checks
- Edges stay visible on the hero sky; the cool rim light does it, no outlines.
- Storm cloud at 28 px reads as a dark cloud with a bolt (the bolt is a few pixels).
- Hazard colours (#E8710A, #C62828, #F2C200) are not used as inputs. The sun palette you specified (#FF9F1C, #FFC857) is close to the hazard orange and yellow: the nearest rendered sun pixel is about 32 RGB units from #E8710A. If the app puts the sun next to safety badges, pick a different sun orange.
