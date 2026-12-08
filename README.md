# neondash

The promo page for **NeonDash**, a Roblox endless runner, and for Mendez
Holliday's free AI courses, books and coaching call.

The page is one static HTML file, one stylesheet, one small script and the art.
No build step. GitHub Pages serves `main` from the repository root.

## Edit it

- `index.html` — all the copy and links
- `style.css` — the palette at the top of the file (`:root`)
- `img/` — the hero art, the Mister Savage art and the share image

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

## Links used

Amazon links go straight to the book page, never to a search result. The free
courses and the coaching call both go to `ayemendez.gumroad.com`.
