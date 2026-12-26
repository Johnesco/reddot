# Franklin's Red Dot Adventures — website

Website for **Franklin's Red Dot Adventures™** by Rich Hildreth.

- **Live:** https://franklinsreddotadventures.com (GitHub Pages, from the `reddotadventures.github.io` repo)
- **Preview from this repo:** https://johnesco.github.io/reddot/ (this repo's remote is `Johnesco/reddot`; the game is at `/reddot/games/reddot/`)
- **Origin:** a static React (Vite) build first deployed at https://lambent-liger-2c58b8.netlify.app/

## Layout

```
web/                         The main site exactly as served (index.html, assets/, favicon.svg, CNAME)
games/reddot/                Franklin and the Red Dot Ranger interactive story (Ink); see its README
games/guardians/             The Legacy of the Guardians of Los Gatitos interactive story (Ink); see its README
games/guardians-b/           Option B of the same story: the reader walks the ranch (Ink); see its README
games/guardians-c/           Option C of the same story: typed commands (Inform 7); its built web/ is committed
scripts/build-site.mjs       Builds every game and assembles the full site into _site/
scripts/mirror_netlify.py    Re-pulls web/ from the Netlify deploy
.github/workflows/pages.yml  Builds and publishes _site/ to GitHub Pages on every push to main
archive/                     LOCAL ONLY, not in git: the retired Wix site backup, an old repo
                             bundle and the book PDF the game was adapted from
```

Each folder in `games/` is served at `/games/<name>/`, so the story is at `/games/reddot/`.

## Preview locally

```bash
node scripts/build-site.mjs
python -m http.server 8081 --directory _site
```

Then open http://localhost:8081 (the story is at http://localhost:8081/games/reddot/).

## Deploying

Push to `main`. The workflow builds the games, uploads `_site/` and GitHub Pages serves it at the custom domain in
`web/CNAME`. In the repo settings, Pages → Source must be set to **GitHub Actions**.

## Notes

- **Games page:** `web/games/index.html` lists the games. To add one, copy a `<li class="game">` block
  there and put the game in `games/<name>/`.
- **Two hand edits to the compiled build** add the Games menu item: a `Games` link in the nav inside
  `web/assets/index-*.js`, and one-line menu sizing rules appended to the end of `web/assets/index-*.css`.
  Re-running `scripts/mirror_netlify.py` would overwrite both, so they would need redoing.
- `web/branching.html`, `web/chart.html` and `web/chartbranching.html` are redirects. The game used to
  live at the top of `johnesco.github.io/reddot/`, and these keep its old links working.
- Only the compiled build is here, not the React source. Small text fixes can be made in the
  minified `web/assets/index-*.js`. Anything bigger needs the original Vite project.
- The contact form opens the visitor's email app (`mailto:`), so it doesn't need a backend.
- The page still links to the retired Wix site (`https://www.richhildreth.com/` and
  `/about`, in the "Official website" social card) and uses the `Rich@Richhildreth.com` email.
- The Wix-era backup is in `archive/wix/`. That folder is ignored by git, so it exists only on
  this computer.
