-- ============================================================================
--  REAL Bienes Raíces — Reglas de seguridad (RLS)
--  Ejecutar DESPUÉS de 01-estructura.sql
--
--  La idea de fondo: la seguridad NO depende de que el panel esconda botones.
--  Depende de estas reglas, que las aplica la base de datos. Aunque alguien
--  abra la consola del navegador y lance peticiones a mano, la base de datos
--  le responde lo mismo que a cualquier visitante.
-- ============================================================================


-- ─────────────────────────────────────────────────────────────────────────
--  Inmuebles
-- ─────────────────────────────────────────────────────────────────────────

alter table inmuebles enable row level security;
alter table inmuebles force row level security;

drop policy if exists inmuebles_lectura_publica on inmuebles;
drop policy if exists inmuebles_admin_lee       on inmuebles;
drop policy if exists inmuebles_admin_crea      on inmuebles;
drop policy if exists inmuebles_admin_edita     on inmuebles;
drop policy if exists inmuebles_admin_borra     on inmuebles;

-- Cualquiera ve SOLO los inmuebles publicados. Los borradores, los
-- archivados y los que están en la papelera no salen ni consultándolos
-- directamente por su identificador.
create policy inmuebles_lectura_publica on inmuebles
  for select
  to anon, authenticated
  using ( inmueble_es_publico(estado, visible_publico, eliminado_en) );

-- La administradora ve todo.
create policy inmuebles_admin_lee on inmuebles
  for select to authenticated using ( es_admin() );

create policy inmuebles_admin_crea on inmuebles
  for insert to authenticated with check ( es_admin() );

-- "using" controla qué filas puede tocar; "with check", en qué se pueden
-- convertir. Las dos son necesarias: sin la segunda, podría editar una fila
-- permitida y dejarla en un estado que no le corresponde.
create policy inmuebles_admin_edita on inmuebles
  for update to authenticated using ( es_admin() ) with check ( es_admin() );

create policy inmuebles_admin_borra on inmuebles
  for delete to authenticated using ( es_admin() );


-- ─────────────────────────────────────────────────────────────────────────
--  Fotografías
-- ─────────────────────────────────────────────────────────────────────────

alter table fotos enable row level security;
alter table fotos force row level security;

drop policy if exists fotos_lectura_publica on fotos;
drop policy if exists fotos_admin_lee       on fotos;
drop policy if exists fotos_admin_crea      on fotos;
drop policy if exists fotos_admin_edita     on fotos;
drop policy if exists fotos_admin_borra     on fotos;

-- Una foto se ve si su inmueble se ve. No hay forma de listar las fotos de
-- un borrador adivinando identificadores.
create policy fotos_lectura_publica on fotos
  for select
  to anon, authenticated
  using (
    exists (
      select 1 from inmuebles i
      where i.id = fotos.inmueble_id
        and inmueble_es_publico(i.estado, i.visible_publico, i.eliminado_en)
    )
  );

create policy fotos_admin_lee   on fotos for select to authenticated using ( es_admin() );
create policy fotos_admin_crea  on fotos for insert to authenticated with check ( es_admin() );
create policy fotos_admin_edita on fotos for update to authenticated using ( es_admin() ) with check ( es_admin() );
create policy fotos_admin_borra on fotos for delete to authenticated using ( es_admin() );


-- ─────────────────────────────────────────────────────────────────────────
--  Registro de actividad
--  Solo se lee, y solo la administradora. Nadie lo escribe a mano: lo
--  escriben los automatismos de la base de datos. Así no se puede maquillar.
-- ─────────────────────────────────────────────────────────────────────────

alter table registro enable row level security;
alter table registro force row level security;

drop policy if exists registro_admin_lee on registro;
create policy registro_admin_lee on registro
  for select to authenticated using ( es_admin() );


-- ─────────────────────────────────────────────────────────────────────────
--  Archivos (Storage)
--
--  Las fotos de los inmuebles son públicas: tienen que verse en la web.
--  Subir, reemplazar y borrar, solo la administradora.
-- ─────────────────────────────────────────────────────────────────────────

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'inmuebles', 'inmuebles', true,
  10485760,                                  -- 10 MB por archivo
  array['image/jpeg','image/png','image/webp','image/avif']
)
on conflict (id) do update
  set public             = excluded.public,
      file_size_limit    = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists fotos_storage_lectura on storage.objects;
drop policy if exists fotos_storage_sube    on storage.objects;
drop policy if exists fotos_storage_cambia  on storage.objects;
drop policy if exists fotos_storage_borra   on storage.objects;

create policy fotos_storage_lectura on storage.objects
  for select to anon, authenticated
  using ( bucket_id = 'inmuebles' );

create policy fotos_storage_sube on storage.objects
  for insert to authenticated
  with check ( bucket_id = 'inmuebles' and es_admin() );

create policy fotos_storage_cambia on storage.objects
  for update to authenticated
  using ( bucket_id = 'inmuebles' and es_admin() )
  with check ( bucket_id = 'inmuebles' and es_admin() );

create policy fotos_storage_borra on storage.objects
  for delete to authenticated
  using ( bucket_id = 'inmuebles' and es_admin() );


-- ─────────────────────────────────────────────────────────────────────────
--  Comprobación rápida
--  Debe devolver 5 tablas con rls_activo = true.
-- ─────────────────────────────────────────────────────────────────────────

select c.relname as tabla, c.relrowsecurity as rls_activo
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in ('inmuebles','fotos','registro','administradores')
order by 1;
