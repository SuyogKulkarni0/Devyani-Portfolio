# Devyani Deshmukh | Cloud-style Portfolio

Portfolio for Devyani Deshmukh (strategy, planning and analytics for EV charging and battery-swapping networks), designed with a cloud-console look and aimed at cloud operations engineering and strategy & management roles.

Static site (plain HTML, CSS and JavaScript). No build step.

## Highlights

- Live network-topology hero (canvas) and a console-style profile card
- Layered architecture diagram of the uptime and alerting platform
- Interactive "alert on change, never on every poll" simulation (illustrative)
- Mobile-first: full-screen menu, quick-contact dock, safe-area support, reduced-motion support

## Structure

| Path | What it is |
| --- | --- |
| `index.html` | The whole site (styles and scripts inline) |
| `img/` | Portrait, avatar and share-preview images |
| `source/` | Local-only originals (resume, original photo). Git-ignored, never published |

## Run locally

Open `index.html` in a browser, or serve the folder:

```bash
python -m http.server 8000
```

## Before publishing

- Add absolute `og:image` / `og:url` meta tags once the final site URL is known.
- If hosting on GitHub Pages, keep `.nojekyll` and set Pages to deploy from `main` (root).
