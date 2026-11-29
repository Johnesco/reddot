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
    while (story.canContinue) {
      const text = story.Continue().trim();
      const classes = [];
      for (const tag of story.currentTags) {
        const { key, value } = parseTag(tag);
        if (key === "CLEAR") storyEl.innerHTML = "";
        if (key === "IMAGE") setImage(value);
        if (key === "CLASS") classes.push(value);
      }
      if (classes.some(c => c.startsWith("think"))) thinking = true;
      if (!text) continue;
      const p = document.createElement("p");
      p.textContent = text;
      if (classes.length) p.className = classes.join(" ");
      storyEl.appendChild(p);
    }
    page.classList.toggle("thinking", thinking);
    showChoices();
    page.scrollTop = 0;
  }

  function setImage(src) {
    if (art.getAttribute("src") === src) return;
    art.classList.remove("shown");
    art.onload = () => art.classList.add("shown");
    art.src = src;
  }

  function showChoices() {
    choicesEl.innerHTML = "";
    story.currentChoices.forEach(choice => {
      const b = document.createElement("button");
      b.textContent = choice.text;
      b.onclick = () => {
        if (choice.text === "Read again") return start();
        // Keep the text of a good choice's result on the same page:
        // only CLEAR tags wipe the page.
        story.ChooseChoiceIndex(choice.index);
        continueStory();
      };
      choicesEl.appendChild(b);
    });
  }

  start();
})();
