# La base de datos — cómo está montada y qué hacer si falla

**Esto ya está hecho y funcionando.** Este documento no es una lista de tareas:
es el mapa de cómo quedó, para cuando haya que tocarlo o algo se rompa.

---

## Qué hay montado

| Cosa | Dónde / cuál |
|---|---|
| Proyecto | Supabase, plan Free, región East US (North Virginia) |
| Identificador | `plyeclqhxkgemfdhanqa` |
| Cuenta dueña | `realbienesraices.col@gmail.com` (a nombre de la clienta) |
| Panel | <https://realbienesraices.com.co/gestion/> |
| Administradora | `realbienesraices.col@gmail.com`, la única |
| Registro público | **Cerrado.** Nadie puede crearse una cuenta |
| Fotos | Almacenamiento, bucket `inmuebles` |
| Correos de acceso | Resend, por SMTP |

La URL y la clave **publicable** están en `assets/js/config.js`. Esa clave es
pública por diseño y no da permiso para nada por sí sola: quien decide qué se
puede ver y cambiar son las reglas de `02-seguridad.sql`.

> **La clave secreta no está en ningún archivo de este repositorio, y no debe
> estarlo nunca.** Se saca del panel de Supabase cuando hace falta:
> *Project Settings → API Keys*. Si alguna vez se filtra, se revoca ahí mismo.

---

## Los archivos SQL

Se corrieron **en este orden** desde *SQL Editor → New query*. Si algún día hay
que rehacer el proyecto desde cero, es el mismo orden.

| Orden | Archivo | Qué hace |
|---|---|---|
| 1.º | `01-estructura.sql` | Crea las tablas: inmuebles, fotos, administradores, registro |
| 2.º | `02-seguridad.sql` | Las reglas de quién ve y cambia qué. **Lo importante está aquí** |
| 3.º | `03-datos.sql` | Carga los 42 inmuebles y sus 762 fotos |

El tercero es grande (230 KB). Si el editor se atraganta, se pega en dos tandas
cortando por cualquier línea que empiece por `-- ───`.

Al terminar el segundo debe salir una tabla con cuatro filas y `rls_activo = true`
en todas. **Si alguna sale en `false`, la base está abierta: hay que parar.**
Al terminar el tercero: `inmuebles 42 · fotos 762 · destacados 6`.

Nada de lo que hay en el JavaScript del panel es una medida de seguridad. Si
alguien borra una comprobación desde la consola del navegador, la base de datos
le sigue diciendo que no. La seguridad real está en `02-seguridad.sql`.

---

## Cómo se entra al panel

No hay contraseña. Se pide un enlace al correo y se pulsa. Caduca en una hora y
sirve una sola vez.

El correo sale por **Resend**, configurado en Supabase en *Authentication →
Emails → SMTP Settings*. La plantilla en español está en *Authentication →
Emails → Templates → Magic link or OTP*.

Dos límites que conviene tener presentes:

- **Mientras no se verifique el dominio en Resend**, solo se puede escribir a la
  dirección con la que se abrió la cuenta. Alcanza, porque el panel solo le
  escribe a la administradora. Pero **no se puede añadir un segundo
  administrador** hasta verificar el dominio.
- Resend envuelve los enlaces en `resend-clicks.com` para contar los clics.
  Algunos antivirus lo marcan como sospechoso y bloquean la página.

Para las dos cosas la solución es la misma: verificar el dominio en Resend. Son
unos registros DNS en Hostinger y **no pide teléfono**.

---

## Si algo falla

| Lo que ves | Qué pasa |
|---|---|
| «Falta conectar la base de datos» | `assets/js/config.js` está vacío o no se subió |
| No llega el correo de acceso | Mira spam. Si no, el proyecto está dormido (ver abajo) |
| «Ese correo no tiene permiso» | El correo no está en la tabla `administradores` |
| «Sitio web bloqueado» al pulsar el enlace | El antivirus y el `resend-clicks.com` de arriba |
| El enlace lleva a una página muerta | *Authentication → URL Configuration*: **Site URL** tiene que ser `https://realbienesraices.com.co/gestion/`, no `localhost` |
| Las fichas salen sin fotos | No debería: hay respaldo local. Si pasa, mira la consola |
| La web pública se ve vacía | `02-seguridad.sql` no corrió, o corrió a medias |

---

## Dos cosas que conviene saber

**El plan gratuito se duerme.** Si nadie entra al panel durante una semana,
Supabase lo pausa y hay que despertarlo con un clic desde su página. **La web
pública no se cae por eso**: sigue mostrando la copia incorporada en el código.
Solo deja de reflejar cambios nuevos hasta que se reanude. Si llega a molestar,
el plan de pago son unos 25 USD al mes.

**El espacio.** Las fotos ocupan unos 176 MB de 1 GB gratuito. Da margen para
llegar a unos 90 inmuebles. Pasado eso, hay que pagar o comprimir.

---

## Subir fotos en bloque

Solo hace falta si se rehace el almacenamiento desde cero. Las fotos del día a
día se suben desde el panel, arrastrándolas.

```
node herramientas/subir-fotos.js
```

Pide la clave secreta por teclado y no la muestra ni la guarda. Se saca de
*Project Settings → API Keys* en Supabase.
