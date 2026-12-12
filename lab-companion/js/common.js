const cfg = window.LC_CONFIG || {};
const LIVE = !!(cfg.SUPABASE_URL && cfg.SUPABASE_ANON_KEY && !cfg.SUPABASE_URL.startsWith("YOUR"));
const sb = LIVE ? window.supabase.createClient(cfg.SUPABASE_URL, cfg.SUPABASE_ANON_KEY) : null;
const pad = n => String(n).padStart(2, "0");
const esc = s => String(s ?? "").replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
let tt;
function toast(msg, err) {
  const t = document.getElementById("toast");
  t.textContent = msg; t.className = "on" + (err ? " err" : "");
  clearTimeout(tt); tt = setTimeout(() => t.className = "", 2400);
}
async function copyText(text) {
  try { await navigator.clipboard.writeText(text); }
  catch {
    const ta = document.createElement("textarea"); ta.value = text;
    ta.style.position = "fixed"; ta.style.opacity = "0"; document.body.appendChild(ta);
    ta.select(); const ok = document.execCommand("copy"); ta.remove();
    if (!ok) { toast("Copy failed. Select the code and copy it manually.", true); return; }
  }
  toast("Code copied successfully!");
}
function highlight(code, lang) {
  const l = String(lang || "").toLowerCase();
  try {
    if (window.hljs && hljs.getLanguage(l)) return hljs.highlight(code, { language: l }).value;
  } catch {}
  return esc(code);
}
