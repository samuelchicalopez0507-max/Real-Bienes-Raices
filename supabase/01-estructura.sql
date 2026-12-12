-- ============================================================================
--  REAL Bienes Raíces — Estructura de la base de datos
--  Ejecutar UNA sola vez, en: Supabase → SQL Editor → New query → Run
--  Es seguro volver a ejecutarlo: todo está escrito para no duplicar nada.
-- ============================================================================


-- ─────────────────────────────────────────────────────────────────────────
--  1. Listas cerradas de valores
--     Evitan que por un error de dedo quede un inmueble en estado "disponibel".
-- ─────────────────────────────────────────────────────────────────────────

do $$ begin
  create type operacion_tipo as enum ('venta', 'arriendo', 'ambas');
exception when duplicate_object then null; end $$;

do $$ begin
  create type estado_tipo as enum (
    'borrador',     -- se está armando, no se ve en la página
    'disponible',   -- publicado y disponible
    'reservado',    -- alguien lo apartó
    'negociacion',  -- en proceso de negociación
    'vendido',
    'arrendado',
    'archivado'     -- retirado del portafolio
  );
exception when duplicate_object then null; end $$;


-- ─────────────────────────────────────────────────────────────────────────
--  2. Quién puede administrar
--
--     Esta tabla es la única fuente de verdad sobre quién es administrador.
--     NO se puede leer ni escribir desde la página: solo desde el panel de
--     Supabase. Así nadie puede darse permisos a sí mismo cambiando su correo.
-- ─────────────────────────────────────────────────────────────────────────

create table if not exists administradores (
  correo      text primary key,
  nombre      text,
  creado_en   timestamptz not null default now()
);

insert into administradores (correo, nombre)
values ('realbienesraices.col@gmail.com', 'REAL Bienes Raíces')
on conflict (correo) do nothing;

alter table administradores enable row level security;
-- Sin políticas = nadie entra desde la web. Solo el panel de Supabase.

-- La función corre con permisos elevados para poder consultar la tabla
-- anterior, pero lo único que devuelve es sí o no.
create or replace function es_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from administradores a
    where lower(a.correo) = lower(coalesce(auth.jwt() ->> 'email', ''))
      and coalesce((auth.jwt() -> 'user_metadata' ->> 'email_verified')::boolean, true)
  );
$$;

revoke all on function es_admin() from public;
grant execute on function es_admin() to anon, authenticated;


-- ─────────────────────────────────────────────────────────────────────────
--  3. Inmuebles
-- ─────────────────────────────────────────────────────────────────────────

create table if not exists inmuebles (
  id                uuid primary key default gen_random_uuid(),

  -- "p35", "p07"… Es lo que va en la URL pública. Se conserva el de hoy
  -- para no romper los enlaces que Google ya tiene indexados.
  ref               text not null unique,
  codigo            text,                       -- código interno / wasi

  titulo            text not null,
  descripcion       text,
  tipo              text not null,              -- Casa, Apartamento, Finca, Lote…
  operacion         operacion_tipo not null default 'venta',
  estado            estado_tipo    not null default 'borrador',

  precio            bigint,
  moneda            text not null default 'COP',

  -- Ubicación
  pais              text default 'Colombia',
  departamento      text default 'Antioquia',
  municipio         text,
  sector            text,
  direccion         text,
  mostrar_direccion boolean not null default false,
  lat               double precision,
  lng               double precision,

  -- Características (todas opcionales: un lote no tiene baños)
  area              numeric,
  area_lote         numeric,
  alcobas           integer,
  banos             integer,
  garajes           integer,
  estrato           integer,
  anio              integer,
  administracion    bigint,
  piso              integer,
  ascensor          boolean,

  internas          text[] not null default '{}',
  externas          text[] not null default '{}',
  etiquetas         text[] not null default '{}',
  enlace_externo    text,

  -- Publicación
  destacado         boolean not null default false,
  orden_destacado   integer,
  -- Un inmueble vendido puede seguir viéndose como historial, o retirarse.
  visible_publico   boolean not null default true,

  -- Papelera: no se borra nada de inmediato.
  eliminado_en      timestamptz,

  creado_en         timestamptz not null default now(),
  actualizado_en    timestamptz not null default now(),
  creado_por        text,
  actualizado_por   text
);

create index if not exists inmuebles_estado_idx    on inmuebles (estado);
create index if not exists inmuebles_municipio_idx on inmuebles (municipio);
create index if not exists inmuebles_operacion_idx on inmuebles (operacion);
create index if not exists inmuebles_papelera_idx  on inmuebles (eliminado_en);
create index if not exists inmuebles_destacado_idx on inmuebles (destacado, orden_destacado);

-- Un inmueble se considera "en la página pública" cuando cumple esto.
-- Se define una sola vez para que el panel y la web no puedan discrepar.
create or replace function inmueble_es_publico(
  p_estado estado_tipo, p_visible boolean, p_eliminado timestamptz
) returns boolean
language sql immutable
as $$
  select p_eliminado is null
     and p_visible
     and p_estado in ('disponible', 'reservado', 'negociacion', 'vendido', 'arrendado');
