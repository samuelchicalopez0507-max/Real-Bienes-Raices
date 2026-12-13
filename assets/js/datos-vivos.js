/* ============================================================================
   REAL Bienes Raíces — Datos en vivo

   La página trae incorporada una copia de los inmuebles (assets/js/data.js)
   para poder pintar algo al instante. Este archivo va a la base de datos,
   trae lo que haya ahora mismo y, si cambió algo, lo actualiza sin recargar.

   Qué consigue esto:
   · Lo que la administradora guarda en el panel se ve enseguida.
   · La página no se queda en blanco esperando: pinta primero, actualiza después.
   · Si la base de datos no responde, la web sigue funcionando con la copia.

   No hace falta ninguna librería: son peticiones normales. La clave que usa
   es la pública, y solo deja ver lo que las reglas de la base de datos
   permiten ver a cualquiera.
   ========================================================================== */

(() => {
  "use strict";

  if (typeof HAY_BASE_DE_DATOS === "undefined" || !HAY_BASE_DE_DATOS) return;

  const CACHE = "real_inmuebles_v1";
  const CACHE_VALIDO = 5 * 60 * 1000;   // 5 minutos
  const ESPERA_FICHA = 1200;            // lo máximo que la ficha espera

  const CAMPOS =
    "ref,codigo,titulo,descripcion,tipo,operacion,estado,precio,municipio,sector," +
    "direccion,mostrar_direccion,area,area_lote,alcobas,banos,garajes,estrato,anio," +
    "administracion,piso,ascensor,internas,externas,etiquetas,enlace_externo," +
    "destacado,orden_destacado,fotos(ruta,ruta_mini,orden,es_portada)";

  /* ───────────────────── Petición a la base de datos ───────────────────── */

  async function pedir(consulta, msTope) {
    const corte = new AbortController();
    const reloj = msTope ? setTimeout(() => corte.abort(), msTope) : null;
    try {
      const r = await fetch(`${SUPABASE_URL}/rest/v1/inmuebles?${consulta}`, {
        headers: {
          apikey: SUPABASE_ANON_KEY,
          Authorization: `Bearer ${SUPABASE_ANON_KEY}`,
          Accept: "application/json",
        },
        signal: corte.signal,
      });
      if (!r.ok) throw new Error("HTTP " + r.status);
      return await r.json();
    } finally {
      if (reloj) clearTimeout(reloj);
    }
  }

  /* ──────────────── De la base de datos al formato de la web ──────────────
     La web ya sabe trabajar con una forma concreta de inmueble. En vez de
     tocar toda la web, se traduce aquí. */

  const ESTADO_ETIQUETA = {
    vendido:     "Vendido",
    arrendado:   "Arrendado",
    reservado:   "Reservado",
    negociacion: "En negociación",
  };

  function traducir(fila) {
    const fotos = (fila.fotos || []).slice().sort((a, b) => a.orden - b.orden);
    const iPortada = Math.max(0, fotos.findIndex((f) => f.es_portada));

    // Las etiquetas visibles incluyen el estado, para que se note de un
    // vistazo que algo ya está vendido o reservado.
    const etiquetas = [...(fila.etiquetas || [])];
    const extra = ESTADO_ETIQUETA[fila.estado];
    if (extra && !etiquetas.includes(extra)) etiquetas.unshift(extra);

    return {
      id: fila.ref,
      code: fila.codigo || fila.ref,
      title: fila.titulo,
      desc: fila.descripcion || "",
      type: fila.tipo,
      // La web filtra por venta o arriendo; "ambas" se trata como venta,
      // que es el precio que se guarda en ese caso.
      operation: fila.operacion === "arriendo" ? "arriendo" : "venta",
      price: fila.precio,
      city: fila.municipio || "",
      sector: fila.sector || "",
      area: fila.area ?? null,
      areaLote: fila.area_lote ?? null,
      rooms: fila.alcobas ?? null,
      baths: fila.banos ?? null,
      garages: fila.garajes ?? null,
      estrato: fila.estrato ?? null,
      year: fila.anio ?? null,
      admin: fila.administracion ?? null,
      floor: fila.piso ?? null,
      elevator: fila.ascensor ?? null,
      internas: fila.internas || [],
      externas: fila.externas || [],
      tags: etiquetas,
      link: fila.enlace_externo || "",
      featured: !!fila.destacado,
      ordenDestacado: fila.orden_destacado ?? 999,
      direccion: fila.mostrar_direccion ? fila.direccion : null,
      estado: fila.estado,

      // La web pide las fotos por número (1, 2, 3…); aquí se guardan las
      // rutas reales y FUENTE_FOTOS hace la correspondencia.
      photos: fotos.length,
      cover: iPortada + 1,
      order: fotos.map((_, i) => i + 1),
      _fotos: fotos,
    };
  }

  /* Cómo encontrar el archivo de cada foto. Las que ya existían siguen
     saliendo de la carpeta de siempre; las nuevas, del almacenamiento. */
  function fuenteFotos(p, i, thumb) {
    const f = p._fotos && p._fotos[(i || 1) - 1];
    if (!f) return `assets/img/props/${p.id}/${String(i).padStart(2, "0")}${thumb ? "_t" : ""}.jpg`;
    const ruta = thumb && f.ruta_mini ? f.ruta_mini : f.ruta;
    return /^https?:/i.test(ruta) ? ruta : `${URL_FOTOS}/${ruta}`;
  }

  /* Red de seguridad. Si una foto todavía no está en el almacenamiento
     —durante la migración, o si alguna se perdió— se usa la copia que
     viene con la página en vez de dejar un hueco roto.

     El evento "error" de una imagen no sube por el árbol, así que hay que
     escucharlo en fase de captura. Cada imagen se reintenta una sola vez. */
  function respaldoDe(url) {
    if (!URL_FOTOS || !url || url.indexOf(URL_FOTOS + "/") !== 0) return null;
    return "assets/img/props/" + url.slice(URL_FOTOS.length + 1);
  }

  function respaldoLocal(ev) {
    const img = ev.target;
    if (!img || img.tagName !== "IMG" || img.dataset.respaldo) return;
    const alterna = respaldoDe(img.src);
    if (!alterna) return;

    img.dataset.respaldo = "1";
    img.src = alterna;
  }

  document.addEventListener("error", respaldoLocal, true);

  /* ───────────────── Sustituir los datos sin recargar ───────────────── */

  function aplicar(lista) {
    if (!Array.isArray(lista) || !lista.length) return false;

    const nuevos = lista.map(traducir);
    nuevos.sort((a, b) => a.ordenDestacado - b.ordenDestacado);

    // PROPERTIES es una constante: se vacía y se rellena, no se reemplaza.
    PROPERTIES.length = 0;
    PROPERTIES.push(...nuevos);
    FUENTE_FOTOS = fuenteFotos;
    RESPALDO_FOTO = respaldoDe;
    return true;
  }

  const guardarCopia = (lista) => {
    try {
      localStorage.setItem(CACHE, JSON.stringify({ en: Date.now(), lista }));
    } catch { /* modo privado o sin espacio: no pasa nada */ }
  };

  const leerCopia = () => {
    try {
      const c = JSON.parse(localStorage.getItem(CACHE) || "null");
      if (c && Date.now() - c.en < CACHE_VALIDO) return c.lista;
    } catch { /* copia ilegible: se ignora */ }
    return null;
  };

  const SOLO_PUBLICOS = `select=${CAMPOS}&order=orden_destacado.asc.nullslast,creado_en.desc`;

  /* ═══════════════════════ Portada y catálogo ═══════════════════════ */

  async function enLaPortada() {
    // Si hay una copia reciente en este navegador, se usa de inmediato.
    const copia = leerCopia();
    if (copia && aplicar(copia) && window.REALRefrescar) window.REALRefrescar();

    try {
      const lista = await pedir(SOLO_PUBLICOS);
      guardarCopia(lista);
      if (aplicar(lista) && window.REALRefrescar) window.REALRefrescar();
    } catch {
      // Sin conexión con la base de datos, se queda lo que ya estaba pintado.
    }
  }

  /* ═══════════════════════ Ficha de un inmueble ═══════════════════════ */

  function enLaFicha() {
    const ref = new URLSearchParams(location.search).get("id");

    // property.js espera esta promesa antes de pintar. Nunca se queda
    // colgada: pase lo que pase, se resuelve.
    window.ESPERAR_DATOS = (async () => {
      if (!ref) return;
      try {
        const filas = await pedir(
          `select=${CAMPOS}&ref=eq.${encodeURIComponent(ref)}&limit=1`,
          ESPERA_FICHA
        );
        if (filas && filas.length) {
          const fresco = traducir(filas[0]);
          const i = PROPERTIES.findIndex((p) => p.id === ref);
          if (i >= 0) PROPERTIES[i] = fresco;
          else PROPERTIES.push(fresco);
          FUENTE_FOTOS = fuenteFotos;
        } else if (PROPERTIES.some((p) => p.id === ref)) {
          // Ya no está publicado: se retira para que la ficha avise en vez
          // de enseñar un inmueble que la inmobiliaria ya quitó.
          const i = PROPERTIES.findIndex((p) => p.id === ref);
          PROPERTIES.splice(i, 1);
        }
      } catch {
        // Tiempo agotado o sin conexión: se pinta con la copia incorporada.
      }
    })();

    // El resto del catálogo (los "inmuebles similares") se actualiza después,
    // sin hacer esperar a nadie.
    pedir(SOLO_PUBLICOS)
      .then((lista) => {
        guardarCopia(lista);
        const actual = PROPERTIES.find((p) => p.id === ref);
        if (aplicar(lista) && actual && !PROPERTIES.some((p) => p.id === ref)) {
          PROPERTIES.push(actual);
        }
      })
      .catch(() => {});
  }

  /* ───────────────────────────── Arranque ───────────────────────────── */

  if (location.pathname.includes("propiedad")) enLaFicha();
  else if (document.getElementById("featured-grid")) enLaPortada();
})();
