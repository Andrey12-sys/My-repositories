(() => {
  const input = document.querySelector("#section-search");
  const cards = [...document.querySelectorAll("#section-cards .card")];
  const empty = document.querySelector("#empty-state");
  if (!input || !cards.length || !empty) return;

  input.addEventListener("input", () => {
    const query = input.value.trim().toLocaleLowerCase("ru");
    let visible = 0;
    for (const card of cards) {
      const haystack = (card.textContent + " " + (card.dataset.search || "")).toLocaleLowerCase("ru");
      const match = haystack.includes(query);
      card.hidden = !match;
      if (match) visible += 1;
    }
    empty.hidden = visible !== 0;
  });
})();