$$;


-- ─────────────────────────────────────────────────────────────────────────
--  4. Fotografías
-- ─────────────────────────────────────────────────────────────────────────

create table if not exists fotos (
  id           uuid primary key default gen_random_uuid(),
  inmueble_id  uuid not null references inmuebles(id) on delete cascade,

  -- Ruta dentro del bucket de Storage ("p35/01.jpg").
  ruta         text not null,
  -- Miniatura, si existe. Si no, se usa la grande.
  ruta_mini    text,

  orden        integer not null default 0,
  es_portada   boolean not null default false,
  alt          text,
  ancho        integer,
  alto         integer,
  bytes        integer,
  creado_en    timestamptz not null default now()
);

create index if not exists fotos_inmueble_idx on fotos (inmueble_id, orden);

-- Una sola portada por inmueble, garantizado por la base de datos y no por
-- la interfaz: aunque alguien haga dos clics seguidos, no quedan dos.
create unique index if not exists fotos_una_portada_idx
  on fotos (inmueble_id) where es_portada;


-- ─────────────────────────────────────────────────────────────────────────
--  5. Registro de actividad
--     Quién, qué, cuándo. Nunca contraseñas ni claves.
-- ─────────────────────────────────────────────────────────────────────────

create table if not exists registro (
  id              bigserial primary key,
  correo          text,
  accion          text not null,     -- crear, editar, publicar, archivar…
  inmueble_id     uuid,
  inmueble_titulo text,
  detalle         jsonb,
  creado_en       timestamptz not null default now()
);

create index if not exists registro_fecha_idx on registro (creado_en desc);


-- ─────────────────────────────────────────────────────────────────────────
--  6. Automatismos
-- ─────────────────────────────────────────────────────────────────────────

-- La fecha de actualización y el autor los pone la base de datos, no el
-- navegador: así no se pueden falsear desde fuera.
create or replace function marcar_actualizacion()
returns trigger language plpgsql as $$
begin
  new.actualizado_en  := now();
  new.actualizado_por := coalesce(auth.jwt() ->> 'email', 'sistema');
  if tg_op = 'INSERT' then
    new.creado_en  := coalesce(new.creado_en, now());
    new.creado_por := coalesce(new.creado_por, new.actualizado_por);
  end if;
  return new;
end $$;

drop trigger if exists inmuebles_actualizacion on inmuebles;
create trigger inmuebles_actualizacion
  before insert or update on inmuebles
  for each row execute function marcar_actualizacion();


-- Deja constancia de cada cambio sin que el panel tenga que acordarse.
create or replace function anotar_en_registro()
returns trigger language plpgsql security definer
set search_path = public
as $$
declare
  v_accion text;
  v_fila   inmuebles;
begin
  v_fila := coalesce(new, old);

  if tg_op = 'INSERT' then
    v_accion := 'crear';
  elsif tg_op = 'DELETE' then
    v_accion := 'eliminar definitivamente';
  elsif old.eliminado_en is null and new.eliminado_en is not null then
    v_accion := 'enviar a la papelera';
  elsif old.eliminado_en is not null and new.eliminado_en is null then
    v_accion := 'restaurar';
  elsif old.estado is distinct from new.estado then
    v_accion := 'cambiar estado a ' || new.estado;
  elsif old.precio is distinct from new.precio then
    v_accion := 'cambiar precio';
  elsif old.destacado is distinct from new.destacado then
    v_accion := case when new.destacado then 'destacar' else 'quitar de destacados' end;
  else
    v_accion := 'editar';
  end if;

  insert into registro (correo, accion, inmueble_id, inmueble_titulo, detalle)
  values (
    coalesce(auth.jwt() ->> 'email', 'sistema'),
    v_accion,
    v_fila.id,
    v_fila.titulo,
    case
      when tg_op = 'UPDATE' and old.precio is distinct from new.precio
        then jsonb_build_object('precio_antes', old.precio, 'precio_despues', new.precio)
      when tg_op = 'UPDATE' and old.estado is distinct from new.estado
        then jsonb_build_object('estado_antes', old.estado, 'estado_despues', new.estado)
      else null
    end
  );
  return null;
end $$;

drop trigger if exists inmuebles_registro on inmuebles;
create trigger inmuebles_registro
  after insert or update or delete on inmuebles
  for each row execute function anotar_en_registro();


-- Al marcar una foto como portada, las demás del mismo inmueble dejan de serlo.
create or replace function portada_unica()
returns trigger language plpgsql as $$
begin
  if new.es_portada then
    update fotos set es_portada = false
     where inmueble_id = new.inmueble_id
       and id <> new.id
       and es_portada;
  end if;
  return new;
end $$;

drop trigger if exists fotos_portada_unica on fotos;
create trigger fotos_portada_unica
  before insert or update of es_portada on fotos
  for each row when (new.es_portada) execute function portada_unica();
