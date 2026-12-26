(function () {
  const storyEl = document.getElementById("story");
  const choicesEl = document.getElementById("choices");
  const art = document.getElementById("art");
  const page = document.querySelector(".page");
  const hud = document.getElementById("hud");
  const medalsEl = document.getElementById("medals");
  const statusEl = document.getElementById("status");
  const restartBtn = document.getElementById("restart");
  const pin = document.getElementById("pin");
  const pinText = document.getElementById("pin-text");

  // The ten values, in the order the medallions are found. Each has a
  // matching variable in story.ink (s_curiosity and so on).
  const VALUES = ["Curiosity", "Patience", "Perseverance", "Courage", "Honesty",
    "Compassion", "Respect", "Responsibility", "Teamwork", "Loyalty"];

  // Progress is kept in the browser so a reader can come back later.
  // Change the number if story.ink changes in a way old saves can't follow.
  const SAVE_KEY = "guardians-of-los-gatitos-save-3";

  // The places on the map, in the order their medallions are found.
  // Must match the choice text in the map knot of story.ink.
  const PLACES = ["The old oak by the road", "The fishing pond", "Cross Mountain", "Whispering Shadows Cave",
    "The old bunkhouse", "The Willow Creek bridge", "The old cemetery", "The old windmill",
    "The ruins beside the barn", "Friendship Point"];

  let story;
  let ended = false;
  // The riddle being solved: { chapter, html }. Kept so it can be read on any page.
  let riddle = null;

  function start() {
    try { localStorage.removeItem(SAVE_KEY); } catch (e) { /* private mode */ }
    story = new inkjs.Story(storyContent);
    storyEl.innerHTML = "";
    riddle = null;
    continueStory();
  }

  // Split "KEY: value" tags into { key, value }.
  function parseTag(tag) {
    const i = tag.indexOf(":");
    return i < 0
      ? { key: tag.trim().toUpperCase(), value: "" }
      : { key: tag.slice(0, i).trim().toUpperCase(), value: tag.slice(i + 1).trim() };
  }

  function continueStory() {
    let grid = false;
    ended = false;
    while (story.canContinue) {
      const text = story.Continue().trim();
      const classes = [];
      for (const tag of story.currentTags) {
        const { key, value } = parseTag(tag);
        if (key === "CLEAR") storyEl.innerHTML = "";
        if (key === "IMAGE") setImage(value);
        if (key === "CLASS") classes.push(value);
        if (key === "GRID") grid = true;
        if (key === "ENDING") ended = true;
      }
      if (!text) continue;
      const p = document.createElement("p");
      p.textContent = text;
      if (classes.length) p.className = classes.join(" ");
      storyEl.appendChild(p);
    }
    choicesEl.classList.toggle("grid", grid);
    rememberRiddle();
    showChoices();
    updateHud();
    updatePin();
    page.scrollTop = 0;
    save();
  }

  function setImage(src) {
    if (art.getAttribute("src") === src) return;
    art.classList.remove("shown");
    art.onload = () => art.classList.add("shown");
    art.src = src;
  }

  // When a page shows a riddle, keep a copy for the pinned panel.
  function rememberRiddle() {
    const lines = storyEl.querySelectorAll("p.riddle");
    if (!lines.length) return;
    riddle = {
      chapter: story.variablesState["chapter"],
      html: Array.from(lines, p => p.outerHTML).join(""),
    };
  }

  // The pinned riddle: offered on every page from when a riddle is first read
  // until its medallion is found, except on pages that already show it.
  function updatePin() {
    const solving = riddle && riddle.chapter === story.variablesState["chapter"];
    const onPage = !!storyEl.querySelector("p.riddle");
    pin.hidden = !solving || onPage || ended;
    pin.open = false;
    pinText.innerHTML = solving ? riddle.html : "";
  }

  function addButton(text, onclick) {
    const b = document.createElement("button");
    b.type = "button";
    b.textContent = text;
    b.onclick = onclick;
    choicesEl.appendChild(b);
    return b;
  }

  function showChoices() {
    choicesEl.innerHTML = "";
    const found = story.variablesState["found"];
    story.currentChoices.forEach(choice => {
      const b = addButton(choice.text, () => {
        // Only CLEAR tags wipe the page, so the text that follows a
        // choice can stay on the same page.
        story.ChooseChoiceIndex(choice.index);
        continueStory();
      });
      // On the map, dim the places whose medallion has already been found.
      const place = PLACES.indexOf(choice.text);
      if (place >= 0 && place < found) {
        b.classList.add("solved");
        b.title = "The medallion here has been found";
        b.setAttribute("aria-label", choice.text + " (medallion already found here)");
      }
    });
    // The story has ended (-> END): offer a fresh start.
    if (!story.currentChoices.length) addButton("Play again", start);
  }

  // The row of ten medallions under the picture.
  function updateHud() {
    const v = story.variablesState;
    const found = v["found"];
    let stars = 0;
    medalsEl.innerHTML = "";
    VALUES.forEach((name, i) => {
      const isFound = i < found;
      const earned = !!v["s_" + name.toLowerCase()];
      if (earned) stars++;
      const li = document.createElement("li");
      li.className = "medal" + (isFound ? " found" : "") + (earned ? " earned" : "");
      li.textContent = isFound ? "★" : String(i + 1);
      const state = !isFound ? "not found yet" : earned ? "found, star earned" : "found, star not earned yet";
      li.title = isFound ? name + ": " + state : "Medallion " + (i + 1) + ": " + state;
      li.setAttribute("aria-label", li.title);
      medalsEl.appendChild(li);
    });
    statusEl.textContent = "Rank: " + v["rank_name"] + " · " + found + " of 10 found · " + stars + (stars === 1 ? " star" : " stars");
    // Hidden on the title page, shown once the story is under way.
    hud.hidden = !!storyEl.querySelector("p.title");
  }

  function save() {
    try {
      if (ended) { localStorage.removeItem(SAVE_KEY); return; }
      localStorage.setItem(SAVE_KEY, JSON.stringify({
        state: story.state.ToJson(),
        html: storyEl.innerHTML,
        image: art.getAttribute("src") || "",
        grid: choicesEl.classList.contains("grid"),
        riddle: riddle,
      }));
    } catch (e) { /* storage unavailable: the game still works, it just won't resume */ }
  }

  // Picks up where the reader left off, if there is a saved game that still
  // fits this version of the story.
  function resume() {
    try {
      const saved = JSON.parse(localStorage.getItem(SAVE_KEY));
      if (!saved || !saved.state) return false;
      story = new inkjs.Story(storyContent);
      story.state.LoadJson(saved.state);
      if (!story.currentChoices.length) return false;
      storyEl.innerHTML = saved.html;
      if (saved.image) setImage(saved.image);
      choicesEl.classList.toggle("grid", !!saved.grid);
      riddle = saved.riddle || null;
      rememberRiddle();
      showChoices();
      updateHud();
      updatePin();
      return true;
    } catch (e) {
      return false;
    }
  }

  restartBtn.onclick = () => {
    if (confirm("Start the story over from the beginning? Your medallions will be put back in their hiding places.")) start();
  };

  if (!resume()) start();
})();
