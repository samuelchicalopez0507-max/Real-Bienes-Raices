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

const URL_BASE = process.env.SUPABASE_URL || "https://plyeclqhxkgemfdhanqa.supabase.co";
const BUCKET = "inmuebles";
const EN_PARALELO = 6;

/* La clave secreta abre toda la base de datos. Si no viene por variable de
   entorno se pide por teclado, sin mostrarla: así no queda escrita en
   ningún archivo ni en el historial de la terminal. */
function pedirClave() {
  return new Promise((listo, fallo) => {
    const entrada = process.stdin;
    if (!entrada.isTTY) {
      return fallo(new Error(
        "No hay teclado disponible. Pasa la clave con:\n" +
        '  $env:SUPABASE_SERVICE_KEY = "la clave secreta"'
      ));
    }

    process.stdout.write(
      "\n  La clave secreta esta en Supabase:\n" +
      "  Project Settings > API Keys > Secret keys > el ojo para verla\n\n" +
      "  Pegala aqui (no se vera mientras escribes) y pulsa Enter:\n  > "
    );

    entrada.setRawMode(true);
    entrada.resume();
    entrada.setEncoding("utf8");

    let clave = "";
    let cerrado = false;

    /* Al pegar, el texto no llega tecla a tecla: llega entero de golpe, y
       muchas veces arrastra el salto de linea del final. Por eso hay que
       recorrer el trozo caracter a caracter en vez de compararlo entero:
       si no, el retorno de carro acaba dentro de la clave y la invalida
       sin que se note. */
    const alTeclear = (trozo) => {
      if (cerrado) return;

      // Windows Terminal envuelve lo pegado en estas marcas.
      trozo = trozo.replace(/\u001b\[20[01]~/g, "");

      for (const c of trozo) {
        if (c === "\r" || c === "\n") {
          cerrado = true;
          entrada.setRawMode(false);
          entrada.pause();
          entrada.removeListener("data", alTeclear);
          process.stdout.write("\n");
          clave = clave.trim();
          return clave ? listo(clave) : fallo(new Error("No escribiste nada."));
        }
        if (c === "\u0003") {                       // Ctrl+C
          entrada.setRawMode(false);
          process.stdout.write("\n  Cancelado.\n");
          process.exit(130);
        }
        if (c === "\u007f" || c === "\b") {        // Borrar
          clave = clave.slice(0, -1);
          continue;
        }
        if (c >= " " && c !== "\u007f") clave += c;
      }
    };
    entrada.on("data", alTeclear);
  });
}

let CLAVE = process.env.SUPABASE_SERVICE_KEY || "";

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
      if (r.status === 401 || r.status === 403 || r.status === 400) {
        throw new Error(await r.text());
      }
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

  if (!CLAVE) {
    try {
      CLAVE = await pedirClave();
    } catch (e) {
      console.error("\n  " + e.message + "\n");
      process.exit(1);
    }
  }

  /* Una peticion de nada antes de empezar. Sin esto, una clave mal pegada
     se descubre despues de 1558 intentos fallidos en vez de en un segundo. */
  const prueba = await fetch(`${URL_BASE}/storage/v1/bucket/${BUCKET}`, {
    headers: { Authorization: `Bearer ${CLAVE}`, apikey: CLAVE },
  });
  if (!prueba.ok) {
    console.error(
      "\n  La clave no sirve (" + prueba.status + "). No se subio nada.\n\n" +
      "  Comprueba que la copiaste entera desde Supabase:\n" +
      "  Project Settings > API Keys > Secret keys\n\n" +
      "  Empieza por 'sb_secret_'. Si la pegaste con un salto de linea\n" +
      "  detras, vuelve a intentarlo: ya se limpia solo.\n"
    );
    /* Se marca la salida y se vuelve, en vez de cortar aqui: con una
       peticion recien hecha, process.exit() revienta en Windows. */
    process.exitCode = 1;
    return;
  }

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
