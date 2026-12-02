# A single-file HTML browser: no build tooling, no server, no dependencies.
# Open build/html/index.html in any browser, or keep db/ as an Obsidian vault.

_esc(s::AbstractString) = replace(s, '&' => "&amp;", '<' => "&lt;", '>' => "&gt;", '"' => "&quot;")

function _wikilinks(s::AbstractString)
    io = IOBuffer(); pos = 1
    for m in eachmatch(r"\[\[([^\]\|]+)(?:\|([^\]]*))?\]\]", s)
        write(io, s[pos:prevind(s, m.offset)])
        id = m.captures[1]
        label = m.captures[2] === nothing ? id : m.captures[2]
        print(io, "<a class=\"wl\" href=\"#", id, "\">", label, "</a>")
        pos = m.offset + ncodeunits(m.match)
    end
    write(io, s[pos:end])
    return String(take!(io))
end

function _inline2(s::AbstractString)
    t = _wikilinks(_esc(s))
    t = replace(t, r"\[([^\]]+)\]\(([^)]+)\)" => s"<a href=\"\2\">\1</a>")
    t = replace(t, r"\*\*([^*]+)\*\*" => s"<strong>\1</strong>")
    t = replace(t, r"(?<![*\w])\*([^*\n]+)\*(?![*\w])" => s"<em>\1</em>")
    t = replace(t, r"`([^`]+)`" => s"<code>\1</code>")
    return t
end

function md_to_html(md::AbstractString)
    out = IOBuffer()
    lines = split(md, '\n')
    i = 1
    inlist = false
    while i <= length(lines)
        line = lines[i]
        if startswith(line, "```")
            inlist && (println(out, "</ul>"); inlist = false)
            println(out, "<pre><code>")
            i += 1
            while i <= length(lines) && !startswith(lines[i], "```")
                println(out, _esc(lines[i])); i += 1
            end
            i += 1
            println(out, "</code></pre>")
            continue
        end
        m = match(r"^(#{1,6})\s+(.*)$", line)
        if m !== nothing
            inlist && (println(out, "</ul>"); inlist = false)
            n = length(m[1])
            println(out, "<h$n>", _inline2(m[2]), "</h$n>")
            i += 1; continue
        end
        if occursin(r"^(-{3,}|\*{3,})\s*$", line)
            inlist && (println(out, "</ul>"); inlist = false)
            println(out, "<hr/>"); i += 1; continue
        end
        if occursin(r"^\s*[-*]\s+", line)
            inlist || (println(out, "<ul>"); inlist = true)
            println(out, "<li>", _inline2(replace(line, r"^\s*[-*]\s+" => "")), "</li>")
            i += 1; continue
        end
        if isempty(strip(line))
            inlist && (println(out, "</ul>"); inlist = false)
            i += 1; continue
        end
        inlist && (println(out, "</ul>"); inlist = false)
        # paragraph: gather until blank line or block start
        buf = String[]
        while i <= length(lines) && !isempty(strip(lines[i])) &&
              !startswith(lines[i], "```") && match(r"^(#{1,6})\s", lines[i]) === nothing &&
              !occursin(r"^\s*[-*]\s+", lines[i])
            push!(buf, strip(lines[i])); i += 1
        end
        println(out, "<p>", _inline2(join(buf, " ")), "</p>")
    end
    inlist && println(out, "</ul>")
    return String(take!(out))
end

