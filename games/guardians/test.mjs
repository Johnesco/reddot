// Plays the compiled story many times to check that it never gets stuck.
// Run with:  npm test   (builds first)
//
//   1. The best path earns all ten stars and the Guardian rank.
//   2. The worst path still finds all ten medallions, with no stars.
//   3. 150 random playthroughs all reach the end with ten medallions.
import { readFileSync } from "node:fs";
import { createRequire } from "node:module";
const { Story } = createRequire(import.meta.url)("inkjs");

const json = readFileSync("web/story.json", "utf8").replace(/^\uFEFF/, "");
const STAR_VARS = ["curiosity", "patience", "perseverance", "courage", "honesty",
  "compassion", "respect", "responsibility", "teamwork", "loyalty"].map(v => "s_" + v);
const PLACES = ["The old oak by the road", "The fishing pond", "Cross Mountain", "Whispering Shadows Cave",
  "The old bunkhouse", "The Willow Creek bridge", "The old cemetery", "The old windmill",
  "The ruins beside the barn", "Friendship Point"];

// Plays one game. pick(choices, story) returns the index to choose.
function play(pick, maxSteps = 5000) {
  const story = new Story(json);
  let text = "";
  for (let step = 0; step < maxSteps; step++) {
    while (story.canContinue) text += story.Continue();
    if (story.currentErrors && story.currentErrors.length) throw new Error(story.currentErrors.join("; "));
    if (!story.currentChoices.length) {
      const v = story.variablesState;
      return { text, found: v["found"], stars: STAR_VARS.filter(n => v[n]).length, rank: v["rank_name"], steps: step };
    }
    story.ChooseChoiceIndex(pick(story.currentChoices.map(c => c.text), story));
  }
  throw new Error("The story did not end within " + maxSteps + " choices");
}

// Chooses the first listed choice whose text starts with one of the given
// beginnings, and otherwise the right place on the map or the first choice.
function scripted(wanted) {
  return (choices, story) => {
    const chapter = story.variablesState["chapter"];
    if (choices.includes("Study the old map")) {            // on the map
      const place = choices.indexOf(PLACES[chapter - 1]);
      return place >= 0 ? place : choices.indexOf("Study the old map");
    }
    for (const w of wanted) {
      // Give up on the mountain only once, or the game would never end.
      if (w.startsWith("This is too hard") && story.variablesState["turned_back"]) continue;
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

const best = play(scripted([
  "The leather-bound journal", "\"Of course!", "Look up.", "Stop. Sit still", "Stop to catch", "Encourage one another",
  "Look more closely", "Stand still and listen", "Look at the old mirror", "A young kitten", "Go to the rabbit",
  "Send Bandit", "Walk softly", "Put the treasure hunt on hold", "The old monument", "\"I promised Erin",
  "Call Erin", "Ask all the friends", "Bandit, from the air", "Franklin and Ellie push down", "\"We started this adventure",
]));
check("best path earns ten stars", best.found === 10 && best.stars === 10 && best.rank === "Guardian",
  `found ${best.found}, stars ${best.stars}, rank ${best.rank}, ${best.steps} choices`);
check("best path shows the full ending", best.text.includes("good enough for the Red Dot Rangers"));

const worst = play(scripted([
  "The leather-bound journal", "\"Sorry.", "There is nothing here", "Flip more rocks", "This is too hard", "Stop to catch",
  "Encourage one another", "Look more closely", "Run!", "Look at the old mirror", "The bravest", "Get the medallion first",
  "Send Bandit", "Race between", "Find the medallion first", "The old monument", "\"Good idea.", "Franklin pushes the timber",
  "Bandit, from the air", "Everybody pushes", "\"I'll be quick",
]));
check("worst path still finds ten medallions", worst.found === 10, `found ${worst.found}`);
check("worst path earns no stars", worst.stars === 0 && worst.rank === "Seeker", `stars ${worst.stars}, rank ${worst.rank}`);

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
for (let i = 0; i < 150; i++) {
  try {
    const r = play(choices => rand(choices.length), 20000);
    if (r.found !== 10) throw new Error("ended with " + r.found + " medallions");
    tally[r.stars] = (tally[r.stars] || 0) + 1;
    longest = Math.max(longest, r.steps);
  } catch (e) {
    if (failures++ < 5) console.log("  random game " + i + ": " + e.message);
  }
}
check("150 random games all reach the end", failures === 0, `longest ${longest} choices; stars earned: ${JSON.stringify(tally)}`);
