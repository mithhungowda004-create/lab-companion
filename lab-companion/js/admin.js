const $ = id => document.getElementById(id);
let all = [];
const show = (id, on) => $(id).classList.toggle("hidden", !on);

async function boot() {
  if (!LIVE) { show("nolive", true); return; }
  const { data: { session } } = await sb.auth.getSession();
  session ? enter() : show("login", true);
}
$("go").onclick = async () => {
  $("lmsg").textContent = "";
  const { error } = await sb.auth.signInWithPassword({ email: $("em").value.trim(), password: $("pw").value });
  if (error) { $("lmsg").textContent = "Sign in failed: " + error.message; return; }
  $("pw").value = ""; enter();
};
$("out").onclick = async () => { await sb.auth.signOut(); location.reload(); };
async function enter() {
  const { data: { user } } = await sb.auth.getUser();
  const { data } = await sb.from("admins").select("user_id").eq("user_id", user.id);
  if (!data || !data.length) {
    await sb.auth.signOut(); show("dash", false); show("login", true);
    $("lmsg").textContent = "This account is not an admin."; return;
  }
  show("login", false); show("dash", true); show("out", true); refresh();
}
async function refresh() {
  const { data, error } = await sb.from("programs").select("*").order("program_number");
  if (error) { toast(error.message, true); return; }
  all = data;
  $("rows").innerHTML = all.map(p => `<tr><td>${pad(p.program_number)}</td><td class="t">${esc(p.title)}</td>
   <td><span class="chip ${p.is_published ? "on" : ""}">${p.is_published ? "Published" : "Hidden"}</span>
   ${p.is_reserved ? '<span class="chip">Reserved</span>' : ""} ${p.source_code ? "" : '<span class="chip">No code</span>'}</td>
   <td><div class="row"><button class="btn sm ghost" data-a="edit" data-id="${p.id}">Edit</button>
   <button class="btn sm ghost" data-a="pub" data-id="${p.id}">${p.is_published ? "Unpublish" : "Publish"}</button>
   <button class="btn sm ghost" data-a="del" data-id="${p.id}">Delete</button></div></td></tr>`).join("");
}
$("rows").addEventListener("click", async e => {
  const b = e.target.closest("button[data-a]"); if (!b) return;
  const p = all.find(x => x.id === b.dataset.id); if (!p) return;
  if (b.dataset.a === "edit") {
    $("f-id").value = p.id; $("f-num").value = p.program_number; $("f-title").value = p.title;
    $("f-lang").value = p.language; $("f-desc").value = p.description; $("f-code").value = p.source_code;
    $("f-res").checked = p.is_reserved; $("f-pub").checked = p.is_published;
    $("ft").textContent = `Edit Program ${pad(p.program_number)}`; scrollTo({ top: 0 });
  } else if (b.dataset.a === "pub") {
    const { error } = await sb.from("programs").update({ is_published: !p.is_published, updated_at: new Date().toISOString() }).eq("id", p.id);
    error ? toast(error.message, true) : (toast(p.is_published ? "Unpublished" : "Published"), refresh());
  } else if (confirm(`Delete Program ${pad(p.program_number)} permanently? Other numbers will not change.`)) {
    const { error } = await sb.from("programs").delete().eq("id", p.id);
    error ? toast(error.message, true) : (toast("Deleted"), refresh());
  }
});
function clearForm() {
  ["f-id", "f-num", "f-title", "f-desc", "f-code", "f-file"].forEach(i => $(i).value = "");
  $("f-lang").value = "C"; $("f-res").checked = false; $("f-pub").checked = false;
  $("ft").textContent = "Add program"; $("msg").textContent = "";
}
$("reset").onclick = clearForm;
$("f-file").onchange = e => {
  const f = e.target.files[0]; if (!f) return;
  const r = new FileReader(); r.onload = () => $("f-code").value = r.result; r.readAsText(f);
};
$("save").onclick = async () => {
  $("msg").textContent = "";
  const num = parseInt($("f-num").value, 10), title = $("f-title").value.trim(), id = $("f-id").value;
  if (!num || num < 1 || !title) { $("msg").textContent = "Enter a program number and a title."; return; }
  const row = { program_number: num, title, language: $("f-lang").value.trim() || "C", description: $("f-desc").value.trim(),
    source_code: $("f-code").value, is_reserved: $("f-res").checked, is_published: $("f-pub").checked, updated_at: new Date().toISOString() };
  const { error } = id ? await sb.from("programs").update(row).eq("id", id) : await sb.from("programs").insert(row);
  if (error) { $("msg").textContent = error.code === "23505" ? `Program ${pad(num)} already exists. Pick a different number or edit that program.` : error.message; return; }
  toast("Saved"); clearForm(); refresh();
};
boot();
