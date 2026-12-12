/* ============================================================================
   Convierte el archivo actual assets/js/data.js en instrucciones SQL
   para cargar los 42 inmuebles y sus fotos en Supabase.

   Uso:  node herramientas/generar-datos-sql.js
   Deja: supabase/03-datos.sql

   No toca nada del proyecto: solo lee data.js y escribe el .sql.
   ========================================================================== */

const fs = require("fs");
const path = require("path");

const RAIZ = path.join(__dirname, "..");
const DIR_FOTOS = path.join(RAIZ, "assets", "img", "props");

/* data.js está escrito para el navegador; se evalúa aquí para no tener que
   mantener dos copias de la misma información. */
function leerDatos() {
  const src = fs.readFileSync(path.join(RAIZ, "assets/js/data.js"), "utf8");
  const ambito = {};
  // Las declaraciones "const" pasan a "var" para que queden en el ámbito.
  new Function("salida", src.replace(/^const /gm, "var ") + "\nsalida.PROPERTIES = PROPERTIES;")(ambito);
  return ambito.PROPERTIES;
}

/* ---------- Ayudas para escribir SQL sin sorpresas ---------- */

const txt = (v) =>
  v === undefined || v === null || v === "" ? "null" : `'${String(v).replace(/'/g, "''")}'`;

const num = (v) => (v === undefined || v === null || v === "" || Number.isNaN(v) ? "null" : String(v));

const bool = (v) => (v === undefined || v === null ? "null" : v ? "true" : "false");

const lista = (arr) =>
  !arr || !arr.length
    ? "'{}'"
    : `array[${arr.map((x) => `'${String(x).replace(/'/g, "''")}'`).join(", ")}]::text[]`;

/* ---------- Fotos realmente presentes en el disco ---------- */

function fotosDe(prop) {
  const dir = path.join(DIR_FOTOS, prop.id);
  if (!fs.existsSync(dir)) return [];
  const hay = new Set(fs.readdirSync(dir));

  // El orden de visualización es el que ya define data.js; si no lo trae,
  // se usa el orden natural 1..photos.
  const secuencia =
    prop.order && prop.order.length
      ? prop.order
      : Array.from({ length: prop.photos || 0 }, (_, i) => i + 1);

  return secuencia
    .map((n) => {
      const dd = String(n).padStart(2, "0");
      const grande = `${dd}.jpg`;
      const mini = `${dd}_t.jpg`;
      if (!hay.has(grande)) return null;
      return {
        numero: n,
        ruta: `${prop.id}/${grande}`,
        rutaMini: hay.has(mini) ? `${prop.id}/${mini}` : null,
      };
    })
    .filter(Boolean);
}

/* ---------- Conversión ---------- */

const PROPS = leerDatos();
const lineas = [];
let totalFotos = 0;
const avisos = [];

lineas.push(`-- ============================================================================
--  REAL Bienes Raíces — Carga inicial de datos
--  GENERADO AUTOMÁTICAMENTE por herramientas/generar-datos-sql.js
--  No editar a mano: se regenera.
--
--  Fecha de generación: ${new Date().toISOString().slice(0, 10)}
--  Ejecutar DESPUÉS de 01-estructura.sql y 02-seguridad.sql
--
--  Es seguro volver a ejecutarlo: actualiza los inmuebles que ya existan
--  en lugar de duplicarlos.
-- ============================================================================

begin;
`);

for (const p of PROPS) {
  const fotos = fotosDe(p);
  totalFotos += fotos.length;

  if (!fotos.length) avisos.push(`  · ${p.id} (${p.code}) no tiene fotos en disco`);
  else if (fotos.length !== p.photos)
    avisos.push(`  · ${p.id}: data.js dice ${p.photos} fotos, en disco hay ${fotos.length}`);

  // La portada es la que data.js marca como "cover"; si esa no existe en
  // disco, se usa la primera disponible para no dejar la ficha sin imagen.
  const portada = fotos.some((f) => f.numero === p.cover) ? p.cover : fotos[0]?.numero;

  lineas.push(`
-- ─── ${p.id} · ${p.title.slice(0, 60)}
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  ${txt(p.id)}, ${txt(p.code)}, ${txt(p.title)}, ${txt(p.desc)},
  ${txt(p.type)}, ${txt(p.operation)}::operacion_tipo, 'disponible'::estado_tipo,
  ${num(p.price)}, ${txt(p.city)}, ${txt(p.sector)},
  ${num(p.area)}, ${num(p.areaLote)}, ${num(p.rooms)}, ${num(p.baths)}, ${num(p.garages)},
  ${num(p.estrato)}, ${num(p.year)}, ${num(p.floor)}, ${bool(p.elevator)},
  ${lista(p.internas)}, ${lista(p.externas)}, ${lista(p.tags)},
  ${txt(p.link)}, ${bool(p.featured)}, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;`);

  if (fotos.length) {
    // Se rehacen las fotos del inmueble para que el orden quede exacto.
    lineas.push(`delete from fotos where inmueble_id = (select id from inmuebles where ref = ${txt(p.id)});`);
    const filas = fotos.map(
      (f, i) =>
        `  ((select id from inmuebles where ref = ${txt(p.id)}), ${txt(f.ruta)}, ${txt(f.rutaMini)}, ${i}, ${f.numero === portada ? "true" : "false"}, ${txt(p.title + " — fotografía " + (i + 1))})`
    );
    lineas.push(
      `insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values\n${filas.join(",\n")};`
    );
  }
}

lineas.push(`
-- Orden en que aparecen los destacados en la portada.
with numerados as (
  select id, row_number() over (order by precio desc nulls last) as n
  from inmuebles where destacado
)
update inmuebles i set orden_destacado = numerados.n
from numerados where numerados.id = i.id;

commit;

-- Comprobación
select
  (select count(*) from inmuebles) as inmuebles,
  (select count(*) from fotos)     as fotos,
  (select count(*) from inmuebles where destacado) as destacados;
`);

const destino = path.join(RAIZ, "supabase", "03-datos.sql");
fs.writeFileSync(destino, lineas.join("\n"), "utf8");

console.log(`Generado: supabase/03-datos.sql`);
console.log(`  inmuebles : ${PROPS.length}`);
console.log(`  fotos     : ${totalFotos}`);
console.log(`  destacados: ${PROPS.filter((p) => p.featured).length}`);
if (avisos.length) {
  console.log(`\nAvisos (${avisos.length}):`);
  console.log(avisos.join("\n"));
}
