/* ============================================================================
   REAL Bienes Raíces — Panel de administración

   Una sola pantalla que cambia de sección según la dirección (#/inmuebles,
   #/nuevo, …). Sin recargar, sin perder lo que se está escribiendo.
   ========================================================================== */

(() => {
  "use strict";

  const $  = (s, c = document) => c.querySelector(s);
  const $$ = (s, c = document) => [...c.querySelectorAll(s)];

  /* ───────────────────────────── Iconos ───────────────────────────── */

  const trazo = 'fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"';
  const I = {
    panel:    `<svg viewBox="0 0 24 24" ${trazo}><rect x="3" y="3" width="7" height="9" rx="1.5"/><rect x="14" y="3" width="7" height="5" rx="1.5"/><rect x="14" y="12" width="7" height="9" rx="1.5"/><rect x="3" y="16" width="7" height="5" rx="1.5"/></svg>`,
    casa:     `<svg viewBox="0 0 24 24" ${trazo}><path d="m3 11 9-8 9 8"/><path d="M5 9.5V21h14V9.5"/><path d="M10 21v-6h4v6"/></svg>`,
    mas:      `<svg viewBox="0 0 24 24" ${trazo}><path d="M12 5v14M5 12h14"/></svg>`,
    estrella: `<svg viewBox="0 0 24 24" ${trazo}><path d="m12 3 2.7 5.6 6.1.9-4.4 4.3 1 6.1-5.4-2.9-5.4 2.9 1-6.1L3.2 9.5l6.1-.9Z"/></svg>`,
    papelera: `<svg viewBox="0 0 24 24" ${trazo}><path d="M3 6h18M8 6V4.5A1.5 1.5 0 0 1 9.5 3h5A1.5 1.5 0 0 1 16 4.5V6m3 0-.8 13.1a2 2 0 0 1-2 1.9H7.8a2 2 0 0 1-2-1.9L5 6"/></svg>`,
    reloj:    `<svg viewBox="0 0 24 24" ${trazo}><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3.5 2"/></svg>`,
    lupa:     `<svg viewBox="0 0 24 24" ${trazo}><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>`,
    ojo:      `<svg viewBox="0 0 24 24" ${trazo}><path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7-10-7-10-7Z"/><circle cx="12" cy="12" r="3"/></svg>`,
    lapiz:    `<svg viewBox="0 0 24 24" ${trazo}><path d="M4 20h4L19.5 8.5a2.1 2.1 0 0 0-3-3L5 17v3Z"/><path d="M14.5 6.5l3 3"/></svg>`,
    foto:     `<svg viewBox="0 0 24 24" ${trazo}><rect x="3" y="4" width="18" height="16" rx="2.5"/><circle cx="8.5" cy="9.5" r="1.6"/><path d="m4 17 5-4.5 4 3.5 3-2.5 4 3.5"/></svg>`,
    subir:    `<svg viewBox="0 0 24 24" ${trazo}><path d="M12 16V4"/><path d="m7 9 5-5 5 5"/><path d="M4 16v2.5A2.5 2.5 0 0 0 6.5 21h11a2.5 2.5 0 0 0 2.5-2.5V16"/></svg>`,
    archivar: `<svg viewBox="0 0 24 24" ${trazo}><rect x="3" y="4" width="18" height="4" rx="1.2"/><path d="M5 8v10.5A1.5 1.5 0 0 0 6.5 20h11a1.5 1.5 0 0 0 1.5-1.5V8"/><path d="M10 12h4"/></svg>`,
    volver:   `<svg viewBox="0 0 24 24" ${trazo}><path d="M19 12H5"/><path d="m11 6-6 6 6 6"/></svg>`,
    revertir: `<svg viewBox="0 0 24 24" ${trazo}><path d="M3 9h11a5 5 0 1 1 0 10H8"/><path d="m7 5-4 4 4 4"/></svg>`,
    equis:    `<svg viewBox="0 0 24 24" ${trazo}><path d="M18 6 6 18M6 6l12 12"/></svg>`,
    visto:    `<svg viewBox="0 0 24 24" ${trazo}><path d="m4.5 12.5 5 5 10-11"/></svg>`,
    alerta:   `<svg viewBox="0 0 24 24" ${trazo}><path d="M12 3.5 1.8 20.5h20.4L12 3.5Z"/><path d="M12 10v4.5"/><path d="M12 17.8v.2"/></svg>`,
    info:     `<svg viewBox="0 0 24 24" ${trazo}><circle cx="12" cy="12" r="9"/><path d="M12 11v5"/><path d="M12 8v.2"/></svg>`,
    menu:     `<svg viewBox="0 0 24 24" ${trazo}><path d="M4 7h16M4 12h16M4 17h16"/></svg>`,
    salir:    `<svg viewBox="0 0 24 24" ${trazo}><path d="M15 17v2a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h7a2 2 0 0 1 2 2v2"/><path d="M20 12H9"/><path d="m17 8 4 4-4 4"/></svg>`,
    guardar:  `<svg viewBox="0 0 24 24" ${trazo}><path d="M5 3h11l3 3v15H5Z"/><path d="M8 3v6h8V3"/><rect x="8" y="13" width="8" height="8"/></svg>`,
    arriba:   `<svg viewBox="0 0 24 24" ${trazo}><path d="m7 14 5-5 5 5"/></svg>`,
    abajo:    `<svg viewBox="0 0 24 24" ${trazo}><path d="m7 10 5 5 5-5"/></svg>`,
  };

  /* ───────────────────────────── Utilidades ───────────────────────────── */

  const esc = (s) =>
    String(s ?? "").replace(/[&<>"']/g, (c) =>
      ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c])
    );

  const pesos = (n) =>
    n == null || n === "" ? "Sin precio" : "$" + Number(n).toLocaleString("es-CO");

  const fecha = (iso) => {
    if (!iso) return "";
    const d = new Date(iso);
    const m = Math.floor((Date.now() - d) / 60000);
    if (m < 1) return "hace un momento";
    if (m < 60) return `hace ${m} min`;
    if (m < 1440) return `hace ${Math.floor(m / 60)} h`;
    if (m < 10080) return `hace ${Math.floor(m / 1440)} días`;
    return d.toLocaleDateString("es-CO", { day: "numeric", month: "short", year: "numeric" });
  };

  const ESTADOS = {
    borrador:    "Borrador",
    disponible:  "Disponible",
    reservado:   "Reservado",
    negociacion: "En negociación",
    vendido:     "Vendido",
    arrendado:   "Arrendado",
    archivado:   "Archivado",
  };

  const TIPOS_BASE = ["Casa", "Apartamento", "Apartaestudio", "Dúplex", "Finca", "Lote", "Local", "Oficina", "Bodega"];
  const SIN_HABITACIONES = ["Lote", "Local", "Oficina", "Bodega"];

  /* ---------- Avisos ---------- */

  function avisar(texto, clase = "ok") {
    const zona = $("#avisos");
    const el = document.createElement("div");
    el.className = `aviso ${clase}`;
    el.setAttribute("role", clase === "mal" ? "alert" : "status");
    el.innerHTML = `${clase === "mal" ? I.alerta : I.visto}<div>${esc(texto)}</div>`;
    zona.appendChild(el);
    setTimeout(() => {
      el.style.transition = "opacity .3s, transform .3s";
      el.style.opacity = "0";
      el.style.transform = "translateY(8px)";
      setTimeout(() => el.remove(), 320);
    }, clase === "mal" ? 7000 : 3800);
  }

  /* ---------- Confirmación ---------- */

  function confirmar({ titulo, texto, boton = "Confirmar", peligro = false, extra = null }) {
    return new Promise((resolve) => {
      const velo = document.createElement("div");
      velo.className = "velo";
      velo.innerHTML = `
        <div class="dialogo" role="dialog" aria-modal="true" aria-labelledby="dlg-t">
          <h3 id="dlg-t">${esc(titulo)}</h3>
          <p>${texto}</p>
          ${extra || ""}
          <div class="botones">
            <button class="btn btn-borde" data-no>Cancelar</button>
            <button class="btn ${peligro ? "btn-peligro" : "btn-principal"}" data-si>${esc(boton)}</button>
          </div>
        </div>`;
      document.body.appendChild(velo);
      document.body.style.overflow = "hidden";

      const cerrar = (v) => {
        document.body.style.overflow = "";
        velo.remove();
        document.removeEventListener("keydown", tecla);
        resolve(v);
      };
      const tecla = (e) => { if (e.key === "Escape") cerrar(false); };

      $("[data-si]", velo).addEventListener("click", () => cerrar(true));
      $("[data-no]", velo).addEventListener("click", () => cerrar(false));
      velo.addEventListener("click", (e) => { if (e.target === velo) cerrar(false); });
      document.addEventListener("keydown", tecla);
      $("[data-si]", velo).focus();
    });
  }

  const cargando = (t = "Cargando…") => `<div class="cargando"><div class="rueda"></div><span>${esc(t)}</span></div>`;

  const vacio = (icono, titulo, texto, boton = "") =>
    `<div class="vacio">${icono}<b>${esc(titulo)}</b><p>${esc(texto)}</p>${boton ? `<div style="margin-top:18px">${boton}</div>` : ""}</div>`;

  /* ---------- Errores de la base de datos, en cristiano ---------- */

  function explicar(e) {
    const m = (e && (e.message || e.error_description || e)) + "";
    if (/Failed to fetch|NetworkError|network/i.test(m))
      return "No hay conexión con el servidor. Revisa tu internet; lo que escribiste no se ha perdido.";
    if (/duplicate key|already exists/i.test(m))
      return "Ya existe un inmueble con esa referencia. Cambia la referencia e inténtalo de nuevo.";
    if (/row-level security|violates row-level/i.test(m))
      return "Tu sesión no tiene permiso para hacer eso. Vuelve a entrar.";
    if (/JWT expired|token is expired/i.test(m))
      return "La sesión caducó. Vuelve a entrar con tu correo.";
    if (/Payload too large|exceeded the maximum/i.test(m))
      return "El archivo pesa demasiado. El máximo son 10 MB por foto.";
    return m.slice(0, 200);
  }

  /* ═══════════════════════════════════════════════════════════════════════
     ACCESO
     ═══════════════════════════════════════════════════════════════════════ */

  async function pantallaAcceso(mensaje = "") {
    document.body.innerHTML = `
      <main class="acceso">
        <div class="acceso-caja">
          <img src="../assets/img/logo.svg" alt="REAL Bienes Raíces" width="150" height="56" />
          <h1>Panel de administración</h1>
          <p class="sub">Escribe tu correo y te mandamos un enlace para entrar. No hay contraseña que recordar.</p>
          ${mensaje}
          <form id="f-acceso" novalidate>
            <div class="campo">
              <label for="correo">Correo autorizado</label>
              <input class="control" type="email" id="correo" name="correo"
                     autocomplete="email" required placeholder="nombre@correo.com" />
              <div class="error-campo oculto" id="err-correo"></div>
            </div>
            <button class="btn btn-principal btn-ancho" type="submit" id="b-entrar">
              Enviarme el enlace de acceso
            </button>
          </form>
          <p class="sub" style="margin-top:18px;font-size:13px">
            Solo el correo autorizado puede entrar. Si te equivocas de correo, no llega nada.
          </p>
        </div>
      </main>
      <div class="avisos" id="avisos"></div>`;

    $("#f-acceso").addEventListener("submit", async (e) => {
      e.preventDefault();
      const boton = $("#b-entrar");
      const correo = $("#correo").value.trim();
      const err = $("#err-correo");

      err.classList.add("oculto");
      if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(correo)) {
        err.textContent = "Escribe un correo válido.";
        err.classList.remove("oculto");
        $("#correo").setAttribute("aria-invalid", "true");
        return;
      }

      boton.disabled = true;
      boton.textContent = "Enviando…";
      const { error } = await DB.entrar(correo);
      boton.disabled = false;
      boton.textContent = "Enviarme el enlace de acceso";

      if (error && !/Signups not allowed|User not found/i.test(error.message)) {
        avisar(explicar(error), "mal");
        return;
      }
      // Da la misma respuesta siempre: así nadie puede averiguar qué
      // correos existen probando direcciones.
      $("#f-acceso").outerHTML = `
        <div class="nota info" style="margin-top:22px;text-align:left">
          ${I.info}
          <div>
            <b>Revisa tu correo.</b><br>
            Si <strong>${esc(correo)}</strong> está autorizado, acabas de recibir un enlace.
            Ábrelo desde este mismo dispositivo. Caduca en una hora.
          </div>
        </div>`;
    });
  }

  /* ═══════════════════════════════════════════════════════════════════════
     ARMAZÓN
     ═══════════════════════════════════════════════════════════════════════ */

  const SECCIONES = [
    { via: "#/",           id: "panel",      txt: "Resumen",     ico: I.panel },
    { via: "#/inmuebles",  id: "inmuebles",  txt: "Inmuebles",   ico: I.casa },
    { via: "#/nuevo",      id: "nuevo",      txt: "Agregar inmueble", ico: I.mas },
    { via: "#/destacados", id: "destacados", txt: "Destacados",  ico: I.estrella },
    { via: "#/papelera",   id: "papelera",   txt: "Papelera",    ico: I.papelera },
    { via: "#/actividad",  id: "actividad",  txt: "Actividad",   ico: I.reloj },
  ];

  function armazon(correo) {
    document.body.innerHTML = `
      <div class="app">
        <aside class="lateral" id="lateral">
          <div class="lateral-logo">
            <img src="../assets/img/logo.svg" alt="REAL Bienes Raíces" width="128" height="48" />
          </div>
          <nav class="menu" id="menu" aria-label="Secciones del panel">
            ${SECCIONES.map(
              (s) => `<a href="${s.via}" data-sec="${s.id}">${s.ico}<span>${s.txt}</span>
                        <span class="cuenta oculto" data-cuenta="${s.id}"></span></a>`
            ).join("")}
            <div class="menu-sep">La página</div>
            <a href="../index.html" target="_blank" rel="noopener">${I.ojo}<span>Ver la web pública</span></a>
          </nav>
          <div class="lateral-pie">
            <div class="correo">${esc(correo)}</div>
            <button class="btn btn-borde btn-chico btn-ancho" id="b-salir">${I.salir} Cerrar sesión</button>
          </div>
        </aside>

        <div class="principal">
          <header class="barra">
            <button class="abrir-menu" id="b-menu" aria-label="Abrir menú">${I.menu}</button>
            <h1 id="titulo">Resumen</h1>
            <div class="crece"></div>
            <div id="acciones-barra"></div>
          </header>
          <main class="contenido" id="vista"></main>
        </div>
      </div>
      <div class="avisos" id="avisos"></div>`;

    $("#b-salir").addEventListener("click", async () => {
      if (!(await confirmar({ titulo: "Cerrar sesión", texto: "Tendrás que pedir otro enlace para volver a entrar.", boton: "Cerrar sesión" }))) return;
      await DB.salir();
      location.reload();
    });

    const lateral = $("#lateral");
    $("#b-menu").addEventListener("click", () => {
      lateral.classList.add("abierto");
      const tapa = document.createElement("div");
      tapa.className = "tapa-menu";
      tapa.addEventListener("click", () => { lateral.classList.remove("abierto"); tapa.remove(); });
      document.body.appendChild(tapa);
    });
    $("#menu").addEventListener("click", (e) => {
      if (e.target.closest("a")) {
        lateral.classList.remove("abierto");
        $(".tapa-menu")?.remove();
      }
    });
  }

  function marcarSeccion(id, titulo, acciones = "") {
    $$("#menu a").forEach((a) => a.classList.toggle("activo", a.dataset.sec === id));
    $("#titulo").textContent = titulo;
    $("#acciones-barra").innerHTML = acciones;
    document.title = `${titulo} · Panel REAL Bienes Raíces`;
  }

  async function refrescarContadores() {
    try {
      const r = await DB.resumen();
      const poner = (id, n) => {
        const el = $(`[data-cuenta="${id}"]`);
        if (!el) return;
        el.textContent = n;
        el.classList.toggle("oculto", !n);
      };
      poner("inmuebles", r.total);
      poner("destacados", r.destacados);
      poner("papelera", r.enPapelera);
    } catch { /* un contador no vale romper la pantalla */ }
  }

  /* ═══════════════════════════════════════════════════════════════════════
     RESUMEN
     ═══════════════════════════════════════════════════════════════════════ */

  async function vistaPanel() {
    marcarSeccion("panel", "Resumen");
    const v = $("#vista");
    v.innerHTML = cargando();

    try {
      const [r, recientes, cambios] = await Promise.all([
        DB.resumen(), DB.ultimosInmuebles(5), DB.ultimosCambios(10),
      ]);

      const cifra = (n, t, destaca = false) =>
        `<div class="cifra${destaca ? " destaca" : ""}"><div class="n">${n}</div><div class="t">${esc(t)}</div></div>`;

      v.innerHTML = `
        <div class="cifras" style="margin-bottom:24px">
          ${cifra(r.enLaWeb, "Visibles en la web", true)}
          ${cifra(r.disponible, "Disponibles")}
          ${cifra(r.reservado + r.negociacion, "Reservados / en trato")}
          ${cifra(r.vendido, "Vendidos")}
          ${cifra(r.arrendado, "Arrendados")}
          ${cifra(r.borrador, "Borradores")}
          ${cifra(r.archivado, "Archivados")}
          ${cifra(r.enPapelera, "En la papelera")}
        </div>

        <h2 style="font-size:15px;margin-bottom:12px">Qué quieres hacer</h2>
        <div class="atajos" style="margin-bottom:26px">
          <a class="atajo" href="#/nuevo"><div class="ico">${I.mas}</div>
            <div><b>Agregar un inmueble</b><span>Publicar una propiedad nueva</span></div></a>
          <a class="atajo" href="#/inmuebles"><div class="ico">${I.casa}</div>
            <div><b>Administrar inmuebles</b><span>${r.total} en total</span></div></a>
          <a class="atajo" href="#/inmuebles?estado=borrador"><div class="ico">${I.lapiz}</div>
            <div><b>Borradores pendientes</b><span>${r.borrador} sin publicar</span></div></a>
          <a class="atajo" href="#/destacados"><div class="ico">${I.estrella}</div>
            <div><b>Destacados de la portada</b><span>${r.destacados} seleccionados</span></div></a>
        </div>

        <div class="rejilla-2" style="gap:18px;align-items:start">
          <section class="tarjeta">
            <div class="tarjeta-cab"><h2>Últimos agregados</h2></div>
            <div class="tarjeta-cuerpo" style="padding:8px 12px">
              ${
                recientes.length
                  ? recientes.map((p) => {
                      const f = (p.fotos || []).find((x) => x.es_portada) || (p.fotos || [])[0];
                      return `<a class="hito" href="#/editar/${p.id}" style="text-decoration:none;color:inherit;grid-template-columns:44px 1fr;align-items:center">
                        <div style="width:44px;height:34px;border-radius:7px;background:${f ? `url('${esc(DB.urlFoto(f.ruta))}') center/cover` : "var(--blush)"}"></div>
                        <div><div class="que">${esc(p.titulo.slice(0, 54))}</div>
                        <div class="quien">${esc(p.municipio || "")} · ${pesos(p.precio)} · <span class="insignia ${p.estado}">${ESTADOS[p.estado]}</span></div></div>
                      </a>`;
                    }).join("")
                  : `<p style="padding:18px;color:var(--ink-soft)">Todavía no hay inmuebles.</p>`
              }
            </div>
          </section>

          <section class="tarjeta">
            <div class="tarjeta-cab"><h2>Últimos cambios</h2>
              <div style="margin-left:auto"><a href="#/actividad" style="font-size:13px">Ver todo</a></div>
            </div>
            <div class="tarjeta-cuerpo" style="padding:8px 16px">
              ${
                cambios.length
                  ? `<div class="linea-tiempo">${cambios.map(hitoHTML).join("")}</div>`
                  : `<p style="padding:18px;color:var(--ink-soft)">Sin movimientos todavía.</p>`
              }
            </div>
          </section>
        </div>`;
    } catch (e) {
      v.innerHTML = `<div class="nota">${I.alerta}<div>${esc(explicar(e))}</div></div>`;
    }
  }

  const hitoHTML = (c) => `
    <div class="hito">
      <div class="punto">${I.reloj}</div>
      <div>
        <div class="que">${esc(c.accion[0].toUpperCase() + c.accion.slice(1))}
          ${c.inmueble_titulo ? ` · <strong>${esc(c.inmueble_titulo.slice(0, 44))}</strong>` : ""}</div>
        <div class="quien">${esc(c.correo || "sistema")} · ${fecha(c.creado_en)}
          ${c.detalle && c.detalle.precio_antes != null
            ? ` · ${pesos(c.detalle.precio_antes)} → ${pesos(c.detalle.precio_despues)}` : ""}</div>
      </div>
    </div>`;

  /* ═══════════════════════════════════════════════════════════════════════
     LISTA DE INMUEBLES
     ═══════════════════════════════════════════════════════════════════════ */

  let filtrosActuales = {};

  async function vistaInmuebles(params = {}, papelera = false) {
    marcarSeccion(
      papelera ? "papelera" : "inmuebles",
      papelera ? "Papelera" : "Inmuebles",
      papelera ? "" : `<a class="btn btn-principal" href="#/nuevo">${I.mas} Agregar inmueble</a>`
    );

    const v = $("#vista");
    filtrosActuales = { ...params, papelera };

    v.innerHTML = `
      ${papelera ? `<div class="nota" style="margin-bottom:18px">${I.info}<div>
        Lo que está aquí <strong>no se ve en la página</strong>. Puedes restaurarlo cuando quieras.
        Nada se borra de verdad hasta que lo elimines definitivamente.</div></div>` : ""}
      <div class="filtros" id="filtros">
        <div class="buscador">${I.lupa}
          <input class="control" type="search" id="f-busca" placeholder="Buscar por título, código o sector…"
                 value="${esc(params.busca || "")}" aria-label="Buscar" />
        </div>
        <select class="control" id="f-estado" aria-label="Estado">
          <option value="">Todos los estados</option>
          ${Object.entries(ESTADOS).map(([k, t]) => `<option value="${k}"${params.estado === k ? " selected" : ""}>${t}</option>`).join("")}
        </select>
        <select class="control" id="f-tipo" aria-label="Tipo"><option value="">Todos los tipos</option></select>
        <select class="control" id="f-operacion" aria-label="Operación">
          <option value="">Venta y arriendo</option>
          <option value="venta"${params.operacion === "venta" ? " selected" : ""}>Venta</option>
          <option value="arriendo"${params.operacion === "arriendo" ? " selected" : ""}>Arriendo</option>
          <option value="ambas">Ambas</option>
        </select>
        <select class="control" id="f-orden" aria-label="Ordenar por">
          <option value="actualizado">Editados recientemente</option>
          <option value="recientes">Más nuevos primero</option>
          <option value="antiguos">Más antiguos primero</option>
          <option value="precio_alto">Precio: mayor a menor</option>
          <option value="precio_bajo">Precio: menor a mayor</option>
          <option value="titulo">Título (A-Z)</option>
        </select>
      </div>
      <div id="resultado">${cargando()}</div>`;

    // Los tipos salen de lo que hay, no de una lista inventada.
    try {
      const { tipos } = await DB.valoresExistentes();
      $("#f-tipo").insertAdjacentHTML(
        "beforeend",
        tipos.map((t) => `<option value="${esc(t)}"${params.tipo === t ? " selected" : ""}>${esc(t)}</option>`).join("")
      );
    } catch { /* si falla, el desplegable queda con "todos" */ }

    let temporizador;
    $("#filtros").addEventListener("input", (e) => {
      clearTimeout(temporizador);
      const espera = e.target.type === "search" ? 320 : 0;
      temporizador = setTimeout(cargarLista, espera);
    });

    await cargarLista();
  }

  async function cargarLista() {
    const caja = $("#resultado");
    if (!caja) return;

    const f = {
      papelera:  filtrosActuales.papelera,
      busca:     $("#f-busca")?.value.trim(),
      estado:    $("#f-estado")?.value,
      tipo:      $("#f-tipo")?.value,
      operacion: $("#f-operacion")?.value,
      orden:     $("#f-orden")?.value,
    };

    caja.setAttribute("aria-busy", "true");
    try {
      const lista = await DB.listar(f);
      caja.setAttribute("aria-busy", "false");

      if (!lista.length) {
        caja.innerHTML = f.busca || f.estado || f.tipo || f.operacion
          ? vacio(I.lupa, "Ningún inmueble coincide", "Prueba quitando algún filtro o buscando otra cosa.")
          : filtrosActuales.papelera
            ? vacio(I.papelera, "La papelera está vacía", "Aquí aparecen los inmuebles que elimines.")
            : vacio(I.casa, "Todavía no hay inmuebles", "Empieza agregando el primero.",
                `<a class="btn btn-principal" href="#/nuevo">${I.mas} Agregar inmueble</a>`);
        return;
      }

      caja.innerHTML = `
        <p style="color:var(--ink-soft);font-size:13.5px;margin-bottom:12px">
          ${lista.length} ${lista.length === 1 ? "inmueble" : "inmuebles"}</p>
        <div class="lista">${lista.map(filaHTML).join("")}</div>`;
    } catch (e) {
      caja.setAttribute("aria-busy", "false");
      caja.innerHTML = `<div class="nota">${I.alerta}<div>${esc(explicar(e))}
        <button class="btn btn-borde btn-chico" style="margin-top:10px" onclick="location.reload()">Reintentar</button></div></div>`;
    }
  }

  function filaHTML(p) {
    const portada = (p.fotos || []).find((f) => f.es_portada) || (p.fotos || [])[0];
    const nFotos = (p.fotos || []).length;
    const enPapelera = !!p.eliminado_en;

    const meta = [
      p.tipo,
      [p.sector, p.municipio].filter(Boolean).join(", "),
      p.area ? `${p.area} m²` : null,
      p.alcobas ? `${p.alcobas} alcobas` : null,
      p.banos ? `${p.banos} baños` : null,
      `Cód. ${p.codigo || p.ref}`,
    ].filter(Boolean);

    const oculto = !enPapelera && !["disponible", "reservado", "negociacion", "vendido", "arrendado"].includes(p.estado);
    const retirado = !enPapelera && !p.visible_publico;

    return `
      <article class="fila" data-id="${p.id}">
        <div class="fila-foto" ${portada ? `style="background-image:url('${esc(DB.urlFoto(portada.ruta_mini || portada.ruta))}')"` : ""}>
          ${portada ? "" : `<div class="vacia">${I.foto}</div>`}
          ${nFotos > 1 ? `<span class="n">${nFotos}</span>` : ""}
        </div>
        <div class="fila-datos">
          <h3>${esc(p.titulo)}</h3>
          <div class="fila-meta">${meta.map((m) => `<span>${esc(m)}</span>`).join("")}</div>
          <div class="fila-precio">${pesos(p.precio)}${p.operacion === "arriendo" ? " <span style='font-weight:500;font-size:13px;color:var(--ink-soft)'>/ mes</span>" : ""}</div>
          <div style="margin-top:7px;display:flex;gap:6px;flex-wrap:wrap">
            <span class="insignia ${p.estado}">${ESTADOS[p.estado]}</span>
            ${p.destacado ? `<span class="insignia estrella">Destacado</span>` : ""}
            ${oculto ? `<span class="insignia invisible">No se ve en la web</span>` : ""}
            ${retirado ? `<span class="insignia invisible">Retirado de la web</span>` : ""}
          </div>
        </div>
        <div class="fila-acciones">
          ${
            enPapelera
              ? `<button class="btn btn-borde btn-chico" data-accion="restaurar">${I.revertir} Restaurar</button>
                 <button class="btn btn-peligro btn-chico" data-accion="borrar-ya">${I.papelera} Eliminar</button>`
              : `<a class="btn btn-borde btn-chico" href="../propiedad.html?id=${encodeURIComponent(p.ref)}" target="_blank" rel="noopener" title="Ver en la web">${I.ojo}</a>
                 <button class="btn btn-borde btn-chico" data-accion="destacar" title="${p.destacado ? "Quitar de destacados" : "Destacar en la portada"}"
                         style="${p.destacado ? "color:var(--magenta);border-color:var(--magenta)" : ""}">${I.estrella}</button>
                 <button class="btn btn-borde btn-chico" data-accion="archivar" title="Archivar">${I.archivar}</button>
                 <button class="btn btn-borde btn-chico" data-accion="papelera" title="Enviar a la papelera">${I.papelera}</button>
                 <a class="btn btn-teal btn-chico" href="#/editar/${p.id}">${I.lapiz} Editar</a>`
          }
        </div>
      </article>`;
  }

  /* Un solo escuchador para toda la lista. */
  document.addEventListener("click", async (e) => {
    const boton = e.target.closest("[data-accion]");
    if (!boton) return;
    const fila = boton.closest(".fila");
    if (!fila) return;

    const id = fila.dataset.id;
    const titulo = $("h3", fila).textContent;
    const accion = boton.dataset.accion;
    boton.disabled = true;

    try {
      if (accion === "papelera") {
        if (await confirmar({
          titulo: "Enviar a la papelera",
          texto: `<strong>${esc(titulo)}</strong> dejará de verse en la página. Podrás restaurarlo desde la papelera cuando quieras.`,
          boton: "Enviar a la papelera",
        })) {
          await DB.aPapelera(id);
          avisar("Enviado a la papelera");
          await cargarLista(); refrescarContadores();
        }
      } else if (accion === "restaurar") {
        await DB.restaurar(id);
        avisar("Inmueble restaurado");
        await cargarLista(); refrescarContadores();
      } else if (accion === "borrar-ya") {
        if (await confirmar({
          titulo: "Eliminar para siempre",
          texto: `Se borrarán <strong>${esc(titulo)}</strong> y todas sus fotografías.
                  <br><br>Esto <strong>no se puede deshacer</strong>.`,
          boton: "Sí, eliminar para siempre",
          peligro: true,
        })) {
          await DB.borrarParaSiempre(id);
          avisar("Eliminado definitivamente");
          await cargarLista(); refrescarContadores();
        }
      } else if (accion === "destacar") {
        const p = await DB.obtener(id);
        await DB.actualizar(id, { destacado: !p.destacado });
        avisar(p.destacado ? "Quitado de destacados" : "Ahora aparece en la portada");
        await cargarLista(); refrescarContadores();
      } else if (accion === "archivar") {
        if (await confirmar({
          titulo: "Archivar inmueble",
          texto: `<strong>${esc(titulo)}</strong> se retira de la página pero se conserva en el sistema. Puedes volver a publicarlo cambiándole el estado.`,
          boton: "Archivar",
        })) {
          await DB.actualizar(id, { estado: "archivado" });
          avisar("Inmueble archivado");
          await cargarLista(); refrescarContadores();
        }
      }
    } catch (err) {
      avisar(explicar(err), "mal");
    } finally {
      boton.disabled = false;
    }
  });

  /* ═══════════════════════════════════════════════════════════════════════
     EDITOR
     ═══════════════════════════════════════════════════════════════════════ */

  let inmuebleEnEdicion = null;
  let guardando = false;

  async function vistaEditor(id = null) {
    const nuevo = !id;
    marcarSeccion(nuevo ? "nuevo" : "inmuebles", nuevo ? "Agregar inmueble" : "Editar inmueble");
    const v = $("#vista");
    v.innerHTML = cargando();

    let p;
    try {
      if (nuevo) {
        p = {
          ref: await DB.siguienteRef(),
          titulo: "", tipo: "Casa", operacion: "venta", estado: "borrador",
          moneda: "COP", pais: "Colombia", departamento: "Antioquia",
          municipio: "La Ceja", visible_publico: true, destacado: false,
          internas: [], externas: [], etiquetas: [], fotos: [],
        };
      } else {
        p = await DB.obtener(id);
        if (!p) {
          v.innerHTML = vacio(I.alerta, "Ese inmueble ya no existe", "Puede que lo hayas eliminado definitivamente.",
            `<a class="btn btn-borde" href="#/inmuebles">${I.volver} Volver a la lista</a>`);
          return;
        }
      }
    } catch (e) {
      v.innerHTML = `<div class="nota">${I.alerta}<div>${esc(explicar(e))}</div></div>`;
      return;
    }

    inmuebleEnEdicion = p;
    pintarEditor(p, nuevo);
  }

  function pintarEditor(p, nuevo) {
    const v = $("#vista");
    const campo = (nombre, etiqueta, attrs = "", pista = "", valor = undefined) => {
      const val = valor !== undefined ? valor : p[nombre] ?? "";
      return `<div class="campo" data-campo="${nombre}">
        <label for="c-${nombre}">${etiqueta}</label>
        ${pista ? `<p class="pista">${pista}</p>` : ""}
        <input class="control" id="c-${nombre}" name="${nombre}" value="${esc(val)}" ${attrs} />
        <div class="error-campo oculto"></div>
      </div>`;
    };

    /* Un paso = una pregunta con su número. La idea es que se lea como una
       conversación y no como un formulario: quien llega por primera vez sabe
       por dónde empezar y cuánto le falta. */
    const paso = (n, pregunta, subtitulo = "") => `
      <div class="tarjeta-cab">
        <span class="paso-n">${n}</span>
        <div>
          <h2>${pregunta}</h2>
          ${subtitulo ? `<p class="paso-sub">${subtitulo}</p>` : ""}
        </div>
      </div>`;

    v.innerHTML = `
      <a class="btn btn-borde btn-chico" href="#/inmuebles" style="margin-bottom:18px">${I.volver} Volver a la lista</a>

      <form id="f-inmueble" novalidate>
        <div class="rejilla-2" style="gap:18px;align-items:start">
          <div>
            <!-- ─── 1. Qué es ─── -->
            <section class="tarjeta" style="margin-bottom:18px">
              ${paso(1, "¿Qué vas a publicar?", "Con esto solo ya se puede guardar.")}
              <div class="tarjeta-cuerpo">
                ${campo("titulo", `¿Cómo quieres que se llame? <span class="oblig">hace falta</span>`,
                  'required maxlength="160" placeholder="Ej.: Casa campestre en La Ceja, sector El Tambo"',
                  "Es lo primero que ve la gente y lo que sale en Google.")}

                <div class="rejilla">
                  <div class="campo">
                    <label for="c-tipo">¿Qué tipo de inmueble es?</label>
                    <select class="control" id="c-tipo" name="tipo">
                      ${[...new Set([...TIPOS_BASE, p.tipo].filter(Boolean))]
                        .map((t) => `<option value="${esc(t)}"${p.tipo === t ? " selected" : ""}>${esc(t)}</option>`).join("")}
                    </select>
                  </div>
                  <div class="campo">
                    <label for="c-operacion">¿Se vende o se arrienda?</label>
                    <select class="control" id="c-operacion" name="operacion">
                      <option value="venta"${p.operacion === "venta" ? " selected" : ""}>Se vende</option>
                      <option value="arriendo"${p.operacion === "arriendo" ? " selected" : ""}>Se arrienda</option>
                      <option value="ambas"${p.operacion === "ambas" ? " selected" : ""}>Las dos cosas</option>
                    </select>
                  </div>
                </div>

                <div class="campo" data-campo="precio">
                  <label for="c-precio">¿Cuánto cuesta? <span id="et-precio"></span></label>
                  <p class="pista">Escribe solo los números. Los puntos se ponen solos.</p>
                  <input class="control" id="c-precio" name="precio" inputmode="numeric"
                         value="${p.precio != null ? Number(p.precio).toLocaleString("es-CO") : ""}" />
                  <div class="error-campo oculto"></div>
                </div>
              </div>
            </section>

            <!-- ─── 2. Dónde queda ─── -->
            <section class="tarjeta" style="margin-bottom:18px">
              ${paso(2, "¿Dónde queda?")}
              <div class="tarjeta-cuerpo">
                <div class="rejilla">
                  ${campo("municipio", "¿En qué municipio?", 'list="l-municipios" placeholder="La Ceja"')}
                  ${campo("sector", "¿En qué barrio o sector?", 'placeholder="El Tambo"')}
                </div>
                <datalist id="l-municipios"></datalist>
                ${campo("direccion", "¿Cuál es la dirección?", 'placeholder="CRA 17 # 23-28"',
                  "Puedes dejarla en blanco. Solo sale en la web si marcas la casilla de abajo.")}
                <label class="marca">
                  <input type="checkbox" name="mostrar_direccion" ${p.mostrar_direccion ? "checked" : ""} />
                  <span><b>Mostrar la dirección en la página</b>
                  <span>Sin marcar, la dirección queda solo para ustedes.</span></span>
                </label>
                <details class="mas">
                  <summary>Departamento y país</summary>
                  <div class="rejilla" style="margin-top:14px">
                    ${campo("departamento", "Departamento")}
                    ${campo("pais", "País")}
                  </div>
                </details>
              </div>
            </section>

            <!-- ─── 3. Cómo es ─── -->
            <section class="tarjeta" style="margin-bottom:18px">
              ${paso(3, "¿Cómo es por dentro?", "Deja en blanco lo que no aplique. No hace falta llenarlo todo.")}
              <div class="tarjeta-cuerpo">
                <div class="rejilla">
                  ${campo("area", "¿Cuántos m² construidos?", 'inputmode="decimal"')}
                  ${campo("area_lote", "¿Cuántos m² de lote?", 'inputmode="decimal"')}
                </div>
                <div class="rejilla" id="campos-vivienda">
                  ${campo("alcobas", "¿Cuántas alcobas?", 'inputmode="numeric"')}
                  ${campo("banos", "¿Cuántos baños?", 'inputmode="numeric"')}
                  ${campo("garajes", "¿Cuántos parqueaderos?", 'inputmode="numeric"')}
                </div>

                <div class="campo">
                  <label>¿Qué tiene por dentro?</label>
                  <p class="pista">Escribe una cosa y pulsa Enter. Ej.: cocina integral, clósets, calentador.</p>
                  <div class="fichas" data-lista="internas"></div>
                  <input class="control" data-agregar="internas" placeholder="Escribe y pulsa Enter…" />
                </div>
                <div class="campo">
                  <label>¿Y por fuera?</label>
                  <p class="pista">Ej.: zonas verdes, portería, parqueadero de visitantes.</p>
                  <div class="fichas" data-lista="externas"></div>
                  <input class="control" data-agregar="externas" placeholder="Escribe y pulsa Enter…" />
                </div>

                <details class="mas">
                  <summary>Estrato, año, administración y piso</summary>
                  <div style="margin-top:14px">
                    <div class="rejilla">
                      ${campo("estrato", "¿Qué estrato?", 'inputmode="numeric"')}
                      ${campo("anio", "¿De qué año es?", 'inputmode="numeric" placeholder="2023"')}
                      ${campo("administracion", "¿Cuánto es la administración al mes?", 'inputmode="numeric"')}
                    </div>
                    <div class="rejilla" id="campos-edificio">
                      ${campo("piso", "¿En qué piso está?", 'inputmode="numeric"')}
                      <div class="campo" style="align-self:end;padding-bottom:14px">
                        <label class="marca">
                          <input type="checkbox" name="ascensor" ${p.ascensor ? "checked" : ""} />
                          <span><b>Tiene ascensor</b></span>
                        </label>
                      </div>
                    </div>
                  </div>
                </details>
              </div>
            </section>

            <!-- ─── 4. Descripción ─── -->
            <section class="tarjeta" style="margin-bottom:18px">
              ${paso(4, "¿Cómo se lo contarías a un cliente?")}
              <div class="tarjeta-cuerpo">
                <div class="campo">
                  <label for="c-descripcion" class="oculto-visual">Descripción</label>
                  <p class="pista">Lo que haría que alguien se enamore del inmueble. Escribe todo lo que quieras.</p>
                  <textarea class="control" id="c-descripcion" name="descripcion"
                            placeholder="La distribución, los acabados, cómo es el entorno, qué tiene cerca…">${esc(p.descripcion || "")}</textarea>
                </div>
              </div>
            </section>
          </div>

          <!-- ─── Columna derecha ─── -->
          <div>
            <section class="tarjeta" style="margin-bottom:18px;position:sticky;top:84px">
              <div class="tarjeta-cab"><h2>¿Lo publicamos?</h2></div>
              <div class="tarjeta-cuerpo">
                <div class="campo">
                  <label for="c-estado">¿Cómo está el inmueble?</label>
                  <select class="control" id="c-estado" name="estado">
                    ${Object.entries(ESTADOS).map(([k, t]) => `<option value="${k}"${p.estado === k ? " selected" : ""}>${t}</option>`).join("")}
                  </select>
                  <p class="pista" id="pista-estado" style="margin:7px 0 0"></p>
                </div>

                <label class="marca">
                  <input type="checkbox" name="visible_publico" ${p.visible_publico ? "checked" : ""} />
                  <span><b>Mostrar en la página</b>
                  <span>Desmárcalo para retirarlo de la web conservándolo aquí.</span></span>
                </label>

                <label class="marca">
                  <input type="checkbox" name="destacado" ${p.destacado ? "checked" : ""} />
                  <span><b>Destacar en la portada</b>
                  <span>Aparece en «Propiedades destacadas».</span></span>
                </label>

                <div style="display:flex;gap:9px;flex-wrap:wrap;margin-top:18px">
                  <button class="btn btn-principal" type="submit" id="b-guardar">${I.guardar} Guardar cambios</button>
                  ${p.estado === "borrador" ? `<button class="btn btn-teal" type="button" id="b-publicar">Publicar ahora</button>` : ""}
                </div>
                <p class="pista" style="margin-top:10px" id="estado-guardado">
                  ${nuevo ? "Todavía sin guardar." : "Última edición " + fecha(p.actualizado_en) + (p.actualizado_por ? " por " + esc(p.actualizado_por) : "")}
                </p>

                <details class="mas">
                  <summary>Códigos y enlaces</summary>
                  <div style="margin-top:14px">
                    ${campo("codigo", "Código interno", 'maxlength="40" placeholder="Ej.: 8754510"', "El que usan ustedes para identificarlo. Opcional.")}
                    ${campo("ref", `Referencia web <span class="oblig">hace falta</span>`, 'required maxlength="40" pattern="[a-zA-Z0-9_-]+"',
                      "Va en la dirección de la ficha. El panel ya propuso una libre. Si ya está publicada, mejor no cambiarla.")}
                    ${campo("enlace_externo", "Enlace externo", 'placeholder="https://…"', "Si el inmueble también está en otro portal.")}
                  </div>
                </details>
              </div>
            </section>

            <!-- ─── Fotos ─── -->
            <section class="tarjeta" id="caja-fotos">
              <div class="tarjeta-cab"><h2>Fotografías</h2>
                <span class="crece" style="flex:1"></span>
                <span style="font-size:13px;color:var(--ink-soft)" id="n-fotos"></span>
              </div>
              <div class="tarjeta-cuerpo">
                ${nuevo
                  ? `<div class="nota info">${I.info}<div>Guarda primero el inmueble y después podrás subirle las fotos.</div></div>`
                  : `<div class="zona-soltar" id="soltar" tabindex="0" role="button"
                          aria-label="Subir fotografías">
                       ${I.subir}
                       <b>Arrastra las fotos aquí</b>
                       <span>o haz clic para elegirlas · JPG, PNG o WebP · hasta 10 MB</span>
                     </div>
                     <input type="file" id="archivos" accept="image/jpeg,image/png,image/webp,image/avif" multiple hidden />
                     <div class="galeria" id="galeria"></div>`}
              </div>
            </section>
          </div>
        </div>
      </form>`;

    /* ---------- Comportamiento ---------- */

    const form = $("#f-inmueble");

    // Municipios ya usados, para escribir menos
    DB.valoresExistentes().then(({ municipios }) => {
      const dl = $("#l-municipios");
      if (dl) dl.innerHTML = municipios.map((m) => `<option value="${esc(m)}">`).join("");
    }).catch(() => {});

    // Precio con puntos mientras se escribe
    const iPrecio = $("#c-precio");
    iPrecio.addEventListener("input", () => {
      const limpio = iPrecio.value.replace(/\D/g, "");
      iPrecio.value = limpio ? Number(limpio).toLocaleString("es-CO") : "";
    });

    // La etiqueta del precio cambia según la operación
    const refrescarEtiquetaPrecio = () => {
      const op = $("#c-operacion").value;
      $("#et-precio").textContent = op === "arriendo" ? "(canon mensual)" : op === "ambas" ? "(venta)" : "";
    };
    $("#c-operacion").addEventListener("change", refrescarEtiquetaPrecio);
    refrescarEtiquetaPrecio();

    // Campos que no aplican según el tipo
    const refrescarCamposTipo = () => {
      const t = $("#c-tipo").value;
      const sinHab = SIN_HABITACIONES.includes(t);
      $("#campos-vivienda").classList.toggle("oculto", t === "Lote");
      $("#campos-edificio").classList.toggle("oculto", !["Apartamento", "Apartaestudio", "Dúplex", "Oficina"].includes(t));
      $('[data-campo="area_lote"]').classList.toggle("oculto", ["Apartamento", "Apartaestudio", "Oficina"].includes(t));
      if (sinHab && t === "Lote") {
        ["alcobas", "banos"].forEach((n) => { const el = form.elements[n]; if (el) el.value = ""; });
      }
    };
    $("#c-tipo").addEventListener("change", refrescarCamposTipo);
    refrescarCamposTipo();

    // Explicación del estado elegido
    const PISTAS = {
      borrador:    "No se ve en la página. Úsalo mientras lo preparas.",
      disponible:  "Se ve en la página y aparece como disponible.",
      reservado:   "Se ve en la página marcado como reservado.",
      negociacion: "Se ve en la página marcado como en negociación.",
      vendido:     "Se ve como vendido. Desmarca «Mostrar en la página» si prefieres retirarlo.",
      arrendado:   "Se ve como arrendado. Desmarca «Mostrar en la página» si prefieres retirarlo.",
      archivado:   "No se ve en la página. Queda guardado como historial.",
    };
    const refrescarPistaEstado = () => { $("#pista-estado").textContent = PISTAS[$("#c-estado").value] || ""; };
    $("#c-estado").addEventListener("change", refrescarPistaEstado);
    refrescarPistaEstado();

    // Listas de características
    ["internas", "externas"].forEach((nombre) => montarLista(nombre, p[nombre] || []));

    // Guardar
    form.addEventListener("submit", (e) => { e.preventDefault(); guardar(nuevo, false); });
    $("#b-publicar")?.addEventListener("click", () => guardar(nuevo, true));

    // Aviso al salir con cambios sin guardar
    let tocado = false;
    form.addEventListener("input", () => { tocado = true; });
    window.onbeforeunload = () => (tocado && !guardando ? "" : undefined);

    if (!nuevo) montarFotos(p);
  }

  /* ---------- Listas de características ---------- */

  const listas = {};

  function montarLista(nombre, valores) {
    listas[nombre] = [...valores];
    const cajaFichas = $(`[data-lista="${nombre}"]`);
    const entrada = $(`[data-agregar="${nombre}"]`);

    const pintar = () => {
      cajaFichas.innerHTML = listas[nombre].length
        ? listas[nombre].map((t, i) =>
            `<span class="ficha">${esc(t)}<button type="button" data-quitar="${i}" aria-label="Quitar ${esc(t)}">${I.equis}</button></span>`
          ).join("")
        : `<span style="font-size:13px;color:var(--ink-faint)">Ninguna todavía</span>`;
    };

    cajaFichas.addEventListener("click", (e) => {
      const b = e.target.closest("[data-quitar]");
      if (!b) return;
      listas[nombre].splice(Number(b.dataset.quitar), 1);
      pintar();
    });

    entrada.addEventListener("keydown", (e) => {
      if (e.key !== "Enter" && e.key !== ",") return;
      e.preventDefault();
      const t = entrada.value.trim().replace(/,$/, "");
      if (!t) return;
      if (listas[nombre].some((x) => x.toLowerCase() === t.toLowerCase())) {
        avisar("Esa característica ya está en la lista", "mal");
      } else {
        listas[nombre].push(t);
        pintar();
      }
      entrada.value = "";
    });

    pintar();
  }

  /* ---------- Guardado ---------- */

  function leerFormulario() {
    const form = $("#f-inmueble");
    const d = Object.fromEntries(new FormData(form).entries());

    const entero = (v) => (v === "" || v == null ? null : parseInt(String(v).replace(/\D/g, ""), 10) || null);
    const decimal = (v) => (v === "" || v == null ? null : parseFloat(String(v).replace(",", ".")) || null);

    return {
      ref: (d.ref || "").trim(),
      codigo: (d.codigo || "").trim() || null,
      titulo: (d.titulo || "").trim(),
      descripcion: (d.descripcion || "").trim() || null,
      tipo: d.tipo,
      operacion: d.operacion,
      estado: d.estado,
      precio: entero(d.precio),
      municipio: (d.municipio || "").trim() || null,
      sector: (d.sector || "").trim() || null,
      departamento: (d.departamento || "").trim() || null,
      pais: (d.pais || "").trim() || null,
      direccion: (d.direccion || "").trim() || null,
      mostrar_direccion: !!form.elements.mostrar_direccion.checked,
      area: decimal(d.area),
      area_lote: decimal(d.area_lote),
      alcobas: entero(d.alcobas),
      banos: entero(d.banos),
      garajes: entero(d.garajes),
      estrato: entero(d.estrato),
      anio: entero(d.anio),
      administracion: entero(d.administracion),
      piso: entero(d.piso),
      ascensor: !!form.elements.ascensor.checked,
      internas: listas.internas || [],
      externas: listas.externas || [],
      enlace_externo: (d.enlace_externo || "").trim() || null,
      destacado: !!form.elements.destacado.checked,
      visible_publico: !!form.elements.visible_publico.checked,
    };
  }

  function marcarError(nombre, mensaje) {
    const caja = $(`[data-campo="${nombre}"]`);
    if (!caja) return;
    const err = $(".error-campo", caja);
    const inp = $(".control", caja);
    if (mensaje) {
      err.textContent = mensaje;
      err.classList.remove("oculto");
      inp.setAttribute("aria-invalid", "true");
      /* El campo puede estar dentro de un desplegable cerrado («Códigos y
         enlaces»). Un error ahí dentro no se vería, así que lo abrimos. */
      for (let d = caja.closest("details"); d; d = d.parentElement && d.parentElement.closest("details")) d.open = true;
    } else {
      err.classList.add("oculto");
      inp.removeAttribute("aria-invalid");
    }
  }

  function validar(d) {
    ["titulo", "ref", "precio"].forEach((n) => marcarError(n, null));
    const fallos = [];

    if (!d.titulo) { marcarError("titulo", "El título es obligatorio."); fallos.push("titulo"); }
    else if (d.titulo.length < 8) { marcarError("titulo", "Demasiado corto: al menos 8 caracteres."); fallos.push("titulo"); }

    if (!d.ref) { marcarError("ref", "La referencia es obligatoria."); fallos.push("ref"); }
    else if (!/^[a-zA-Z0-9_-]+$/.test(d.ref)) {
      marcarError("ref", "Solo letras, números, guion y guion bajo. Sin espacios ni tildes.");
      fallos.push("ref");
    }

    // El precio solo es obligatorio para publicar; un borrador puede no tenerlo.
    if (d.estado !== "borrador" && (d.precio == null || d.precio <= 0)) {
      marcarError("precio", "Para publicarlo hace falta un precio. O déjalo en Borrador por ahora.");
      fallos.push("precio");
    }
    return fallos;
  }

  async function guardar(nuevo, publicar) {
    if (guardando) return; // dos clics seguidos no crean dos inmuebles
    const boton = $("#b-guardar");
    const otro = $("#b-publicar");

    const datos = leerFormulario();
    if (publicar) datos.estado = "disponible";

    const fallos = validar(datos);
    if (fallos.length) {
      avisar("Revisa los campos marcados en rojo", "mal");
      /* Lo llevamos a la vista: puede haber quedado lejos o recién desplegado. */
      const primero = $(`[data-campo="${fallos[0]}"] .control`);
      primero?.scrollIntoView({ behavior: "smooth", block: "center" });
      primero?.focus({ preventScroll: true });
      return;
    }

    guardando = true;
    boton.disabled = true;
    if (otro) otro.disabled = true;
    const textoOriginal = boton.innerHTML;
    boton.innerHTML = `<span class="rueda" style="width:15px;height:15px;border-width:2px"></span> Guardando…`;

    try {
      if (!(await DB.refLibre(datos.ref, inmuebleEnEdicion.id || null))) {
        marcarError("ref", "Ya hay otro inmueble con esa referencia.");
        throw new Error("Referencia repetida.");
      }

      if (nuevo) {
        const creado = await DB.crear(datos);
        guardando = false;
        window.onbeforeunload = null;
        avisar(publicar ? "Inmueble creado y publicado" : "Inmueble creado");
        refrescarContadores();
        location.hash = `#/editar/${creado.id}`;
        return;
      }

      await DB.actualizar(inmuebleEnEdicion.id, datos);
      Object.assign(inmuebleEnEdicion, datos);
      $("#estado-guardado").textContent = "Guardado " + fecha(new Date().toISOString());
      window.onbeforeunload = null;
      avisar(publicar ? "Inmueble publicado" : "Cambios guardados");
      refrescarContadores();
      if (publicar) { pintarEditor(inmuebleEnEdicion, false); return; }
    } catch (e) {
      avisar(explicar(e), "mal");
    } finally {
      guardando = false;
      if (boton.isConnected) { boton.disabled = false; boton.innerHTML = textoOriginal; }
      if (otro && otro.isConnected) otro.disabled = false;
    }
  }

  /* ═══════════════════════════════════════════════════════════════════════
     FOTOGRAFÍAS
     ═══════════════════════════════════════════════════════════════════════ */

  function montarFotos(p) {
    const zona = $("#soltar");
    const entrada = $("#archivos");
    if (!zona) return;

    zona.addEventListener("click", () => entrada.click());
    zona.addEventListener("keydown", (e) => {
      if (e.key === "Enter" || e.key === " ") { e.preventDefault(); entrada.click(); }
    });
    entrada.addEventListener("change", () => { procesarArchivos([...entrada.files]); entrada.value = ""; });

    ["dragenter", "dragover"].forEach((ev) =>
      zona.addEventListener(ev, (e) => { e.preventDefault(); zona.classList.add("encima"); })
    );
    ["dragleave", "drop"].forEach((ev) =>
      zona.addEventListener(ev, (e) => { e.preventDefault(); zona.classList.remove("encima"); })
    );
    zona.addEventListener("drop", (e) => procesarArchivos([...(e.dataTransfer?.files || [])]));

    pintarGaleria();
  }

  function pintarGaleria() {
    const g = $("#galeria");
    if (!g) return;
    const fotos = inmuebleEnEdicion.fotos || [];
    $("#n-fotos").textContent = fotos.length
      ? `${fotos.length} ${fotos.length === 1 ? "foto" : "fotos"}` : "";

    if (!fotos.length) {
      g.innerHTML = `<p style="grid-column:1/-1;color:var(--ink-soft);font-size:13.5px;text-align:center;padding:14px">
        Sin fotografías todavía. La primera que subas será la portada.</p>`;
      return;
    }

    g.innerHTML = fotos.map((f, i) => `
      <figure class="foto${f.es_portada ? " es-portada" : ""}" data-foto="${f.id}" draggable="true">
        <img src="${esc(DB.urlFoto(f.ruta_mini || f.ruta))}" alt="${esc(f.alt || "Fotografía " + (i + 1))}" loading="lazy" />
        ${f.es_portada ? `<figcaption class="sello-portada">Portada</figcaption>` : ""}
        <div class="foto-barra">
          ${i > 0 ? `<button type="button" data-foto-accion="subir" title="Mover antes">${I.arriba}</button>` : ""}
          ${i < fotos.length - 1 ? `<button type="button" data-foto-accion="bajar" title="Mover después">${I.abajo}</button>` : ""}
          ${!f.es_portada ? `<button type="button" data-foto-accion="portada" title="Usar como portada">${I.estrella}</button>` : ""}
          <button type="button" data-foto-accion="ver" title="Ver grande">${I.ojo}</button>
          <button type="button" class="mal" data-foto-accion="borrar" title="Eliminar">${I.papelera}</button>
        </div>
      </figure>`).join("");

    montarArrastre(g);
  }

  /* Reordenar arrastrando (y con los botones, para quien use el teléfono). */
  function montarArrastre(g) {
    let origen = null;

    g.addEventListener("dragstart", (e) => {
      const f = e.target.closest(".foto");
      if (!f) return;
      origen = f;
      f.classList.add("arrastrando");
      e.dataTransfer.effectAllowed = "move";
    });
    g.addEventListener("dragend", () => {
      origen?.classList.remove("arrastrando");
      $$(".foto.destino", g).forEach((x) => x.classList.remove("destino"));
      origen = null;
    });
    g.addEventListener("dragover", (e) => {
      e.preventDefault();
      const sobre = e.target.closest(".foto");
      $$(".foto.destino", g).forEach((x) => x.classList.remove("destino"));
      if (sobre && sobre !== origen) sobre.classList.add("destino");
    });
    g.addEventListener("drop", async (e) => {
      e.preventDefault();
      const sobre = e.target.closest(".foto");
      if (!sobre || !origen || sobre === origen) return;
      const fotos = inmuebleEnEdicion.fotos;
      const de = fotos.findIndex((f) => f.id === origen.dataset.foto);
      const a  = fotos.findIndex((f) => f.id === sobre.dataset.foto);
      fotos.splice(a, 0, fotos.splice(de, 1)[0]);
      await aplicarOrden();
    });
  }

  async function aplicarOrden() {
    pintarGaleria();
    try {
      await DB.reordenarFotos(inmuebleEnEdicion.fotos.map((f) => f.id));
      avisar("Orden actualizado");
    } catch (e) {
      avisar(explicar(e), "mal");
    }
  }

  document.addEventListener("click", async (e) => {
    const b = e.target.closest("[data-foto-accion]");
    if (!b || !inmuebleEnEdicion) return;
    const id = b.closest(".foto").dataset.foto;
    const fotos = inmuebleEnEdicion.fotos;
    const i = fotos.findIndex((f) => f.id === id);
    if (i < 0) return;
    const foto = fotos[i];

    try {
      switch (b.dataset.fotoAccion) {
        case "subir":
          fotos.splice(i - 1, 0, fotos.splice(i, 1)[0]);
          await aplicarOrden();
          break;
        case "bajar":
          fotos.splice(i + 1, 0, fotos.splice(i, 1)[0]);
          await aplicarOrden();
          break;
        case "portada":
          await DB.ponerPortada(id);
          fotos.forEach((f) => (f.es_portada = f.id === id));
          pintarGaleria();
          avisar("Ya es la foto de portada");
          break;
        case "ver":
          verGrande(foto);
          break;
        case "borrar": {
          if (foto.es_portada && fotos.length > 1) {
            if (!(await confirmar({
              titulo: "Eliminar la foto de portada",
              texto: "Es la foto que representa el inmueble. Al borrarla, la portada pasará a la siguiente foto.",
              boton: "Eliminar de todos modos", peligro: true,
            }))) return;
          } else if (!(await confirmar({
            titulo: "Eliminar fotografía",
            texto: "La fotografía se borra definitivamente. Esto no se puede deshacer.",
            boton: "Eliminar", peligro: true,
          }))) return;

          await DB.borrarFoto(foto);
          fotos.splice(i, 1);
          // La ficha no puede quedarse sin portada.
          if (foto.es_portada && fotos.length) {
            await DB.ponerPortada(fotos[0].id);
            fotos[0].es_portada = true;
          }
          if (fotos.length) await DB.reordenarFotos(fotos.map((f) => f.id));
          pintarGaleria();
          avisar("Fotografía eliminada");
          break;
        }
      }
    } catch (err) {
      avisar(explicar(err), "mal");
      pintarGaleria();
    }
  });

  function verGrande(foto) {
    const velo = document.createElement("div");
    velo.className = "velo";
    velo.innerHTML = `<img src="${esc(DB.urlFoto(foto.ruta))}" alt="${esc(foto.alt || "")}"
      style="max-width:min(1100px,94vw);max-height:88vh;border-radius:14px;box-shadow:var(--s3)" />`;
    velo.addEventListener("click", () => velo.remove());
    document.addEventListener("keydown", function f(e) {
      if (e.key === "Escape") { velo.remove(); document.removeEventListener("keydown", f); }
    });
    document.body.appendChild(velo);
  }

  async function procesarArchivos(archivos) {
    if (!archivos.length) return;

    const malos = archivos.map((f) => DB.revisarArchivo(f)).filter(Boolean);
    if (malos.length) malos.forEach((m) => avisar(m, "mal"));
    const buenos = archivos.filter((f) => !DB.revisarArchivo(f));
    if (!buenos.length) return;

    const g = $("#galeria");
    for (const file of buenos) {
      // Vista previa inmediata: la foto se ve antes de terminar de subir.
      const provisional = document.createElement("figure");
      provisional.className = "foto";
      const urlLocal = URL.createObjectURL(file);
      provisional.innerHTML = `<img src="${urlLocal}" alt="Subiendo…" />
        <div class="barra-progreso"><i style="width:8%"></i></div>`;
      g.appendChild(provisional);

      try {
        const nueva = await DB.subirFoto(inmuebleEnEdicion, file, (pct) => {
          const barra = $("i", provisional);
          if (barra) barra.style.width = pct + "%";
        });
        inmuebleEnEdicion.fotos.push(nueva);
      } catch (err) {
        avisar(explicar(err), "mal");
      } finally {
        URL.revokeObjectURL(urlLocal);
        provisional.remove();
      }
    }
    pintarGaleria();
    avisar(buenos.length === 1 ? "Fotografía subida" : `${buenos.length} fotografías subidas`);
  }

  /* ═══════════════════════════════════════════════════════════════════════
     DESTACADOS
     ═══════════════════════════════════════════════════════════════════════ */

  async function vistaDestacados() {
    marcarSeccion("destacados", "Destacados de la portada");
    const v = $("#vista");
    v.innerHTML = cargando();

    try {
      const todos = await DB.listar({ orden: "actualizado" });
      const marcados = todos
        .filter((p) => p.destacado)
        .sort((a, b) => (a.orden_destacado ?? 999) - (b.orden_destacado ?? 999));

      v.innerHTML = `
        <div class="nota info" style="margin-bottom:18px">${I.info}<div>
          Estos son los inmuebles que aparecen en <strong>«Propiedades destacadas»</strong> de la portada,
          en este orden. Usa las flechas para cambiarlo.</div></div>

        <section class="tarjeta" style="margin-bottom:20px">
          <div class="tarjeta-cab"><h2>En la portada (${marcados.length})</h2></div>
          <div class="tarjeta-cuerpo">
            ${marcados.length
              ? `<div class="lista" id="lista-destacados">${marcados.map((p, i) => destacadoHTML(p, i, marcados.length)).join("")}</div>`
              : `<p style="color:var(--ink-soft)">Ninguno seleccionado. Marca inmuebles abajo para que salgan en la portada.</p>`}
          </div>
        </section>

        <section class="tarjeta">
          <div class="tarjeta-cab"><h2>Agregar a destacados</h2></div>
          <div class="tarjeta-cuerpo">
            <div class="campo" style="margin:0">
              <select class="control" id="sel-destacar">
                <option value="">Elige un inmueble…</option>
                ${todos.filter((p) => !p.destacado)
                  .map((p) => `<option value="${p.id}">${esc(p.titulo.slice(0, 70))} — ${pesos(p.precio)}</option>`).join("")}
              </select>
            </div>
          </div>
        </section>`;

      $("#sel-destacar")?.addEventListener("change", async (e) => {
        if (!e.target.value) return;
        e.target.disabled = true;
        try {
          await DB.actualizar(e.target.value, { destacado: true, orden_destacado: marcados.length + 1 });
          avisar("Agregado a la portada");
          vistaDestacados(); refrescarContadores();
        } catch (err) { avisar(explicar(err), "mal"); e.target.disabled = false; }
      });

      $("#lista-destacados")?.addEventListener("click", async (e) => {
        const b = e.target.closest("[data-dest]");
        if (!b) return;
        b.disabled = true;
        const id = b.closest(".fila").dataset.id;
        const i = marcados.findIndex((p) => p.id === id);
        try {
          if (b.dataset.dest === "quitar") {
            await DB.actualizar(id, { destacado: false, orden_destacado: null });
            avisar("Quitado de la portada");
          } else {
            const j = b.dataset.dest === "subir" ? i - 1 : i + 1;
            if (j < 0 || j >= marcados.length) return;
            await Promise.all([
              DB.actualizar(marcados[i].id, { orden_destacado: j + 1 }),
              DB.actualizar(marcados[j].id, { orden_destacado: i + 1 }),
            ]);
          }
          vistaDestacados(); refrescarContadores();
        } catch (err) { avisar(explicar(err), "mal"); b.disabled = false; }
      });
    } catch (e) {
      v.innerHTML = `<div class="nota">${I.alerta}<div>${esc(explicar(e))}</div></div>`;
    }
  }

  function destacadoHTML(p, i, total) {
    const f = (p.fotos || []).find((x) => x.es_portada) || (p.fotos || [])[0];
    return `
      <article class="fila" data-id="${p.id}">
        <div class="fila-foto" ${f ? `style="background-image:url('${esc(DB.urlFoto(f.ruta_mini || f.ruta))}')"` : ""}>
          ${f ? "" : `<div class="vacia">${I.foto}</div>`}
        </div>
        <div class="fila-datos">
          <h3>${i + 1}. ${esc(p.titulo)}</h3>
          <div class="fila-meta"><span>${esc(p.municipio || "")}</span><span>${esc(p.tipo)}</span></div>
          <div class="fila-precio">${pesos(p.precio)}</div>
        </div>
        <div class="fila-acciones">
          <button class="btn btn-borde btn-chico" data-dest="subir" ${i === 0 ? "disabled" : ""} title="Subir">${I.arriba}</button>
          <button class="btn btn-borde btn-chico" data-dest="bajar" ${i === total - 1 ? "disabled" : ""} title="Bajar">${I.abajo}</button>
          <button class="btn btn-peligro btn-chico" data-dest="quitar">Quitar</button>
          <a class="btn btn-teal btn-chico" href="#/editar/${p.id}">${I.lapiz}</a>
        </div>
      </article>`;
  }

  /* ═══════════════════════════════════════════════════════════════════════
     ACTIVIDAD
     ═══════════════════════════════════════════════════════════════════════ */

  async function vistaActividad() {
    marcarSeccion("actividad", "Actividad");
    const v = $("#vista");
    v.innerHTML = cargando();
    try {
      const cambios = await DB.ultimosCambios(120);
      v.innerHTML = `
        <div class="nota info" style="margin-bottom:18px">${I.info}<div>
          Cada cambio queda registrado: quién, qué y cuándo. No se guardan contraseñas ni datos personales.</div></div>
        <section class="tarjeta"><div class="tarjeta-cuerpo">
          ${cambios.length
            ? `<div class="linea-tiempo">${cambios.map(hitoHTML).join("")}</div>`
            : `<p style="color:var(--ink-soft)">Sin movimientos todavía.</p>`}
        </div></section>`;
    } catch (e) {
      v.innerHTML = `<div class="nota">${I.alerta}<div>${esc(explicar(e))}</div></div>`;
    }
  }

  /* ═══════════════════════════════════════════════════════════════════════
     NAVEGACIÓN
     ═══════════════════════════════════════════════════════════════════════ */

  function enrutar() {
    const h = location.hash || "#/";
    const [ruta, consulta] = h.split("?");
    const params = Object.fromEntries(new URLSearchParams(consulta || ""));
    const partes = ruta.replace(/^#\//, "").split("/");

    inmuebleEnEdicion = null;
    window.onbeforeunload = null;
    window.scrollTo(0, 0);

    switch (partes[0]) {
      case "":           return vistaPanel();
      case "inmuebles":  return vistaInmuebles(params, false);
      case "papelera":   return vistaInmuebles(params, true);
      case "nuevo":      return vistaEditor(null);
      case "editar":     return vistaEditor(partes[1]);
      case "destacados": return vistaDestacados();
      case "actividad":  return vistaActividad();
      default:           location.hash = "#/";
    }
  }

  /* ═══════════════════════════════════════════════════════════════════════
     ARRANQUE
     ═══════════════════════════════════════════════════════════════════════ */

  async function arrancar() {
    /* Panel en pausa por pago pendiente. El aviso lo pinta
       assets/admin/bloqueo.js; aqui solo nos apartamos para no dibujar
       nada debajo. Si ese archivo no esta, el panel funciona normal. */
    if (typeof PANEL_BLOQUEADO !== "undefined" && PANEL_BLOQUEADO) return;

    if (DB.sinConfigurar) {
      document.body.innerHTML = `
        <main class="acceso"><div class="acceso-caja" style="max-width:520px;text-align:left">
          <h1>Falta conectar la base de datos</h1>
          <p class="sub" style="margin-bottom:16px">
            El panel está instalado, pero todavía no sabe a qué base de datos conectarse.</p>
          <div class="nota">${I.alerta}<div>
            Abre <code>assets/js/config.js</code> y escribe los dos datos del proyecto de Supabase
            (<code>SUPABASE_URL</code> y <code>SUPABASE_ANON_KEY</code>).<br><br>
            El paso a paso está en <code>supabase/COMO-CONECTAR.md</code>.</div></div>
        </div></main>`;
      return;
    }

    const sesion = await DB.sesion();
    if (!sesion) return pantallaAcceso();

    if (!(await DB.esAdministrador())) {
      await DB.salir();
      return pantallaAcceso(`
        <div class="nota" style="margin-top:20px;text-align:left">${I.alerta}<div>
          Ese correo no tiene permiso para entrar al panel.</div></div>`);
    }

    armazon(sesion.user.email);
    window.addEventListener("hashchange", enrutar);
    enrutar();
    refrescarContadores();

    DB.alCambiarSesion((evento) => {
      if (evento === "SIGNED_OUT") location.reload();
    });
  }

  document.addEventListener("DOMContentLoaded", arrancar);
})();
