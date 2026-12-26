# The Legacy of the Guardians of Los Gatitos: interactive story

An Ink adaptation of the Franklin's Red Dot Adventures story of the same name.
The reader solves ten riddles to find ten medallions hidden on Los Gatitos Ranch.

## How it plays

- **The map.** Each chapter starts at the map, which shows the current riddle. The reader
  picks where on the ranch to look. Wrong places cost nothing.
- **Clues.** "Study the old map" gives a gentle clue and "The ranch house" (Erin) gives a plain one.
- **Wrong turns.** Each chapter has one moment where Franklin can go wrong. A wrong choice
  shows a "Whoa there, partner" card that says why, and the reader chooses again.
- **Medallions and rank.** A medallion is either found or not yet found. Finding it earns
  it in full, whatever it took. Rank follows the medallions found (Seeker, Tenderfoot,
  Scout, Ranger, Guardian), so every reader finishes as a Guardian.
- **The tally.** Wrong turns and hints are counted but shown only once, at the very end.
  Looking in a wrong place is not counted, nor is a hint on the last riddle, which needs the map.
- **No dead ends.** The story never has to be restarted.
- **Saving.** Progress is kept in the browser, so a reader can come back later.

## Edit, build, play, test

- Write the story in `story.ink`. Its header explains the tags and variables.
- Build: `npm run build` (compiles into `web/`)
- Play: `python -m http.server 8082 --directory web`, then open http://localhost:8082
- Test: `npm test` plays the best path, the path with every wrong turn and hint, and
  150 random games, and fails if any of them gets stuck or ends without ten medallions.

## Files

- `web/images/` holds the 13 illustrations taken from the author's manuscript PDF
- `web/main.js` draws the pages, the row of medallions and the saved game
- `web/THIRD-PARTY-NOTICES.txt` is the inkjs MIT license notice; ship it with the game
- `build.mjs` is the build script and `test.mjs` the playthrough test
