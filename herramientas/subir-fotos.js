/* ============================================================================
   Sube las fotos de assets/img/props/ al almacenamiento de Supabase.

   Uso (PowerShell, desde la carpeta del proyecto):

     $env:SUPABASE_URL = "https://xxxxxxxx.supabase.co"
     $env:SUPABASE_SERVICE_KEY = "la clave service_role"
     node herramientas/subir-fotos.js

   La clave service_role NO se guarda en ningún archivo del proyecto y NO
   se sube a GitHub: se pasa así, solo mientras dura la subida.

   Se puede interrumpir y volver a lanzar: no vuelve a subir lo que ya está.
   ========================================================================== */

const fs = require("fs");
const path = require("path");

const URL_BASE = process.env.SUPABASE_URL;
const CLAVE = process.env.SUPABASE_SERVICE_KEY;
const BUCKET = "inmuebles";
const EN_PARALELO = 6;

if (!URL_BASE || !CLAVE) {
  console.error(`
Faltan los datos de conexión.

  $env:SUPABASE_URL = "https://xxxxxxxx.supabase.co"
  $env:SUPABASE_SERVICE_KEY = "la clave service_role"
  node herramientas/subir-fotos.js
`);
  process.exit(1);
}

const DIR = path.join(__dirname, "..", "assets", "img", "props");
const soloContar = process.argv.includes("--contar");

/* ---------- Qué hay que subir ---------- */

function listarArchivos() {
  const salida = [];
  for (const carpeta of fs.readdirSync(DIR)) {
    const dir = path.join(DIR, carpeta);
    if (!fs.statSync(dir).isDirectory()) continue;
    for (const archivo of fs.readdirSync(dir)) {
      if (!/\.(jpe?g|png|webp|avif)$/i.test(archivo)) continue;
      salida.push({
        local: path.join(dir, archivo),
        remoto: `${carpeta}/${archivo}`,
        bytes: fs.statSync(path.join(dir, archivo)).size,
      });
    }
  }
  return salida.sort((a, b) => a.remoto.localeCompare(b.remoto));
}

/* ---------- Qué hay ya en el almacenamiento ---------- */

async function yaSubidas() {
  const puestas = new Set();
  for (const carpeta of fs.readdirSync(DIR)) {
    if (!fs.statSync(path.join(DIR, carpeta)).isDirectory()) continue;
    let desde = 0;
    for (;;) {
      const r = await fetch(`${URL_BASE}/storage/v1/object/list/${BUCKET}`, {
        method: "POST",
        headers: { Authorization: `Bearer ${CLAVE}`, "Content-Type": "application/json" },
        body: JSON.stringify({ prefix: carpeta, limit: 1000, offset: desde }),
      });
      if (!r.ok) break;
      const lote = await r.json();
      if (!Array.isArray(lote) || !lote.length) break;
      lote.forEach((o) => puestas.add(`${carpeta}/${o.name}`));
      if (lote.length < 1000) break;
      desde += 1000;
    }
  }
  return puestas;
}

/* ---------- Subida ---------- */

const TIPOS = { ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png", ".webp": "image/webp", ".avif": "image/avif" };

async function subir(item, intento = 1) {
  const cuerpo = fs.readFileSync(item.local);
  const tipo = TIPOS[path.extname(item.local).toLowerCase()] || "application/octet-stream";

  const r = await fetch(`${URL_BASE}/storage/v1/object/${BUCKET}/${item.remoto}`, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${CLAVE}`,
      "Content-Type": tipo,
      "x-upsert": "true",
      "cache-control": "max-age=31536000",
    },
    body: cuerpo,
  });

  if (r.ok) return true;

  // Un fallo de red no debe tumbar una subida de 20 minutos.
  if (intento < 4) {
    await new Promise((res) => setTimeout(res, intento * 1500));
    return subir(item, intento + 1);
  }
  throw new Error(`${item.remoto} → ${r.status} ${(await r.text()).slice(0, 160)}`);
}

/* ---------- Programa ---------- */

(async () => {
  const todas = listarArchivos();
  const mb = (todas.reduce((s, f) => s + f.bytes, 0) / 1048576).toFixed(1);
  console.log(`En disco: ${todas.length} archivos · ${mb} MB`);

  if (soloContar) return;

  console.log("Consultando qué hay ya subido…");
  const hechas = await yaSubidas();
  const pendientes = todas.filter((f) => !hechas.has(f.remoto));

  console.log(`Ya en Supabase: ${hechas.size}`);
  console.log(`Por subir     : ${pendientes.length}\n`);
  if (!pendientes.length) return console.log("Nada que hacer.");

  let listas = 0;
  const fallos = [];
  const cola = [...pendientes];

  const trabajador = async () => {
    for (;;) {
      const item = cola.shift();
      if (!item) return;
      try {
        await subir(item);
      } catch (e) {
        fallos.push(e.message);
      }
      listas++;
      if (listas % 25 === 0 || listas === pendientes.length) {
        const pct = ((listas / pendientes.length) * 100).toFixed(0);
        process.stdout.write(`\r  ${listas}/${pendientes.length}  (${pct}%)   `);
      }
    }
  };

  const t0 = Date.now();
  await Promise.all(Array.from({ length: EN_PARALELO }, trabajador));
  console.log(`\n\nListo en ${((Date.now() - t0) / 1000).toFixed(0)} s`);

  if (fallos.length) {
    console.log(`\nFallaron ${fallos.length}:`);
    fallos.slice(0, 20).forEach((f) => console.log("  " + f));
    console.log("\nVuelve a lanzar el comando: reintenta solo lo que falta.");
    process.exit(1);
  }
  console.log("Todas las fotos quedaron subidas.");
})();
