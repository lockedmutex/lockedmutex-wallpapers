# Wallpapers

My personal wallpaper collection. Each wallpaper family has editable SVG sources under `src/<family>/` and rendered PNGs under `<family>/`.

## Layout

```
palettes/                 # Shared colour palette definitions
  catppuccin.json
scripts/
  build.sh                # Renders every family's PNG variants
src/
  freebsd/                # FreeBSD wallpaper sources (scalable SVG)
    assets/
      freebsd-orb.svg     # Flat FreeBSD orb mark, Catppuccin Mocha reds
      freebsd-wordmark.svg
    flat/                 # Flat logo variant
      wallpaper-dark.svg          # 16:10 master (viewBox 1920x1200)
      wallpaper-dark-16x9.svg     # 16:9 master
      wallpaper-light.svg         # 16:10 master
      wallpaper-light-16x9.svg    # 16:9 master
    glossy/               # Glossy logo variant (with ® marks and reflections)
      wallpaper-dark.svg
      wallpaper-dark-16x9.svg
      wallpaper-light.svg
      wallpaper-light-16x9.svg
freebsd/                  # Rendered FreeBSD PNG wallpapers
```

## FreeBSD wallpapers

Centred official FreeBSD orb + wordmark lockup on a flat background.

| Variant | Description |
| --- | --- |
| flat   | Flat single-tone orb silhouette |
| glossy | Shaded orb with reflections |

Both variants preserve the ® marks on the logo and wordmark.

| Theme | Background | Orb | Wordmark |
| --- | --- | --- | --- |
| dark  | Mocha Base `#1e1e2e` | Mocha Red `#f38ba8` → Maroon `#eba0ac` | Mocha Text `#cdd6f4` |
| light | Latte Base `#eff1f5` | Mocha Red `#f38ba8` → Maroon `#eba0ac` | Latte Text `#4c4f69` |

### Variants

| Name | 16:10 | 16:9 |
| --- | --- | --- |
| 1080p | 1920 × 1200 | 1920 × 1080 |
| 1440p | 2560 × 1600 | 2560 × 1440 |
| 4k    | 3840 × 2400 | 3840 × 2160 |
| 8k    | 7680 × 4800 | 7680 × 4320 |

Files are named `freebsd/freebsd-<variant>-<theme>-<label>-<ratio>.png` (for example `freebsd/freebsd-flat-dark-4k-16x10.png` and `freebsd/freebsd-glossy-light-8k-16x9.png`).

### Rebuild

Requires `rsvg-convert` (librsvg).

```sh
./scripts/build.sh
# or
make freebsd
```

## Adding a new wallpaper family

1. Create `src/<family>/` with editable `.svg` sources.
2. Add a section to `scripts/build.sh` (or a dedicated script) that renders the PNG variants into `<family>/`.
3. Document the colours, sizes and sources in this README.

## License

Repository code, build scripts and original artwork are licensed under the
[BSD 2-Clause License](LICENSE) unless noted otherwise.

### FreeBSD trademark notice

FreeBSD and the FreeBSD logo are registered trademarks of
[The FreeBSD Foundation](https://freebsdfoundation.org/). These wallpapers are
unofficial fan art, not affiliated with or endorsed by The FreeBSD Foundation.

The FreeBSD marks are **not** covered by the repository's BSD 2-Clause License;
no trademark rights are granted by it. Any use of the FreeBSD marks, including
the recolored logos in the SVG sources and rendered PNGs, remains subject to the
Foundation's [Trademark Usage Terms and Conditions](https://freebsdfoundation.org/legal/trademark-usage-terms-and-conditions/)
and [Brand Assets guidelines](https://freebsdfoundation.org/brand/).

The flat variant's logo geometry in `src/freebsd/assets/` is derived from
`FreeBSD-monochromatic.svg` in the `freebsd/freebsd-doc` repository, which is
distributed by The FreeBSD Project under its BSD-2-Clause-style `COPYRIGHT`
notice. The glossy variant's vector geometry is adapted from
`FreeBSD-logo.svg` in the same repository. The backgrounds and layout are
original.

For permission to use the FreeBSD marks beyond personal use, contact
`trademark@freebsdfoundation.org`.

## Credits

- FreeBSD logo geometry: the official FreeBSD monochromatic logo
  (`freebsd.org/images/FreeBSD-monochromatic.svg`) and `FreeBSD-logo.svg` from
  `freebsd/freebsd-doc`, originally from the FreeBSD Foundation logo archive.
- Colour palette: [Catppuccin](https://catppuccin.com/) (Mocha + Latte),
  licensed under MIT.
