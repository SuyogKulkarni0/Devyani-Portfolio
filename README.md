# Devyani Deshmukh | Portfolio

Personal portfolio for Devyani Deshmukh: strategy, planning and analytics for EV charging and battery-swapping networks in India.

Live site: https://suyogkulkarni0.github.io/Devyani-Portfolio/

Static site (plain HTML, CSS and JavaScript). No build step.

## Structure

| Path | What it is |
| --- | --- |
| `index.html` | The whole site (styles and scripts inline) |
| `img/` | Optimised photo variants: desktop hero, mobile hero, hexagon portrait, avatar, share preview |
| `tools/make-images.ps1` | Regenerates everything in `img/` from the original photo |
| `source/` | Local-only originals (photo, resume, design reference). Git-ignored, never published |
| `.nojekyll` | Tells GitHub Pages to serve files as-is |

## Run locally

Open `index.html` in a browser, or serve the folder:

```bash
python -m http.server 8000
```

## Update the photo

1. Replace `source/photo-original.jpg` (landscape, ideally 1920px wide or more, face on the right).
2. Run `.\tools\make-images.ps1` in PowerShell.
3. Commit the changed files in `img/`.

## Deploy

Push to `main`. GitHub Pages (Settings, Pages, Deploy from a branch, `main`, root) publishes the site within a few minutes.

## Notes

- The network diagram on the page is illustrative, not real site locations.
- The share-preview tags in `index.html` point at the Pages URL above. Update them if the site moves.
