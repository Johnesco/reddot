// Plays the compiled story many times to check that it never gets stuck.
// Run with:  npm test   (builds first)
//
//   1. The best path has no wrong turns or hints.
//   2. The worst path takes every wrong turn and a hint on every riddle. It
//      still earns all ten medallions and reaches Guardian.
//   Every medallion found is earned in full; wrong turns and hints are only
//   counted, and the count is shown at the end.
//   3. 40 random playthroughs all reach the end with ten medallions.
// Option B: the scripted paths walk the ranch by the shortest way.
import { readFileSync } from "node:fs";
import { createRequire } from "node:module";
const { Story } = createRequire(import.meta.url)("inkjs");

const json = readFileSync("web/story.json", "utf8").replace(/^\uFEFF/, "");
const STAR_VARS = ["curiosity", "patience", "perseverance", "courage", "honesty",
  "compassion", "respect", "responsibility", "teamwork", "loyalty"].map(v => "s_" + v);
const PLACES = ["The old oak by the road", "The fishing pond", "Cross Mountain", "Whispering Shadows Cave",
  "The old bunkhouse", "The Willow Creek bridge", "The old cemetery", "The old windmill",
  "The ruins beside the barn", "Friendship Point"];

// Option B: the paths between places, as the choices name them.
const KEYS = ["oak", "pond", "mountain", "cave", "bunkhouse", "bridge", "cemetery", "windmill", "bell", "point"];
const LABEL = Object.fromEntries(KEYS.map((k, i) => [k, PLACES[i]]));
LABEL.yard = "The ranch house";
const PATHS = { yard: ["oak", "pond", "windmill", "bell"], oak: ["cemetery", "yard"], pond: ["mountain", "yard"],
  mountain: ["pond", "cemetery"], cemetery: ["mountain", "oak", "cave"], cave: ["cemetery", "bridge"],
  bridge: ["cave", "bunkhouse", "windmill", "point"], bunkhouse: ["bell", "bridge"], bell: ["yard", "bunkhouse"],
  windmill: ["yard", "bridge"] };
// The first step of the shortest walk from one place to another.
function firstStep(from, to) {
  const queue = [[from]], seen = new Set([from]);
  while (queue.length) {
    const path = queue.shift(), at = path[path.length - 1];
    if (at === to) return path[1];
    for (const next of PATHS[at] || []) if (!seen.has(next)) { seen.add(next); queue.push([...path, next]); }
  }
}
let walked = 0;

// Plays one game. pick(choices, story) returns the index to choose.
function play(pick, maxSteps = 30000) {
  const story = new Story(json);
  let text = "";
  for (let step = 0; step < maxSteps; step++) {
    while (story.canContinue) text += story.Continue();
    if (story.currentErrors && story.currentErrors.length) throw new Error(story.currentErrors.join("; "));
    if (!story.currentChoices.length) {
      const v = story.variablesState;
      return { text, found: v["found"], stars: STAR_VARS.filter(n => v[n]).length, rank: v["rank_name"],
        whoas: v["whoas"], hints: v["hints"], steps: step };
    }
    story.ChooseChoiceIndex(pick(story.currentChoices.map(c => c.text), story));
  }
  throw new Error("The story did not end within " + maxSteps + " choices");
}

// Chooses the first listed choice whose text starts with one of the given
// beginnings, and otherwise the right place on the map or the first choice.
function scripted(wanted, useHints = false) {
  return (choices, story) => {
    const chapter = story.variablesState["chapter"];
    if (choices.includes("Study the old map")) {            // walking the ranch
      const v = story.variablesState;
      if (useHints && !v["ch_hinted"] && chapter < 10) return choices.indexOf("Study the old map");
      if (chapter === 10 && !v["point_known"]) return choices.indexOf("Study the old map");
      const goal = KEYS[chapter - 1];
      if (v["here"] === goal) return choices.findIndex(c => c.startsWith("Search here"));
      const next = firstStep(v["here"], goal);
      const i = choices.findIndex(c => c.endsWith(": " + LABEL[next]));
      if (i < 0) throw new Error(`No path from ${v["here"]} to ${next}: ${choices.join(" | ")}`);
      walked++;
      return i;
    }
    for (const w of wanted) {
      const i = choices.findIndex(c => c.startsWith(w));
      if (i >= 0) return i;
    }
    return 0;
  };
}

function check(name, ok, detail) {
  console.log((ok ? "PASS  " : "FAIL  ") + name + (detail ? "  (" + detail + ")" : ""));
  if (!ok) process.exitCode = 1;
}

const RIGHT = [
  "Open the leather-bound journal", "Look up.", "Stop. Sit still", "Stop to catch", "Encourage one another",
  "Look more closely", "Stand still and listen", "Look at the old mirror", "A young kitten", "Go to the rabbit",
  "Send Bandit", "Walk softly", "Put the treasure hunt on hold", "The old monument", "\"I promised Erin",
  "Call Erin", "Ask all the friends", "Bandit, from the air", "Franklin and Ellie push down", "\"We started this adventure",
];
// Every choice that shows a "Whoa there, partner" card. Each can be taken once.
const WRONG = [
  "There is nothing here", "Flip more rocks", "This is too hard", "Give up.", "Run!", "The bravest",
  "Get the medallion first", "Find the medallion first", "\"Good idea.", "Franklin pushes the timber", "\"I'll be quick",
];

const best = play(scripted(RIGHT));
check("best path walks the ranch by the shortest way", walked === 19, `${walked} walks between places`);
check("best path: ten medallions earned, no wrong turns or hints",
  best.found === 10 && best.stars === 10 && best.rank === "Guardian" && best.whoas === 0 && best.hints === 0,
  `found ${best.found}, stars ${best.stars}, rank ${best.rank}, wrong turns ${best.whoas}, hints ${best.hints}, ${best.steps} choices`);
check("best path shows the perfect ending", best.text.includes("A perfect trail!"));

const worst = play(scripted([...WRONG, ...RIGHT], true));
check("worst path still finds ten medallions and reaches Guardian", worst.found === 10 && worst.rank === "Guardian",
  `found ${worst.found}, rank ${worst.rank}`);
check("worst path: every wrong turn and nine hints, all ten still earned",
  worst.stars === 10 && worst.whoas === WRONG.length && worst.hints === 9,
  `stars ${worst.stars}, wrong turns ${worst.whoas} of ${WRONG.length}, hints ${worst.hints}`);
check("every wrong turn shows the card", (worst.text.match(/Whoa there, partner!/g) || []).length === WRONG.length);
check("the tally is shown only at the end",
  worst.text.includes(`Along the trail: ${WRONG.length} wrong turns and 9 hints.`) && (worst.text.match(/wrong turns? and/g) || []).length === 1);

let seed = 12345;
// A small repeatable random number generator (mulberry32), so a failure can be re-run.
const rand = n => {
  seed = (seed + 0x6D2B79F5) | 0;
  let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) % n;
};
const tally = {};
let longest = 0, failures = 0;
for (let i = 0; i < 40; i++) {
  try {
    const r = play(choices => rand(choices.length), 20000);
    if (r.found !== 10) throw new Error("ended with " + r.found + " medallions");
    tally[r.stars] = (tally[r.stars] || 0) + 1;
    longest = Math.max(longest, r.steps);
  } catch (e) {
    if (failures++ < 5) console.log("  random game " + i + ": " + e.message);
  }
}
check("40 random games all reach the end", failures === 0, `longest ${longest} choices; stars earned: ${JSON.stringify(tally)}`);
