/* ============================================================================
   Panel de administración — Capa de datos

   Todo lo que habla con la base de datos pasa por aquí. El resto del panel
   no sabe que existe Supabase: pide "los inmuebles" y recibe inmuebles.

   Importante: nada de lo que hay en este archivo es una medida de seguridad.
   Si alguien borra una comprobación desde la consola del navegador, la base
   de datos le sigue diciendo que no. La seguridad real está en
   supabase/02-seguridad.sql.
   ========================================================================== */

const DB = (() => {
  "use strict";

  if (!HAY_BASE_DE_DATOS) {
    return { sinConfigurar: true };
  }

  const sb = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true },
  });

  /* ───────────────────────── Acceso ───────────────────────── */

  const sesion = () => sb.auth.getSession().then(({ data }) => data.session || null);

  const usuario = async () => {
    const { data } = await sb.auth.getUser();
    return data.user || null;
  };

  /* La única prueba que vale: pedirle a la base de datos algo que solo un
     administrador puede ver. Si responde, es administrador. */
  /* Se le pregunta a la base de datos, que es la unica que puede mirar la
     tabla de administradores. No vale comprobar si una consulta falla: las
     reglas no dan error, devuelven cero filas, y entonces cualquiera pasaria. */
  const esAdministrador = async () => {
    const { data, error } = await sb.rpc("es_admin");
    return !error && data === true;
  };

  const entrar = (correo) =>
    sb.auth.signInWithOtp({
      email: correo.trim().toLowerCase(),
      options: {
        emailRedirectTo: location.origin + location.pathname,
        shouldCreateUser: false, // nadie se registra solo
      },
    });

  const salir = () => sb.auth.signOut();

  const alCambiarSesion = (fn) => sb.auth.onAuthStateChange((evento, s) => fn(evento, s));

  /* ───────────────────────── Inmuebles ───────────────────────── */

  const CAMPOS = `
    id, ref, codigo, titulo, descripcion, tipo, operacion, estado,
    precio, moneda, pais, departamento, municipio, sector, direccion,
    mostrar_direccion, lat, lng, area, area_lote, alcobas, banos, garajes,
    estrato, anio, administracion, piso, ascensor, internas, externas,
    etiquetas, enlace_externo, destacado, orden_destacado, visible_publico,
    eliminado_en, creado_en, actualizado_en, actualizado_por,
    fotos ( id, ruta, ruta_mini, orden, es_portada, alt )
  `;

  const ORDENES = {
    recientes:   { campo: "creado_en",      asc: false },
    antiguos:    { campo: "creado_en",      asc: true  },
    actualizado: { campo: "actualizado_en", asc: false },
    precio_alto: { campo: "precio",         asc: false },
    precio_bajo: { campo: "precio",         asc: true  },
    titulo:      { campo: "titulo",         asc: true  },
  };

  async function listar(filtros = {}) {
    let q = sb.from("inmuebles").select(CAMPOS);

    q = filtros.papelera ? q.not("eliminado_en", "is", null) : q.is("eliminado_en", null);

    if (filtros.estado)    q = q.eq("estado", filtros.estado);
    if (filtros.tipo)      q = q.eq("tipo", filtros.tipo);
    if (filtros.operacion) q = q.eq("operacion", filtros.operacion);
    if (filtros.municipio) q = q.eq("municipio", filtros.municipio);
    if (filtros.destacado) q = q.eq("destacado", true);
    if (filtros.precioMin) q = q.gte("precio", filtros.precioMin);
    if (filtros.precioMax) q = q.lte("precio", filtros.precioMax);

    if (filtros.busca) {
      const t = filtros.busca.replace(/[%,()]/g, " ").trim();
      if (t) q = q.or(`titulo.ilike.%${t}%,codigo.ilike.%${t}%,ref.ilike.%${t}%,sector.ilike.%${t}%,municipio.ilike.%${t}%`);
    }

    const o = ORDENES[filtros.orden] || ORDENES.actualizado;
    q = q.order(o.campo, { ascending: o.asc, nullsFirst: false });

    const { data, error } = await q;
    if (error) throw error;
    return (data || []).map(ordenarFotos);
  }

  async function obtener(id) {
    const { data, error } = await sb.from("inmuebles").select(CAMPOS).eq("id", id).maybeSingle();
    if (error) throw error;
    return data ? ordenarFotos(data) : null;
  }

  const ordenarFotos = (p) => {
    if (Array.isArray(p.fotos)) p.fotos.sort((a, b) => a.orden - b.orden);
    return p;
  };

  async function refLibre(ref, exceptoId = null) {
    let q = sb.from("inmuebles").select("id").eq("ref", ref);
    if (exceptoId) q = q.neq("id", exceptoId);
    const { data, error } = await q.limit(1);
    if (error) throw error;
    return !(data && data.length);
  }

  /* Genera la siguiente referencia libre: p43, p44… */
  async function siguienteRef() {
    const { data } = await sb.from("inmuebles").select("ref");
    const usados = new Set((data || []).map((r) => r.ref));
    for (let n = 1; n < 9999; n++) {
      const r = "p" + String(n).padStart(2, "0");
      if (!usados.has(r)) return r;
    }
    return "p" + Date.now();
  }

  async function crear(datos) {
    const { data, error } = await sb.from("inmuebles").insert(limpiar(datos)).select("id, ref").single();
    if (error) throw error;
    return data;
  }

  async function actualizar(id, datos) {
    const { error } = await sb.from("inmuebles").update(limpiar(datos)).eq("id", id);
    if (error) throw error;
  }

  /* Los campos vacíos se guardan como "sin dato", no como cero ni como "". */
  function limpiar(d) {
    const out = {};
    for (const [k, v] of Object.entries(d)) {
      if (v === "" || v === undefined) out[k] = null;
      else out[k] = v;
    }
    delete out.fotos;
    delete out.id;
    delete out.creado_en;
    delete out.actualizado_en;
    delete out.actualizado_por;
    return out;
  }

  const aPapelera  = (id) => actualizar(id, { eliminado_en: new Date().toISOString() });
  const restaurar  = (id) => actualizar(id, { eliminado_en: null });

  async function borrarParaSiempre(id) {
    // Primero los archivos, que la base de datos no borra sola.
    const p = await obtener(id);
    if (p && p.fotos.length) {
      const rutas = p.fotos.flatMap((f) => [f.ruta, f.ruta_mini].filter(Boolean));
      if (rutas.length) await sb.storage.from("inmuebles").remove(rutas);
    }
    const { error } = await sb.from("inmuebles").delete().eq("id", id);
    if (error) throw error;
  }

  /* ───────────────────────── Fotografías ───────────────────────── */

  const nombreSeguro = (nombre) =>
    nombre
      .toLowerCase()
      .normalize("NFD").replace(/[̀-ͯ]/g, "")
      .replace(/[^a-z0-9.]+/g, "-")
      .replace(/^-+|-+$/g, "")
      .slice(-60);

  const TIPOS_OK = ["image/jpeg", "image/png", "image/webp", "image/avif"];
  const MAXIMO = 10 * 1024 * 1024;

  function revisarArchivo(file) {
    if (!TIPOS_OK.includes(file.type))
      return `"${file.name}" no es una imagen válida. Se aceptan JPG, PNG, WebP y AVIF.`;
    if (file.size > MAXIMO)
      return `"${file.name}" pesa ${(file.size / 1048576).toFixed(1)} MB. El máximo son 10 MB.`;
    return null;
  }

  async function subirFoto(inmueble, file, alProgresar) {
    const problema = revisarArchivo(file);
    if (problema) throw new Error(problema);

    const ruta = `${inmueble.ref}/${Date.now()}-${nombreSeguro(file.name)}`;
    if (alProgresar) alProgresar(10);

    const { error: errSubida } = await sb.storage
      .from("inmuebles")
      .upload(ruta, file, { cacheControl: "31536000", upsert: false, contentType: file.type });
    if (errSubida) throw errSubida;
    if (alProgresar) alProgresar(75);

    const siguiente = (inmueble.fotos || []).reduce((m, f) => Math.max(m, f.orden), -1) + 1;
    const primera = !(inmueble.fotos || []).length;

    const { data, error } = await sb
      .from("fotos")
      .insert({
        inmueble_id: inmueble.id,
        ruta,
        orden: siguiente,
        es_portada: primera, // la primera foto que se sube queda de portada
        alt: inmueble.titulo,
      })
      .select()
      .single();
    if (error) {
      await sb.storage.from("inmuebles").remove([ruta]); // no dejar basura suelta
      throw error;
    }
    if (alProgresar) alProgresar(100);
    return data;
  }

  async function borrarFoto(foto) {
    const { error } = await sb.from("fotos").delete().eq("id", foto.id);
    if (error) throw error;
    const rutas = [foto.ruta, foto.ruta_mini].filter(Boolean);
    if (rutas.length) await sb.storage.from("inmuebles").remove(rutas);
  }

  async function ponerPortada(fotoId) {
    const { error } = await sb.from("fotos").update({ es_portada: true }).eq("id", fotoId);
    if (error) throw error;
  }

  async function reordenarFotos(ids) {
    // Se mandan todas juntas para que no quede un orden a medias.
    const cambios = ids.map((id, i) => sb.from("fotos").update({ orden: i }).eq("id", id));
    const res = await Promise.all(cambios);
    const fallo = res.find((r) => r.error);
    if (fallo) throw fallo.error;
  }

  const urlFoto = (ruta) => (ruta ? `${URL_FOTOS}/${ruta}` : "");

  /* ───────────────────── Respaldo de fotos ─────────────────────
     Si una foto todavia no esta en el almacenamiento, se usa la copia
     que viaja con la pagina. Asi el panel nunca sale con huecos grises,
     ni mientras se suben las fotos ni si el almacenamiento falla.
     La ruta es absoluta a proposito: el panel se sirve tanto en
     /gestion como en /gestion/, y una ruta relativa cambiaria de
     significado entre las dos. */

  function respaldoDe(url) {
    if (!URL_FOTOS || !url) return null;
    const base = URL_FOTOS + "/";
    if (url.indexOf(base) !== 0) return null;
    return "/assets/img/props/" + url.slice(base.length);
  }

  /* Las imagenes que fallan avisan, pero el aviso no sube por el arbol:
     hay que recogerlo en la fase de captura. */
  document.addEventListener(
    "error",
    (ev) => {
      const img = ev.target;
      if (!img || img.tagName !== "IMG" || img.dataset.respaldo) return;
      const alterna = respaldoDe(img.src);
      if (!alterna) return;
      img.dataset.respaldo = "1";
      img.src = alterna;
    },
    true
  );

  /* Un fondo de CSS no avisa de nada cuando falla, asi que hay que
     preguntarle aparte a cada uno si su foto existe. */
  function revisarFondo(el) {
    if (!el || el.dataset.respaldo) return;
    const m = /url\(['"]?([^'")]+)/.exec(el.style.backgroundImage || "");
    if (!m) return;
    const alterna = respaldoDe(m[1]);
    if (!alterna) return;
    el.dataset.respaldo = "1";
    const sonda = new Image();
    sonda.onerror = () => {
      el.style.backgroundImage = 'url("' + alterna + '")';
    };
    sonda.src = m[1];
  }

  /* El panel repinta a cada rato, asi que en vez de ir sitio por sitio
     se vigila lo que va apareciendo. */
  function vigilarFondos() {
    const barrer = (raiz) => {
      if (!raiz || raiz.nodeType !== 1) return;
      if (raiz.style && raiz.style.backgroundImage) revisarFondo(raiz);
      raiz.querySelectorAll('[style*="background-image"]').forEach(revisarFondo);
    };
    barrer(document.body);
    new MutationObserver((lista) => {
      lista.forEach((m) => m.addedNodes.forEach(barrer));
    }).observe(document.body, { childList: true, subtree: true });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", vigilarFondos);
  } else {
    vigilarFondos();
  }

  /* ───────────────────────── Resumen y actividad ───────────────────────── */

  async function resumen() {
    const { data, error } = await sb
      .from("inmuebles")
      .select("estado, destacado, eliminado_en, visible_publico");
    if (error) throw error;

    const vivos = data.filter((p) => !p.eliminado_en);
    const cuenta = (e) => vivos.filter((p) => p.estado === e).length;

    return {
      total:       vivos.length,
      enPapelera:  data.length - vivos.length,
      borrador:    cuenta("borrador"),
      disponible:  cuenta("disponible"),
      reservado:   cuenta("reservado"),
      negociacion: cuenta("negociacion"),
      vendido:     cuenta("vendido"),
      arrendado:   cuenta("arrendado"),
      archivado:   cuenta("archivado"),
      destacados:  vivos.filter((p) => p.destacado).length,
      enLaWeb:     vivos.filter(
        (p) => p.visible_publico &&
          ["disponible", "reservado", "negociacion", "vendido", "arrendado"].includes(p.estado)
      ).length,
    };
  }

  async function ultimosCambios(limite = 12) {
    const { data, error } = await sb
      .from("registro")
      .select("id, correo, accion, inmueble_id, inmueble_titulo, detalle, creado_en")
      .order("creado_en", { ascending: false })
      .limit(limite);
    if (error) throw error;
    return data || [];
  }

  async function ultimosInmuebles(limite = 5) {
    const { data, error } = await sb
      .from("inmuebles")
      .select("id, ref, titulo, estado, precio, municipio, fotos(ruta, es_portada)")
      .is("eliminado_en", null)
      .order("creado_en", { ascending: false })
      .limit(limite);
    if (error) throw error;
    return data || [];
  }

  /* Valores que ya existen, para alimentar los desplegables sin inventar. */
  async function valoresExistentes() {
    const { data, error } = await sb.from("inmuebles").select("tipo, municipio").is("eliminado_en", null);
    if (error) throw error;
    const unicos = (campo) => [...new Set(data.map((r) => r[campo]).filter(Boolean))].sort();
    return { tipos: unicos("tipo"), municipios: unicos("municipio") };
  }

  return {
    sb,
    sesion, usuario, esAdministrador, entrar, salir, alCambiarSesion,
    listar, obtener, crear, actualizar, aPapelera, restaurar, borrarParaSiempre,
    refLibre, siguienteRef,
    subirFoto, borrarFoto, ponerPortada, reordenarFotos, urlFoto, revisarArchivo,
    resumen, ultimosCambios, ultimosInmuebles, valoresExistentes,
  };
})();