function write_html(d::Db, path::AbstractString)
    g = build_graph(d)
    nodes = [[c.id, c.title, c.kind, c.status] for c in sort(d.cards; by = c -> c.id)]
    edges = Any[]
    for c in d.cards, (r, t, _) in c.rel
        push!(edges, [c.id, t, r])
    end
    cards = Dict{String,Any}()
    for c in d.cards
        cards[c.id] = Dict{String,Any}(
            "title" => c.title, "kind" => c.kind, "status" => c.status,
            "tags" => c.tags, "path" => c.relpath,
            "html" => md_to_html(c.body),
            "ev" => [[e["path"], string(get(e, "cmd", "")), string(get(e, "status", ""))] for e in c.evidence],
            "swarm" => c.swarm,
        )
    end
    payload = "{\"nodes\":" * json(nodes) * ",\"edges\":" * json(edges) * ",\"cards\":" * json(cards) *
              ",\"colours\":" * json(KIND_COLOUR) * "}"
    html = """
<!doctype html><meta charset="utf-8"><title>Casas–Alvero family database</title>
<style>
 body{margin:0;font:14px/1.5 -apple-system,Segoe UI,Helvetica,Arial,sans-serif;color:#1f2328;background:#fff}
 #wrap{display:flex;height:100vh}
 #side{width:330px;min-width:330px;border-right:1px solid #d0d7de;display:flex;flex-direction:column}
 #side input{margin:8px;padding:6px 8px;border:1px solid #d0d7de;border-radius:6px}
 #list{overflow:auto;flex:1}
 #list div{padding:5px 10px;cursor:pointer;border-bottom:1px solid #f0f2f4}
 #list div:hover{background:#f6f8fa}
 #list div.sel{background:#eef4ff}
 .k{display:inline-block;width:9px;height:9px;border-radius:2px;margin-right:6px}
 .st{color:#57606a;font-size:11px;margin-left:6px}
 #main{flex:1;display:flex;flex-direction:column;overflow:hidden}
 #card{overflow:auto;padding:18px 26px;flex:1}
 #card h1{font-size:20px;margin:.2em 0 .5em}
 #card pre{background:#f6f8fa;padding:10px;overflow:auto;border-radius:6px}
 #card code{background:#f6f8fa;padding:1px 4px;border-radius:4px}
 #card .wl{color:#1f6feb;text-decoration:none;border-bottom:1px dotted #1f6feb}
 #meta{font-size:12px;color:#57606a;border-bottom:1px solid #d0d7de;padding-bottom:8px;margin-bottom:10px}
 #gcv{height:230px;border-top:1px solid #d0d7de;display:block;width:100%}
 #hint{padding:6px 10px;font-size:11px;color:#57606a;border-bottom:1px solid #d0d7de}
</style>
<div id="wrap">
 <div id="side">
  <input id="q" placeholder="search id, title, status…"/>
  <div id="hint"><span id="count"></span> cards · click a node or entry · graph below</div>
  <div id="list"></div>
  <canvas id="gcv"></canvas>
 </div>
 <div id="main"><div id="card"><p>Select a card.</p></div></div>
</div>
<script>
const D = $payload;
const N = D.nodes, E = D.edges, C = D.cards, COL = D.colours;
const byId = Object.fromEntries(N.map(n => [n[0], n]));
const list = document.getElementById('list'), card = document.getElementById('card');
const q = document.getElementById('q');
document.getElementById('count').textContent = N.length;
function colour(k){return COL[k]||'#666'}
function render(filter){
  const f = filter.toLowerCase();
  list.innerHTML = '';
  for (const [id,title,kind,status] of N){
    const hay = (id+' '+title+' '+kind+' '+status).toLowerCase();
    if (f && !hay.includes(f)) continue;
    const d = document.createElement('div');
    d.innerHTML = '<span class="k" style="background:'+colour(kind)+'"></span>'+
      title.replace(/&/g,'&amp;').replace(/</g,'&lt;')+'<span class="st">'+status+'</span>';
    d.title = id; d.onclick = () => show(id); d.dataset.id = id;
    list.appendChild(d);
  }
}
function show(id){
  const c = C[id]; if(!c) return;
  for (const el of list.children) el.classList.toggle('sel', el.dataset.id===id);
  const outs = E.filter(e=>e[0]===id), ins = E.filter(e=>e[1]===id);
  let meta = '<b>'+esc(id)+'</b> · '+c.kind+' · '+c.status+' · tags: '+(c.tags.join(', ')||'—')+
             ' · file: <code>'+esc(c.path)+'</code>';
  if (c.swarm.length) meta += '<br/>runs: '+c.swarm.map(s=>'<code>'+esc(s)+'</code>').join(' ');
  if (c.ev.length) meta += '<br/>evidence: '+c.ev.map(e=>'<code>'+esc(e[0])+'</code>'+(e[1]?' → <code>'+esc(e[1])+'</code>':'')+(e[2]?' ['+esc(e[2])+']':'')).join('<br/>&nbsp;&nbsp;');
  const rel = [];
  for (const e of outs) rel.push('→ '+e[2]+' <a class="wl" href="#'+e[1]+'" onclick="show(\\''+e[1]+'\\');return false">'+esc(e[1])+'</a>');
  for (const e of ins) rel.push('← '+e[2]+' <a class="wl" href="#'+e[0]+'" onclick="show(\\''+e[0]+'\\');return false">'+esc(e[0])+'</a>');
  card.innerHTML = '<h1>'+esc(c.title)+'</h1><div id="meta">'+meta+(rel.length?'<br/>'+rel.join('<br/>'):'')+'</div>'+c.html;
  card.querySelectorAll('a.wl').forEach(a=>{a.onclick=(ev)=>{ev.preventDefault();show(a.getAttribute('href').slice(1))}});
  location.hash = id;
  draw(id);
}
function esc(s){return String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;')}
q.oninput = () => render(q.value);
render(''); if (location.hash) show(location.hash.slice(1));

// --- naive force layout, recomputed on demand -------------------------------
const cv = document.getElementById('gcv'), ctx = cv.getContext('2d');
let pos = {}, seed = 1;
function rnd(){ seed = (seed*1103515245+12345) & 0x7fffffff; return seed/0x7fffffff; }
function init(){ pos = {}; N.forEach((n,i)=>{ const a=2*Math.PI*i/N.length, r=90+30*Math.sin(i); pos[n[0]]=[160+r*Math.cos(a),115+r*Math.sin(a)]}) }
function step(){
  for (const a of N){ const pa=pos[a[0]];
    for (const e of E){ if(e[0]===a[0]){ const pb=pos[e[1]]; if(!pb) continue;
      let dx=pb[0]-pa[0], dy=pb[1]-pa[1], d=Math.hypot(dx,dy)||1, f=(d-55)*0.004;
      pa[0]+=dx/d*f*10; pa[1]+=dy/d*f*10; pb[0]-=dx/d*f*10; pb[1]-=dy/d*f*10; } } }
  for (const a of N){ const p=pos[a[0]]; p[0]+= (160-p[0])*0.002; p[1]+=(115-p[1])*0.002;
    p[0]=Math.max(8,Math.min(322,p[0])); p[1]=Math.max(8,Math.min(222,p[1])); }
}
function draw(sel){
  cv.width = cv.clientWidth; cv.height = 230;
  for (let k=0;k<120;k++) step();
  ctx.clearRect(0,0,cv.width,cv.height);
  for (const e of E){ const a=pos[e[0]], b=pos[e[1]]; if(!a||!b) continue;
    ctx.strokeStyle = e[2]==='part_of' ? '#c8d1da' : e[2]==='settled_by' ? '#1a7f3766' : '#eaeef2';
    ctx.beginPath(); ctx.moveTo(a[0],a[1]); ctx.lineTo(b[0],b[1]); ctx.stroke(); }
  for (const n of N){ const p=pos[n[0]]; if(!p) continue;
    ctx.fillStyle = n[0]===sel ? '#cf222e' : colour(n[2]);
    ctx.beginPath(); ctx.arc(p[0],p[1], n[0]===sel?5:2.6, 0, 6.283); ctx.fill(); }
}
init();
cv.onclick = (ev) => { const r=cv.getBoundingClientRect(), x=ev.clientX-r.left, y=ev.clientY-r.top;
  let best=null, bd=1e9;
  for (const n of N){ const p=pos[n[0]]; if(!p) continue; const d=Math.hypot(p[0]-x,p[1]-y); if(d<bd){bd=d;best=n[0]} }
  if (best && bd<14) show(best); };
window.onresize = () => draw(null);
</script>
"""
    mkpath(dirname(path))
    write(path, html)
    return path
end
