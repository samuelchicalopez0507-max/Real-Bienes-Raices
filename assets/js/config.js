/* ============================================================
   REAL Bienes Raíces — Conexión con la base de datos

   Estos dos datos son públicos por diseño: la clave "anon" no da
   permiso para nada por sí sola. Lo que se puede ver y lo que se
   puede cambiar lo decide la base de datos con sus propias reglas
   (archivo supabase/02-seguridad.sql).

   La clave "service_role" NUNCA va aquí. Esa sí abre todo, y solo
   se usa desde el computador, al subir las fotos.
   ============================================================ */

const SUPABASE_URL = "https://plyeclqhxkgemfdhanqa.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_06HBaXhK8OHLRu8Y8xO3Hg_FXjZiyqU";

/* Mientras estén vacíos, la página funciona con la copia incluida
   en assets/js/data.js, exactamente como hasta ahora. */
const HAY_BASE_DE_DATOS = Boolean(SUPABASE_URL && SUPABASE_ANON_KEY);

/* Carpeta pública de las fotos dentro del almacenamiento. */
const URL_FOTOS = SUPABASE_URL ? `${SUPABASE_URL}/storage/v1/object/public/inmuebles` : "";
