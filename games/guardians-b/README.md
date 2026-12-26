# The Legacy of the Guardians of Los Gatitos: Option B (walk the ranch)

One of several versions being made to show the author. Option A is in `../guardians/`.
This version is the same story, but the reader walks across the ranch from place to
place instead of picking a place from a list.

An Ink adaptation of the Franklin's Red Dot Adventures story of the same name.
The reader solves ten riddles to find ten medallions hidden on Los Gatitos Ranch.

## How it plays

- **Walking.** The friends stand in one place. Each path to a neighbouring place is an
  arrow on a compass, in the cell for its direction (written in the story as
  "North: The old oak by the road"). While they walk, a trail map takes the place of
  the picture and shows where they are. Pictures are for the scenes at each place.
- **Where you are.** The name of the place the friends are in heads every page.
- **Searching.** "Search here for the medallion" starts the chapter if the riddle means that
  place. Searching the wrong place costs nothing. After a medallion is found, the friends
  set out for the next one from where they are standing.
- **Clues.** "Study the old map" gives a gentle clue anywhere. Erin gives a plain one, but
  only at the ranch house, so asking her means walking back.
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
- Play: `python -m http.server 8083 --directory web`, then open http://localhost:8083
- Test: `npm test` plays the best path, the path with every wrong turn and hint, and
  40 random games, and fails if any of them gets stuck or ends without ten medallions.

## Files

- `web/images/` holds the 13 illustrations taken from the author's manuscript PDF
- `web/main.js` draws the pages, the row of medallions, the trail map and the saved game
- `web/THIRD-PARTY-NOTICES.txt` is the inkjs MIT license notice; ship it with the game
- `build.mjs` is the build script and `test.mjs` the playthrough test
