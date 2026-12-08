# neondash

The build page for **NeonDash**, a Roblox endless runner: what the game does,
how it was made, and the numbers behind it.

Mendez Holliday's own page — free AI courses, books, coloring books and the
60-minute call — lives in the `mendez` repository and is served at
https://ayemysavage.github.io/mendez/

The page is one static HTML file, one stylesheet, one small script and the art.
No build step. GitHub Pages serves `main` from the repository root.

## Edit it

- `index.html` — all the copy and links
- `style.css` — the palette at the top of the file (`:root`)
- `img/` — the game shot, the icon and the share image

The theme is the AI course gradient: deep purple, violet, magenta, hot pink and
orange, on cream pages with plum text.

## The build facts look after themselves

The numbers on the page (version, module count, check count, last commit, lanes,
pads, reshuffle, run speed) are not typed into the HTML. `update-build.sh`
reads them from the game repo one folder up and writes `build.json`; `main.js`
puts them on the page.

The game repo calls that script from `.git/hooks/post-commit`, so a commit is
all it takes. To run it by hand:

```bash
site/update-build.sh --push
```

Without `--push` it writes and commits `build.json` but leaves it local.
