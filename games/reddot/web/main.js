(function () {
  const storyEl = document.getElementById("story");
  const choicesEl = document.getElementById("choices");
  const art = document.getElementById("art");
  const page = document.querySelector(".page");
  let story;

  function start() {
    story = new inkjs.Story(storyContent);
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
    let thinking = false;
    let ending = "";
    while (story.canContinue) {
      const text = story.Continue().trim();
      const classes = [];
      for (const tag of story.currentTags) {
        const { key, value } = parseTag(tag);
        if (key === "CLEAR") storyEl.innerHTML = "";
        if (key === "IMAGE") setImage(value);
        if (key === "CLASS") classes.push(value);
        if (key === "ENDING") ending = value.toLowerCase();
      }
      if (classes.some(c => c.startsWith("think"))) thinking = true;
      if (!text) continue;
      const p = document.createElement("p");
      p.textContent = text;
      if (classes.length) p.className = classes.join(" ");
      storyEl.appendChild(p);
    }
    page.classList.toggle("thinking", thinking);
    page.classList.toggle("bad-end", ending === "bad");
    showChoices(ending);
    page.scrollTop = 0;
  }

  function setImage(src) {
    if (art.getAttribute("src") === src) return;
    art.classList.remove("shown");
    art.onload = () => art.classList.add("shown");
    art.src = src;
  }

  function addButton(text, onclick) {
    const b = document.createElement("button");
    b.textContent = text;
    b.onclick = onclick;
    choicesEl.appendChild(b);
  }

  function showChoices(ending) {
    choicesEl.innerHTML = "";
    story.currentChoices.forEach(choice => {
      addButton(choice.text, () => {
        if (choice.text === "Read again") return start();
        // Only CLEAR tags wipe the page, so the text that follows a
        // choice can stay on the same page.
        story.ChooseChoiceIndex(choice.index);
        continueStory();
      });
    });
    // The story has ended (-> END): offer a fresh start.
    if (!story.currentChoices.length) {
      addButton(ending === "bad" ? "Start over" : "Read again", start);
    }
  }

  start();
})();
