(function () {
  const storyEl = document.getElementById("story");
  const choicesEl = document.getElementById("choices");
  const art = document.getElementById("art");
  const page = document.querySelector(".page");
  const hud = document.getElementById("hud");
  const medalsEl = document.getElementById("medals");
  const statusEl = document.getElementById("status");
  const restartBtn = document.getElementById("restart");

  // The ten values, in the order the medallions are found. Each has a
  // matching variable in story.ink (s_curiosity and so on).
  const VALUES = ["Curiosity", "Patience", "Perseverance", "Courage", "Honesty",
    "Compassion", "Respect", "Responsibility", "Teamwork", "Loyalty"];

  // Progress is kept in the browser so a reader can come back later.
  // Change the number if story.ink changes in a way old saves can't follow.
  const SAVE_KEY = "guardians-of-los-gatitos-save-1";

  let story;
  let ended = false;

  function start() {
    try { localStorage.removeItem(SAVE_KEY); } catch (e) { /* private mode */ }
    story = new inkjs.Story(storyContent);
    storyEl.innerHTML = "";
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
    showChoices();
    updateHud();
    page.scrollTop = 0;
    save();
  }

  function setImage(src) {
    if (art.getAttribute("src") === src) return;
    art.classList.remove("shown");
    art.onload = () => art.classList.add("shown");
    art.src = src;
  }

  function addButton(text, onclick) {
    const b = document.createElement("button");
    b.type = "button";
    b.textContent = text;
    b.onclick = onclick;
    choicesEl.appendChild(b);
  }

  function showChoices() {
    choicesEl.innerHTML = "";
    story.currentChoices.forEach(choice => {
      addButton(choice.text, () => {
        // Only CLEAR tags wipe the page, so the text that follows a
        // choice can stay on the same page.
        story.ChooseChoiceIndex(choice.index);
        continueStory();
      });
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
      showChoices();
      updateHud();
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
