/* ==========================================================================
   REAL Bienes Raíces — Panel en pausa

   Mientras PANEL_BLOQUEADO sea true, el panel no arranca: no se entra, no
   se ven inmuebles y no se puede ni pedir el enlace de acceso. Solo se ve
   el aviso.

   ─────────────────────────────  PARA REACTIVARLO  ─────────────────────────
   1. Poner PANEL_BLOQUEADO en false, aquí abajo.
   2. Subir el número de versión de bloqueo.js en gestion/index.html (el
      ?v=N). Sin eso, los navegadores que ya entraron siguen sirviendo la
      copia vieja y el panel seguiría bloqueado para ellos.
   3. Publicar.
   ──────────────────────────────────────────────────────────────────────────

   Alcance: esto bloquea EL PANEL, no la base de datos. La web pública
   sigue funcionando igual para los visitantes y no se toca ni un dato.
   ========================================================================== */

const PANEL_BLOQUEADO = true;

(() => {
  "use strict";
  if (!PANEL_BLOQUEADO) return;

  function pintarAviso() {
    document.title = "Panel en pausa · REAL Bienes Raíces";

    /* Se reemplaza el cuerpo entero a propósito: así no queda debajo ni el
       formulario de acceso ni nada del panel. */
    document.body.innerHTML = `
      <main class="acceso">
        <div class="acceso-caja">
          <img src="../assets/img/logo.svg" alt="REAL Bienes Raíces" width="150" height="56" />
          <h1>Panel en pausa</h1>
          <p class="sub">
            La edición está desactivada mientras se completa el pago del servicio.
          </p>
          <p class="sub" style="margin-top:14px">
            Para reactivarlo, comunícate con quien administra el servicio.
          </p>
          <p class="sub" style="margin-top:22px;font-size:13px">
            La página web sigue funcionando con normalidad.
            Los inmuebles y las fotografías están intactos.
          </p>
        </div>
      </main>`;
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", pintarAviso);
  } else {
    pintarAviso();
  }
})();
