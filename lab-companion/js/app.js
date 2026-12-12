let programs = [];
const grid = document.getElementById("grid"), q = document.getElementById("q"), dlg = document.getElementById("viewer");
let viewing = null;

async function load() {
  if (LIVE) {
    const { data, error } = await sb.from("programs").select("*").eq("is_published", true).order("program_number");
    if (error) { grid.innerHTML = `<p class="empty">Could not load programs: ${esc(error.message)}</p>`; return; }
    programs = data;
  } else {
    programs = window.DEMO_PROGRAMS;
    document.getElementById("banner").classList.remove("hidden");
  }
  render();
}
function card(p) {
  const has = !!p.source_code;
  if (p.is_reserved) return `<article class="card reserved"><span class="num">Program ${pad(p.program_number)}</span><h2>Reserved</h2><p>Empty until its source code is added.</p></article>`;
  return `<article class="card"><span class="num">Program ${pad(p.program_number)}</span><h2>${esc(p.title)}</h2>
  <span class="lang">${esc(p.language)}</span><p>${esc(p.description)}</p>
  ${has ? "" : '<span class="pending">Source code not added yet</span>'}
  <div class="row"><button class="btn" data-act="view" data-id="${esc(p.id)}" ${has ? "" : "disabled"}>View Code</button>
  <button class="btn ghost" data-act="copy" data-id="${esc(p.id)}" ${has ? "" : "disabled"}>Copy Program</button></div></article>`;
}
function render() {
  const terms = q.value.toLowerCase().split(/\s+/).filter(Boolean);
  const list = programs.filter(p => {
    const hay = `program ${pad(p.program_number)} ${p.program_number} ${p.title} ${p.description} ${p.language}`.toLowerCase();
    return terms.every(t => hay.includes(t));
  });
  grid.innerHTML = list.length ? list.map(card).join("") : '<p class="empty">No programs match your search.</p>';
}
grid.addEventListener("click", e => {
  const b = e.target.closest("button[data-act]"); if (!b) return;
  const p = programs.find(x => String(x.id) === b.dataset.id); if (!p) return;
  if (b.dataset.act === "copy") copyText(p.source_code);
  else openViewer(p);
});
function openViewer(p) {
  viewing = p;
  document.getElementById("vt").textContent = `Program ${pad(p.program_number)} — ${p.title}`;
  document.getElementById("vc").innerHTML = highlight(p.source_code, p.language);
  dlg.showModal();
}
document.getElementById("vcopy").onclick = () => viewing && copyText(viewing.source_code);
document.getElementById("vclose").onclick = () => dlg.close();
dlg.addEventListener("click", e => { if (e.target === dlg) dlg.close(); });
q.addEventListener("input", render);
load();
