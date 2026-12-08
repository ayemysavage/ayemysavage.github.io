# ayemysavage.github.io

Two pages on one GitHub Pages site.

| Path | What it is |
| --- | --- |
| `/` | Mendez Holliday's page: free AI courses, books, coloring books, the 60-minute call |
| `/neondash/` | The NeonDash game and build page |

## Edit the promo page (the root)

- `index.html` — all the copy and links
- `style.css` — the palette at the top (`:root`)
- `img/mister-savage.jpg` — the character art
- `favicon.svg` — the MH tile

## Edit the game page (`neondash/`)

- `neondash/index.html` — copy, links and the build facts' fallback numbers
- `neondash/style.css` — the same palette
- `neondash/img/` — the game shot, the icon and the share image

## The build facts look after themselves

The numbers on the game page (version, module count, check count, last commit,
lanes, pads, reshuffle, run speed) are not typed into the HTML. `update-build.sh`
reads them from the game repo one folder up and writes `neondash/build.json`;
`neondash/main.js` puts them on the page.

The game repo calls that script from `.git/hooks/post-commit`, so a commit is
all it takes. To run it by hand:

```bash
site/update-build.sh --push
```

Without `--push` it writes and commits `neondash/build.json` but leaves it local.
