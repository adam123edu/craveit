const slides = [...document.querySelectorAll(".slide")];
const progress = document.querySelector("#progress");
let current = 0;
const codeTokenPattern = /\/\/[^\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|@[A-Za-z_$][\w$]*|\b\d+(?:\.\d+)?\b|\b(?:public|private|protected|class|static|final|new|return|void|if|else|true|false|null|throw)\b|\b[A-Z][A-Za-z0-9_$]*\b|\b[A-Za-z_$][\w$]*(?=\s*\()/g;

function highlightCode(code) {
  const source = code.textContent;
  const fragment = document.createDocumentFragment();
  let cursor = 0;

  for (const match of source.matchAll(codeTokenPattern)) {
    const token = match[0];
    const start = match.index;
    if (start > cursor) fragment.append(document.createTextNode(source.slice(cursor, start)));

    const span = document.createElement("span");
    span.className = token.startsWith("//") ? "token-comment"
      : token.startsWith("\"") || token.startsWith("'") ? "token-string"
      : token.startsWith("@") ? "token-annotation"
      : /^\d/.test(token) ? "token-number"
      : /^(public|private|protected|class|static|final|new|return|void|if|else|true|false|null|throw)$/.test(token) ? "token-keyword"
      : /^[A-Z]/.test(token) ? "token-type"
      : "token-method";
    span.textContent = token;
    fragment.append(span);
    cursor = start + token.length;
  }

  if (cursor < source.length) fragment.append(document.createTextNode(source.slice(cursor)));
  code.replaceChildren(fragment);
}

document.querySelectorAll("code.syntax-highlight").forEach(highlightCode);

function show(index) {
  current = (index + slides.length) % slides.length;
  slides.forEach((slide, i) => slide.classList.toggle("active", i === current));
  progress.textContent = `${String(current + 1).padStart(2, "0")} / ${String(slides.length).padStart(2, "0")}`;
  document.title = `CraveIt | ${current + 1}/${slides.length}`;
}

document.querySelector("#prev").addEventListener("click", () => show(current - 1));
document.querySelector("#next").addEventListener("click", () => show(current + 1));
document.querySelector("#fullscreen").addEventListener("click", async () => {
  if (!document.fullscreenElement) await document.documentElement.requestFullscreen();
  else await document.exitFullscreen();
});
document.addEventListener("keydown", event => {
  if (event.key === "ArrowRight" || event.key === "PageDown" || event.key === " ") show(current + 1);
  if (event.key === "ArrowLeft" || event.key === "PageUp") show(current - 1);
  if (event.key === "Escape" && document.fullscreenElement) document.exitFullscreen();
  if (event.key.toLowerCase() === "f") document.querySelector("#fullscreen").click();
});
show(0);
