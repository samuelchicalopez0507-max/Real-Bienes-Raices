# Cómo conectar el panel — paso a paso

Todo el panel está construido y probado. Falta una cosa que **no puedo hacer yo**:
crear la cuenta donde van a vivir los datos. Son unos 20 minutos.

Hazlo en este orden. Si algo no cuadra, para y dime en qué paso vas.

---

## 1. Crear el proyecto (5 min)

La cuenta queda **a nombre de la clienta**, igual que el dominio.

1. Entra a <https://supabase.com> y pulsa **Start your project**.
2. Regístrate con el correo **realbienesraices.col@gmail.com**.
3. Pulsa **New project** y rellena:

   | Campo | Qué poner |
   |---|---|
   | Name | `real-bienes-raices` |
   | Database Password | Pulsa **Generate a password** y **guárdala en un sitio seguro** |
   | Region | **East US (North Virginia)** — es la más cercana a Colombia |
   | Plan | **Free** |

4. Pulsa **Create new project** y espera unos 2 minutos.

> **La contraseña de la base de datos no es la de entrar al panel.** No la vas a
> usar en el día a día, pero si se pierde hay que regenerarla. Guárdala.

---

## 2. Crear las tablas (3 min)

En el menú de la izquierda: **SQL Editor** → **New query**.

Hazlo **en este orden**, uno por uno. Pega el contenido del archivo, pulsa **Run**
(o Ctrl+Enter) y espera a que diga *Success*.

| Orden | Archivo | Qué hace |
|---|---|---|
| 1.º | `supabase/01-estructura.sql` | Crea las tablas |
| 2.º | `supabase/02-seguridad.sql` | Pone las reglas de acceso |
| 3.º | `supabase/03-datos.sql` | Carga los 42 inmuebles |

El tercero es grande (230 KB). Si el editor se atraganta, pégalo en dos
tandas cortando por cualquier línea que empiece por `-- ───`.

Al terminar el segundo archivo debe salir una tabla con cuatro filas y
`rls_activo = true` en todas. **Si alguna sale en `false`, para y dime.**

Al terminar el tercero debe salir: `inmuebles 42 · fotos 762 · destacados 6`.

---

## 3. Cerrar la puerta a desconocidos (2 min) — **no te lo saltes**

**Authentication** → **Sign In / Providers**:

- **Email**: déjalo activado.
- **Confirm email**: activado.
- **Allow new users to sign up**: **DESACTÍVALO.**

Ese último interruptor es el importante: sin él, cualquiera podría crearse una
cuenta. Con él desactivado, solo entran los usuarios que existan ya.

Ahora crea el usuario de la clienta: **Authentication** → **Users** →
**Add user** → **Create new user**:

- Email: `realbienesraices.col@gmail.com`
- Marca **Auto Confirm User**
- La contraseña da igual: el panel entra por enlace al correo, no por contraseña.

---

## 4. Subir las fotos (15–30 min según tu internet)

Son 1.558 archivos, 176 MB. Un solo comando:

```powershell
node herramientas/subir-fotos.js
```

Te pide la clave secreta (**Project Settings** → **API Keys** → **Secret keys**,
el icono del ojo para verla). **No se ve mientras la pegas**, eso es normal.

La clave no se guarda en ningún archivo ni queda en el historial de la
terminal: solo vive en memoria mientras dura la subida.

Va mostrando el avance. **Si se corta, vuelve a lanzarlo**: no repite lo ya
subido.

> Mientras las fotos no estén arriba, la web las saca de la copia local y se
> ve bien igual. Al terminar pasan a salir del almacenamiento solas, sin
> tocar nada.

## 5. Conectar la página (1 min)

**Project Settings** → **API Keys**. Necesitas dos datos:

- **Project URL** → algo como `https://abcdefgh.supabase.co`
- **anon public** → una cadena larga que empieza por `eyJ…`

Ábreme el archivo `assets/js/config.js` y pégalos entre las comillas:

```js
const SUPABASE_URL = "https://abcdefgh.supabase.co";
const SUPABASE_ANON_KEY = "eyJhbGciOi...";
```

> La clave `anon` **sí** puede ir ahí: es pública por diseño y no da permiso
> para nada por sí sola. Quien decide qué se puede ver y cambiar son las reglas
> del paso 2. La que nunca va aquí es la `service_role`.

**Pásame esos dos datos y lo dejo listo yo**, o guárdalo y súbelo tú:

```bash
git add -A && git commit -m "Conecta el panel con la base de datos" && git push
```

---

## 6. Comprobar que todo quedó bien

Entra a `https://realbienesraices.com.co/gestion/` y repasa esta lista:

- [ ] Sale la pantalla de acceso con el logo
- [ ] Escribes `realbienesraices.col@gmail.com`, llega el correo y entras
- [ ] El resumen muestra 42 inmuebles
- [ ] En **Inmuebles** se ven las fichas **con sus fotos**
- [ ] Abres uno, le cambias el precio, guardas, y en la web pública sale el nuevo
- [ ] Con **otro correo distinto** no se puede entrar
- [ ] La web pública sigue funcionando igual que siempre

---

## Si algo falla

| Lo que ves | Qué pasa |
|---|---|
| «Falta conectar la base de datos» | El paso 5 no se guardó o no se subió |
| No llega el correo de acceso | Mira la carpeta de spam. Si no, falta el paso 3 (crear el usuario) |
| «Ese correo no tiene permiso» | El correo no está en la tabla `administradores` |
| Las fichas salen sin fotos | Falta el paso 4, o se cortó a medias |
| La web pública se ve vacía | Revisa el paso 2: el archivo `02-seguridad.sql` no corrió |

---

## Dos cosas que conviene saber

**El plan gratuito se pausa.** Si nadie entra al panel durante una semana,
Supabase lo duerme y hay que despertarlo con un clic desde su página. **La web
pública no se cae por eso**: sigue mostrando la copia incorporada. Solo deja de
reflejar cambios hasta que se reanude. Si molesta, el plan de pago son unos
25 USD al mes.

**El espacio.** Las fotos actuales ocupan 176 MB de 1 GB gratuito. Da margen
para llegar a unos 90 inmuebles. Pasado eso, hay que pagar o comprimir fotos.
