# REAL Bienes Raíces — Sitio web oficial

Sitio estático **sin compilación ni dependencias**: son HTML, CSS y JavaScript a pelo.
Se despliega solo con subir los archivos. Hoy vive en Vercel, conectado a GitHub:
cada `push` a `main` publica.

- **Web pública:** <https://realbienesraices.com.co>
- **Panel de administración:** <https://realbienesraices.com.co/gestion/>

---

## Lo primero que hay que entender

Los inmuebles **ya no se editan en el código**. Viven en una base de datos
(Supabase) y se administran desde el panel. La página los pide al cargar, así
que un cambio en el panel se ve en la web **al instante**, sin tocar nada ni
volver a publicar.

El arreglo `PROPERTIES` de `assets/js/data.js` sigue existiendo, pero ya **no es
la fuente oficial**: es la copia de emergencia que se pinta mientras llega la
respuesta de la base de datos, y la que se queda si la base no contesta. Editarlo
a mano no cambia lo que ve la gente.

> **Para agregar o cambiar un inmueble, usa el panel.** El paso a paso para la
> persona que lo administra está en [`gestion/GUIA.md`](gestion/GUIA.md).

Lo que **sí** se sigue editando en `data.js`: contacto, dirección, horarios,
datos legales y los textos de la empresa.

---

## Ver el sitio en local

```
python -m http.server 8321
```

y abrir <http://localhost:8321>. El panel local apunta a la **base de datos real**,
así que lo que cambies ahí se publica de verdad. Ojo con eso.

---

## Estructura

| Ruta | Función |
|---|---|
| `index.html` | Portada: hero, buscador, catálogo, procesos, contacto |
| `propiedad.html?id=pXX` | Ficha individual de cada inmueble |
| `legal.html` | Avisos legales, privacidad y tratamiento de datos |
| `gestion/index.html` | Panel de administración (privado) |
| `assets/js/config.js` | URL y clave pública de la base de datos |
| `assets/js/data.js` | Contacto, legales, textos de empresa **y copia de emergencia** |
| `assets/js/datos-vivos.js` | Trae los inmuebles de la base y sustituye la copia |
| `assets/js/main.js` | Interacción de la portada |
| `assets/js/property.js` | Interacción de la ficha |
| `assets/css/styles.css` | Paleta y tipografía del manual de marca |
| `assets/admin/datos.js` | Todo lo que el panel le pide a la base de datos |
| `assets/admin/panel.js` | Pantallas del panel |
| `assets/img/props/pXX/` | Fotos locales: respaldo de las del almacenamiento |
| `supabase/*.sql` | Estructura, reglas de seguridad y datos iniciales |
| `herramientas/` | Scripts de un solo uso (no se publican) |

No se publican al servidor: `_scrape/`, `herramientas/`, `supabase/`,
`gestion/GUIA.md` y los `.zip` (ver `.vercelignore`).

---

## Las fotos van en dos sitios

Cada foto existe en el **almacenamiento** de Supabase y también como copia
**local** en `assets/img/props/pXX/`. La página pide la del almacenamiento y,
si no está, cae sola a la local. Por eso nunca se ve un hueco gris.

Un detalle que cuesta caro olvidar: **un fondo de CSS no avisa cuando falla.**
A las `<img>` se les escucha el error — en fase de captura, porque ese aviso no
sube por el árbol —, pero a los fondos hay que preguntarles aparte con una
imagen de prueba. Está resuelto en `data.js` (`ponerFondo`) y en
`assets/admin/datos.js` para el panel.

---

## Al cambiar un archivo de `assets/`

Las respuestas se cachean un año. Hay que **subir el número de versión** en el
`?v=N` de las etiquetas que lo cargan, o los navegadores seguirán con el viejo:

```html
<script src="assets/js/main.js?v=24"></script>
```

---

## Documentación

| Documento | Para quién |
|---|---|
| [`gestion/GUIA.md`](gestion/GUIA.md) | La persona que administra la página, sin tecnicismos |
| [`supabase/COMO-CONECTAR.md`](supabase/COMO-CONECTAR.md) | Cómo está montada la base de datos y qué hacer si algo falla |

---

## Identidad de marca (manual oficial)

- Teal `#2D626C` · Magenta `#BC2896` · Azul `#9EC0CC` · Rosa pálido `#F3E9EA` · Malva `#CFB7C4` · Ciruela `#955F83` · Rosa `#CA5BA9`
- Tipografía de comunicación: **Maven Pro** (la del logo no se usa en textos).
- WhatsApp: **323 227 3772** · Fijo: 300 692 4702 · Correo: realbienesraices.col@gmail.com
- Oficina: CRA 17 # 23-30, La Ceja, Antioquia

Estos datos salen de `CONTACT` en `assets/js/data.js`. Si cambian, se cambian ahí
y se reflejan en toda la página.
