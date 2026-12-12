-- ============================================================================
--  REAL Bienes Raíces — Carga inicial de datos
--  GENERADO AUTOMÁTICAMENTE por herramientas/generar-datos-sql.js
--  No editar a mano: se regenera.
--
--  Fecha de generación: 2026-12-12
--  Ejecutar DESPUÉS de 01-estructura.sql y 02-seguridad.sql
--
--  Es seguro volver a ejecutarlo: actualiza los inmuebles que ya existan
--  en lugar de duplicarlos.
-- ============================================================================

begin;


-- ─── p35 · Venta de Casa Campestre en La Ceja - Sector El Tambo
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p35', '8754510', 'Venta de Casa Campestre en La Ceja - Sector El Tambo', 'Características del lote y la casa: • Área del lote: 1.796 m² • Área construida: 356 m² • Estrato: 5 rural • Estado: Construcción finalizada en octubre de 2023 Distribución y comodidades: • Habitaciones: • 2 habitaciones de huéspedes con baño y vestier • Habitación principal con 2 vestieres, jacuzzi y salida al lote • Baños: • Baño social en la sala • Áreas sociales y funcionales: • Sala abierta • Cocina con alacena • Zona de ropas con claraollas • Cuarto de linos • Cuarto útil • Exteriores: • Zona verde plana de aproximadamente 500 m² • Acceso a un hilo de agua que pasa por la unidad Parqueaderos: • Espacio para 8 carros más 2 cubiertos Servicios y ubicación: • Conexión a gas natural y acueducto • Administración: $492.000 • Ubicación: La Ceja, sector El Tambo 📍 Ubicación estratégica en una zona tranquila y de alta valorización 📞 Contáctanos para más información o agendar una visita.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  2600000000, 'La Ceja', 'El Tambo',
  356, 1796, 3, 4, 10,
  5, 2023, null, null,
  array['Agua', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica', 'Jacuzzi']::text[], array['Cochera / Garaje', 'Jardín', 'Parqueadero visitantes', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Campestre']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/8754510', true, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p35');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p35'), 'p35/01.jpg', 'p35/01_t.jpg', 0, true, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 1'),
  ((select id from inmuebles where ref = 'p35'), 'p35/02.jpg', 'p35/02_t.jpg', 1, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 2'),
  ((select id from inmuebles where ref = 'p35'), 'p35/03.jpg', 'p35/03_t.jpg', 2, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 3'),
  ((select id from inmuebles where ref = 'p35'), 'p35/04.jpg', 'p35/04_t.jpg', 3, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 4'),
  ((select id from inmuebles where ref = 'p35'), 'p35/05.jpg', 'p35/05_t.jpg', 4, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 5'),
  ((select id from inmuebles where ref = 'p35'), 'p35/06.jpg', 'p35/06_t.jpg', 5, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 6'),
  ((select id from inmuebles where ref = 'p35'), 'p35/07.jpg', 'p35/07_t.jpg', 6, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 7'),
  ((select id from inmuebles where ref = 'p35'), 'p35/08.jpg', 'p35/08_t.jpg', 7, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 8'),
  ((select id from inmuebles where ref = 'p35'), 'p35/09.jpg', 'p35/09_t.jpg', 8, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 9'),
  ((select id from inmuebles where ref = 'p35'), 'p35/10.jpg', 'p35/10_t.jpg', 9, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 10'),
  ((select id from inmuebles where ref = 'p35'), 'p35/11.jpg', 'p35/11_t.jpg', 10, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 11'),
  ((select id from inmuebles where ref = 'p35'), 'p35/12.jpg', 'p35/12_t.jpg', 11, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 12'),
  ((select id from inmuebles where ref = 'p35'), 'p35/13.jpg', 'p35/13_t.jpg', 12, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 13'),
  ((select id from inmuebles where ref = 'p35'), 'p35/14.jpg', 'p35/14_t.jpg', 13, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 14'),
  ((select id from inmuebles where ref = 'p35'), 'p35/15.jpg', 'p35/15_t.jpg', 14, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 15'),
  ((select id from inmuebles where ref = 'p35'), 'p35/16.jpg', 'p35/16_t.jpg', 15, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 16'),
  ((select id from inmuebles where ref = 'p35'), 'p35/17.jpg', 'p35/17_t.jpg', 16, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 17'),
  ((select id from inmuebles where ref = 'p35'), 'p35/18.jpg', 'p35/18_t.jpg', 17, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 18'),
  ((select id from inmuebles where ref = 'p35'), 'p35/20.jpg', 'p35/20_t.jpg', 18, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 19'),
  ((select id from inmuebles where ref = 'p35'), 'p35/21.jpg', 'p35/21_t.jpg', 19, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 20'),
  ((select id from inmuebles where ref = 'p35'), 'p35/22.jpg', 'p35/22_t.jpg', 20, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 21'),
  ((select id from inmuebles where ref = 'p35'), 'p35/19.jpg', 'p35/19_t.jpg', 21, false, 'Venta de Casa Campestre en La Ceja - Sector El Tambo — fotografía 22');

-- ─── p31 · Arriendo Hermosa Casa en Llanogrande – Zona AAA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p31', '9164131', 'Arriendo Hermosa Casa en Llanogrande – Zona AAA', 'Ubicada en una exclusiva unidad cerrada sobre la recta de Llanogrande, esta propiedad ofrece una combinación perfecta de diseño, comodidad y entorno natural. Características del conjunto residencial: Unidad cerrada con portería Salón social Juegos infantiles Cancha múltiple Características de la casa: Área construida: 395 m² en un solo nivel Área del lote: 1.640 m² totalmente plano Distribución funcional y espacios abiertos con excelente iluminación natural gracias a sus grandes ventanales Cocina integral abierta 4 alcobas (o 3 alcobas + biblioteca) 3 baños completos + baño social Alcoba de servicio con baño Amplio salón-comedor de concepto abierto Terraza cubierta con cocineta y asador Zonas verdes amplias con árboles frutales Ubicación privilegiada dentro de una de las zonas más exclusivas y valorizadas del oriente antioqueño. Impuesto predial anual: $4.561.866',
  'Casa', 'arriendo'::operacion_tipo, 'disponible'::estado_tipo,
  17000000, 'Rionegro', 'Llanogrande',
  395, 1640, 4, 4, 9,
  6, 2025, null, null,
  array['Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Cocina integral', 'Hall de alcobas', 'Vista panorámica']::text[], array['Cochera / Garaje', 'Jardín', 'Parqueadero visitantes', 'Parques cercanos', 'Portería / Recepción', 'Terraza', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zonas verdes']::text[], array['Arriendo', 'Unidad Cerrada']::text[],
  'https://info.wasi.co/casa-alquiler-llanogrande-rionegro/9164131', true, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p31');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p31'), 'p31/17.jpg', 'p31/17_t.jpg', 0, true, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 1'),
  ((select id from inmuebles where ref = 'p31'), 'p31/06.jpg', 'p31/06_t.jpg', 1, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 2'),
  ((select id from inmuebles where ref = 'p31'), 'p31/01.jpg', 'p31/01_t.jpg', 2, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 3'),
  ((select id from inmuebles where ref = 'p31'), 'p31/02.jpg', 'p31/02_t.jpg', 3, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 4'),
  ((select id from inmuebles where ref = 'p31'), 'p31/03.jpg', 'p31/03_t.jpg', 4, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 5'),
  ((select id from inmuebles where ref = 'p31'), 'p31/04.jpg', 'p31/04_t.jpg', 5, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 6'),
  ((select id from inmuebles where ref = 'p31'), 'p31/05.jpg', 'p31/05_t.jpg', 6, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 7'),
  ((select id from inmuebles where ref = 'p31'), 'p31/07.jpg', 'p31/07_t.jpg', 7, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 8'),
  ((select id from inmuebles where ref = 'p31'), 'p31/08.jpg', 'p31/08_t.jpg', 8, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 9'),
  ((select id from inmuebles where ref = 'p31'), 'p31/09.jpg', 'p31/09_t.jpg', 9, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 10'),
  ((select id from inmuebles where ref = 'p31'), 'p31/10.jpg', 'p31/10_t.jpg', 10, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 11'),
  ((select id from inmuebles where ref = 'p31'), 'p31/11.jpg', 'p31/11_t.jpg', 11, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 12'),
  ((select id from inmuebles where ref = 'p31'), 'p31/14.jpg', 'p31/14_t.jpg', 12, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 13'),
  ((select id from inmuebles where ref = 'p31'), 'p31/15.jpg', 'p31/15_t.jpg', 13, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 14'),
  ((select id from inmuebles where ref = 'p31'), 'p31/16.jpg', 'p31/16_t.jpg', 14, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 15'),
  ((select id from inmuebles where ref = 'p31'), 'p31/18.jpg', 'p31/18_t.jpg', 15, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 16'),
  ((select id from inmuebles where ref = 'p31'), 'p31/12.jpg', 'p31/12_t.jpg', 16, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 17'),
  ((select id from inmuebles where ref = 'p31'), 'p31/13.jpg', 'p31/13_t.jpg', 17, false, 'Arriendo Hermosa Casa en Llanogrande – Zona AAA — fotografía 18');

-- ─── p36 · Hermosa finca urbana en La Ceja!
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p36', '8581860', 'Hermosa finca urbana en La Ceja!', 'Ubicada a tan solo 5 minutos del parque principal, esta espectacular finca combina comodidad, naturaleza y excelente ubicación. ✅ Lote: 920 m² ✅ Construcción: Aproximadamente 480 m² ✅ Portón eléctrico, palmeras, jardines y árboles frutales Distribución: 🔹 Primer nivel: • Garaje cubierto para dos carros • Cocina completa • Comedor amplio y sala espaciosa • Jacuzzi y zona BBQ • Habitación en primer nivel • Baño social completo • Zonas verdes y pozo séptico con hidro Flow 🔹 Segundo nivel: • Habitación principal con balcón, vestier y baño privado • Sala de estar con balcón y chimenea • Baño social completo • Tres habitaciones adicionales con clóset (una con balcón y baño privado) • Terraza con hermosa vista y zona de ropas 💰 Precio: 1.780 millones ¡Excelente inversión en el mejor punto de La Ceja!',
  'Finca', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  1780000000, 'La Ceja', 'El Tambo',
  480, 920, 5, 4, 2,
  4, 2025, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica', 'Chimenea', 'Jacuzzi']::text[], array['Garaje', 'Jardín', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes', 'Pozo de agua natural']::text[], array['Venta', 'Finca']::text[],
  'https://info.wasi.co/finca-venta-la-ceja-la-ceja/8581860', true, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p36');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p36'), 'p36/25.jpg', 'p36/25_t.jpg', 0, true, 'Hermosa finca urbana en La Ceja! — fotografía 1'),
  ((select id from inmuebles where ref = 'p36'), 'p36/18.jpg', 'p36/18_t.jpg', 1, false, 'Hermosa finca urbana en La Ceja! — fotografía 2'),
  ((select id from inmuebles where ref = 'p36'), 'p36/01.jpg', 'p36/01_t.jpg', 2, false, 'Hermosa finca urbana en La Ceja! — fotografía 3'),
  ((select id from inmuebles where ref = 'p36'), 'p36/02.jpg', 'p36/02_t.jpg', 3, false, 'Hermosa finca urbana en La Ceja! — fotografía 4'),
  ((select id from inmuebles where ref = 'p36'), 'p36/03.jpg', 'p36/03_t.jpg', 4, false, 'Hermosa finca urbana en La Ceja! — fotografía 5'),
  ((select id from inmuebles where ref = 'p36'), 'p36/04.jpg', 'p36/04_t.jpg', 5, false, 'Hermosa finca urbana en La Ceja! — fotografía 6'),
  ((select id from inmuebles where ref = 'p36'), 'p36/05.jpg', 'p36/05_t.jpg', 6, false, 'Hermosa finca urbana en La Ceja! — fotografía 7'),
  ((select id from inmuebles where ref = 'p36'), 'p36/06.jpg', 'p36/06_t.jpg', 7, false, 'Hermosa finca urbana en La Ceja! — fotografía 8'),
  ((select id from inmuebles where ref = 'p36'), 'p36/07.jpg', 'p36/07_t.jpg', 8, false, 'Hermosa finca urbana en La Ceja! — fotografía 9'),
  ((select id from inmuebles where ref = 'p36'), 'p36/08.jpg', 'p36/08_t.jpg', 9, false, 'Hermosa finca urbana en La Ceja! — fotografía 10'),
  ((select id from inmuebles where ref = 'p36'), 'p36/12.jpg', 'p36/12_t.jpg', 10, false, 'Hermosa finca urbana en La Ceja! — fotografía 11'),
  ((select id from inmuebles where ref = 'p36'), 'p36/19.jpg', 'p36/19_t.jpg', 11, false, 'Hermosa finca urbana en La Ceja! — fotografía 12'),
  ((select id from inmuebles where ref = 'p36'), 'p36/20.jpg', 'p36/20_t.jpg', 12, false, 'Hermosa finca urbana en La Ceja! — fotografía 13'),
  ((select id from inmuebles where ref = 'p36'), 'p36/21.jpg', 'p36/21_t.jpg', 13, false, 'Hermosa finca urbana en La Ceja! — fotografía 14'),
  ((select id from inmuebles where ref = 'p36'), 'p36/22.jpg', 'p36/22_t.jpg', 14, false, 'Hermosa finca urbana en La Ceja! — fotografía 15'),
  ((select id from inmuebles where ref = 'p36'), 'p36/23.jpg', 'p36/23_t.jpg', 15, false, 'Hermosa finca urbana en La Ceja! — fotografía 16'),
  ((select id from inmuebles where ref = 'p36'), 'p36/24.jpg', 'p36/24_t.jpg', 16, false, 'Hermosa finca urbana en La Ceja! — fotografía 17'),
  ((select id from inmuebles where ref = 'p36'), 'p36/26.jpg', 'p36/26_t.jpg', 17, false, 'Hermosa finca urbana en La Ceja! — fotografía 18'),
  ((select id from inmuebles where ref = 'p36'), 'p36/27.jpg', 'p36/27_t.jpg', 18, false, 'Hermosa finca urbana en La Ceja! — fotografía 19'),
  ((select id from inmuebles where ref = 'p36'), 'p36/28.jpg', 'p36/28_t.jpg', 19, false, 'Hermosa finca urbana en La Ceja! — fotografía 20'),
  ((select id from inmuebles where ref = 'p36'), 'p36/29.jpg', 'p36/29_t.jpg', 20, false, 'Hermosa finca urbana en La Ceja! — fotografía 21'),
  ((select id from inmuebles where ref = 'p36'), 'p36/10.jpg', 'p36/10_t.jpg', 21, false, 'Hermosa finca urbana en La Ceja! — fotografía 22'),
  ((select id from inmuebles where ref = 'p36'), 'p36/11.jpg', 'p36/11_t.jpg', 22, false, 'Hermosa finca urbana en La Ceja! — fotografía 23'),
  ((select id from inmuebles where ref = 'p36'), 'p36/13.jpg', 'p36/13_t.jpg', 23, false, 'Hermosa finca urbana en La Ceja! — fotografía 24'),
  ((select id from inmuebles where ref = 'p36'), 'p36/14.jpg', 'p36/14_t.jpg', 24, false, 'Hermosa finca urbana en La Ceja! — fotografía 25'),
  ((select id from inmuebles where ref = 'p36'), 'p36/17.jpg', 'p36/17_t.jpg', 25, false, 'Hermosa finca urbana en La Ceja! — fotografía 26'),
  ((select id from inmuebles where ref = 'p36'), 'p36/09.jpg', 'p36/09_t.jpg', 26, false, 'Hermosa finca urbana en La Ceja! — fotografía 27'),
  ((select id from inmuebles where ref = 'p36'), 'p36/15.jpg', 'p36/15_t.jpg', 27, false, 'Hermosa finca urbana en La Ceja! — fotografía 28'),
  ((select id from inmuebles where ref = 'p36'), 'p36/16.jpg', 'p36/16_t.jpg', 28, false, 'Hermosa finca urbana en La Ceja! — fotografía 29');

-- ─── p40 · HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p40', '8461116', 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS', '¡Oportunidad única! Hermosa finca con excelente ubicación, perfecta para quienes buscan tranquilidad, privacidad y comodidad. Con un área construida de 290 m² sobre un lote de 6.060 m², esta propiedad ofrece un espacio amplio y funcional. En su primer nivel, cuenta con un luminoso corredor, sala-comedor, cocina equipada, zona de ropas, y una habitación de servicio con baño completo. Además, dispone de un garaje cubierto, un closet de linos y dos habitaciones con vestier y baño completo cada una. El segundo nivel alberga la espectacular habitación principal, con vestier amplio, baño completo y ducha, además de un balcón con vista al entorno natural. La finca está ubicada en una zona exclusiva, rodeada de parcelaciones, lo que garantiza alta valorización y un excelente vecindario. El terreno es mayoritariamente plano, ideal para diversos usos, y la entrada es segura con portón electrónico. Además, cuenta con árboles frutales y nativos, una perrera, cámaras de seguridad y una acogedora zona de fogata para disfrutar en familia o con amigos. A tan solo 3 minutos de la vía principal y con servicio de agua veredal, en esta finca encuentras tu tranquilidad a pocos minutos de la ciudad. ¡Una propiedad única para invertir o vivir! ¡No dejes pasar esta oportunidad, contáctanos para más detalles!',
  'Finca', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  2650000000, 'La Ceja', 'San Antonio',
  290, 6060, 4, 4, 3,
  4, 2016, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Árboles frutales', 'Cochera / Garaje', 'Jardín', 'Parqueadero visitantes', 'Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Finca']::text[],
  'https://info.wasi.co/finca-venta-la-ceja-la-ceja/8461116', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p40');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p40'), 'p40/01.jpg', 'p40/01_t.jpg', 0, true, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 1'),
  ((select id from inmuebles where ref = 'p40'), 'p40/04.jpg', 'p40/04_t.jpg', 1, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 2'),
  ((select id from inmuebles where ref = 'p40'), 'p40/20.jpg', 'p40/20_t.jpg', 2, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 3'),
  ((select id from inmuebles where ref = 'p40'), 'p40/02.jpg', 'p40/02_t.jpg', 3, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 4'),
  ((select id from inmuebles where ref = 'p40'), 'p40/03.jpg', 'p40/03_t.jpg', 4, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 5'),
  ((select id from inmuebles where ref = 'p40'), 'p40/05.jpg', 'p40/05_t.jpg', 5, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 6'),
  ((select id from inmuebles where ref = 'p40'), 'p40/06.jpg', 'p40/06_t.jpg', 6, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 7'),
  ((select id from inmuebles where ref = 'p40'), 'p40/07.jpg', 'p40/07_t.jpg', 7, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 8'),
  ((select id from inmuebles where ref = 'p40'), 'p40/08.jpg', 'p40/08_t.jpg', 8, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 9'),
  ((select id from inmuebles where ref = 'p40'), 'p40/09.jpg', 'p40/09_t.jpg', 9, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 10'),
  ((select id from inmuebles where ref = 'p40'), 'p40/10.jpg', 'p40/10_t.jpg', 10, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 11'),
  ((select id from inmuebles where ref = 'p40'), 'p40/11.jpg', 'p40/11_t.jpg', 11, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 12'),
  ((select id from inmuebles where ref = 'p40'), 'p40/13.jpg', 'p40/13_t.jpg', 12, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 13'),
  ((select id from inmuebles where ref = 'p40'), 'p40/15.jpg', 'p40/15_t.jpg', 13, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 14'),
  ((select id from inmuebles where ref = 'p40'), 'p40/17.jpg', 'p40/17_t.jpg', 14, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 15'),
  ((select id from inmuebles where ref = 'p40'), 'p40/19.jpg', 'p40/19_t.jpg', 15, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 16'),
  ((select id from inmuebles where ref = 'p40'), 'p40/21.jpg', 'p40/21_t.jpg', 16, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 17'),
  ((select id from inmuebles where ref = 'p40'), 'p40/22.jpg', 'p40/22_t.jpg', 17, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 18'),
  ((select id from inmuebles where ref = 'p40'), 'p40/23.jpg', 'p40/23_t.jpg', 18, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 19'),
  ((select id from inmuebles where ref = 'p40'), 'p40/24.jpg', 'p40/24_t.jpg', 19, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 20'),
  ((select id from inmuebles where ref = 'p40'), 'p40/25.jpg', 'p40/25_t.jpg', 20, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 21'),
  ((select id from inmuebles where ref = 'p40'), 'p40/26.jpg', 'p40/26_t.jpg', 21, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 22'),
  ((select id from inmuebles where ref = 'p40'), 'p40/12.jpg', 'p40/12_t.jpg', 22, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 23'),
  ((select id from inmuebles where ref = 'p40'), 'p40/14.jpg', 'p40/14_t.jpg', 23, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 24'),
  ((select id from inmuebles where ref = 'p40'), 'p40/16.jpg', 'p40/16_t.jpg', 24, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 25'),
  ((select id from inmuebles where ref = 'p40'), 'p40/18.jpg', 'p40/18_t.jpg', 25, false, 'HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS — fotografía 26');

-- ─── p19 · Casa esquinera en venta en exclusiva unidad cerrada.
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p19', '9686086', 'Casa esquinera en venta en exclusiva unidad cerrada.', 'Hermosa casa esquinera ubicada en una unidad cerrada, ideal para quienes buscan comodidad, amplitud y seguridad. En el primer nivel cuenta con moderna cocina integral, amplia sala–comedor con excelente iluminación natural, baño social, zona de ropas independiente y garaje. En el segundo nivel encontrarás una cómoda habitación principal con vestier, baño privado y balcón; dos habitaciones auxiliares con clóset, baño y balcón; una tercera habitación con clóset y baño, además de un acogedor estudio, perfecto para oficina o zona de lectura. La unidad residencial ofrece vigilancia 24 horas, salón social, gimnasio, juegos infantiles y zona de mascotas, brindando un entorno tranquilo y completo para toda la familia. Una excelente oportunidad para vivir con confort, privacidad y todas las comodidades en un solo lugar',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  860000000, 'La Ceja', null,
  158, 82, 3, 4, 1,
  5, 2025, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Área Social', 'Centros comerciales', 'Cochera / Garaje', 'Jardín', 'Parqueadero visitantes', 'Parques cercanos', 'Patio', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada', 'Esquinera']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9686086', true, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p19');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p19'), 'p19/16.jpg', 'p19/16_t.jpg', 0, true, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 1'),
  ((select id from inmuebles where ref = 'p19'), 'p19/04.jpg', 'p19/04_t.jpg', 1, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 2'),
  ((select id from inmuebles where ref = 'p19'), 'p19/01.jpg', 'p19/01_t.jpg', 2, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 3'),
  ((select id from inmuebles where ref = 'p19'), 'p19/02.jpg', 'p19/02_t.jpg', 3, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 4'),
  ((select id from inmuebles where ref = 'p19'), 'p19/03.jpg', 'p19/03_t.jpg', 4, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 5'),
  ((select id from inmuebles where ref = 'p19'), 'p19/05.jpg', 'p19/05_t.jpg', 5, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 6'),
  ((select id from inmuebles where ref = 'p19'), 'p19/08.jpg', 'p19/08_t.jpg', 6, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 7'),
  ((select id from inmuebles where ref = 'p19'), 'p19/09.jpg', 'p19/09_t.jpg', 7, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 8'),
  ((select id from inmuebles where ref = 'p19'), 'p19/10.jpg', 'p19/10_t.jpg', 8, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 9'),
  ((select id from inmuebles where ref = 'p19'), 'p19/11.jpg', 'p19/11_t.jpg', 9, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 10'),
  ((select id from inmuebles where ref = 'p19'), 'p19/12.jpg', 'p19/12_t.jpg', 10, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 11'),
  ((select id from inmuebles where ref = 'p19'), 'p19/13.jpg', 'p19/13_t.jpg', 11, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 12'),
  ((select id from inmuebles where ref = 'p19'), 'p19/14.jpg', 'p19/14_t.jpg', 12, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 13'),
  ((select id from inmuebles where ref = 'p19'), 'p19/06.jpg', 'p19/06_t.jpg', 13, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 14'),
  ((select id from inmuebles where ref = 'p19'), 'p19/15.jpg', 'p19/15_t.jpg', 14, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 15'),
  ((select id from inmuebles where ref = 'p19'), 'p19/07.jpg', 'p19/07_t.jpg', 15, false, 'Casa esquinera en venta en exclusiva unidad cerrada. — fotografía 16');

-- ─── p24 · Hermosa casa esquinera en unidad abierta – Zona de alta valo
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p24', '9505533', 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización', 'Con amplios y cómodos espacios, excelente ubicación y rodeada de zona verde. Primer nivel: • Sala – comedor • Garaje con motor eléctrico • Habitación con clóset • Baño completo • Zona de ropas • Grandes ventanales con salida hacia la zona verde Segundo nivel: • 3 habitaciones (principal con baño exterior y balcón) • Sala de estar o estudio • Baño compartido para las otras 2 habitaciones • Una habitación adicional con balcón y clóset',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  825000000, 'La Ceja', null,
  150, null, 5, 4, 1,
  4, 2025, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Cochera / Garaje', 'Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta', 'Esquinera']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9505533', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p24');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p24'), 'p24/09.jpg', 'p24/09_t.jpg', 0, true, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 1'),
  ((select id from inmuebles where ref = 'p24'), 'p24/01.jpg', 'p24/01_t.jpg', 1, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 2'),
  ((select id from inmuebles where ref = 'p24'), 'p24/02.jpg', 'p24/02_t.jpg', 2, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 3'),
  ((select id from inmuebles where ref = 'p24'), 'p24/04.jpg', 'p24/04_t.jpg', 3, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 4'),
  ((select id from inmuebles where ref = 'p24'), 'p24/05.jpg', 'p24/05_t.jpg', 4, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 5'),
  ((select id from inmuebles where ref = 'p24'), 'p24/06.jpg', 'p24/06_t.jpg', 5, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 6'),
  ((select id from inmuebles where ref = 'p24'), 'p24/07.jpg', 'p24/07_t.jpg', 6, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 7'),
  ((select id from inmuebles where ref = 'p24'), 'p24/10.jpg', 'p24/10_t.jpg', 7, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 8'),
  ((select id from inmuebles where ref = 'p24'), 'p24/12.jpg', 'p24/12_t.jpg', 8, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 9'),
  ((select id from inmuebles where ref = 'p24'), 'p24/14.jpg', 'p24/14_t.jpg', 9, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 10'),
  ((select id from inmuebles where ref = 'p24'), 'p24/03.jpg', 'p24/03_t.jpg', 10, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 11'),
  ((select id from inmuebles where ref = 'p24'), 'p24/08.jpg', 'p24/08_t.jpg', 11, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 12'),
  ((select id from inmuebles where ref = 'p24'), 'p24/11.jpg', 'p24/11_t.jpg', 12, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 13'),
  ((select id from inmuebles where ref = 'p24'), 'p24/13.jpg', 'p24/13_t.jpg', 13, false, 'Hermosa casa esquinera en unidad abierta – Zona de alta valorización — fotografía 14');

-- ─── p42 · VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p42', '8108623', 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA', 'Se vende Casa Medianera en Unidad Cerrada con portería 24 horas, en el primer nivel cuenta con garaje con motor eléctrico, sala - comedor amplio, cocina integral moderna, baño social, cuarto útil y zona de ropas. En el segundo nivel, cuenta con 4 habitaciones, la primera es una habitación principal con Closet, baño, balcón, la segunda es una habitación con closet y baño, tercera habitación con closet y baño, cuarta habitación con closet y una terraza. Excelente ubicación, ubicada cerca al centro comercial Viva La Ceja, la unidad cuenta con salón social y juegos para niños, se encuentra cerca a zonas verdes, supermercados, farmacias, transporte público y locación tranquila para vivir.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  990000000, 'La Ceja', null,
  184, null, 4, 4, 1,
  5, 2010, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica', 'Turco']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Colegios / Universidades', 'Parques cercanos', 'Portería / Recepción', 'Terraza', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes', 'Salón Comunal']::text[], array['Venta', 'Unidad Cerrada', 'Portería 24h']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/8108623', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p42');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p42'), 'p42/01.jpg', 'p42/01_t.jpg', 0, true, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 1'),
  ((select id from inmuebles where ref = 'p42'), 'p42/04.jpg', 'p42/04_t.jpg', 1, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 2'),
  ((select id from inmuebles where ref = 'p42'), 'p42/13.jpg', 'p42/13_t.jpg', 2, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 3'),
  ((select id from inmuebles where ref = 'p42'), 'p42/02.jpg', 'p42/02_t.jpg', 3, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 4'),
  ((select id from inmuebles where ref = 'p42'), 'p42/03.jpg', 'p42/03_t.jpg', 4, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 5'),
  ((select id from inmuebles where ref = 'p42'), 'p42/05.jpg', 'p42/05_t.jpg', 5, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 6'),
  ((select id from inmuebles where ref = 'p42'), 'p42/06.jpg', 'p42/06_t.jpg', 6, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 7'),
  ((select id from inmuebles where ref = 'p42'), 'p42/07.jpg', 'p42/07_t.jpg', 7, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 8'),
  ((select id from inmuebles where ref = 'p42'), 'p42/09.jpg', 'p42/09_t.jpg', 8, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 9'),
  ((select id from inmuebles where ref = 'p42'), 'p42/10.jpg', 'p42/10_t.jpg', 9, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 10'),
  ((select id from inmuebles where ref = 'p42'), 'p42/11.jpg', 'p42/11_t.jpg', 10, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 11'),
  ((select id from inmuebles where ref = 'p42'), 'p42/12.jpg', 'p42/12_t.jpg', 11, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 12'),
  ((select id from inmuebles where ref = 'p42'), 'p42/14.jpg', 'p42/14_t.jpg', 12, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 13'),
  ((select id from inmuebles where ref = 'p42'), 'p42/17.jpg', 'p42/17_t.jpg', 13, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 14'),
  ((select id from inmuebles where ref = 'p42'), 'p42/22.jpg', 'p42/22_t.jpg', 14, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 15'),
  ((select id from inmuebles where ref = 'p42'), 'p42/23.jpg', 'p42/23_t.jpg', 15, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 16'),
  ((select id from inmuebles where ref = 'p42'), 'p42/24.jpg', 'p42/24_t.jpg', 16, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 17'),
  ((select id from inmuebles where ref = 'p42'), 'p42/08.jpg', 'p42/08_t.jpg', 17, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 18'),
  ((select id from inmuebles where ref = 'p42'), 'p42/15.jpg', 'p42/15_t.jpg', 18, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 19'),
  ((select id from inmuebles where ref = 'p42'), 'p42/16.jpg', 'p42/16_t.jpg', 19, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 20'),
  ((select id from inmuebles where ref = 'p42'), 'p42/18.jpg', 'p42/18_t.jpg', 20, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 21'),
  ((select id from inmuebles where ref = 'p42'), 'p42/19.jpg', 'p42/19_t.jpg', 21, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 22'),
  ((select id from inmuebles where ref = 'p42'), 'p42/20.jpg', 'p42/20_t.jpg', 22, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 23'),
  ((select id from inmuebles where ref = 'p42'), 'p42/21.jpg', 'p42/21_t.jpg', 23, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 24');

-- ─── p18 · Apartamento en venta – 5° piso en unidad cerrada
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p18', '9704253', 'Apartamento en venta – 5° piso en unidad cerrada', 'Moderno y funcional apartamento ubicado en un quinto piso, dentro de unidad residencial cerrada. Cuenta con elegante cocina integral, sala–comedor con acceso a un amplio balcón, habitación principal con vestier, baño privado y balcón, dos habitaciones adicionales con clóset, baño completo con ducha para las habitaciones auxiliares y zona de ropas independiente. Incluye parqueadero y cuarto útil, ideal para almacenamiento y organización. 📍 Excelente ubicación: cerca del Centro Comercial Viva La Ceja, Tiendas D1, panaderías, comercio y zonas de fácil acceso. Un espacio perfecto para vivir con comodidad, tranquilidad y alta valorización.',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  570000000, 'La Ceja', null,
  75.5, null, 3, 2, 1,
  4, 2024, 5, true,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Ascensor', 'Centros comerciales', 'Garaje', 'Parques cercanos', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9704253', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p18');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p18'), 'p18/07.jpg', 'p18/07_t.jpg', 0, true, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 1'),
  ((select id from inmuebles where ref = 'p18'), 'p18/01.jpg', 'p18/01_t.jpg', 1, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 2'),
  ((select id from inmuebles where ref = 'p18'), 'p18/11.jpg', 'p18/11_t.jpg', 2, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 3'),
  ((select id from inmuebles where ref = 'p18'), 'p18/02.jpg', 'p18/02_t.jpg', 3, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 4'),
  ((select id from inmuebles where ref = 'p18'), 'p18/03.jpg', 'p18/03_t.jpg', 4, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 5'),
  ((select id from inmuebles where ref = 'p18'), 'p18/04.jpg', 'p18/04_t.jpg', 5, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 6'),
  ((select id from inmuebles where ref = 'p18'), 'p18/05.jpg', 'p18/05_t.jpg', 6, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 7'),
  ((select id from inmuebles where ref = 'p18'), 'p18/06.jpg', 'p18/06_t.jpg', 7, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 8'),
  ((select id from inmuebles where ref = 'p18'), 'p18/08.jpg', 'p18/08_t.jpg', 8, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 9'),
  ((select id from inmuebles where ref = 'p18'), 'p18/10.jpg', 'p18/10_t.jpg', 9, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 10'),
  ((select id from inmuebles where ref = 'p18'), 'p18/12.jpg', 'p18/12_t.jpg', 10, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 11'),
  ((select id from inmuebles where ref = 'p18'), 'p18/14.jpg', 'p18/14_t.jpg', 11, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 12'),
  ((select id from inmuebles where ref = 'p18'), 'p18/15.jpg', 'p18/15_t.jpg', 12, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 13'),
  ((select id from inmuebles where ref = 'p18'), 'p18/16.jpg', 'p18/16_t.jpg', 13, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 14'),
  ((select id from inmuebles where ref = 'p18'), 'p18/17.jpg', 'p18/17_t.jpg', 14, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 15'),
  ((select id from inmuebles where ref = 'p18'), 'p18/09.jpg', 'p18/09_t.jpg', 15, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 16'),
  ((select id from inmuebles where ref = 'p18'), 'p18/13.jpg', 'p18/13_t.jpg', 16, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 17'),
  ((select id from inmuebles where ref = 'p18'), 'p18/18.jpg', 'p18/18_t.jpg', 17, false, 'Apartamento en venta – 5° piso en unidad cerrada — fotografía 18');

-- ─── p21 · Hermoso apartamento en 5° piso, unidad cerrada
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p21', '9568711', 'Hermoso apartamento en 5° piso, unidad cerrada', 'Disfruta del confort y el estilo en este apartamento de 74 m², ubicado en un quinto piso con doble altura, que brinda amplitud, elegancia y una excelente entrada de luz natural. Distribución: 3 alcobas con clóset en todas las habitaciones. 2 baños completos con acabados modernos. Sala–comedor amplia con excelente iluminación. Balcón con vista despejada. Cocina integral y zona de ropas independiente. Parqueadero. Zonas comunes: Zona de mascotas. Sendero peatonal y amplias zonas verdes. Espacio co–working. Salón social. Sauna y turco. Gimnasio completamente dotado. Juegos infantiles. Zona para bicicletas. Ubicación privilegiada: Se encuentra cerca a la Terminal de Transporte, la Unidad Deportiva y la Plaza de Mercado, con fácil acceso a transporte público, colegio, zonas comerciales y servicios. Este apartamento es la combinación perfecta entre comodidad, modernidad y ubicación, ideal para vivir o invertir.',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  540000000, 'La Ceja', null,
  74, null, 3, 2, 1,
  4, 2026, 5, true,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Ascensor', 'Colegios / Universidades', 'Garaje', 'Gimnasio', 'Parques cercanos', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9568711', true, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p21');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p21'), 'p21/05.jpg', 'p21/05_t.jpg', 0, true, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 1'),
  ((select id from inmuebles where ref = 'p21'), 'p21/02.jpg', 'p21/02_t.jpg', 1, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 2'),
  ((select id from inmuebles where ref = 'p21'), 'p21/09.jpg', 'p21/09_t.jpg', 2, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 3'),
  ((select id from inmuebles where ref = 'p21'), 'p21/01.jpg', 'p21/01_t.jpg', 3, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 4'),
  ((select id from inmuebles where ref = 'p21'), 'p21/03.jpg', 'p21/03_t.jpg', 4, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 5'),
  ((select id from inmuebles where ref = 'p21'), 'p21/04.jpg', 'p21/04_t.jpg', 5, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 6'),
  ((select id from inmuebles where ref = 'p21'), 'p21/06.jpg', 'p21/06_t.jpg', 6, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 7'),
  ((select id from inmuebles where ref = 'p21'), 'p21/07.jpg', 'p21/07_t.jpg', 7, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 8'),
  ((select id from inmuebles where ref = 'p21'), 'p21/08.jpg', 'p21/08_t.jpg', 8, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 9'),
  ((select id from inmuebles where ref = 'p21'), 'p21/11.jpg', 'p21/11_t.jpg', 9, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 10'),
  ((select id from inmuebles where ref = 'p21'), 'p21/12.jpg', 'p21/12_t.jpg', 10, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 11'),
  ((select id from inmuebles where ref = 'p21'), 'p21/13.jpg', 'p21/13_t.jpg', 11, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 12'),
  ((select id from inmuebles where ref = 'p21'), 'p21/14.jpg', 'p21/14_t.jpg', 12, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 13'),
  ((select id from inmuebles where ref = 'p21'), 'p21/15.jpg', 'p21/15_t.jpg', 13, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 14'),
  ((select id from inmuebles where ref = 'p21'), 'p21/16.jpg', 'p21/16_t.jpg', 14, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 15'),
  ((select id from inmuebles where ref = 'p21'), 'p21/17.jpg', 'p21/17_t.jpg', 15, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 16'),
  ((select id from inmuebles where ref = 'p21'), 'p21/10.jpg', 'p21/10_t.jpg', 16, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 17'),
  ((select id from inmuebles where ref = 'p21'), 'p21/18.jpg', 'p21/18_t.jpg', 17, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 18'),
  ((select id from inmuebles where ref = 'p21'), 'p21/19.jpg', 'p21/19_t.jpg', 18, false, 'Hermoso apartamento en 5° piso, unidad cerrada — fotografía 19');

-- ─── p13 · CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p13', '9818230', 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4', 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 Excelente oportunidad en unidad abierta, ubicada en un sector tranquilo y de alta valorización, cerca al Centro Comercial Viva. Área construida: 136 m² aprox. Estrato: 4 Valor: $690.000.000 Distribución: Primer nivel: Cocina Sala comedor amplia Baño social Zona de ropas Garaje con motor eléctrico Segundo nivel: Habitación principal con Vestier, baño privado y balcón Segunda habitación con clóset y baño Tercera habitación con clóset Baño completo adicional con ducha Excelente ubicación, cómodos espacios y entorno ideal para vivir en familia.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  690000000, 'La Ceja', null,
  136, null, 3, 3, 1,
  4, 2023, null, null,
  array['Agua', 'Balcón', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Electricidad', 'Suelo de cerámica / mármol', 'Unifamiliar', 'Vista panorámica', 'Zona de lavandería']::text[], array['Acceso pavimentado', 'Centros comerciales', 'Cerca zona urbana', 'Colegios / Universidades', 'Garaje', 'Parques cercanos', 'Trans. público cercano', 'Zona residencial']::text[], array['Venta', 'Unidad Abierta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9818230', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p13');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p13'), 'p13/14.jpg', 'p13/14_t.jpg', 0, true, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 1'),
  ((select id from inmuebles where ref = 'p13'), 'p13/01.jpg', 'p13/01_t.jpg', 1, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 2'),
  ((select id from inmuebles where ref = 'p13'), 'p13/06.jpg', 'p13/06_t.jpg', 2, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 3'),
  ((select id from inmuebles where ref = 'p13'), 'p13/02.jpg', 'p13/02_t.jpg', 3, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 4'),
  ((select id from inmuebles where ref = 'p13'), 'p13/03.jpg', 'p13/03_t.jpg', 4, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 5'),
  ((select id from inmuebles where ref = 'p13'), 'p13/04.jpg', 'p13/04_t.jpg', 5, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 6'),
  ((select id from inmuebles where ref = 'p13'), 'p13/05.jpg', 'p13/05_t.jpg', 6, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 7'),
  ((select id from inmuebles where ref = 'p13'), 'p13/07.jpg', 'p13/07_t.jpg', 7, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 8'),
  ((select id from inmuebles where ref = 'p13'), 'p13/09.jpg', 'p13/09_t.jpg', 8, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 9'),
  ((select id from inmuebles where ref = 'p13'), 'p13/10.jpg', 'p13/10_t.jpg', 9, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 10'),
  ((select id from inmuebles where ref = 'p13'), 'p13/11.jpg', 'p13/11_t.jpg', 10, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 11'),
  ((select id from inmuebles where ref = 'p13'), 'p13/13.jpg', 'p13/13_t.jpg', 11, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 12'),
  ((select id from inmuebles where ref = 'p13'), 'p13/15.jpg', 'p13/15_t.jpg', 12, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 13'),
  ((select id from inmuebles where ref = 'p13'), 'p13/17.jpg', 'p13/17_t.jpg', 13, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 14'),
  ((select id from inmuebles where ref = 'p13'), 'p13/18.jpg', 'p13/18_t.jpg', 14, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 15'),
  ((select id from inmuebles where ref = 'p13'), 'p13/08.jpg', 'p13/08_t.jpg', 15, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 16'),
  ((select id from inmuebles where ref = 'p13'), 'p13/12.jpg', 'p13/12_t.jpg', 16, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 17'),
  ((select id from inmuebles where ref = 'p13'), 'p13/16.jpg', 'p13/16_t.jpg', 17, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 18'),
  ((select id from inmuebles where ref = 'p13'), 'p13/19.jpg', 'p13/19_t.jpg', 18, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 19'),
  ((select id from inmuebles where ref = 'p13'), 'p13/20.jpg', 'p13/20_t.jpg', 19, false, 'CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 — fotografía 20');

-- ─── p30 · Venta de apartamento dúplex en La Ceja, Antioquia.
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p30', '9313308', 'Venta de apartamento dúplex en La Ceja, Antioquia.', 'Ubicado en un sector tranquilo y con excelente valorización. El apartamento se encuentra en unidad abierta, en un tercer piso, con espacios amplios y buena iluminación natural. Área construida: 78 m² Precio: $430.000.000 Distribución: • Dos habitaciones, una de ellas con clóset y baño privado • Baño social completo • Sala y comedor • Cocina amplia • Zona de ropas independiente • Balcón • Dúplex, con excelente distribución de espacios Ideal para quienes buscan tranquilidad, amplitud y comodidad en una zona residencial. Interesados pueden comunicarse para más información o agendar una visita',
  'Dúplex', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  430000000, 'La Ceja', null,
  78, null, 2, 3, null,
  3, 2025, 3, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta', 'Dúplex']::text[],
  'https://info.wasi.co/duplex-venta-la-ceja-la-ceja/9313308', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p30');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p30'), 'p30/02.jpg', 'p30/02_t.jpg', 0, true, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 1'),
  ((select id from inmuebles where ref = 'p30'), 'p30/07.jpg', 'p30/07_t.jpg', 1, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 2'),
  ((select id from inmuebles where ref = 'p30'), 'p30/04.jpg', 'p30/04_t.jpg', 2, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 3'),
  ((select id from inmuebles where ref = 'p30'), 'p30/01.jpg', 'p30/01_t.jpg', 3, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 4'),
  ((select id from inmuebles where ref = 'p30'), 'p30/03.jpg', 'p30/03_t.jpg', 4, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 5'),
  ((select id from inmuebles where ref = 'p30'), 'p30/05.jpg', 'p30/05_t.jpg', 5, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 6'),
  ((select id from inmuebles where ref = 'p30'), 'p30/06.jpg', 'p30/06_t.jpg', 6, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 7'),
  ((select id from inmuebles where ref = 'p30'), 'p30/09.jpg', 'p30/09_t.jpg', 7, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 8'),
  ((select id from inmuebles where ref = 'p30'), 'p30/10.jpg', 'p30/10_t.jpg', 8, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 9'),
  ((select id from inmuebles where ref = 'p30'), 'p30/11.jpg', 'p30/11_t.jpg', 9, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 10'),
  ((select id from inmuebles where ref = 'p30'), 'p30/08.jpg', 'p30/08_t.jpg', 10, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 11'),
  ((select id from inmuebles where ref = 'p30'), 'p30/12.jpg', 'p30/12_t.jpg', 11, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 12'),
  ((select id from inmuebles where ref = 'p30'), 'p30/13.jpg', 'p30/13_t.jpg', 12, false, 'Venta de apartamento dúplex en La Ceja, Antioquia. — fotografía 13');

-- ─── p34 · Casa en Unidad Cerrada con Portería 24h
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p34', '9363658', 'Casa en Unidad Cerrada con Portería 24h', '¡Tu nuevo hogar te espera! Esta hermosa casa medianera, ubicada en una tranquila y segura unidad cerrada, ofrece todas las comodidades que necesitas para vivir con tranquilidad y confort. Cuenta con portería 24 horas, zona de juegos infantiles y salón social, perfecto para compartir momentos especiales en comunidad. Distribución de la casa: 🔹 Primer Nivel: Amplia sala-comedor con excelente iluminación natural Cocina integral moderna Baño social Zona de ropas independiente Patio Garaje privado 🔹 Segundo Nivel: Habitación principal con balcón, vestier y baño privado 2 habitaciones auxiliares con clóset Baño auxiliar completo Estudio ideal para teletrabajo o zona de lectura ¡Espacios funcionales y acogedores pensados para tu bienestar y el de tu familia! 📍 Ubicación privilegiada cerca de transporte, colegios y zonas comerciales.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  690000000, 'La Ceja', null,
  136, null, 3, 4, 1,
  5, 2024, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Parqueadero visitantes', 'Parques cercanos', 'Patio', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada', 'Portería 24h']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9363658', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p34');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p34'), 'p34/01.jpg', 'p34/01_t.jpg', 0, true, 'Casa en Unidad Cerrada con Portería 24h — fotografía 1'),
  ((select id from inmuebles where ref = 'p34'), 'p34/04.jpg', 'p34/04_t.jpg', 1, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 2'),
  ((select id from inmuebles where ref = 'p34'), 'p34/15.jpg', 'p34/15_t.jpg', 2, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 3'),
  ((select id from inmuebles where ref = 'p34'), 'p34/02.jpg', 'p34/02_t.jpg', 3, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 4'),
  ((select id from inmuebles where ref = 'p34'), 'p34/03.jpg', 'p34/03_t.jpg', 4, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 5'),
  ((select id from inmuebles where ref = 'p34'), 'p34/05.jpg', 'p34/05_t.jpg', 5, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 6'),
  ((select id from inmuebles where ref = 'p34'), 'p34/06.jpg', 'p34/06_t.jpg', 6, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 7'),
  ((select id from inmuebles where ref = 'p34'), 'p34/08.jpg', 'p34/08_t.jpg', 7, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 8'),
  ((select id from inmuebles where ref = 'p34'), 'p34/10.jpg', 'p34/10_t.jpg', 8, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 9'),
  ((select id from inmuebles where ref = 'p34'), 'p34/12.jpg', 'p34/12_t.jpg', 9, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 10'),
  ((select id from inmuebles where ref = 'p34'), 'p34/17.jpg', 'p34/17_t.jpg', 10, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 11'),
  ((select id from inmuebles where ref = 'p34'), 'p34/07.jpg', 'p34/07_t.jpg', 11, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 12'),
  ((select id from inmuebles where ref = 'p34'), 'p34/09.jpg', 'p34/09_t.jpg', 12, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 13'),
  ((select id from inmuebles where ref = 'p34'), 'p34/11.jpg', 'p34/11_t.jpg', 13, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 14'),
  ((select id from inmuebles where ref = 'p34'), 'p34/13.jpg', 'p34/13_t.jpg', 14, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 15'),
  ((select id from inmuebles where ref = 'p34'), 'p34/14.jpg', 'p34/14_t.jpg', 15, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 16'),
  ((select id from inmuebles where ref = 'p34'), 'p34/16.jpg', 'p34/16_t.jpg', 16, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 17'),
  ((select id from inmuebles where ref = 'p34'), 'p34/18.jpg', 'p34/18_t.jpg', 17, false, 'Casa en Unidad Cerrada con Portería 24h — fotografía 18');

-- ─── p37 · Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo!
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p37', '8489933', 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo!', '📏 Lote: 1.683,5 m² 🏡 Construida: 430 m² 💰 Precio amoblada: $1.550.000.000 Sin amoblar: $1.500.000.000 Distribución: Exteriores y Parqueadero: Detalles y Acabados: 🔹 Pisos SPC vinilo clic y piedra natural en patios y duchas 🔹 Grifería italiana en cascada 🔹 Ventanas, puertas y muebles en roble 🔹 Enchapes en mandalas español 🔹 Calentador Bosch e hidroflow 📞 Contáctanos y agenda tu visita!',
  'Finca', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  1500000000, 'La Ceja', null,
  430, 1683, 3, 5, 5,
  5, 2024, null, null,
  array['Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Vista panorámica', 'Chimenea', 'Turco']::text[], array['Garaje', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Campestre', 'Amoblada']::text[],
  'https://info.wasi.co/finca-venta-la-ceja-la-ceja/8489933', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p37');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p37'), 'p37/01.jpg', 'p37/01_t.jpg', 0, true, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 1'),
  ((select id from inmuebles where ref = 'p37'), 'p37/14.jpg', 'p37/14_t.jpg', 1, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 2'),
  ((select id from inmuebles where ref = 'p37'), 'p37/02.jpg', 'p37/02_t.jpg', 2, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 3'),
  ((select id from inmuebles where ref = 'p37'), 'p37/03.jpg', 'p37/03_t.jpg', 3, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 4'),
  ((select id from inmuebles where ref = 'p37'), 'p37/04.jpg', 'p37/04_t.jpg', 4, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 5'),
  ((select id from inmuebles where ref = 'p37'), 'p37/05.jpg', 'p37/05_t.jpg', 5, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 6'),
  ((select id from inmuebles where ref = 'p37'), 'p37/06.jpg', 'p37/06_t.jpg', 6, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 7'),
  ((select id from inmuebles where ref = 'p37'), 'p37/08.jpg', 'p37/08_t.jpg', 7, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 8'),
  ((select id from inmuebles where ref = 'p37'), 'p37/09.jpg', 'p37/09_t.jpg', 8, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 9'),
  ((select id from inmuebles where ref = 'p37'), 'p37/10.jpg', 'p37/10_t.jpg', 9, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 10'),
  ((select id from inmuebles where ref = 'p37'), 'p37/12.jpg', 'p37/12_t.jpg', 10, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 11'),
  ((select id from inmuebles where ref = 'p37'), 'p37/13.jpg', 'p37/13_t.jpg', 11, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 12'),
  ((select id from inmuebles where ref = 'p37'), 'p37/15.jpg', 'p37/15_t.jpg', 12, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 13'),
  ((select id from inmuebles where ref = 'p37'), 'p37/17.jpg', 'p37/17_t.jpg', 13, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 14'),
  ((select id from inmuebles where ref = 'p37'), 'p37/18.jpg', 'p37/18_t.jpg', 14, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 15'),
  ((select id from inmuebles where ref = 'p37'), 'p37/19.jpg', 'p37/19_t.jpg', 15, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 16'),
  ((select id from inmuebles where ref = 'p37'), 'p37/21.jpg', 'p37/21_t.jpg', 16, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 17'),
  ((select id from inmuebles where ref = 'p37'), 'p37/23.jpg', 'p37/23_t.jpg', 17, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 18'),
  ((select id from inmuebles where ref = 'p37'), 'p37/24.jpg', 'p37/24_t.jpg', 18, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 19'),
  ((select id from inmuebles where ref = 'p37'), 'p37/25.jpg', 'p37/25_t.jpg', 19, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 20'),
  ((select id from inmuebles where ref = 'p37'), 'p37/26.jpg', 'p37/26_t.jpg', 20, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 21'),
  ((select id from inmuebles where ref = 'p37'), 'p37/27.jpg', 'p37/27_t.jpg', 21, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 22'),
  ((select id from inmuebles where ref = 'p37'), 'p37/28.jpg', 'p37/28_t.jpg', 22, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 23'),
  ((select id from inmuebles where ref = 'p37'), 'p37/07.jpg', 'p37/07_t.jpg', 23, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 24'),
  ((select id from inmuebles where ref = 'p37'), 'p37/11.jpg', 'p37/11_t.jpg', 24, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 25'),
  ((select id from inmuebles where ref = 'p37'), 'p37/16.jpg', 'p37/16_t.jpg', 25, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 26'),
  ((select id from inmuebles where ref = 'p37'), 'p37/20.jpg', 'p37/20_t.jpg', 26, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 27'),
  ((select id from inmuebles where ref = 'p37'), 'p37/22.jpg', 'p37/22_t.jpg', 27, false, 'Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo! — fotografía 28');

-- ─── p38 · ¡Tu refugio en la naturaleza te espera! Finca en unidad cerr
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p38', '8481827', '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada.', 'Vive la experiencia de una propiedad única, donde la comodidad y la tranquilidad del campo se combinan a la perfección. Esta hermosa finca, ubicada en una exclusiva unidad cerrada, te ofrece el espacio, la seguridad y el ambiente natural que siempre has soñado. Características de la propiedad: Área total del lote: 408 m² Área construida: 270 m² Precio: $1,090 millones (negociables) Distribución y espacios: Primer nivel: Sala de video para disfrutar de tus momentos de ocio Sala de estar amplia y luminosa, ideal para relajarte Cocina amplia con suficiente espacio para crear tus mejores platos Comedor que conecta con el jardín Baño social moderno y funcional Cuarto útil y zona de ropas discretos y bien ubicados Segundo nivel: Estudio perfecto para oficina o lectura Habitación principal con un gran clóset, balcón privado y baño en suite Habitación secundaria con clóset y baño privado Mandarda con baño y clóset, perfecta para visitas o almacenamiento adicional Exteriores: Jardín privado rodeado de naturaleza Amplia zona verde para disfrutar al aire libre Acceso a un hermoso bosque campestre dentro de la unidad La unidad cerrada ofrece: Seguridad 24/7, garantizando tu tranquilidad Zona húmeda para disfrutar con familia y amigos',
  'Finca', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  1090000000, 'La Ceja', null,
  270, 408, 3, 4, null,
  5, 2016, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica', 'Chimenea']::text[], array['Garaje', 'Jardín', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes', 'Portería / Recepción', 'Urbanización Cerrada']::text[], array['Venta', 'Unidad Cerrada', 'Campestre']::text[],
  'https://info.wasi.co/finca-venta-la-ceja-la-ceja/8481827', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p38');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p38'), 'p38/21.jpg', 'p38/21_t.jpg', 0, true, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 1'),
  ((select id from inmuebles where ref = 'p38'), 'p38/12.jpg', 'p38/12_t.jpg', 1, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 2'),
  ((select id from inmuebles where ref = 'p38'), 'p38/04.jpg', 'p38/04_t.jpg', 2, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 3'),
  ((select id from inmuebles where ref = 'p38'), 'p38/01.jpg', 'p38/01_t.jpg', 3, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 4'),
  ((select id from inmuebles where ref = 'p38'), 'p38/02.jpg', 'p38/02_t.jpg', 4, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 5'),
  ((select id from inmuebles where ref = 'p38'), 'p38/03.jpg', 'p38/03_t.jpg', 5, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 6'),
  ((select id from inmuebles where ref = 'p38'), 'p38/05.jpg', 'p38/05_t.jpg', 6, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 7'),
  ((select id from inmuebles where ref = 'p38'), 'p38/06.jpg', 'p38/06_t.jpg', 7, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 8'),
  ((select id from inmuebles where ref = 'p38'), 'p38/07.jpg', 'p38/07_t.jpg', 8, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 9'),
  ((select id from inmuebles where ref = 'p38'), 'p38/09.jpg', 'p38/09_t.jpg', 9, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 10'),
  ((select id from inmuebles where ref = 'p38'), 'p38/13.jpg', 'p38/13_t.jpg', 10, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 11'),
  ((select id from inmuebles where ref = 'p38'), 'p38/14.jpg', 'p38/14_t.jpg', 11, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 12'),
  ((select id from inmuebles where ref = 'p38'), 'p38/19.jpg', 'p38/19_t.jpg', 12, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 13'),
  ((select id from inmuebles where ref = 'p38'), 'p38/20.jpg', 'p38/20_t.jpg', 13, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 14'),
  ((select id from inmuebles where ref = 'p38'), 'p38/22.jpg', 'p38/22_t.jpg', 14, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 15'),
  ((select id from inmuebles where ref = 'p38'), 'p38/23.jpg', 'p38/23_t.jpg', 15, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 16'),
  ((select id from inmuebles where ref = 'p38'), 'p38/24.jpg', 'p38/24_t.jpg', 16, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 17'),
  ((select id from inmuebles where ref = 'p38'), 'p38/25.jpg', 'p38/25_t.jpg', 17, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 18'),
  ((select id from inmuebles where ref = 'p38'), 'p38/15.jpg', 'p38/15_t.jpg', 18, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 19'),
  ((select id from inmuebles where ref = 'p38'), 'p38/18.jpg', 'p38/18_t.jpg', 19, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 20'),
  ((select id from inmuebles where ref = 'p38'), 'p38/08.jpg', 'p38/08_t.jpg', 20, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 21'),
  ((select id from inmuebles where ref = 'p38'), 'p38/10.jpg', 'p38/10_t.jpg', 21, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 22'),
  ((select id from inmuebles where ref = 'p38'), 'p38/11.jpg', 'p38/11_t.jpg', 22, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 23'),
  ((select id from inmuebles where ref = 'p38'), 'p38/16.jpg', 'p38/16_t.jpg', 23, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 24'),
  ((select id from inmuebles where ref = 'p38'), 'p38/17.jpg', 'p38/17_t.jpg', 24, false, '¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada. — fotografía 25');

-- ─── p17 · Finca ubicada en el Carmen de Viboral, terreno totalmente pl
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p17', '9742890', 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano', 'Descubre esta acogedora finca ubicada en una zona de excelente valorización en El Carmen de Viboral. Su terreno totalmente plano y su privilegiada ubicación la convierten en una oportunidad ideal para vivienda o descanso. Características generales: -Área del lote: 1.200 m² -Área construida: 110 m² -Deck techado: 50 m² -Parqueadero -Árboles frutales -Dos aguas propias (Mantenimiento mensual: $60.000) Distribución: Primer piso: -Sala – comedor -Cocina integral -2 habitaciones con clóset -1 baño social completo -Deck amplio y techado, ideal para el disfrute familiar Segundo piso: -Habitación principal con baño privado -Balcón con vista natural Una propiedad que combina comodidad, naturaleza y tranquilidad, perfecta para quienes buscan calidad de vida en un entorno campestre con fácil acceso.',
  'Finca', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  1050000000, 'El Carmen de Viboral', null,
  110, 1200, 3, 2, 3,
  4, 2020, null, null,
  array['Agua', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Electricidad', 'Vista panorámica']::text[], array['Acceso pavimentado', 'Árboles frutales', 'Cerca zona urbana', 'Garaje', 'Jardín', 'Parqueadero visitantes', 'Zona campestre', 'Zonas verdes']::text[], array['Venta', 'Finca', 'Campestre']::text[],
  'https://info.wasi.co/finca-venta-parque-principal-el-carmen-de-viboral-el-carmen-de-viboral/9742890', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p17');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p17'), 'p17/02.jpg', 'p17/02_t.jpg', 0, true, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 1'),
  ((select id from inmuebles where ref = 'p17'), 'p17/01.jpg', 'p17/01_t.jpg', 1, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 2'),
  ((select id from inmuebles where ref = 'p17'), 'p17/14.jpg', 'p17/14_t.jpg', 2, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 3'),
  ((select id from inmuebles where ref = 'p17'), 'p17/03.jpg', 'p17/03_t.jpg', 3, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 4'),
  ((select id from inmuebles where ref = 'p17'), 'p17/04.jpg', 'p17/04_t.jpg', 4, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 5'),
  ((select id from inmuebles where ref = 'p17'), 'p17/05.jpg', 'p17/05_t.jpg', 5, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 6'),
  ((select id from inmuebles where ref = 'p17'), 'p17/06.jpg', 'p17/06_t.jpg', 6, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 7'),
  ((select id from inmuebles where ref = 'p17'), 'p17/07.jpg', 'p17/07_t.jpg', 7, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 8'),
  ((select id from inmuebles where ref = 'p17'), 'p17/08.jpg', 'p17/08_t.jpg', 8, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 9'),
  ((select id from inmuebles where ref = 'p17'), 'p17/10.jpg', 'p17/10_t.jpg', 9, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 10'),
  ((select id from inmuebles where ref = 'p17'), 'p17/11.jpg', 'p17/11_t.jpg', 10, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 11'),
  ((select id from inmuebles where ref = 'p17'), 'p17/13.jpg', 'p17/13_t.jpg', 11, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 12'),
  ((select id from inmuebles where ref = 'p17'), 'p17/15.jpg', 'p17/15_t.jpg', 12, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 13'),
  ((select id from inmuebles where ref = 'p17'), 'p17/16.jpg', 'p17/16_t.jpg', 13, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 14'),
  ((select id from inmuebles where ref = 'p17'), 'p17/09.jpg', 'p17/09_t.jpg', 14, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 15'),
  ((select id from inmuebles where ref = 'p17'), 'p17/12.jpg', 'p17/12_t.jpg', 15, false, 'Finca ubicada en el Carmen de Viboral, terreno totalmente plano — fotografía 16');

-- ─── p39 · Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p39', '8474405', 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿', '📍 Ubicación: Sector campestre, cerca de la zona urbana 📏 Área del lote: 2.300 m² (mayormente plano) 🏡 Área construida: 180 m² Descripción: Hermosa finca en unidad cerrada, ubicada en un entorno natural privilegiado, combinando tranquilidad, seguridad y cercanía a la zona urbana. Ideal para disfrutar del aire puro y la comodidad de un amplio terreno con árboles frutales. Distribución: ✅ Primer nivel: • Parqueadero cubierto para 2 carros • Cuarto útil • Sala y comedor amplios • Cocina funcional • Zona de ropas • Baño completo • Habitación auxiliar • Zona social exterior perfecta para reuniones y descanso ✅ Segundo nivel: • 3 habitaciones completas • Baño social • Balcón amplio con hermosa vista Beneficios de la parcelación: 📲 Contáctanos para más información o agendar una visita!',
  'Finca', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  950000000, 'La Ceja', null,
  180, 2300, 4, 4, 2,
  5, 2016, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Cochera / Garaje', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes', 'Urbanización Cerrada']::text[], array['Venta', 'Unidad Cerrada', 'Campestre']::text[],
  'https://info.wasi.co/finca-venta-la-ceja-la-ceja/8474405', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p39');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p39'), 'p39/15.jpg', 'p39/15_t.jpg', 0, true, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 1'),
  ((select id from inmuebles where ref = 'p39'), 'p39/11.jpg', 'p39/11_t.jpg', 1, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 2'),
  ((select id from inmuebles where ref = 'p39'), 'p39/01.jpg', 'p39/01_t.jpg', 2, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 3'),
  ((select id from inmuebles where ref = 'p39'), 'p39/02.jpg', 'p39/02_t.jpg', 3, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 4'),
  ((select id from inmuebles where ref = 'p39'), 'p39/03.jpg', 'p39/03_t.jpg', 4, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 5'),
  ((select id from inmuebles where ref = 'p39'), 'p39/04.jpg', 'p39/04_t.jpg', 5, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 6'),
  ((select id from inmuebles where ref = 'p39'), 'p39/06.jpg', 'p39/06_t.jpg', 6, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 7'),
  ((select id from inmuebles where ref = 'p39'), 'p39/07.jpg', 'p39/07_t.jpg', 7, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 8'),
  ((select id from inmuebles where ref = 'p39'), 'p39/09.jpg', 'p39/09_t.jpg', 8, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 9'),
  ((select id from inmuebles where ref = 'p39'), 'p39/10.jpg', 'p39/10_t.jpg', 9, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 10'),
  ((select id from inmuebles where ref = 'p39'), 'p39/12.jpg', 'p39/12_t.jpg', 10, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 11'),
  ((select id from inmuebles where ref = 'p39'), 'p39/13.jpg', 'p39/13_t.jpg', 11, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 12'),
  ((select id from inmuebles where ref = 'p39'), 'p39/14.jpg', 'p39/14_t.jpg', 12, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 13'),
  ((select id from inmuebles where ref = 'p39'), 'p39/05.jpg', 'p39/05_t.jpg', 13, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 14'),
  ((select id from inmuebles where ref = 'p39'), 'p39/08.jpg', 'p39/08_t.jpg', 14, false, 'Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿 — fotografía 15');

-- ─── p10 · Casa en Venta Unidad Cerrada
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p10', '10027661', 'Casa en Venta Unidad Cerrada', 'Vendo hermosa casa en unidad cerrada, con portería y vigilancia 24 horas, ubicada cerca al Centro Comercial Viva. Construida en un lote de 115 m² y con 207 m² construidos, estrato 5. Cuenta con parqueadero para dos carros y una excelente distribución: • 2 cuartos útiles • Amplia zona de ropas • Baño social • Sala muy amplia • Comedor • Cocina integral • Patio En el segundo nivel encontrarás: • Habitación principal con vestier, baño y balcón • Habitación auxiliar con baño y clóset • Estudio • Baño social completo • Otra habitación con clóset La unidad cuenta con excelentes zonas comunes como sauna, salón social y gimnasio.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  895000000, 'La Ceja', null,
  207, 115, 4, 4, 2,
  5, 2021, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Zona de lavandería']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Gimnasio', 'Patio', 'Portería / Recepción', 'Salón Comunal', 'Urbanización Cerrada', 'Vigilancia']::text[], array['Venta', 'Unidad Cerrada', 'Portería 24h']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/10027661', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p10');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p10'), 'p10/10.jpg', 'p10/10_t.jpg', 0, true, 'Casa en Venta Unidad Cerrada — fotografía 1'),
  ((select id from inmuebles where ref = 'p10'), 'p10/01.jpg', 'p10/01_t.jpg', 1, false, 'Casa en Venta Unidad Cerrada — fotografía 2'),
  ((select id from inmuebles where ref = 'p10'), 'p10/02.jpg', 'p10/02_t.jpg', 2, false, 'Casa en Venta Unidad Cerrada — fotografía 3'),
  ((select id from inmuebles where ref = 'p10'), 'p10/03.jpg', 'p10/03_t.jpg', 3, false, 'Casa en Venta Unidad Cerrada — fotografía 4'),
  ((select id from inmuebles where ref = 'p10'), 'p10/04.jpg', 'p10/04_t.jpg', 4, false, 'Casa en Venta Unidad Cerrada — fotografía 5'),
  ((select id from inmuebles where ref = 'p10'), 'p10/05.jpg', 'p10/05_t.jpg', 5, false, 'Casa en Venta Unidad Cerrada — fotografía 6'),
  ((select id from inmuebles where ref = 'p10'), 'p10/06.jpg', 'p10/06_t.jpg', 6, false, 'Casa en Venta Unidad Cerrada — fotografía 7'),
  ((select id from inmuebles where ref = 'p10'), 'p10/07.jpg', 'p10/07_t.jpg', 7, false, 'Casa en Venta Unidad Cerrada — fotografía 8'),
  ((select id from inmuebles where ref = 'p10'), 'p10/08.jpg', 'p10/08_t.jpg', 8, false, 'Casa en Venta Unidad Cerrada — fotografía 9'),
  ((select id from inmuebles where ref = 'p10'), 'p10/09.jpg', 'p10/09_t.jpg', 9, false, 'Casa en Venta Unidad Cerrada — fotografía 10'),
  ((select id from inmuebles where ref = 'p10'), 'p10/11.jpg', 'p10/11_t.jpg', 10, false, 'Casa en Venta Unidad Cerrada — fotografía 11'),
  ((select id from inmuebles where ref = 'p10'), 'p10/12.jpg', 'p10/12_t.jpg', 11, false, 'Casa en Venta Unidad Cerrada — fotografía 12'),
  ((select id from inmuebles where ref = 'p10'), 'p10/13.jpg', 'p10/13_t.jpg', 12, false, 'Casa en Venta Unidad Cerrada — fotografía 13'),
  ((select id from inmuebles where ref = 'p10'), 'p10/14.jpg', 'p10/14_t.jpg', 13, false, 'Casa en Venta Unidad Cerrada — fotografía 14'),
  ((select id from inmuebles where ref = 'p10'), 'p10/15.jpg', 'p10/15_t.jpg', 14, false, 'Casa en Venta Unidad Cerrada — fotografía 15'),
  ((select id from inmuebles where ref = 'p10'), 'p10/16.jpg', 'p10/16_t.jpg', 15, false, 'Casa en Venta Unidad Cerrada — fotografía 16'),
  ((select id from inmuebles where ref = 'p10'), 'p10/17.jpg', 'p10/17_t.jpg', 16, false, 'Casa en Venta Unidad Cerrada — fotografía 17'),
  ((select id from inmuebles where ref = 'p10'), 'p10/18.jpg', 'p10/18_t.jpg', 17, false, 'Casa en Venta Unidad Cerrada — fotografía 18'),
  ((select id from inmuebles where ref = 'p10'), 'p10/19.jpg', 'p10/19_t.jpg', 18, false, 'Casa en Venta Unidad Cerrada — fotografía 19'),
  ((select id from inmuebles where ref = 'p10'), 'p10/20.jpg', 'p10/20_t.jpg', 19, false, 'Casa en Venta Unidad Cerrada — fotografía 20'),
  ((select id from inmuebles where ref = 'p10'), 'p10/21.jpg', 'p10/21_t.jpg', 20, false, 'Casa en Venta Unidad Cerrada — fotografía 21'),
  ((select id from inmuebles where ref = 'p10'), 'p10/22.jpg', 'p10/22_t.jpg', 21, false, 'Casa en Venta Unidad Cerrada — fotografía 22'),
  ((select id from inmuebles where ref = 'p10'), 'p10/23.jpg', 'p10/23_t.jpg', 22, false, 'Casa en Venta Unidad Cerrada — fotografía 23'),
  ((select id from inmuebles where ref = 'p10'), 'p10/24.jpg', 'p10/24_t.jpg', 23, false, 'Casa en Venta Unidad Cerrada — fotografía 24'),
  ((select id from inmuebles where ref = 'p10'), 'p10/25.jpg', 'p10/25_t.jpg', 24, false, 'Casa en Venta Unidad Cerrada — fotografía 25');

-- ─── p01 · Hermosa casa en unidad cerrada – Sector El Tambo
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p01', '9187829', 'Hermosa casa en unidad cerrada – Sector El Tambo', 'Ubicada en un exclusivo sector campestre, con portería las 24 horas y amplias zonas verdes. Ideal para quienes buscan tranquilidad, seguridad y contacto con la naturaleza. Área construida: 140 m² Área total: 340 m² (140 m² construidos + 200 m² de zona verde) Precio: $880 millones (negociables) Distribución: Primer nivel: • Parqueadero para dos vehículos • Jardín privado con zona verde y BBQ • Sala-comedor con chimenea • Cocina integral • Baño social • Habitación de servicio con baño Segundo y tercer subnivel: • Tres habitaciones (dos con clóset) • Habitación principal con vestier y baño privado • Baño social completo • Amplia mansarda ideal como oficina, estudio o cuarta habitación La propiedad se encuentra en una unidad cerrada con vigilancia permanente, rodeada de naturaleza y con excelentes vías de acceso. Contáctanos para más información o para agendar una visita.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  880000000, 'La Ceja', 'El Tambo',
  140, 340, 5, 4, 2,
  5, 2022, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica', 'Chimenea']::text[], array['Cochera / Garaje', 'Jardín', 'Parques cercanos', 'Patio', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada', 'Campestre']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9187829', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p01');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p01'), 'p01/22.jpg', 'p01/22_t.jpg', 0, true, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 1'),
  ((select id from inmuebles where ref = 'p01'), 'p01/01.jpg', 'p01/01_t.jpg', 1, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 2'),
  ((select id from inmuebles where ref = 'p01'), 'p01/02.jpg', 'p01/02_t.jpg', 2, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 3'),
  ((select id from inmuebles where ref = 'p01'), 'p01/03.jpg', 'p01/03_t.jpg', 3, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 4'),
  ((select id from inmuebles where ref = 'p01'), 'p01/04.jpg', 'p01/04_t.jpg', 4, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 5'),
  ((select id from inmuebles where ref = 'p01'), 'p01/05.jpg', 'p01/05_t.jpg', 5, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 6'),
  ((select id from inmuebles where ref = 'p01'), 'p01/06.jpg', 'p01/06_t.jpg', 6, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 7'),
  ((select id from inmuebles where ref = 'p01'), 'p01/07.jpg', 'p01/07_t.jpg', 7, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 8'),
  ((select id from inmuebles where ref = 'p01'), 'p01/08.jpg', 'p01/08_t.jpg', 8, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 9'),
  ((select id from inmuebles where ref = 'p01'), 'p01/09.jpg', 'p01/09_t.jpg', 9, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 10'),
  ((select id from inmuebles where ref = 'p01'), 'p01/10.jpg', 'p01/10_t.jpg', 10, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 11'),
  ((select id from inmuebles where ref = 'p01'), 'p01/11.jpg', 'p01/11_t.jpg', 11, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 12'),
  ((select id from inmuebles where ref = 'p01'), 'p01/12.jpg', 'p01/12_t.jpg', 12, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 13'),
  ((select id from inmuebles where ref = 'p01'), 'p01/13.jpg', 'p01/13_t.jpg', 13, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 14'),
  ((select id from inmuebles where ref = 'p01'), 'p01/14.jpg', 'p01/14_t.jpg', 14, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 15'),
  ((select id from inmuebles where ref = 'p01'), 'p01/15.jpg', 'p01/15_t.jpg', 15, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 16'),
  ((select id from inmuebles where ref = 'p01'), 'p01/16.jpg', 'p01/16_t.jpg', 16, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 17'),
  ((select id from inmuebles where ref = 'p01'), 'p01/17.jpg', 'p01/17_t.jpg', 17, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 18'),
  ((select id from inmuebles where ref = 'p01'), 'p01/18.jpg', 'p01/18_t.jpg', 18, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 19'),
  ((select id from inmuebles where ref = 'p01'), 'p01/19.jpg', 'p01/19_t.jpg', 19, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 20'),
  ((select id from inmuebles where ref = 'p01'), 'p01/20.jpg', 'p01/20_t.jpg', 20, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 21'),
  ((select id from inmuebles where ref = 'p01'), 'p01/21.jpg', 'p01/21_t.jpg', 21, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 22'),
  ((select id from inmuebles where ref = 'p01'), 'p01/23.jpg', 'p01/23_t.jpg', 22, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 23'),
  ((select id from inmuebles where ref = 'p01'), 'p01/24.jpg', 'p01/24_t.jpg', 23, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 24'),
  ((select id from inmuebles where ref = 'p01'), 'p01/25.jpg', 'p01/25_t.jpg', 24, false, 'Hermosa casa en unidad cerrada – Sector El Tambo — fotografía 25');

-- ─── p33 · Vendo hermosa casa medianera en unidad cerrada.
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p33', '9040646', 'Vendo hermosa casa medianera en unidad cerrada.', 'Ubicada en una unidad residencial tranquila y segura, esta casa ofrece todo lo que necesitas para vivir con comodidad. La unidad cuenta con portería 24 horas, juegos infantiles, salón social, gimnasio y zona de mascotas. 📍 Distribución: Primer nivel: Garaje para dos vehículos (uno cubierto) Cuarto útil Sala - comedor amplia Baño social Cocina integral Patio Segundo nivel: Habitación principal con vestier, baño privado y balcón 2 habitaciones auxiliares con clóset Baño social completo con ducha Estudio ideal para teletrabajo o espacio adicional Una excelente opción para familias que buscan comodidad, seguridad y buena ubicación. ¡No dejes pasar esta oportunidad! Contáctanos para más información o agendar tu visita.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  890000000, 'La Ceja', null,
  141, null, 3, 3, 2,
  5, 2024, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Colegios / Universidades', 'Parqueadero visitantes', 'Parques cercanos', 'Patio', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada', 'Portería 24h']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9040646', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p33');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p33'), 'p33/01.jpg', 'p33/01_t.jpg', 0, true, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 1'),
  ((select id from inmuebles where ref = 'p33'), 'p33/03.jpg', 'p33/03_t.jpg', 1, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 2'),
  ((select id from inmuebles where ref = 'p33'), 'p33/06.jpg', 'p33/06_t.jpg', 2, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 3'),
  ((select id from inmuebles where ref = 'p33'), 'p33/02.jpg', 'p33/02_t.jpg', 3, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 4'),
  ((select id from inmuebles where ref = 'p33'), 'p33/04.jpg', 'p33/04_t.jpg', 4, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 5'),
  ((select id from inmuebles where ref = 'p33'), 'p33/05.jpg', 'p33/05_t.jpg', 5, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 6'),
  ((select id from inmuebles where ref = 'p33'), 'p33/07.jpg', 'p33/07_t.jpg', 6, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 7'),
  ((select id from inmuebles where ref = 'p33'), 'p33/08.jpg', 'p33/08_t.jpg', 7, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 8'),
  ((select id from inmuebles where ref = 'p33'), 'p33/09.jpg', 'p33/09_t.jpg', 8, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 9'),
  ((select id from inmuebles where ref = 'p33'), 'p33/10.jpg', 'p33/10_t.jpg', 9, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 10'),
  ((select id from inmuebles where ref = 'p33'), 'p33/12.jpg', 'p33/12_t.jpg', 10, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 11'),
  ((select id from inmuebles where ref = 'p33'), 'p33/13.jpg', 'p33/13_t.jpg', 11, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 12'),
  ((select id from inmuebles where ref = 'p33'), 'p33/14.jpg', 'p33/14_t.jpg', 12, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 13'),
  ((select id from inmuebles where ref = 'p33'), 'p33/15.jpg', 'p33/15_t.jpg', 13, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 14'),
  ((select id from inmuebles where ref = 'p33'), 'p33/11.jpg', 'p33/11_t.jpg', 14, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 15'),
  ((select id from inmuebles where ref = 'p33'), 'p33/16.jpg', 'p33/16_t.jpg', 15, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 16'),
  ((select id from inmuebles where ref = 'p33'), 'p33/17.jpg', 'p33/17_t.jpg', 16, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 17'),
  ((select id from inmuebles where ref = 'p33'), 'p33/18.jpg', 'p33/18_t.jpg', 17, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 18'),
  ((select id from inmuebles where ref = 'p33'), 'p33/19.jpg', 'p33/19_t.jpg', 18, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 19'),
  ((select id from inmuebles where ref = 'p33'), 'p33/20.jpg', 'p33/20_t.jpg', 19, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 20'),
  ((select id from inmuebles where ref = 'p33'), 'p33/21.jpg', 'p33/21_t.jpg', 20, false, 'Vendo hermosa casa medianera en unidad cerrada. — fotografía 21');

-- ─── p16 · Apartamento de segundo piso en exclusiva unidad cerrada.
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p16', '9744271', 'Apartamento de segundo piso en exclusiva unidad cerrada.', 'Hermoso apartamento de 2º piso en exclusiva unidad cerrada, con salón social, parqueadero privado y cuarto útil. Ideal para quienes buscan comodidad, seguridad y una excelente ubicación. Características del apartamento: -Área construida: 60 m² --Terraza privada: 10 m² para disfrutar al aire libre. -Espaciosa cocina, zona de comedor y sala con acceso a balcón y terraza. -Habitación principal con amplio closet, baño privado y balcón. -Segunda habitación con closet y baño completo con ducha compartido. -Zona de ropas independiente. Adicionales: -Parqueadero privado. -Cuarto útil para almacenamiento adicional. Precio: $365 millones Ubicado en el corazón del Valle Central, con fácil acceso a vías principales y todos los servicios a tu alcance.',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  365000000, 'La Ceja', null,
  70, null, 2, 2, 1,
  4, 2023, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Electricidad', 'Gas domiciliario', 'Suelo de cerámica / mármol', 'Vista panorámica', 'Zona de lavandería']::text[], array['Área Social', 'Ascensor', 'Garaje', 'Parques cercanos', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9744271', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p16');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p16'), 'p16/03.jpg', 'p16/03_t.jpg', 0, true, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 1'),
  ((select id from inmuebles where ref = 'p16'), 'p16/09.jpg', 'p16/09_t.jpg', 1, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 2'),
  ((select id from inmuebles where ref = 'p16'), 'p16/01.jpg', 'p16/01_t.jpg', 2, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 3'),
  ((select id from inmuebles where ref = 'p16'), 'p16/02.jpg', 'p16/02_t.jpg', 3, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 4'),
  ((select id from inmuebles where ref = 'p16'), 'p16/04.jpg', 'p16/04_t.jpg', 4, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 5'),
  ((select id from inmuebles where ref = 'p16'), 'p16/05.jpg', 'p16/05_t.jpg', 5, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 6'),
  ((select id from inmuebles where ref = 'p16'), 'p16/06.jpg', 'p16/06_t.jpg', 6, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 7'),
  ((select id from inmuebles where ref = 'p16'), 'p16/08.jpg', 'p16/08_t.jpg', 7, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 8'),
  ((select id from inmuebles where ref = 'p16'), 'p16/07.jpg', 'p16/07_t.jpg', 8, false, 'Apartamento de segundo piso en exclusiva unidad cerrada. — fotografía 9');

-- ─── p43 · Apartamento en venta – 2° piso, 80 m²
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p43', '9930158', 'Apartamento en venta – 2° piso, 80 m²', 'Ubicación: Segundo piso · Área: 80 m² · Estrato: 3 Distribución: • Balcón • Sala-comedor • Cocina integral • 3 habitaciones con clóset • Baño social • Habitación principal con baño privado Apartamento con excelente distribución, espacios cómodos y buena iluminación. Ideal para vivienda familiar o inversión. Para más información o agendar visita, contáctanos.',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  348000000, 'La Ceja', null,
  80, null, 3, 2, null,
  3, 2020, 2, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral']::text[], '{}', array['Venta']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9930158', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p43');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p43'), 'p43/01.jpg', 'p43/01_t.jpg', 0, true, 'Apartamento en venta – 2° piso, 80 m² — fotografía 1'),
  ((select id from inmuebles where ref = 'p43'), 'p43/12.jpg', 'p43/12_t.jpg', 1, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 2'),
  ((select id from inmuebles where ref = 'p43'), 'p43/02.jpg', 'p43/02_t.jpg', 2, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 3'),
  ((select id from inmuebles where ref = 'p43'), 'p43/04.jpg', 'p43/04_t.jpg', 3, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 4'),
  ((select id from inmuebles where ref = 'p43'), 'p43/03.jpg', 'p43/03_t.jpg', 4, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 5'),
  ((select id from inmuebles where ref = 'p43'), 'p43/06.jpg', 'p43/06_t.jpg', 5, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 6'),
  ((select id from inmuebles where ref = 'p43'), 'p43/09.jpg', 'p43/09_t.jpg', 6, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 7'),
  ((select id from inmuebles where ref = 'p43'), 'p43/08.jpg', 'p43/08_t.jpg', 7, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 8'),
  ((select id from inmuebles where ref = 'p43'), 'p43/05.jpg', 'p43/05_t.jpg', 8, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 9'),
  ((select id from inmuebles where ref = 'p43'), 'p43/10.jpg', 'p43/10_t.jpg', 9, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 10'),
  ((select id from inmuebles where ref = 'p43'), 'p43/11.jpg', 'p43/11_t.jpg', 10, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 11'),
  ((select id from inmuebles where ref = 'p43'), 'p43/07.jpg', 'p43/07_t.jpg', 11, false, 'Apartamento en venta – 2° piso, 80 m² — fotografía 12');

-- ─── p23 · Apartamento en venta – 4° piso con ascensor – 66 m²
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p23', '9548654', 'Apartamento en venta – 4° piso con ascensor – 66 m²', '¡Tu nuevo hogar te está esperando! Disfruta de un apartamento moderno, con excelente iluminación y una distribución pensada para el confort. Cuenta con una acogedora sala-comedor con balcón, cocina integral, habitación principal con baño privado y closet, dos habitaciones adicionales con closet, baño social completo con ducha y zona de ropas independiente. Además, incluye parqueadero y cuarto útil. El edificio ofrece gimnasio, salón social y un ambiente tranquilo y seguro para toda la familia. 📍 ¡Una excelente opción para vivir o invertir!',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  414000000, 'La Ceja', null,
  66, null, 3, 2, 1,
  4, 2023, 4, true,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Ascensor', 'Garaje', 'Parques cercanos', 'Salón Comunal', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Ascensor']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9548654', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p23');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p23'), 'p23/04.jpg', 'p23/04_t.jpg', 0, true, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 1'),
  ((select id from inmuebles where ref = 'p23'), 'p23/05.jpg', 'p23/05_t.jpg', 1, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 2'),
  ((select id from inmuebles where ref = 'p23'), 'p23/01.jpg', 'p23/01_t.jpg', 2, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 3'),
  ((select id from inmuebles where ref = 'p23'), 'p23/02.jpg', 'p23/02_t.jpg', 3, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 4'),
  ((select id from inmuebles where ref = 'p23'), 'p23/03.jpg', 'p23/03_t.jpg', 4, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 5'),
  ((select id from inmuebles where ref = 'p23'), 'p23/06.jpg', 'p23/06_t.jpg', 5, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 6'),
  ((select id from inmuebles where ref = 'p23'), 'p23/07.jpg', 'p23/07_t.jpg', 6, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 7'),
  ((select id from inmuebles where ref = 'p23'), 'p23/08.jpg', 'p23/08_t.jpg', 7, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 8'),
  ((select id from inmuebles where ref = 'p23'), 'p23/09.jpg', 'p23/09_t.jpg', 8, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 9'),
  ((select id from inmuebles where ref = 'p23'), 'p23/10.jpg', 'p23/10_t.jpg', 9, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 10'),
  ((select id from inmuebles where ref = 'p23'), 'p23/11.jpg', 'p23/11_t.jpg', 10, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 11'),
  ((select id from inmuebles where ref = 'p23'), 'p23/13.jpg', 'p23/13_t.jpg', 11, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 12'),
  ((select id from inmuebles where ref = 'p23'), 'p23/12.jpg', 'p23/12_t.jpg', 12, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 13'),
  ((select id from inmuebles where ref = 'p23'), 'p23/14.jpg', 'p23/14_t.jpg', 13, false, 'Apartamento en venta – 4° piso con ascensor – 66 m² — fotografía 14');

-- ─── p25 · Apartamento en venta – Estrato 5
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p25', '9497592', 'Apartamento en venta – Estrato 5', 'Ubicado en unidad cerrada con portería 24 horas, excelentes zonas comunes y zona húmeda. Características principales: • Área: 61 m² • Parqueadero privado y cuarto útil • 2 habitaciones: • Principal con vestier y baño • Auxiliar con clóset • Baño social completo • Sala comedor amplia e iluminada • Balcón con buena vista • Zona de ropas independiente',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  470000000, 'La Ceja', null,
  61, null, 2, 2, 1,
  5, 2024, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Garaje', 'Parqueadero visitantes', 'Parques cercanos', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia']::text[], array['Venta', 'Unidad Cerrada', 'Portería 24h']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9497592', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p25');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p25'), 'p25/01.jpg', 'p25/01_t.jpg', 0, true, 'Apartamento en venta – Estrato 5 — fotografía 1'),
  ((select id from inmuebles where ref = 'p25'), 'p25/03.jpg', 'p25/03_t.jpg', 1, false, 'Apartamento en venta – Estrato 5 — fotografía 2'),
  ((select id from inmuebles where ref = 'p25'), 'p25/02.jpg', 'p25/02_t.jpg', 2, false, 'Apartamento en venta – Estrato 5 — fotografía 3'),
  ((select id from inmuebles where ref = 'p25'), 'p25/05.jpg', 'p25/05_t.jpg', 3, false, 'Apartamento en venta – Estrato 5 — fotografía 4'),
  ((select id from inmuebles where ref = 'p25'), 'p25/06.jpg', 'p25/06_t.jpg', 4, false, 'Apartamento en venta – Estrato 5 — fotografía 5'),
  ((select id from inmuebles where ref = 'p25'), 'p25/07.jpg', 'p25/07_t.jpg', 5, false, 'Apartamento en venta – Estrato 5 — fotografía 6'),
  ((select id from inmuebles where ref = 'p25'), 'p25/08.jpg', 'p25/08_t.jpg', 6, false, 'Apartamento en venta – Estrato 5 — fotografía 7'),
  ((select id from inmuebles where ref = 'p25'), 'p25/04.jpg', 'p25/04_t.jpg', 7, false, 'Apartamento en venta – Estrato 5 — fotografía 8'),
  ((select id from inmuebles where ref = 'p25'), 'p25/09.jpg', 'p25/09_t.jpg', 8, false, 'Apartamento en venta – Estrato 5 — fotografía 9'),
  ((select id from inmuebles where ref = 'p25'), 'p25/10.jpg', 'p25/10_t.jpg', 9, false, 'Apartamento en venta – Estrato 5 — fotografía 10');

-- ─── p26 · Casa en venta en unidad abierta
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p26', '9482592', 'Casa en venta en unidad abierta', 'Esta espaciosa y luminosa casa de dos niveles está ubicada en una unidad abierta, ideal para quienes buscan tranquilidad y comodidad en un entorno familiar. 🔹 Primer Nivel: - Garaje independiente - Jardín frontal - Sala y comedor amplios - Cocina integral - Zona de ropas independiente - Baño social completo - Habitación auxiliar - Cuarto útil 🔹 Segundo Nivel: - Habitación principal con vestier, baño privado y balcón - 2 habitaciones auxiliares, cada una con clóset - Baño social completo - Estudio 💰 Precio: $690.000.000 COP Una excelente opción por ubicación, espacio y distribución. ¡Lista para habitar!',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  690000000, 'La Ceja', null,
  140, null, 4, 3, 1,
  4, 2023, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Colegios / Universidades', 'Jardín', 'Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9482592', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p26');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p26'), 'p26/01.jpg', 'p26/01_t.jpg', 0, true, 'Casa en venta en unidad abierta — fotografía 1'),
  ((select id from inmuebles where ref = 'p26'), 'p26/04.jpg', 'p26/04_t.jpg', 1, false, 'Casa en venta en unidad abierta — fotografía 2'),
  ((select id from inmuebles where ref = 'p26'), 'p26/07.jpg', 'p26/07_t.jpg', 2, false, 'Casa en venta en unidad abierta — fotografía 3'),
  ((select id from inmuebles where ref = 'p26'), 'p26/02.jpg', 'p26/02_t.jpg', 3, false, 'Casa en venta en unidad abierta — fotografía 4'),
  ((select id from inmuebles where ref = 'p26'), 'p26/03.jpg', 'p26/03_t.jpg', 4, false, 'Casa en venta en unidad abierta — fotografía 5'),
  ((select id from inmuebles where ref = 'p26'), 'p26/05.jpg', 'p26/05_t.jpg', 5, false, 'Casa en venta en unidad abierta — fotografía 6'),
  ((select id from inmuebles where ref = 'p26'), 'p26/08.jpg', 'p26/08_t.jpg', 6, false, 'Casa en venta en unidad abierta — fotografía 7'),
  ((select id from inmuebles where ref = 'p26'), 'p26/09.jpg', 'p26/09_t.jpg', 7, false, 'Casa en venta en unidad abierta — fotografía 8'),
  ((select id from inmuebles where ref = 'p26'), 'p26/11.jpg', 'p26/11_t.jpg', 8, false, 'Casa en venta en unidad abierta — fotografía 9'),
  ((select id from inmuebles where ref = 'p26'), 'p26/14.jpg', 'p26/14_t.jpg', 9, false, 'Casa en venta en unidad abierta — fotografía 10'),
  ((select id from inmuebles where ref = 'p26'), 'p26/15.jpg', 'p26/15_t.jpg', 10, false, 'Casa en venta en unidad abierta — fotografía 11'),
  ((select id from inmuebles where ref = 'p26'), 'p26/06.jpg', 'p26/06_t.jpg', 11, false, 'Casa en venta en unidad abierta — fotografía 12'),
  ((select id from inmuebles where ref = 'p26'), 'p26/10.jpg', 'p26/10_t.jpg', 12, false, 'Casa en venta en unidad abierta — fotografía 13'),
  ((select id from inmuebles where ref = 'p26'), 'p26/12.jpg', 'p26/12_t.jpg', 13, false, 'Casa en venta en unidad abierta — fotografía 14'),
  ((select id from inmuebles where ref = 'p26'), 'p26/13.jpg', 'p26/13_t.jpg', 14, false, 'Casa en venta en unidad abierta — fotografía 15'),
  ((select id from inmuebles where ref = 'p26'), 'p26/16.jpg', 'p26/16_t.jpg', 15, false, 'Casa en venta en unidad abierta — fotografía 16');

-- ─── p04 · ¡Se vende casa esquinera en unidad cerrada!
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p04', '9354046', '¡Se vende casa esquinera en unidad cerrada!', 'Ubicada en una excelente zona residencial, esta acogedora casa esquinera de 2 niveles ofrece comodidad, seguridad y múltiples espacios para disfrutar en familia. ✅ Distribución del inmueble: Primer nivel: Cocina integral Sala - comedor 1 habitación auxiliar (sin clóset) Baño social Patio Zona de ropas Antejardín Garaje externo cubierto Segundo nivel: Habitación principal con clóset, baño privado, manzarda y balcón 2 habitaciones auxiliares con clóset 1 baño completo con ducha para las habitaciones auxiliares 🏘️ Zonas comunes de la unidad: Portería 24 horas Salón social Gimnasio Juegos infantiles Amplias zonas verdes Ideal para familias que buscan seguridad, tranquilidad y espacios funcionales. ¡Agenda tu visita y conoce tu nuevo hogar!',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  755000000, 'La Ceja', null,
  150, null, 4, 3, 1,
  5, 2022, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Área Social', 'Centros comerciales', 'Garaje', 'Jardín', 'Parqueadero visitantes', 'Parques cercanos', 'Patio', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada', 'Esquinera']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9354046', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p04');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p04'), 'p04/06.jpg', 'p04/06_t.jpg', 0, true, '¡Se vende casa esquinera en unidad cerrada! — fotografía 1'),
  ((select id from inmuebles where ref = 'p04'), 'p04/01.jpg', 'p04/01_t.jpg', 1, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 2'),
  ((select id from inmuebles where ref = 'p04'), 'p04/02.jpg', 'p04/02_t.jpg', 2, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 3'),
  ((select id from inmuebles where ref = 'p04'), 'p04/03.jpg', 'p04/03_t.jpg', 3, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 4'),
  ((select id from inmuebles where ref = 'p04'), 'p04/04.jpg', 'p04/04_t.jpg', 4, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 5'),
  ((select id from inmuebles where ref = 'p04'), 'p04/05.jpg', 'p04/05_t.jpg', 5, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 6'),
  ((select id from inmuebles where ref = 'p04'), 'p04/07.jpg', 'p04/07_t.jpg', 6, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 7'),
  ((select id from inmuebles where ref = 'p04'), 'p04/08.jpg', 'p04/08_t.jpg', 7, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 8'),
  ((select id from inmuebles where ref = 'p04'), 'p04/09.jpg', 'p04/09_t.jpg', 8, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 9'),
  ((select id from inmuebles where ref = 'p04'), 'p04/10.jpg', 'p04/10_t.jpg', 9, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 10'),
  ((select id from inmuebles where ref = 'p04'), 'p04/11.jpg', 'p04/11_t.jpg', 10, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 11'),
  ((select id from inmuebles where ref = 'p04'), 'p04/12.jpg', 'p04/12_t.jpg', 11, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 12'),
  ((select id from inmuebles where ref = 'p04'), 'p04/13.jpg', 'p04/13_t.jpg', 12, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 13'),
  ((select id from inmuebles where ref = 'p04'), 'p04/14.jpg', 'p04/14_t.jpg', 13, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 14'),
  ((select id from inmuebles where ref = 'p04'), 'p04/15.jpg', 'p04/15_t.jpg', 14, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 15'),
  ((select id from inmuebles where ref = 'p04'), 'p04/16.jpg', 'p04/16_t.jpg', 15, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 16'),
  ((select id from inmuebles where ref = 'p04'), 'p04/17.jpg', 'p04/17_t.jpg', 16, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 17'),
  ((select id from inmuebles where ref = 'p04'), 'p04/18.jpg', 'p04/18_t.jpg', 17, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 18'),
  ((select id from inmuebles where ref = 'p04'), 'p04/19.jpg', 'p04/19_t.jpg', 18, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 19'),
  ((select id from inmuebles where ref = 'p04'), 'p04/20.jpg', 'p04/20_t.jpg', 19, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 20'),
  ((select id from inmuebles where ref = 'p04'), 'p04/21.jpg', 'p04/21_t.jpg', 20, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 21'),
  ((select id from inmuebles where ref = 'p04'), 'p04/22.jpg', 'p04/22_t.jpg', 21, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 22'),
  ((select id from inmuebles where ref = 'p04'), 'p04/23.jpg', 'p04/23_t.jpg', 22, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 23'),
  ((select id from inmuebles where ref = 'p04'), 'p04/24.jpg', 'p04/24_t.jpg', 23, false, '¡Se vende casa esquinera en unidad cerrada! — fotografía 24');

-- ─── p11 · Hermosa Casa en Venta
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p11', '10000589', 'Hermosa Casa en Venta', 'Hermosa casa de dos niveles con diseño moderno, espacios amplios y excelentes acabados. Características principales: • Área construida: 154 m² • 2 niveles • Sala con chimenea • Cocina abierta con barra americana en cuarzo blanco extra • 4 habitaciones: 1 en el primer nivel y 3 en el segundo nivel. Cada habitación cuenta con clóset y escritorio de estudio incluido • 3 baños: baño social en el primer nivel, baño social en el segundo nivel y baño privado en la alcoba principal • Vestier en la habitación principal • Sala de estudio y TV en el segundo piso (incluye mueble) • Zona de ropas • Parqueadero • Balcón en la zona social del segundo piso • Balcón privado en la habitación principal Acabados: • Acabados de lujo • Enchapes de baños y pisos en porcelanato • Piso formato 1.20 x 0.60 Ideal para familias que buscan comodidad, amplitud y diseño contemporáneo en un ambiente elegante y funcional.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  820000000, 'La Ceja', null,
  154, null, 4, 3, null,
  4, 2026, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Chimenea', 'Zona de lavandería']::text[], array['Cochera / Garaje']::text[], array['Venta', 'Moderna']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/10000589', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p11');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p11'), 'p11/07.jpg', 'p11/07_t.jpg', 0, true, 'Hermosa Casa en Venta — fotografía 1'),
  ((select id from inmuebles where ref = 'p11'), 'p11/01.jpg', 'p11/01_t.jpg', 1, false, 'Hermosa Casa en Venta — fotografía 2'),
  ((select id from inmuebles where ref = 'p11'), 'p11/02.jpg', 'p11/02_t.jpg', 2, false, 'Hermosa Casa en Venta — fotografía 3'),
  ((select id from inmuebles where ref = 'p11'), 'p11/03.jpg', 'p11/03_t.jpg', 3, false, 'Hermosa Casa en Venta — fotografía 4'),
  ((select id from inmuebles where ref = 'p11'), 'p11/04.jpg', 'p11/04_t.jpg', 4, false, 'Hermosa Casa en Venta — fotografía 5'),
  ((select id from inmuebles where ref = 'p11'), 'p11/05.jpg', 'p11/05_t.jpg', 5, false, 'Hermosa Casa en Venta — fotografía 6'),
  ((select id from inmuebles where ref = 'p11'), 'p11/06.jpg', 'p11/06_t.jpg', 6, false, 'Hermosa Casa en Venta — fotografía 7'),
  ((select id from inmuebles where ref = 'p11'), 'p11/08.jpg', 'p11/08_t.jpg', 7, false, 'Hermosa Casa en Venta — fotografía 8'),
  ((select id from inmuebles where ref = 'p11'), 'p11/09.jpg', 'p11/09_t.jpg', 8, false, 'Hermosa Casa en Venta — fotografía 9'),
  ((select id from inmuebles where ref = 'p11'), 'p11/10.jpg', 'p11/10_t.jpg', 9, false, 'Hermosa Casa en Venta — fotografía 10'),
  ((select id from inmuebles where ref = 'p11'), 'p11/11.jpg', 'p11/11_t.jpg', 10, false, 'Hermosa Casa en Venta — fotografía 11'),
  ((select id from inmuebles where ref = 'p11'), 'p11/12.jpg', 'p11/12_t.jpg', 11, false, 'Hermosa Casa en Venta — fotografía 12'),
  ((select id from inmuebles where ref = 'p11'), 'p11/13.jpg', 'p11/13_t.jpg', 12, false, 'Hermosa Casa en Venta — fotografía 13'),
  ((select id from inmuebles where ref = 'p11'), 'p11/14.jpg', 'p11/14_t.jpg', 13, false, 'Hermosa Casa en Venta — fotografía 14'),
  ((select id from inmuebles where ref = 'p11'), 'p11/15.jpg', 'p11/15_t.jpg', 14, false, 'Hermosa Casa en Venta — fotografía 15');

-- ─── p05 · Amplia casa en unidad cerrada, excelente ubicación y distrib
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p05', '9548605', 'Amplia casa en unidad cerrada, excelente ubicación y distribución', 'Hermosa casa en unidad cerrada, rodeada de zonas verdes y con un diseño funcional de dos niveles. Primer nivel: una habitación adicional, baño completo con ducha, sala-comedor, cocina integral, zona de ropas, cuarto útil y doble garaje. Segundo nivel: habitación principal con baño privado y closet, segunda habitación con closet, estudio con dos balcones y un baño completo con ducha. Espacios amplios, excelente iluminación natural y un entorno tranquilo ideal para disfrutar en familia.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  770000000, 'La Ceja', null,
  156, null, 3, 3, 2,
  4, 2024, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9548605', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p05');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p05'), 'p05/10.jpg', 'p05/10_t.jpg', 0, true, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 1'),
  ((select id from inmuebles where ref = 'p05'), 'p05/01.jpg', 'p05/01_t.jpg', 1, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 2'),
  ((select id from inmuebles where ref = 'p05'), 'p05/02.jpg', 'p05/02_t.jpg', 2, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 3'),
  ((select id from inmuebles where ref = 'p05'), 'p05/03.jpg', 'p05/03_t.jpg', 3, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 4'),
  ((select id from inmuebles where ref = 'p05'), 'p05/04.jpg', 'p05/04_t.jpg', 4, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 5'),
  ((select id from inmuebles where ref = 'p05'), 'p05/05.jpg', 'p05/05_t.jpg', 5, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 6'),
  ((select id from inmuebles where ref = 'p05'), 'p05/06.jpg', 'p05/06_t.jpg', 6, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 7'),
  ((select id from inmuebles where ref = 'p05'), 'p05/07.jpg', 'p05/07_t.jpg', 7, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 8'),
  ((select id from inmuebles where ref = 'p05'), 'p05/08.jpg', 'p05/08_t.jpg', 8, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 9'),
  ((select id from inmuebles where ref = 'p05'), 'p05/09.jpg', 'p05/09_t.jpg', 9, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 10'),
  ((select id from inmuebles where ref = 'p05'), 'p05/11.jpg', 'p05/11_t.jpg', 10, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 11'),
  ((select id from inmuebles where ref = 'p05'), 'p05/12.jpg', 'p05/12_t.jpg', 11, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 12'),
  ((select id from inmuebles where ref = 'p05'), 'p05/13.jpg', 'p05/13_t.jpg', 12, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 13'),
  ((select id from inmuebles where ref = 'p05'), 'p05/14.jpg', 'p05/14_t.jpg', 13, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 14'),
  ((select id from inmuebles where ref = 'p05'), 'p05/15.jpg', 'p05/15_t.jpg', 14, false, 'Amplia casa en unidad cerrada, excelente ubicación y distribución — fotografía 15');

-- ─── p03 · VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p03', '7822476', 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA', 'Se Vende Casa Medianera En Unidad Abierta, En el primer nivel cuenta con garaje doble para camioneta y automóvil, sala amplia, comedor amplio, cocina integral moderna con horno, un baño social, cuarto útil, patio cubierto con pérgola y zona de ropas independiente. En el segundo Nivel cuenta con 3 habitaciones, la primera es una habitación principal con Vestier, baño y balcón, 2 habitaciones más amplias con closet, un baño completo con ducha para las dos habitaciones y un estudio. Excelente ubicación, cerca al centro comercial Viva La Ceja, cerca de restaurantes, supermercados, zonas verdes, iglesias, colegios, hermosa panorámica y locación tranquila para vivir.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  770000000, 'La Ceja', null,
  149, null, 3, 3, 2,
  4, 2025, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Colegios / Universidades', 'Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta', 'Vista Panorámica']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/7822476', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p03');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p03'), 'p03/11.jpg', 'p03/11_t.jpg', 0, true, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 1'),
  ((select id from inmuebles where ref = 'p03'), 'p03/01.jpg', 'p03/01_t.jpg', 1, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 2'),
  ((select id from inmuebles where ref = 'p03'), 'p03/02.jpg', 'p03/02_t.jpg', 2, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 3'),
  ((select id from inmuebles where ref = 'p03'), 'p03/03.jpg', 'p03/03_t.jpg', 3, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 4'),
  ((select id from inmuebles where ref = 'p03'), 'p03/04.jpg', 'p03/04_t.jpg', 4, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 5'),
  ((select id from inmuebles where ref = 'p03'), 'p03/05.jpg', 'p03/05_t.jpg', 5, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 6'),
  ((select id from inmuebles where ref = 'p03'), 'p03/06.jpg', 'p03/06_t.jpg', 6, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 7'),
  ((select id from inmuebles where ref = 'p03'), 'p03/07.jpg', 'p03/07_t.jpg', 7, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 8'),
  ((select id from inmuebles where ref = 'p03'), 'p03/08.jpg', 'p03/08_t.jpg', 8, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 9'),
  ((select id from inmuebles where ref = 'p03'), 'p03/09.jpg', 'p03/09_t.jpg', 9, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 10'),
  ((select id from inmuebles where ref = 'p03'), 'p03/10.jpg', 'p03/10_t.jpg', 10, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 11'),
  ((select id from inmuebles where ref = 'p03'), 'p03/12.jpg', 'p03/12_t.jpg', 11, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 12'),
  ((select id from inmuebles where ref = 'p03'), 'p03/13.jpg', 'p03/13_t.jpg', 12, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 13'),
  ((select id from inmuebles where ref = 'p03'), 'p03/14.jpg', 'p03/14_t.jpg', 13, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 14'),
  ((select id from inmuebles where ref = 'p03'), 'p03/15.jpg', 'p03/15_t.jpg', 14, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 15'),
  ((select id from inmuebles where ref = 'p03'), 'p03/16.jpg', 'p03/16_t.jpg', 15, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 16'),
  ((select id from inmuebles where ref = 'p03'), 'p03/17.jpg', 'p03/17_t.jpg', 16, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 17'),
  ((select id from inmuebles where ref = 'p03'), 'p03/18.jpg', 'p03/18_t.jpg', 17, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 18'),
  ((select id from inmuebles where ref = 'p03'), 'p03/19.jpg', 'p03/19_t.jpg', 18, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 19'),
  ((select id from inmuebles where ref = 'p03'), 'p03/20.jpg', 'p03/20_t.jpg', 19, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 20'),
  ((select id from inmuebles where ref = 'p03'), 'p03/21.jpg', 'p03/21_t.jpg', 20, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 21'),
  ((select id from inmuebles where ref = 'p03'), 'p03/22.jpg', 'p03/22_t.jpg', 21, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 22'),
  ((select id from inmuebles where ref = 'p03'), 'p03/23.jpg', 'p03/23_t.jpg', 22, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 23'),
  ((select id from inmuebles where ref = 'p03'), 'p03/24.jpg', 'p03/24_t.jpg', 23, false, 'VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA — fotografía 24');

-- ─── p29 · Casa Unifamiliar en Venta – Unidad Abierta en La Ceja
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p29', '9339174', 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja', 'Te presentamos esta hermosa casa unifamiliar ubicada en una unidad abierta , ideal para quienes buscan tranquilidad, comodidad y cercanía a todo. 📍 Ubicación privilegiada: A pocos minutos del Centro Comercial Viva La Ceja , en un sector tranquilo, residencial y de fácil acceso. ✅ Características del inmueble: Primer Nivel: Moderna cocina integral Amplia sala-comedor Baño social 1 habitación con clóset y baño completo con ducha Cómodo patio con excelente iluminación Garaje con motor eléctrico para mayor comodidad y seguridad Segundo Nivel: Espaciosa habitación principal con vestier , baño privado y doble balcón 2 habitaciones adicionales con clóset 1 baño completo con ducha para las habitaciones auxiliares ✨ La casa está diseñada con espacios funcionales, excelente ventilación e iluminación natural, ideal para disfrutar en familia.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  640000000, 'La Ceja', null,
  150, null, 4, 4, 1,
  4, 2024, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Unifamiliar', 'Vista panorámica', 'Chimenea']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9339174', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p29');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p29'), 'p29/13.jpg', 'p29/13_t.jpg', 0, true, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 1'),
  ((select id from inmuebles where ref = 'p29'), 'p29/01.jpg', 'p29/01_t.jpg', 1, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 2'),
  ((select id from inmuebles where ref = 'p29'), 'p29/14.jpg', 'p29/14_t.jpg', 2, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 3'),
  ((select id from inmuebles where ref = 'p29'), 'p29/02.jpg', 'p29/02_t.jpg', 3, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 4'),
  ((select id from inmuebles where ref = 'p29'), 'p29/03.jpg', 'p29/03_t.jpg', 4, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 5'),
  ((select id from inmuebles where ref = 'p29'), 'p29/04.jpg', 'p29/04_t.jpg', 5, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 6'),
  ((select id from inmuebles where ref = 'p29'), 'p29/06.jpg', 'p29/06_t.jpg', 6, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 7'),
  ((select id from inmuebles where ref = 'p29'), 'p29/07.jpg', 'p29/07_t.jpg', 7, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 8'),
  ((select id from inmuebles where ref = 'p29'), 'p29/09.jpg', 'p29/09_t.jpg', 8, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 9'),
  ((select id from inmuebles where ref = 'p29'), 'p29/10.jpg', 'p29/10_t.jpg', 9, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 10'),
  ((select id from inmuebles where ref = 'p29'), 'p29/11.jpg', 'p29/11_t.jpg', 10, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 11'),
  ((select id from inmuebles where ref = 'p29'), 'p29/12.jpg', 'p29/12_t.jpg', 11, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 12'),
  ((select id from inmuebles where ref = 'p29'), 'p29/15.jpg', 'p29/15_t.jpg', 12, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 13'),
  ((select id from inmuebles where ref = 'p29'), 'p29/16.jpg', 'p29/16_t.jpg', 13, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 14'),
  ((select id from inmuebles where ref = 'p29'), 'p29/18.jpg', 'p29/18_t.jpg', 14, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 15'),
  ((select id from inmuebles where ref = 'p29'), 'p29/19.jpg', 'p29/19_t.jpg', 15, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 16'),
  ((select id from inmuebles where ref = 'p29'), 'p29/05.jpg', 'p29/05_t.jpg', 16, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 17'),
  ((select id from inmuebles where ref = 'p29'), 'p29/08.jpg', 'p29/08_t.jpg', 17, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 18'),
  ((select id from inmuebles where ref = 'p29'), 'p29/17.jpg', 'p29/17_t.jpg', 18, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 19'),
  ((select id from inmuebles where ref = 'p29'), 'p29/20.jpg', 'p29/20_t.jpg', 19, false, 'Casa Unifamiliar en Venta – Unidad Abierta en La Ceja — fotografía 20');

-- ─── p14 · Apartamento en venta – $275.000.000
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p14', '9783783', 'Apartamento en venta – $275.000.000', 'Apartamento en venta – $275.000.000 Área: 60 m² Estrato 4 Ubicado en un sector tranquilo y agradable para vivir, cerca de colegios y supermercados. El inmueble cuenta con: Una excelente opción para quienes buscan comodidad, buena ubicación y un entorno tranquilo.',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  275000000, 'La Ceja', null,
  60, null, null, null, null,
  4, 2022, 2, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Cocina integral', 'Electricidad', 'Suelo de cerámica / mármol', 'Vista panorámica']::text[], array['Colegios / Universidades']::text[], array['Venta']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9783783', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p14');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p14'), 'p14/01.jpg', 'p14/01_t.jpg', 0, true, 'Apartamento en venta – $275.000.000 — fotografía 1'),
  ((select id from inmuebles where ref = 'p14'), 'p14/06.jpg', 'p14/06_t.jpg', 1, false, 'Apartamento en venta – $275.000.000 — fotografía 2'),
  ((select id from inmuebles where ref = 'p14'), 'p14/03.jpg', 'p14/03_t.jpg', 2, false, 'Apartamento en venta – $275.000.000 — fotografía 3'),
  ((select id from inmuebles where ref = 'p14'), 'p14/02.jpg', 'p14/02_t.jpg', 3, false, 'Apartamento en venta – $275.000.000 — fotografía 4'),
  ((select id from inmuebles where ref = 'p14'), 'p14/04.jpg', 'p14/04_t.jpg', 4, false, 'Apartamento en venta – $275.000.000 — fotografía 5'),
  ((select id from inmuebles where ref = 'p14'), 'p14/05.jpg', 'p14/05_t.jpg', 5, false, 'Apartamento en venta – $275.000.000 — fotografía 6'),
  ((select id from inmuebles where ref = 'p14'), 'p14/08.jpg', 'p14/08_t.jpg', 6, false, 'Apartamento en venta – $275.000.000 — fotografía 7'),
  ((select id from inmuebles where ref = 'p14'), 'p14/10.jpg', 'p14/10_t.jpg', 7, false, 'Apartamento en venta – $275.000.000 — fotografía 8'),
  ((select id from inmuebles where ref = 'p14'), 'p14/13.jpg', 'p14/13_t.jpg', 8, false, 'Apartamento en venta – $275.000.000 — fotografía 9'),
  ((select id from inmuebles where ref = 'p14'), 'p14/07.jpg', 'p14/07_t.jpg', 9, false, 'Apartamento en venta – $275.000.000 — fotografía 10'),
  ((select id from inmuebles where ref = 'p14'), 'p14/12.jpg', 'p14/12_t.jpg', 10, false, 'Apartamento en venta – $275.000.000 — fotografía 11'),
  ((select id from inmuebles where ref = 'p14'), 'p14/09.jpg', 'p14/09_t.jpg', 11, false, 'Apartamento en venta – $275.000.000 — fotografía 12'),
  ((select id from inmuebles where ref = 'p14'), 'p14/11.jpg', 'p14/11_t.jpg', 12, false, 'Apartamento en venta – $275.000.000 — fotografía 13'),
  ((select id from inmuebles where ref = 'p14'), 'p14/14.jpg', 'p14/14_t.jpg', 13, false, 'Apartamento en venta – $275.000.000 — fotografía 14');

-- ─── p07 · CASA EN VENTA – SECTOR TRANQUILO.
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p07', '9755895', 'CASA EN VENTA – SECTOR TRANQUILO.', 'CASA EN VENTA – SECTOR TRANQUILO, CERCA A C.C. VIVA Se ofrece en venta casa de 128 m² de área construida, ubicada en estrato 4, en un sector residencial tranquilo, ideal para vivir en familia, con excelente cercanía al Centro Comercial Viva y zonas de fácil acceso. Distribución del inmueble: Primer nivel: -Garaje -Cocina integral -Sala–comedor -Baño social -Zona de ropas Segundo nivel: -Habitación principal con Vestier, baño privado y balcón -Segunda habitación con clóset y balcón -Tercera habitación sin clóset -Baño completo con ducha para las dos habitaciones auxiliares Valor de venta: $620.000.000 Excelente opción para quienes buscan comodidad, buena ubicación y valorización.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  620000000, 'La Ceja', null,
  128, null, 3, 3, 1,
  4, 2023, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Electricidad', 'Unifamiliar', 'Zona de lavandería']::text[], array['Centros comerciales', 'Cerca zona urbana', 'Colegios / Universidades', 'Garaje', 'Trans. público cercano', 'Zona residencial', 'Zonas verdes']::text[], array['Venta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9755895', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p07');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p07'), 'p07/04.jpg', 'p07/04_t.jpg', 0, true, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 1'),
  ((select id from inmuebles where ref = 'p07'), 'p07/01.jpg', 'p07/01_t.jpg', 1, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 2'),
  ((select id from inmuebles where ref = 'p07'), 'p07/02.jpg', 'p07/02_t.jpg', 2, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 3'),
  ((select id from inmuebles where ref = 'p07'), 'p07/03.jpg', 'p07/03_t.jpg', 3, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 4'),
  ((select id from inmuebles where ref = 'p07'), 'p07/05.jpg', 'p07/05_t.jpg', 4, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 5'),
  ((select id from inmuebles where ref = 'p07'), 'p07/06.jpg', 'p07/06_t.jpg', 5, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 6'),
  ((select id from inmuebles where ref = 'p07'), 'p07/07.jpg', 'p07/07_t.jpg', 6, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 7'),
  ((select id from inmuebles where ref = 'p07'), 'p07/08.jpg', 'p07/08_t.jpg', 7, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 8'),
  ((select id from inmuebles where ref = 'p07'), 'p07/09.jpg', 'p07/09_t.jpg', 8, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 9'),
  ((select id from inmuebles where ref = 'p07'), 'p07/10.jpg', 'p07/10_t.jpg', 9, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 10'),
  ((select id from inmuebles where ref = 'p07'), 'p07/11.jpg', 'p07/11_t.jpg', 10, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 11'),
  ((select id from inmuebles where ref = 'p07'), 'p07/12.jpg', 'p07/12_t.jpg', 11, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 12'),
  ((select id from inmuebles where ref = 'p07'), 'p07/13.jpg', 'p07/13_t.jpg', 12, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 13'),
  ((select id from inmuebles where ref = 'p07'), 'p07/14.jpg', 'p07/14_t.jpg', 13, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 14'),
  ((select id from inmuebles where ref = 'p07'), 'p07/15.jpg', 'p07/15_t.jpg', 14, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 15'),
  ((select id from inmuebles where ref = 'p07'), 'p07/16.jpg', 'p07/16_t.jpg', 15, false, 'CASA EN VENTA – SECTOR TRANQUILO. — fotografía 16');

-- ─── p09 · VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p09', '7754352', 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA', 'Se Vende Casa Medianera En Unidad Cerrada, En el primer nivel cuenta con garaje, sala con cuarto útil - comedor, cocina integral moderna, baño social y zona de ropas. En el segundo Nivel cuenta con 3 habitaciones, la primera es una habitación principal con Vestier, baño y balcón, la segunda habitación con Closet, la tercera habitación con closet, un baño completo con ducha para las dos habitaciones y un estudio pequeño. Excelente ubicación, la unidad cuenta con portería 24 horas, juegos para niños, salón social, gimnasio y sauna, se encuentra cerca de zonas verdes, supermercados, restaurantes, hermosa panorámica y locación tranquila para vivir.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  650000000, 'La Ceja', null,
  140, null, 3, 3, 1,
  5, 2024, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral']::text[], array['Cochera / Garaje', 'Colegios / Universidades', 'Garaje', 'Parqueadero visitantes', 'Parques cercanos', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes', 'Gimnasio']::text[], array['Venta', 'Unidad Cerrada', 'Vista Panorámica']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/7754352', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p09');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p09'), 'p09/16.jpg', 'p09/16_t.jpg', 0, true, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 1'),
  ((select id from inmuebles where ref = 'p09'), 'p09/01.jpg', 'p09/01_t.jpg', 1, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 2'),
  ((select id from inmuebles where ref = 'p09'), 'p09/02.jpg', 'p09/02_t.jpg', 2, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 3'),
  ((select id from inmuebles where ref = 'p09'), 'p09/03.jpg', 'p09/03_t.jpg', 3, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 4'),
  ((select id from inmuebles where ref = 'p09'), 'p09/04.jpg', 'p09/04_t.jpg', 4, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 5'),
  ((select id from inmuebles where ref = 'p09'), 'p09/05.jpg', 'p09/05_t.jpg', 5, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 6'),
  ((select id from inmuebles where ref = 'p09'), 'p09/06.jpg', 'p09/06_t.jpg', 6, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 7'),
  ((select id from inmuebles where ref = 'p09'), 'p09/07.jpg', 'p09/07_t.jpg', 7, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 8'),
  ((select id from inmuebles where ref = 'p09'), 'p09/08.jpg', 'p09/08_t.jpg', 8, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 9'),
  ((select id from inmuebles where ref = 'p09'), 'p09/09.jpg', 'p09/09_t.jpg', 9, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 10'),
  ((select id from inmuebles where ref = 'p09'), 'p09/10.jpg', 'p09/10_t.jpg', 10, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 11'),
  ((select id from inmuebles where ref = 'p09'), 'p09/11.jpg', 'p09/11_t.jpg', 11, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 12'),
  ((select id from inmuebles where ref = 'p09'), 'p09/12.jpg', 'p09/12_t.jpg', 12, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 13'),
  ((select id from inmuebles where ref = 'p09'), 'p09/13.jpg', 'p09/13_t.jpg', 13, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 14'),
  ((select id from inmuebles where ref = 'p09'), 'p09/14.jpg', 'p09/14_t.jpg', 14, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 15'),
  ((select id from inmuebles where ref = 'p09'), 'p09/15.jpg', 'p09/15_t.jpg', 15, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 16'),
  ((select id from inmuebles where ref = 'p09'), 'p09/17.jpg', 'p09/17_t.jpg', 16, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 17'),
  ((select id from inmuebles where ref = 'p09'), 'p09/18.jpg', 'p09/18_t.jpg', 17, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 18'),
  ((select id from inmuebles where ref = 'p09'), 'p09/19.jpg', 'p09/19_t.jpg', 18, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 19'),
  ((select id from inmuebles where ref = 'p09'), 'p09/20.jpg', 'p09/20_t.jpg', 19, false, 'VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA — fotografía 20');

-- ─── p12 · VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p12', '9069142', 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA', '¡Tu nuevo hogar te espera! Hermosa casa unifamiliar medianera, diseñada para ofrecer comodidad y funcionalidad en cada espacio. Primer nivel: Cocina integral moderna. Sala-comedor con excelente iluminación natural. Baño social. Patio interior ideal para zona verde o BBQ. Garaje con puerta eléctrica. Segundo nivel: Habitación principal amplia con vestier, baño privado tipo bañera y balcón. Habitación auxiliar con clóset. Baño social completo con ducha. Zona de ropas independiente. Ideal para quienes buscan un hogar confortable, bien distribuido y con excelente ubicación.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  610000000, 'La Ceja', null,
  120, null, 2, 2, 1,
  4, 2024, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Unifamiliar', 'Vista panorámica']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9069142', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p12');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p12'), 'p12/09.jpg', 'p12/09_t.jpg', 0, true, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 1'),
  ((select id from inmuebles where ref = 'p12'), 'p12/01.jpg', 'p12/01_t.jpg', 1, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 2'),
  ((select id from inmuebles where ref = 'p12'), 'p12/02.jpg', 'p12/02_t.jpg', 2, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 3'),
  ((select id from inmuebles where ref = 'p12'), 'p12/03.jpg', 'p12/03_t.jpg', 3, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 4'),
  ((select id from inmuebles where ref = 'p12'), 'p12/04.jpg', 'p12/04_t.jpg', 4, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 5'),
  ((select id from inmuebles where ref = 'p12'), 'p12/05.jpg', 'p12/05_t.jpg', 5, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 6'),
  ((select id from inmuebles where ref = 'p12'), 'p12/06.jpg', 'p12/06_t.jpg', 6, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 7'),
  ((select id from inmuebles where ref = 'p12'), 'p12/07.jpg', 'p12/07_t.jpg', 7, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 8'),
  ((select id from inmuebles where ref = 'p12'), 'p12/08.jpg', 'p12/08_t.jpg', 8, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 9'),
  ((select id from inmuebles where ref = 'p12'), 'p12/10.jpg', 'p12/10_t.jpg', 9, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 10'),
  ((select id from inmuebles where ref = 'p12'), 'p12/11.jpg', 'p12/11_t.jpg', 10, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 11'),
  ((select id from inmuebles where ref = 'p12'), 'p12/12.jpg', 'p12/12_t.jpg', 11, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 12'),
  ((select id from inmuebles where ref = 'p12'), 'p12/13.jpg', 'p12/13_t.jpg', 12, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 13'),
  ((select id from inmuebles where ref = 'p12'), 'p12/14.jpg', 'p12/14_t.jpg', 13, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 14'),
  ((select id from inmuebles where ref = 'p12'), 'p12/15.jpg', 'p12/15_t.jpg', 14, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 15'),
  ((select id from inmuebles where ref = 'p12'), 'p12/16.jpg', 'p12/16_t.jpg', 15, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 16'),
  ((select id from inmuebles where ref = 'p12'), 'p12/17.jpg', 'p12/17_t.jpg', 16, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 17'),
  ((select id from inmuebles where ref = 'p12'), 'p12/18.jpg', 'p12/18_t.jpg', 17, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 18'),
  ((select id from inmuebles where ref = 'p12'), 'p12/19.jpg', 'p12/19_t.jpg', 18, false, 'VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA — fotografía 19');

-- ─── p22 · Venta de Casa en Unidad Semi-Cerrada – La Ceja
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p22', '9561860', 'Venta de Casa en Unidad Semi-Cerrada – La Ceja', 'Hermosa casa ubicada en una tranquila unidad semi-cerrada, con amplios espacios y excelente iluminación natural. ✨ Primer nivel: Cocina integral moderna Sala independiente Comedor independiente Baño social Sala de TV o estar familiar Patio amplio con jardín Parqueadero privado ✨ Segundo nivel: Sala de estar o estudio con balcón 2 habitaciones auxiliares con clóset Habitación principal con clóset, baño privado y balcón Baño social completo con ducha 🏞️ Zonas comunes y entorno: Parque con zonas verdes Cerca al Hospital de La Ceja Cercanía a supermercados, iglesias y transporte público',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  640000000, 'La Ceja', null,
  140, null, 3, 3, 1,
  4, 2022, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Cochera / Garaje', 'Colegios / Universidades', 'Jardín', 'Parques cercanos', 'Patio', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9561860', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p22');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p22'), 'p22/17.jpg', 'p22/17_t.jpg', 0, true, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 1'),
  ((select id from inmuebles where ref = 'p22'), 'p22/08.jpg', 'p22/08_t.jpg', 1, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 2'),
  ((select id from inmuebles where ref = 'p22'), 'p22/14.jpg', 'p22/14_t.jpg', 2, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 3'),
  ((select id from inmuebles where ref = 'p22'), 'p22/01.jpg', 'p22/01_t.jpg', 3, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 4'),
  ((select id from inmuebles where ref = 'p22'), 'p22/02.jpg', 'p22/02_t.jpg', 4, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 5'),
  ((select id from inmuebles where ref = 'p22'), 'p22/03.jpg', 'p22/03_t.jpg', 5, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 6'),
  ((select id from inmuebles where ref = 'p22'), 'p22/04.jpg', 'p22/04_t.jpg', 6, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 7'),
  ((select id from inmuebles where ref = 'p22'), 'p22/05.jpg', 'p22/05_t.jpg', 7, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 8'),
  ((select id from inmuebles where ref = 'p22'), 'p22/06.jpg', 'p22/06_t.jpg', 8, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 9'),
  ((select id from inmuebles where ref = 'p22'), 'p22/07.jpg', 'p22/07_t.jpg', 9, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 10'),
  ((select id from inmuebles where ref = 'p22'), 'p22/09.jpg', 'p22/09_t.jpg', 10, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 11'),
  ((select id from inmuebles where ref = 'p22'), 'p22/10.jpg', 'p22/10_t.jpg', 11, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 12'),
  ((select id from inmuebles where ref = 'p22'), 'p22/11.jpg', 'p22/11_t.jpg', 12, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 13'),
  ((select id from inmuebles where ref = 'p22'), 'p22/13.jpg', 'p22/13_t.jpg', 13, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 14'),
  ((select id from inmuebles where ref = 'p22'), 'p22/15.jpg', 'p22/15_t.jpg', 14, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 15'),
  ((select id from inmuebles where ref = 'p22'), 'p22/16.jpg', 'p22/16_t.jpg', 15, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 16'),
  ((select id from inmuebles where ref = 'p22'), 'p22/22.jpg', 'p22/22_t.jpg', 16, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 17'),
  ((select id from inmuebles where ref = 'p22'), 'p22/23.jpg', 'p22/23_t.jpg', 17, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 18'),
  ((select id from inmuebles where ref = 'p22'), 'p22/12.jpg', 'p22/12_t.jpg', 18, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 19'),
  ((select id from inmuebles where ref = 'p22'), 'p22/21.jpg', 'p22/21_t.jpg', 19, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 20'),
  ((select id from inmuebles where ref = 'p22'), 'p22/24.jpg', 'p22/24_t.jpg', 20, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 21'),
  ((select id from inmuebles where ref = 'p22'), 'p22/25.jpg', 'p22/25_t.jpg', 21, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 22'),
  ((select id from inmuebles where ref = 'p22'), 'p22/26.jpg', 'p22/26_t.jpg', 22, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 23'),
  ((select id from inmuebles where ref = 'p22'), 'p22/18.jpg', 'p22/18_t.jpg', 23, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 24'),
  ((select id from inmuebles where ref = 'p22'), 'p22/19.jpg', 'p22/19_t.jpg', 24, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 25'),
  ((select id from inmuebles where ref = 'p22'), 'p22/20.jpg', 'p22/20_t.jpg', 25, false, 'Venta de Casa en Unidad Semi-Cerrada – La Ceja — fotografía 26');

-- ─── p27 · Hermosa casa campestre en unidad cerrada
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p27', '9435305', 'Hermosa casa campestre en unidad cerrada', 'Ubicada en una unidad cerrada con portería 24 horas, zonas verdes y agradables áreas comunes, esta propiedad combina tranquilidad, seguridad y comodidad para toda la familia. Área del lote: 127 m² Área construida: 76 m² Distribución: • Primer nivel: sala comedor, cocina integral, zona de ropas independiente, baño social. • Segundo nivel: tres habitaciones (dos de ellas con clóset), baño social compartido, estudio o sala auxiliar y habitación principal con baño privado, vestier y balcón.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  530000000, 'La Ceja', null,
  76, 127, 3, 3, 1,
  5, 2022, null, null,
  array['Baño auxiliar', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Garaje', 'Jardín', 'Parqueadero visitantes', 'Parques cercanos', 'Patio', 'Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zona infantil', 'Zonas verdes']::text[], array['Venta', 'Unidad Cerrada', 'Campestre']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9435305', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p27');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p27'), 'p27/14.jpg', 'p27/14_t.jpg', 0, true, 'Hermosa casa campestre en unidad cerrada — fotografía 1'),
  ((select id from inmuebles where ref = 'p27'), 'p27/13.jpg', 'p27/13_t.jpg', 1, false, 'Hermosa casa campestre en unidad cerrada — fotografía 2'),
  ((select id from inmuebles where ref = 'p27'), 'p27/01.jpg', 'p27/01_t.jpg', 2, false, 'Hermosa casa campestre en unidad cerrada — fotografía 3'),
  ((select id from inmuebles where ref = 'p27'), 'p27/02.jpg', 'p27/02_t.jpg', 3, false, 'Hermosa casa campestre en unidad cerrada — fotografía 4'),
  ((select id from inmuebles where ref = 'p27'), 'p27/03.jpg', 'p27/03_t.jpg', 4, false, 'Hermosa casa campestre en unidad cerrada — fotografía 5'),
  ((select id from inmuebles where ref = 'p27'), 'p27/04.jpg', 'p27/04_t.jpg', 5, false, 'Hermosa casa campestre en unidad cerrada — fotografía 6'),
  ((select id from inmuebles where ref = 'p27'), 'p27/07.jpg', 'p27/07_t.jpg', 6, false, 'Hermosa casa campestre en unidad cerrada — fotografía 7'),
  ((select id from inmuebles where ref = 'p27'), 'p27/08.jpg', 'p27/08_t.jpg', 7, false, 'Hermosa casa campestre en unidad cerrada — fotografía 8'),
  ((select id from inmuebles where ref = 'p27'), 'p27/15.jpg', 'p27/15_t.jpg', 8, false, 'Hermosa casa campestre en unidad cerrada — fotografía 9'),
  ((select id from inmuebles where ref = 'p27'), 'p27/16.jpg', 'p27/16_t.jpg', 9, false, 'Hermosa casa campestre en unidad cerrada — fotografía 10'),
  ((select id from inmuebles where ref = 'p27'), 'p27/17.jpg', 'p27/17_t.jpg', 10, false, 'Hermosa casa campestre en unidad cerrada — fotografía 11'),
  ((select id from inmuebles where ref = 'p27'), 'p27/05.jpg', 'p27/05_t.jpg', 11, false, 'Hermosa casa campestre en unidad cerrada — fotografía 12'),
  ((select id from inmuebles where ref = 'p27'), 'p27/06.jpg', 'p27/06_t.jpg', 12, false, 'Hermosa casa campestre en unidad cerrada — fotografía 13'),
  ((select id from inmuebles where ref = 'p27'), 'p27/12.jpg', 'p27/12_t.jpg', 13, false, 'Hermosa casa campestre en unidad cerrada — fotografía 14'),
  ((select id from inmuebles where ref = 'p27'), 'p27/11.jpg', 'p27/11_t.jpg', 14, false, 'Hermosa casa campestre en unidad cerrada — fotografía 15'),
  ((select id from inmuebles where ref = 'p27'), 'p27/09.jpg', 'p27/09_t.jpg', 15, false, 'Hermosa casa campestre en unidad cerrada — fotografía 16'),
  ((select id from inmuebles where ref = 'p27'), 'p27/10.jpg', 'p27/10_t.jpg', 16, false, 'Hermosa casa campestre en unidad cerrada — fotografía 17');

-- ─── p32 · VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR.
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p32', '9081989', 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR.', 'Piso: 4º (con ascensor) Parqueadero: 1 espacio privado Descripción del inmueble: Hermoso apartamento ubicado en zona campestre y segura, con excelente vista desde el cuarto piso. Cuenta con una distribución funcional y espacios bien aprovechados: • 2 habitaciones (la principal con baño privado y vestier; la secundaria con clóset) • 2 baños completos • Sala-comedor amplia y con buena iluminación natural • Cocina integral • Patio de ropas amplio • Balcón con hermosa vista Características adicionales: • Ascensor • Parqueadero privado • Zona tranquila y segura • Excelente ventilación e iluminación Ideal para quienes buscan tranquilidad, comodidad y un entorno natural sin alejarse de la ciudad.',
  'Apartamento', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  385000000, 'La Ceja', null,
  67, null, 2, 2, 1,
  4, 2021, 4, true,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Ascensor', 'Colegios / Universidades', 'Garaje', 'Parques cercanos', 'Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Campestre', 'Ascensor']::text[],
  'https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9081989', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p32');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p32'), 'p32/02.jpg', 'p32/02_t.jpg', 0, true, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 1'),
  ((select id from inmuebles where ref = 'p32'), 'p32/10.jpg', 'p32/10_t.jpg', 1, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 2'),
  ((select id from inmuebles where ref = 'p32'), 'p32/01.jpg', 'p32/01_t.jpg', 2, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 3'),
  ((select id from inmuebles where ref = 'p32'), 'p32/03.jpg', 'p32/03_t.jpg', 3, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 4'),
  ((select id from inmuebles where ref = 'p32'), 'p32/04.jpg', 'p32/04_t.jpg', 4, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 5'),
  ((select id from inmuebles where ref = 'p32'), 'p32/05.jpg', 'p32/05_t.jpg', 5, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 6'),
  ((select id from inmuebles where ref = 'p32'), 'p32/06.jpg', 'p32/06_t.jpg', 6, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 7'),
  ((select id from inmuebles where ref = 'p32'), 'p32/07.jpg', 'p32/07_t.jpg', 7, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 8'),
  ((select id from inmuebles where ref = 'p32'), 'p32/12.jpg', 'p32/12_t.jpg', 8, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 9'),
  ((select id from inmuebles where ref = 'p32'), 'p32/15.jpg', 'p32/15_t.jpg', 9, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 10'),
  ((select id from inmuebles where ref = 'p32'), 'p32/08.jpg', 'p32/08_t.jpg', 10, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 11'),
  ((select id from inmuebles where ref = 'p32'), 'p32/13.jpg', 'p32/13_t.jpg', 11, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 12'),
  ((select id from inmuebles where ref = 'p32'), 'p32/14.jpg', 'p32/14_t.jpg', 12, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 13'),
  ((select id from inmuebles where ref = 'p32'), 'p32/16.jpg', 'p32/16_t.jpg', 13, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 14'),
  ((select id from inmuebles where ref = 'p32'), 'p32/09.jpg', 'p32/09_t.jpg', 14, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 15'),
  ((select id from inmuebles where ref = 'p32'), 'p32/11.jpg', 'p32/11_t.jpg', 15, false, 'VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR. — fotografía 16');

-- ─── p02 · Venta de Hermosa Casa Moderna
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p02', '9998238', 'Venta de Hermosa Casa Moderna', 'Hermosa casa de diseño moderno ubicada en uno de los sectores con mayor valorización de La Ceja, a solo 3 cuadras del Viva La Ceja. Área construida: 120 m² · 2 niveles · Acabados premium · Iluminación configurable. La propiedad cuenta con: • Cocina tipo isla con acabados modernos • Sala comedor amplia • Patio con pérgola en vidrio templado • Estudio o espacio para home office • Habitaciones con balcón • Alcoba principal con vestier, jacuzzi y solárium privado Ubicada en un sector estratégico y residencial, con alta proyección de valorización gracias a futuros proyectos viales y conexión hacia el aeropuerto y San Antonio. Precio: $760.000.000 Posibilidad de pago hasta 6 meses. Opción de crédito en reteventa. Ideal para vivir o invertir en una de las mejores zonas del Oriente Antioqueño. Contáctanos para más información, video completo o agendar visita.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  760000000, 'La Ceja', null,
  120, null, 3, 3, null,
  4, 2026, null, null,
  array['Balcón', 'Baño en habitación principal', 'Biblioteca/Estudio', 'Clósets', 'Cocina integral', 'Jacuzzi']::text[], array['Centros comerciales', 'Patio', 'Trans. público cercano', 'Zona residencial']::text[], array['Venta', 'Moderna']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9998238', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p02');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p02'), 'p02/05.jpg', 'p02/05_t.jpg', 0, true, 'Venta de Hermosa Casa Moderna — fotografía 1'),
  ((select id from inmuebles where ref = 'p02'), 'p02/01.jpg', 'p02/01_t.jpg', 1, false, 'Venta de Hermosa Casa Moderna — fotografía 2'),
  ((select id from inmuebles where ref = 'p02'), 'p02/02.jpg', 'p02/02_t.jpg', 2, false, 'Venta de Hermosa Casa Moderna — fotografía 3'),
  ((select id from inmuebles where ref = 'p02'), 'p02/03.jpg', 'p02/03_t.jpg', 3, false, 'Venta de Hermosa Casa Moderna — fotografía 4'),
  ((select id from inmuebles where ref = 'p02'), 'p02/04.jpg', 'p02/04_t.jpg', 4, false, 'Venta de Hermosa Casa Moderna — fotografía 5'),
  ((select id from inmuebles where ref = 'p02'), 'p02/06.jpg', 'p02/06_t.jpg', 5, false, 'Venta de Hermosa Casa Moderna — fotografía 6'),
  ((select id from inmuebles where ref = 'p02'), 'p02/07.jpg', 'p02/07_t.jpg', 6, false, 'Venta de Hermosa Casa Moderna — fotografía 7'),
  ((select id from inmuebles where ref = 'p02'), 'p02/08.jpg', 'p02/08_t.jpg', 7, false, 'Venta de Hermosa Casa Moderna — fotografía 8'),
  ((select id from inmuebles where ref = 'p02'), 'p02/09.jpg', 'p02/09_t.jpg', 8, false, 'Venta de Hermosa Casa Moderna — fotografía 9'),
  ((select id from inmuebles where ref = 'p02'), 'p02/10.jpg', 'p02/10_t.jpg', 9, false, 'Venta de Hermosa Casa Moderna — fotografía 10'),
  ((select id from inmuebles where ref = 'p02'), 'p02/11.jpg', 'p02/11_t.jpg', 10, false, 'Venta de Hermosa Casa Moderna — fotografía 11'),
  ((select id from inmuebles where ref = 'p02'), 'p02/12.jpg', 'p02/12_t.jpg', 11, false, 'Venta de Hermosa Casa Moderna — fotografía 12'),
  ((select id from inmuebles where ref = 'p02'), 'p02/13.jpg', 'p02/13_t.jpg', 12, false, 'Venta de Hermosa Casa Moderna — fotografía 13'),
  ((select id from inmuebles where ref = 'p02'), 'p02/14.jpg', 'p02/14_t.jpg', 13, false, 'Venta de Hermosa Casa Moderna — fotografía 14'),
  ((select id from inmuebles where ref = 'p02'), 'p02/15.jpg', 'p02/15_t.jpg', 14, false, 'Venta de Hermosa Casa Moderna — fotografía 15'),
  ((select id from inmuebles where ref = 'p02'), 'p02/16.jpg', 'p02/16_t.jpg', 15, false, 'Venta de Hermosa Casa Moderna — fotografía 16'),
  ((select id from inmuebles where ref = 'p02'), 'p02/17.jpg', 'p02/17_t.jpg', 16, false, 'Venta de Hermosa Casa Moderna — fotografía 17'),
  ((select id from inmuebles where ref = 'p02'), 'p02/18.jpg', 'p02/18_t.jpg', 17, false, 'Venta de Hermosa Casa Moderna — fotografía 18');

-- ─── p08 · Casa en Venta en La Ceja – Excelente Ubicación y Comodidad
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p08', '9350589', 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad', 'Casa medianera de 2 niveles, perfecta para quienes buscan un hogar cómodo, moderno y bien ubicado. Primer nivel: • Cocina integral en excelente estado • Sala - comedor amplia y acogedora • Baño social • Zona de ropas independiente • Garaje con motor eléctrico Segundo nivel: • Habitación principal con vestier, baño privado y balcón • Segunda habitación con balcón • Tercera habitación con clóset • Baño completo con ducha para las habitaciones auxiliares 📍 Ubicación estratégica: a pocos minutos del Centro Comercial Viva La Ceja, con fácil acceso a todo lo que necesitas (supermercados, transporte, colegios, etc.) 🔑 Ideal para vivir, con espacios bien distribuidos y todos los servicios que una familia necesita.',
  'Casa', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  630000000, 'La Ceja', null,
  120, null, 3, 3, 1,
  4, 2023, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Clósets', 'Cocina integral', 'Zona de lavandería']::text[], array['Centros comerciales', 'Cochera / Garaje', 'Colegios / Universidades', 'Trans. público cercano']::text[], array['Venta']::text[],
  'https://info.wasi.co/casa-venta-la-ceja-la-ceja/9350589', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p08');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p08'), 'p08/03.jpg', 'p08/03_t.jpg', 0, true, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 1'),
  ((select id from inmuebles where ref = 'p08'), 'p08/01.jpg', 'p08/01_t.jpg', 1, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 2'),
  ((select id from inmuebles where ref = 'p08'), 'p08/02.jpg', 'p08/02_t.jpg', 2, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 3'),
  ((select id from inmuebles where ref = 'p08'), 'p08/04.jpg', 'p08/04_t.jpg', 3, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 4'),
  ((select id from inmuebles where ref = 'p08'), 'p08/05.jpg', 'p08/05_t.jpg', 4, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 5'),
  ((select id from inmuebles where ref = 'p08'), 'p08/06.jpg', 'p08/06_t.jpg', 5, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 6'),
  ((select id from inmuebles where ref = 'p08'), 'p08/07.jpg', 'p08/07_t.jpg', 6, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 7'),
  ((select id from inmuebles where ref = 'p08'), 'p08/08.jpg', 'p08/08_t.jpg', 7, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 8'),
  ((select id from inmuebles where ref = 'p08'), 'p08/09.jpg', 'p08/09_t.jpg', 8, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 9'),
  ((select id from inmuebles where ref = 'p08'), 'p08/10.jpg', 'p08/10_t.jpg', 9, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 10'),
  ((select id from inmuebles where ref = 'p08'), 'p08/11.jpg', 'p08/11_t.jpg', 10, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 11'),
  ((select id from inmuebles where ref = 'p08'), 'p08/12.jpg', 'p08/12_t.jpg', 11, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 12'),
  ((select id from inmuebles where ref = 'p08'), 'p08/13.jpg', 'p08/13_t.jpg', 12, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 13'),
  ((select id from inmuebles where ref = 'p08'), 'p08/14.jpg', 'p08/14_t.jpg', 13, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 14'),
  ((select id from inmuebles where ref = 'p08'), 'p08/15.jpg', 'p08/15_t.jpg', 14, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 15'),
  ((select id from inmuebles where ref = 'p08'), 'p08/16.jpg', 'p08/16_t.jpg', 15, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 16'),
  ((select id from inmuebles where ref = 'p08'), 'p08/17.jpg', 'p08/17_t.jpg', 16, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 17'),
  ((select id from inmuebles where ref = 'p08'), 'p08/18.jpg', 'p08/18_t.jpg', 17, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 18'),
  ((select id from inmuebles where ref = 'p08'), 'p08/19.jpg', 'p08/19_t.jpg', 18, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 19'),
  ((select id from inmuebles where ref = 'p08'), 'p08/20.jpg', 'p08/20_t.jpg', 19, false, 'Casa en Venta en La Ceja – Excelente Ubicación y Comodidad — fotografía 20');

-- ─── p15 · APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p15', '9755830', 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE', 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE Se ofrece en venta apartamento de 71 m², ubicado en segundo piso, dentro de unidad abierta, estrato 3, en un entorno residencial tranquilo y de ambiente campestre. Distribución del inmueble: Cocina Zona de ropas Sala–comedor con balcón Habitación principal con clóset y baño privado Dos habitaciones auxiliares con clóset Baño social El apartamento cuenta con una distribución funcional, buena iluminación natural y espacios confortables. Ubicado en un sector tranquilo, ideal para quienes buscan calidad de vida, seguridad y un entorno agradable para vivir. Valor de venta: $315.000.000',
  'Apartaestudio', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  315000000, 'La Ceja', null,
  71, null, 2, 2, null,
  3, 2023, null, null,
  array['Agua', 'Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Cocina integral', 'Electricidad', 'Vista panorámica', 'Zona de lavandería']::text[], array['Cerca zona urbana', 'Colegios / Universidades', 'Zonas verdes']::text[], array['Venta', 'Unidad Abierta', 'Campestre']::text[],
  'https://info.wasi.co/apartaestudio-venta-la-ceja-la-ceja/9755830', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p15');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p15'), 'p15/03.jpg', 'p15/03_t.jpg', 0, true, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 1'),
  ((select id from inmuebles where ref = 'p15'), 'p15/01.jpg', 'p15/01_t.jpg', 1, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 2'),
  ((select id from inmuebles where ref = 'p15'), 'p15/07.jpg', 'p15/07_t.jpg', 2, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 3'),
  ((select id from inmuebles where ref = 'p15'), 'p15/02.jpg', 'p15/02_t.jpg', 3, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 4'),
  ((select id from inmuebles where ref = 'p15'), 'p15/04.jpg', 'p15/04_t.jpg', 4, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 5'),
  ((select id from inmuebles where ref = 'p15'), 'p15/05.jpg', 'p15/05_t.jpg', 5, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 6'),
  ((select id from inmuebles where ref = 'p15'), 'p15/06.jpg', 'p15/06_t.jpg', 6, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 7'),
  ((select id from inmuebles where ref = 'p15'), 'p15/08.jpg', 'p15/08_t.jpg', 7, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 8'),
  ((select id from inmuebles where ref = 'p15'), 'p15/09.jpg', 'p15/09_t.jpg', 8, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 9'),
  ((select id from inmuebles where ref = 'p15'), 'p15/10.jpg', 'p15/10_t.jpg', 9, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 10'),
  ((select id from inmuebles where ref = 'p15'), 'p15/11.jpg', 'p15/11_t.jpg', 10, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 11'),
  ((select id from inmuebles where ref = 'p15'), 'p15/12.jpg', 'p15/12_t.jpg', 11, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 12'),
  ((select id from inmuebles where ref = 'p15'), 'p15/13.jpg', 'p15/13_t.jpg', 12, false, 'APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE — fotografía 13');

-- ─── p20 · SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p20', '9670077', 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA', 'Se alquila hermoso y cómodo apartamento en unidad cerrada con portería y vigilancia las 24 horas. La unidad cuenta con excelentes zonas comunes, ideales para disfrutar en familia. El apartamento tiene un área de 64 m², está ubicado en un cuarto piso con ascensor. Su distribución incluye sala-comedor, cocina, zona de ropas, balcón con hermosa vista exterior, baño social completo, una habitación auxiliar con clóset y una habitación principal con clóset y baño privado. ¡Contáctanos para más información o para agendar una visita!',
  'Apartamento', 'arriendo'::operacion_tipo, 'disponible'::estado_tipo,
  2000000, 'La Ceja', null,
  64, null, 2, 2, 1,
  4, 2025, null, null,
  array['Balcón', 'Baño auxiliar', 'Baño en habitación principal', 'Calentador', 'Clósets', 'Cocina integral', 'Vista panorámica']::text[], array['Ascensor', 'Colegios / Universidades', 'Garaje', 'Parques cercanos', 'Portería / Recepción', 'Salón Comunal', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zonas verdes']::text[], array['Arriendo', 'Unidad Cerrada', 'Ascensor']::text[],
  'https://info.wasi.co/apartamento-alquiler-la-ceja-la-ceja/9670077', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p20');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p20'), 'p20/01.jpg', 'p20/01_t.jpg', 0, true, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 1'),
  ((select id from inmuebles where ref = 'p20'), 'p20/03.jpg', 'p20/03_t.jpg', 1, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 2'),
  ((select id from inmuebles where ref = 'p20'), 'p20/02.jpg', 'p20/02_t.jpg', 2, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 3'),
  ((select id from inmuebles where ref = 'p20'), 'p20/04.jpg', 'p20/04_t.jpg', 3, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 4'),
  ((select id from inmuebles where ref = 'p20'), 'p20/05.jpg', 'p20/05_t.jpg', 4, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 5'),
  ((select id from inmuebles where ref = 'p20'), 'p20/06.jpg', 'p20/06_t.jpg', 5, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 6'),
  ((select id from inmuebles where ref = 'p20'), 'p20/08.jpg', 'p20/08_t.jpg', 6, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 7'),
  ((select id from inmuebles where ref = 'p20'), 'p20/10.jpg', 'p20/10_t.jpg', 7, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 8'),
  ((select id from inmuebles where ref = 'p20'), 'p20/11.jpg', 'p20/11_t.jpg', 8, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 9'),
  ((select id from inmuebles where ref = 'p20'), 'p20/07.jpg', 'p20/07_t.jpg', 9, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 10'),
  ((select id from inmuebles where ref = 'p20'), 'p20/09.jpg', 'p20/09_t.jpg', 10, false, 'SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA — fotografía 11');

-- ─── p28 · HERMOSO LOTE EN PARCELACION EXCLUSIVA
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p28', '9359329', 'HERMOSO LOTE EN PARCELACION EXCLUSIVA', 'Ubicado en parcelación con portería 24 horas, a solo 7 minutos del parque principal de El Retiro. Lote con hermosa vista, excelente entorno natural y topografía ideal para construir. Una gran opción para vivir o invertir en El Retiro.',
  'Lote', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  740000000, 'El Retiro', null,
  2347, null, null, null, null,
  5, 2024, null, null,
  array['Vista panorámica']::text[], array['Portería / Recepción', 'Trans. público cercano', 'Urbanización Cerrada', 'Vigilancia', 'Zonas verdes']::text[], array['Venta', 'Lote', 'Portería 24h']::text[],
  'https://info.wasi.co/lote-terreno-venta-parque-principal-del-retiro-el-retiro/9359329', true, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p28');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p28'), 'p28/08.jpg', 'p28/08_t.jpg', 0, true, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 1'),
  ((select id from inmuebles where ref = 'p28'), 'p28/03.jpg', 'p28/03_t.jpg', 1, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 2'),
  ((select id from inmuebles where ref = 'p28'), 'p28/05.jpg', 'p28/05_t.jpg', 2, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 3'),
  ((select id from inmuebles where ref = 'p28'), 'p28/01.jpg', 'p28/01_t.jpg', 3, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 4'),
  ((select id from inmuebles where ref = 'p28'), 'p28/02.jpg', 'p28/02_t.jpg', 4, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 5'),
  ((select id from inmuebles where ref = 'p28'), 'p28/04.jpg', 'p28/04_t.jpg', 5, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 6'),
  ((select id from inmuebles where ref = 'p28'), 'p28/06.jpg', 'p28/06_t.jpg', 6, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 7'),
  ((select id from inmuebles where ref = 'p28'), 'p28/07.jpg', 'p28/07_t.jpg', 7, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 8'),
  ((select id from inmuebles where ref = 'p28'), 'p28/09.jpg', 'p28/09_t.jpg', 8, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 9'),
  ((select id from inmuebles where ref = 'p28'), 'p28/10.jpg', 'p28/10_t.jpg', 9, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 10'),
  ((select id from inmuebles where ref = 'p28'), 'p28/11.jpg', 'p28/11_t.jpg', 10, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 11'),
  ((select id from inmuebles where ref = 'p28'), 'p28/12.jpg', 'p28/12_t.jpg', 11, false, 'HERMOSO LOTE EN PARCELACION EXCLUSIVA — fotografía 12');

-- ─── p41 · VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS
insert into inmuebles (
  ref, codigo, titulo, descripcion, tipo, operacion, estado,
  precio, municipio, sector, area, area_lote, alcobas, banos, garajes,
  estrato, anio, piso, ascensor, internas, externas, etiquetas,
  enlace_externo, destacado, visible_publico
) values (
  'p41', '8143638', 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS', 'Hermoso Lote Independiente Ubicado a 10 minutos del casco Urbano de La Ceja, con excelente Topografía, ideal para crear espacios soñados, zona de alta valorización, escrituras al 100%, buena vista, con acceso para cualquier vehículo.',
  'Lote', 'venta'::operacion_tipo, 'disponible'::estado_tipo,
  650000000, 'La Ceja', 'Vereda San Nicolás',
  4502, null, null, null, null,
  3, 2010, null, null,
  array['Vista panorámica']::text[], array['Trans. público cercano', 'Zonas verdes']::text[], array['Venta', 'Lote']::text[],
  'https://info.wasi.co/lote-terreno-venta-la-ceja-la-ceja/8143638', false, true
)
on conflict (ref) do update set
  codigo = excluded.codigo, titulo = excluded.titulo,
  descripcion = excluded.descripcion, tipo = excluded.tipo,
  operacion = excluded.operacion, precio = excluded.precio,
  municipio = excluded.municipio, sector = excluded.sector,
  area = excluded.area, area_lote = excluded.area_lote,
  alcobas = excluded.alcobas, banos = excluded.banos, garajes = excluded.garajes,
  estrato = excluded.estrato, anio = excluded.anio,
  piso = excluded.piso, ascensor = excluded.ascensor,
  internas = excluded.internas, externas = excluded.externas,
  etiquetas = excluded.etiquetas, enlace_externo = excluded.enlace_externo,
  destacado = excluded.destacado;
delete from fotos where inmueble_id = (select id from inmuebles where ref = 'p41');
insert into fotos (inmueble_id, ruta, ruta_mini, orden, es_portada, alt) values
  ((select id from inmuebles where ref = 'p41'), 'p41/08.jpg', 'p41/08_t.jpg', 0, true, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 1'),
  ((select id from inmuebles where ref = 'p41'), 'p41/03.jpg', 'p41/03_t.jpg', 1, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 2'),
  ((select id from inmuebles where ref = 'p41'), 'p41/04.jpg', 'p41/04_t.jpg', 2, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 3'),
  ((select id from inmuebles where ref = 'p41'), 'p41/01.jpg', 'p41/01_t.jpg', 3, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 4'),
  ((select id from inmuebles where ref = 'p41'), 'p41/02.jpg', 'p41/02_t.jpg', 4, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 5'),
  ((select id from inmuebles where ref = 'p41'), 'p41/05.jpg', 'p41/05_t.jpg', 5, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 6'),
  ((select id from inmuebles where ref = 'p41'), 'p41/06.jpg', 'p41/06_t.jpg', 6, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 7'),
  ((select id from inmuebles where ref = 'p41'), 'p41/07.jpg', 'p41/07_t.jpg', 7, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 8'),
  ((select id from inmuebles where ref = 'p41'), 'p41/09.jpg', 'p41/09_t.jpg', 8, false, 'VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS — fotografía 9');

-- Orden en que aparecen los destacados en la portada.
with numerados as (
  select id, row_number() over (order by precio desc nulls last) as n
  from inmuebles where destacado
)
update inmuebles i set orden_destacado = numerados.n
from numerados where numerados.id = i.id;

commit;

-- Comprobación
select
  (select count(*) from inmuebles) as inmuebles,
  (select count(*) from fotos)     as fotos,
  (select count(*) from inmuebles where destacado) as destacados;
