/* ============================================================
   REAL Bienes Raíces — Base oficial de inmuebles
   Fuente única: fichas oficiales wasi (info.wasi.co).
   No modificar precios, áreas ni características.
   42 inmuebles. Fotografías en assets/img/props/<id>/, extraídas
   de cada ficha oficial. El array "order" define el orden de
   presentación de la galería (portada = order[0]); los archivos
   NN.jpg conservan la numeración original de wasi.
   ============================================================ */

/* Dominio oficial. Se usa para armar URLs absolutas (canonical, og:image,
   enlaces para compartir). Si el dominio cambia, se cambia aqui. */
const SITE = "https://realbienesraices.com.co";

const CONTACT = {
  brand: "REAL Bienes Raíces",
  whatsapp: "573232273772",
  phones: ["323 227 3772", "300 692 4702"],
  email: "realbienesraices.col@gmail.com",
  instagram: "https://www.instagram.com/real.bienesraices/",
  city: "La Ceja, Antioquia — Oriente Antioqueño",
  address: "CRA 17 # 23-28, La Ceja, Antioquia",
  hours: [
    ["Lunes a viernes", "9:00 a.m. – 1:00 p.m. · 2:00 p.m. – 6:00 p.m."],
    ["Sábados", "9:00 a.m. – 1:00 p.m."],
  ],
};

/* Datos legales del responsable (para las paginas legales y el pie) */
const LEGAL = {
  razonSocial: "Yeny Zuleima Alzate Castaño",
  nit: "39191366-0",
  responsable: "Yeny Zuleima Alzate Castaño",
  direccion: "CRA 17 # 23-28, La Ceja, Antioquia, Colombia",
};

/* Datos de la empresa (seccion Nosotros y cifras) */
const COMPANY = {
  desde: 2016,
  municipios: ["La Ceja", "El Retiro", "El Carmen de Viboral", "Rionegro"],
  inmueblesVendidos: "+110",
  familiasAtendidas: "+250",
  /* foto = archivo en assets/img/team/<foto>.webp
     cargo es opcional: si esta vacio, la tarjeta muestra solo el nombre */
  equipo: [
    { nombre: "Yeny Zuleima Alzate Castaño", foto: "yeni", cargo: "" },
    { nombre: "Jairo Alonso Londoño Alzate", foto: "jairo", cargo: "" },
    { nombre: "Yuli Bibiana Ríos", foto: "bibiana", cargo: "" },
    { nombre: "Milady Tatiana González Morales", foto: "tatiana", cargo: "" },
  ],
};

const PROPERTIES = [
  {
    id: "p35", code: "8754510",
    title: "Venta de Casa Campestre en La Ceja - Sector El Tambo",
    price: 2600000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: "El Tambo",
    area: 356, areaLote: 1796, rooms: 3, baths: 4, garages: 10, estrato: 5, year: 2023,
    tags: ["Venta", "Campestre"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/8754510",
    photos: 22, cover: 1, order: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20, 21, 22, 19],
    featured: true,
    desc: "Características del lote y la casa: • Área del lote: 1.796 m² • Área construida: 356 m² • Estrato: 5 rural • Estado: Construcción finalizada en octubre de 2023 Distribución y comodidades: • Habitaciones: • 2 habitaciones de huéspedes con baño y vestier • Habitación principal con 2 vestieres, jacuzzi y salida al lote • Baños: • Baño social en la sala • Áreas sociales y funcionales: • Sala abierta • Cocina con alacena • Zona de ropas con claraollas • Cuarto de linos • Cuarto útil • Exteriores: • Zona verde plana de aproximadamente 500 m² • Acceso a un hilo de agua que pasa por la unidad Parqueaderos: • Espacio para 8 carros más 2 cubiertos Servicios y ubicación: • Conexión a gas natural y acueducto • Administración: $492.000 • Ubicación: La Ceja, sector El Tambo 📍 Ubicación estratégica en una zona tranquila y de alta valorización 📞 Contáctanos para más información o agendar una visita.",
    internas: ["Agua", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica", "Jacuzzi"],
    externas: ["Cochera / Garaje", "Jardín", "Parqueadero visitantes", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p31", code: "9164131",
    title: "Arriendo Hermosa Casa en Llanogrande – Zona AAA",
    price: 17000000, operation: "arriendo", type: "Casa",
    city: "Rionegro", sector: "Llanogrande",
    area: 395, areaLote: 1640, rooms: 4, baths: 4, garages: 9, estrato: 6, year: 2025,
    tags: ["Arriendo", "Unidad Cerrada"],
    link: "https://info.wasi.co/casa-alquiler-llanogrande-rionegro/9164131",
    photos: 18, cover: 17, order: [17, 6, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 14, 15, 16, 18, 12, 13],
    featured: true,
    desc: "Ubicada en una exclusiva unidad cerrada sobre la recta de Llanogrande, esta propiedad ofrece una combinación perfecta de diseño, comodidad y entorno natural. Características del conjunto residencial: Unidad cerrada con portería Salón social Juegos infantiles Cancha múltiple Características de la casa: Área construida: 395 m² en un solo nivel Área del lote: 1.640 m² totalmente plano Distribución funcional y espacios abiertos con excelente iluminación natural gracias a sus grandes ventanales Cocina integral abierta 4 alcobas (o 3 alcobas + biblioteca) 3 baños completos + baño social Alcoba de servicio con baño Amplio salón-comedor de concepto abierto Terraza cubierta con cocineta y asador Zonas verdes amplias con árboles frutales Ubicación privilegiada dentro de una de las zonas más exclusivas y valorizadas del oriente antioqueño. Impuesto predial anual: $4.561.866",
    internas: ["Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Cocina integral", "Hall de alcobas", "Vista panorámica"],
    externas: ["Cochera / Garaje", "Jardín", "Parqueadero visitantes", "Parques cercanos", "Portería / Recepción", "Terraza", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zonas verdes"],
  },
  {
    id: "p36", code: "8581860",
    title: "Hermosa finca urbana en La Ceja!",
    price: 1780000000, operation: "venta", type: "Finca",
    city: "La Ceja", sector: "El Tambo",
    area: 480, areaLote: 920, rooms: 5, baths: 4, garages: 2, estrato: 4, year: 2025,
    tags: ["Venta", "Finca"],
    link: "https://info.wasi.co/finca-venta-la-ceja-la-ceja/8581860",
    photos: 29, cover: 25, order: [25, 18, 1, 2, 3, 4, 5, 6, 7, 8, 12, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 10, 11, 13, 14, 17, 9, 15, 16],
    featured: true,
    desc: "Ubicada a tan solo 5 minutos del parque principal, esta espectacular finca combina comodidad, naturaleza y excelente ubicación. ✅ Lote: 920 m² ✅ Construcción: Aproximadamente 480 m² ✅ Portón eléctrico, palmeras, jardines y árboles frutales Distribución: 🔹 Primer nivel: • Garaje cubierto para dos carros • Cocina completa • Comedor amplio y sala espaciosa • Jacuzzi y zona BBQ • Habitación en primer nivel • Baño social completo • Zonas verdes y pozo séptico con hidro Flow 🔹 Segundo nivel: • Habitación principal con balcón, vestier y baño privado • Sala de estar con balcón y chimenea • Baño social completo • Tres habitaciones adicionales con clóset (una con balcón y baño privado) • Terraza con hermosa vista y zona de ropas 💰 Precio: 1.780 millones ¡Excelente inversión en el mejor punto de La Ceja!",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica", "Chimenea", "Jacuzzi"],
    externas: ["Garaje", "Jardín", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes", "Pozo de agua natural"],
  },
  {
    id: "p40", code: "8461116",
    title: "HERMOSA FINCA EN UN LOTE DE 6.060 M2 PLANOS",
    price: 2650000000, operation: "venta", type: "Finca",
    city: "La Ceja", sector: "San Antonio",
    area: 290, areaLote: 6060, rooms: 4, baths: 4, garages: 3, estrato: 4, year: 2016,
    tags: ["Venta", "Finca"],
    link: "https://info.wasi.co/finca-venta-la-ceja-la-ceja/8461116",
    photos: 26, cover: 1, order: [1, 4, 20, 2, 3, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 21, 22, 23, 24, 25, 26, 12, 14, 16, 18],
    featured: false,
    desc: "¡Oportunidad única! Hermosa finca con excelente ubicación, perfecta para quienes buscan tranquilidad, privacidad y comodidad. Con un área construida de 290 m² sobre un lote de 6.060 m², esta propiedad ofrece un espacio amplio y funcional. En su primer nivel, cuenta con un luminoso corredor, sala-comedor, cocina equipada, zona de ropas, y una habitación de servicio con baño completo. Además, dispone de un garaje cubierto, un closet de linos y dos habitaciones con vestier y baño completo cada una. El segundo nivel alberga la espectacular habitación principal, con vestier amplio, baño completo y ducha, además de un balcón con vista al entorno natural. La finca está ubicada en una zona exclusiva, rodeada de parcelaciones, lo que garantiza alta valorización y un excelente vecindario. El terreno es mayoritariamente plano, ideal para diversos usos, y la entrada es segura con portón electrónico. Además, cuenta con árboles frutales y nativos, una perrera, cámaras de seguridad y una acogedora zona de fogata para disfrutar en familia o con amigos. A tan solo 3 minutos de la vía principal y con servicio de agua veredal, en esta finca encuentras tu tranquilidad a pocos minutos de la ciudad. ¡Una propiedad única para invertir o vivir! ¡No dejes pasar esta oportunidad, contáctanos para más detalles!",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Árboles frutales", "Cochera / Garaje", "Jardín", "Parqueadero visitantes", "Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p19", code: "9686086",
    title: "Casa esquinera en venta en exclusiva unidad cerrada.",
    price: 860000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 158, areaLote: 82, rooms: 3, baths: 4, garages: 1, estrato: 5, year: 2025,
    tags: ["Venta", "Unidad Cerrada", "Esquinera"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9686086",
    photos: 16, cover: 16, order: [16, 4, 1, 2, 3, 5, 8, 9, 10, 11, 12, 13, 14, 6, 15, 7],
    featured: true,
    desc: "Hermosa casa esquinera ubicada en una unidad cerrada, ideal para quienes buscan comodidad, amplitud y seguridad. En el primer nivel cuenta con moderna cocina integral, amplia sala–comedor con excelente iluminación natural, baño social, zona de ropas independiente y garaje. En el segundo nivel encontrarás una cómoda habitación principal con vestier, baño privado y balcón; dos habitaciones auxiliares con clóset, baño y balcón; una tercera habitación con clóset y baño, además de un acogedor estudio, perfecto para oficina o zona de lectura. La unidad residencial ofrece vigilancia 24 horas, salón social, gimnasio, juegos infantiles y zona de mascotas, brindando un entorno tranquilo y completo para toda la familia. Una excelente oportunidad para vivir con confort, privacidad y todas las comodidades en un solo lugar",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Área Social", "Centros comerciales", "Cochera / Garaje", "Jardín", "Parqueadero visitantes", "Parques cercanos", "Patio", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes"],
  },
  {
    id: "p24", code: "9505533",
    title: "Hermosa casa esquinera en unidad abierta – Zona de alta valorización",
    price: 825000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 150, areaLote: null, rooms: 5, baths: 4, garages: 1, estrato: 4, year: 2025,
    tags: ["Venta", "Unidad Abierta", "Esquinera"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9505533",
    photos: 14, cover: 9, order: [9, 1, 2, 4, 5, 6, 7, 10, 12, 14, 3, 8, 11, 13],
    featured: false,
    desc: "Con amplios y cómodos espacios, excelente ubicación y rodeada de zona verde. Primer nivel: • Sala – comedor • Garaje con motor eléctrico • Habitación con clóset • Baño completo • Zona de ropas • Grandes ventanales con salida hacia la zona verde Segundo nivel: • 3 habitaciones (principal con baño exterior y balcón) • Sala de estar o estudio • Baño compartido para las otras 2 habitaciones • Una habitación adicional con balcón y clóset",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Cochera / Garaje", "Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p42", code: "8108623",
    title: "VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA",
    price: 990000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 184, areaLote: null, rooms: 4, baths: 4, garages: 1, estrato: 5, year: 2010,
    tags: ["Venta", "Unidad Cerrada", "Portería 24h"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/8108623",
    photos: 24, cover: 1, order: [1, 4, 13, 2, 3, 5, 6, 7, 9, 10, 11, 12, 14, 17, 22, 23, 24, 8, 15, 16, 18, 19, 20, 21],
    featured: false,
    desc: "Se vende Casa Medianera en Unidad Cerrada con portería 24 horas, en el primer nivel cuenta con garaje con motor eléctrico, sala - comedor amplio, cocina integral moderna, baño social, cuarto útil y zona de ropas. En el segundo nivel, cuenta con 4 habitaciones, la primera es una habitación principal con Closet, baño, balcón, la segunda es una habitación con closet y baño, tercera habitación con closet y baño, cuarta habitación con closet y una terraza. Excelente ubicación, ubicada cerca al centro comercial Viva La Ceja, la unidad cuenta con salón social y juegos para niños, se encuentra cerca a zonas verdes, supermercados, farmacias, transporte público y locación tranquila para vivir.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica", "Turco"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Colegios / Universidades", "Parques cercanos", "Portería / Recepción", "Terraza", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes", "Salón Comunal"],
  },
  {
    id: "p18", code: "9704253",
    title: "Apartamento en venta – 5° piso en unidad cerrada",
    price: 570000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 75.5, areaLote: null, rooms: 3, baths: 2, garages: 1, estrato: 4, year: 2024,
    floor: 5, elevator: true,
    tags: ["Venta", "Unidad Cerrada"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9704253",
    photos: 18, cover: 7, order: [7, 1, 11, 2, 3, 4, 5, 6, 8, 10, 12, 14, 15, 16, 17, 9, 13, 18],
    featured: false,
    desc: "Moderno y funcional apartamento ubicado en un quinto piso, dentro de unidad residencial cerrada. Cuenta con elegante cocina integral, sala–comedor con acceso a un amplio balcón, habitación principal con vestier, baño privado y balcón, dos habitaciones adicionales con clóset, baño completo con ducha para las habitaciones auxiliares y zona de ropas independiente. Incluye parqueadero y cuarto útil, ideal para almacenamiento y organización. 📍 Excelente ubicación: cerca del Centro Comercial Viva La Ceja, Tiendas D1, panaderías, comercio y zonas de fácil acceso. Un espacio perfecto para vivir con comodidad, tranquilidad y alta valorización.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Ascensor", "Centros comerciales", "Garaje", "Parques cercanos", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Zonas verdes"],
  },
  {
    id: "p21", code: "9568711",
    title: "Hermoso apartamento en 5° piso, unidad cerrada",
    price: 540000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 74, areaLote: null, rooms: 3, baths: 2, garages: 1, estrato: 4, year: 2026,
    floor: 5, elevator: true,
    tags: ["Venta", "Unidad Cerrada"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9568711",
    photos: 19, cover: 5, order: [5, 2, 9, 1, 3, 4, 6, 7, 8, 11, 12, 13, 14, 15, 16, 17, 10, 18, 19],
    featured: true,
    desc: "Disfruta del confort y el estilo en este apartamento de 74 m², ubicado en un quinto piso con doble altura, que brinda amplitud, elegancia y una excelente entrada de luz natural. Distribución: 3 alcobas con clóset en todas las habitaciones. 2 baños completos con acabados modernos. Sala–comedor amplia con excelente iluminación. Balcón con vista despejada. Cocina integral y zona de ropas independiente. Parqueadero. Zonas comunes: Zona de mascotas. Sendero peatonal y amplias zonas verdes. Espacio co–working. Salón social. Sauna y turco. Gimnasio completamente dotado. Juegos infantiles. Zona para bicicletas. Ubicación privilegiada: Se encuentra cerca a la Terminal de Transporte, la Unidad Deportiva y la Plaza de Mercado, con fácil acceso a transporte público, colegio, zonas comerciales y servicios. Este apartamento es la combinación perfecta entre comodidad, modernidad y ubicación, ideal para vivir o invertir.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Ascensor", "Colegios / Universidades", "Garaje", "Gimnasio", "Parques cercanos", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes"],
  },
  {
    id: "p13", code: "9818230",
    title: "CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4",
    price: 690000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 136, areaLote: null, rooms: 3, baths: 3, garages: 1, estrato: 4, year: 2023,
    tags: ["Venta", "Unidad Abierta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9818230",
    photos: 20, cover: 14, order: [14, 1, 6, 2, 3, 4, 5, 7, 9, 10, 11, 13, 15, 17, 18, 8, 12, 16, 19, 20],
    featured: false,
    desc: "CASA UNIFAMILIAR EN VENTA – SECTOR ESTRATO 4 Excelente oportunidad en unidad abierta, ubicada en un sector tranquilo y de alta valorización, cerca al Centro Comercial Viva. Área construida: 136 m² aprox. Estrato: 4 Valor: $690.000.000 Distribución: Primer nivel: Cocina Sala comedor amplia Baño social Zona de ropas Garaje con motor eléctrico Segundo nivel: Habitación principal con Vestier, baño privado y balcón Segunda habitación con clóset y baño Tercera habitación con clóset Baño completo adicional con ducha Excelente ubicación, cómodos espacios y entorno ideal para vivir en familia.",
    internas: ["Agua", "Balcón", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Electricidad", "Suelo de cerámica / mármol", "Unifamiliar", "Vista panorámica", "Zona de lavandería"],
    externas: ["Acceso pavimentado", "Centros comerciales", "Cerca zona urbana", "Colegios / Universidades", "Garaje", "Parques cercanos", "Trans. público cercano", "Zona residencial"],
  },
  {
    id: "p30", code: "9313308",
    title: "Venta de apartamento dúplex en La Ceja, Antioquia.",
    price: 430000000, operation: "venta", type: "Dúplex",
    city: "La Ceja", sector: null,
    area: 78, areaLote: null, rooms: 2, baths: 3, garages: null, estrato: 3, year: 2025,
    floor: 3,
    tags: ["Venta", "Unidad Abierta", "Dúplex"],
    link: "https://info.wasi.co/duplex-venta-la-ceja-la-ceja/9313308",
    photos: 13, cover: 2, order: [2, 7, 4, 1, 3, 5, 6, 9, 10, 11, 8, 12, 13],
    featured: false,
    desc: "Ubicado en un sector tranquilo y con excelente valorización. El apartamento se encuentra en unidad abierta, en un tercer piso, con espacios amplios y buena iluminación natural. Área construida: 78 m² Precio: $430.000.000 Distribución: • Dos habitaciones, una de ellas con clóset y baño privado • Baño social completo • Sala y comedor • Cocina amplia • Zona de ropas independiente • Balcón • Dúplex, con excelente distribución de espacios Ideal para quienes buscan tranquilidad, amplitud y comodidad en una zona residencial. Interesados pueden comunicarse para más información o agendar una visita",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p34", code: "9363658",
    title: "Casa en Unidad Cerrada con Portería 24h",
    price: 690000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 136, areaLote: null, rooms: 3, baths: 4, garages: 1, estrato: 5, year: 2024,
    tags: ["Venta", "Unidad Cerrada", "Portería 24h"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9363658",
    photos: 18, cover: 1, order: [1, 4, 15, 2, 3, 5, 6, 8, 10, 12, 17, 7, 9, 11, 13, 14, 16, 18],
    featured: false,
    desc: "¡Tu nuevo hogar te espera! Esta hermosa casa medianera, ubicada en una tranquila y segura unidad cerrada, ofrece todas las comodidades que necesitas para vivir con tranquilidad y confort. Cuenta con portería 24 horas, zona de juegos infantiles y salón social, perfecto para compartir momentos especiales en comunidad. Distribución de la casa: 🔹 Primer Nivel: Amplia sala-comedor con excelente iluminación natural Cocina integral moderna Baño social Zona de ropas independiente Patio Garaje privado 🔹 Segundo Nivel: Habitación principal con balcón, vestier y baño privado 2 habitaciones auxiliares con clóset Baño auxiliar completo Estudio ideal para teletrabajo o zona de lectura ¡Espacios funcionales y acogedores pensados para tu bienestar y el de tu familia! 📍 Ubicación privilegiada cerca de transporte, colegios y zonas comerciales.",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Parqueadero visitantes", "Parques cercanos", "Patio", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes"],
  },
  {
    id: "p37", code: "8489933",
    title: "Finca Campestre en Venta – ¡Amoblada y con Acabados de Lujo!",
    price: 1500000000, operation: "venta", type: "Finca",
    city: "La Ceja", sector: null,
    area: 430, areaLote: 1683, rooms: 3, baths: 5, garages: 5, estrato: 5, year: 2024,
    tags: ["Venta", "Campestre", "Amoblada"],
    link: "https://info.wasi.co/finca-venta-la-ceja-la-ceja/8489933",
    photos: 28, cover: 1, order: [1, 14, 2, 3, 4, 5, 6, 8, 9, 10, 12, 13, 15, 17, 18, 19, 21, 23, 24, 25, 26, 27, 28, 7, 11, 16, 20, 22],
    featured: false,
    desc: "📏 Lote: 1.683,5 m² 🏡 Construida: 430 m² 💰 Precio amoblada: $1.550.000.000 Sin amoblar: $1.500.000.000 Distribución: Exteriores y Parqueadero: Detalles y Acabados: 🔹 Pisos SPC vinilo clic y piedra natural en patios y duchas 🔹 Grifería italiana en cascada 🔹 Ventanas, puertas y muebles en roble 🔹 Enchapes en mandalas español 🔹 Calentador Bosch e hidroflow 📞 Contáctanos y agenda tu visita!",
    internas: ["Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Vista panorámica", "Chimenea", "Turco"],
    externas: ["Garaje", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p38", code: "8481827",
    title: "¡Tu refugio en la naturaleza te espera! Finca en unidad cerrada.",
    price: 1090000000, operation: "venta", type: "Finca",
    city: "La Ceja", sector: null,
    area: 270, areaLote: 408, rooms: 3, baths: 4, garages: null, estrato: 5, year: 2016,
    tags: ["Venta", "Unidad Cerrada", "Campestre"],
    link: "https://info.wasi.co/finca-venta-la-ceja-la-ceja/8481827",
    photos: 25, cover: 21, order: [21, 12, 4, 1, 2, 3, 5, 6, 7, 9, 13, 14, 19, 20, 22, 23, 24, 25, 15, 18, 8, 10, 11, 16, 17],
    featured: false,
    desc: "Vive la experiencia de una propiedad única, donde la comodidad y la tranquilidad del campo se combinan a la perfección. Esta hermosa finca, ubicada en una exclusiva unidad cerrada, te ofrece el espacio, la seguridad y el ambiente natural que siempre has soñado. Características de la propiedad: Área total del lote: 408 m² Área construida: 270 m² Precio: $1,090 millones (negociables) Distribución y espacios: Primer nivel: Sala de video para disfrutar de tus momentos de ocio Sala de estar amplia y luminosa, ideal para relajarte Cocina amplia con suficiente espacio para crear tus mejores platos Comedor que conecta con el jardín Baño social moderno y funcional Cuarto útil y zona de ropas discretos y bien ubicados Segundo nivel: Estudio perfecto para oficina o lectura Habitación principal con un gran clóset, balcón privado y baño en suite Habitación secundaria con clóset y baño privado Mandarda con baño y clóset, perfecta para visitas o almacenamiento adicional Exteriores: Jardín privado rodeado de naturaleza Amplia zona verde para disfrutar al aire libre Acceso a un hermoso bosque campestre dentro de la unidad La unidad cerrada ofrece: Seguridad 24/7, garantizando tu tranquilidad Zona húmeda para disfrutar con familia y amigos",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Clósets", "Cocina integral", "Vista panorámica", "Chimenea"],
    externas: ["Garaje", "Jardín", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes", "Portería / Recepción", "Urbanización Cerrada"],
  },
  {
    id: "p17", code: "9742890",
    title: "Finca ubicada en el Carmen de Viboral, terreno totalmente plano",
    price: 1050000000, operation: "venta", type: "Finca",
    city: "El Carmen de Viboral", sector: null,
    area: 110, areaLote: 1200, rooms: 3, baths: 2, garages: 3, estrato: 4, year: 2020,
    tags: ["Venta", "Finca", "Campestre"],
    link: "https://info.wasi.co/finca-venta-parque-principal-el-carmen-de-viboral-el-carmen-de-viboral/9742890",
    photos: 16, cover: 2, order: [2, 1, 14, 3, 4, 5, 6, 7, 8, 10, 11, 13, 15, 16, 9, 12],
    featured: false,
    desc: "Descubre esta acogedora finca ubicada en una zona de excelente valorización en El Carmen de Viboral. Su terreno totalmente plano y su privilegiada ubicación la convierten en una oportunidad ideal para vivienda o descanso. Características generales: -Área del lote: 1.200 m² -Área construida: 110 m² -Deck techado: 50 m² -Parqueadero -Árboles frutales -Dos aguas propias (Mantenimiento mensual: $60.000) Distribución: Primer piso: -Sala – comedor -Cocina integral -2 habitaciones con clóset -1 baño social completo -Deck amplio y techado, ideal para el disfrute familiar Segundo piso: -Habitación principal con baño privado -Balcón con vista natural Una propiedad que combina comodidad, naturaleza y tranquilidad, perfecta para quienes buscan calidad de vida en un entorno campestre con fácil acceso.",
    internas: ["Agua", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Electricidad", "Vista panorámica"],
    externas: ["Acceso pavimentado", "Árboles frutales", "Cerca zona urbana", "Garaje", "Jardín", "Parqueadero visitantes", "Zona campestre", "Zonas verdes"],
  },
  {
    id: "p39", code: "8474405",
    title: "Finca en Venta – Unidad Cerrada en La Ceja, Antioquia 🌿",
    price: 950000000, operation: "venta", type: "Finca",
    city: "La Ceja", sector: null,
    area: 180, areaLote: 2300, rooms: 4, baths: 4, garages: 2, estrato: 5, year: 2016,
    tags: ["Venta", "Unidad Cerrada", "Campestre"],
    link: "https://info.wasi.co/finca-venta-la-ceja-la-ceja/8474405",
    photos: 15, cover: 15, order: [15, 11, 1, 2, 3, 4, 6, 7, 9, 10, 12, 13, 14, 5, 8],
    featured: false,
    desc: "📍 Ubicación: Sector campestre, cerca de la zona urbana 📏 Área del lote: 2.300 m² (mayormente plano) 🏡 Área construida: 180 m² Descripción: Hermosa finca en unidad cerrada, ubicada en un entorno natural privilegiado, combinando tranquilidad, seguridad y cercanía a la zona urbana. Ideal para disfrutar del aire puro y la comodidad de un amplio terreno con árboles frutales. Distribución: ✅ Primer nivel: • Parqueadero cubierto para 2 carros • Cuarto útil • Sala y comedor amplios • Cocina funcional • Zona de ropas • Baño completo • Habitación auxiliar • Zona social exterior perfecta para reuniones y descanso ✅ Segundo nivel: • 3 habitaciones completas • Baño social • Balcón amplio con hermosa vista Beneficios de la parcelación: 📲 Contáctanos para más información o agendar una visita!",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Cochera / Garaje", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes", "Urbanización Cerrada"],
  },
  {
    id: "p10", code: "10027661",
    title: "Casa en Venta Unidad Cerrada",
    price: 895000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 207, areaLote: 115, rooms: 4, baths: 4, garages: 2, estrato: 5, year: 2021,
    tags: ["Venta", "Unidad Cerrada", "Portería 24h"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/10027661",
    photos: 25, cover: 10, order: [10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25],
    featured: false,
    desc: "Vendo hermosa casa en unidad cerrada, con portería y vigilancia 24 horas, ubicada cerca al Centro Comercial Viva. Construida en un lote de 115 m² y con 207 m² construidos, estrato 5. Cuenta con parqueadero para dos carros y una excelente distribución: • 2 cuartos útiles • Amplia zona de ropas • Baño social • Sala muy amplia • Comedor • Cocina integral • Patio En el segundo nivel encontrarás: • Habitación principal con vestier, baño y balcón • Habitación auxiliar con baño y clóset • Estudio • Baño social completo • Otra habitación con clóset La unidad cuenta con excelentes zonas comunes como sauna, salón social y gimnasio.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Zona de lavandería"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Gimnasio", "Patio", "Portería / Recepción", "Salón Comunal", "Urbanización Cerrada", "Vigilancia"],
  },
  {
    id: "p01", code: "9187829",
    title: "Hermosa casa en unidad cerrada – Sector El Tambo",
    price: 880000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: "El Tambo",
    area: 140, areaLote: 340, rooms: 5, baths: 4, garages: 2, estrato: 5, year: 2022,
    tags: ["Venta", "Unidad Cerrada", "Campestre"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9187829",
    photos: 25, cover: 22, order: [22, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 23, 24, 25],
    featured: false,
    desc: "Ubicada en un exclusivo sector campestre, con portería las 24 horas y amplias zonas verdes. Ideal para quienes buscan tranquilidad, seguridad y contacto con la naturaleza. Área construida: 140 m² Área total: 340 m² (140 m² construidos + 200 m² de zona verde) Precio: $880 millones (negociables) Distribución: Primer nivel: • Parqueadero para dos vehículos • Jardín privado con zona verde y BBQ • Sala-comedor con chimenea • Cocina integral • Baño social • Habitación de servicio con baño Segundo y tercer subnivel: • Tres habitaciones (dos con clóset) • Habitación principal con vestier y baño privado • Baño social completo • Amplia mansarda ideal como oficina, estudio o cuarta habitación La propiedad se encuentra en una unidad cerrada con vigilancia permanente, rodeada de naturaleza y con excelentes vías de acceso. Contáctanos para más información o para agendar una visita.",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Clósets", "Cocina integral", "Vista panorámica", "Chimenea"],
    externas: ["Cochera / Garaje", "Jardín", "Parques cercanos", "Patio", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zonas verdes"],
  },
  {
    id: "p33", code: "9040646",
    title: "Vendo hermosa casa medianera en unidad cerrada.",
    price: 890000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 141, areaLote: null, rooms: 3, baths: 3, garages: 2, estrato: 5, year: 2024,
    tags: ["Venta", "Unidad Cerrada", "Portería 24h"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9040646",
    photos: 21, cover: 1, order: [1, 3, 6, 2, 4, 5, 7, 8, 9, 10, 12, 13, 14, 15, 11, 16, 17, 18, 19, 20, 21],
    featured: false,
    desc: "Ubicada en una unidad residencial tranquila y segura, esta casa ofrece todo lo que necesitas para vivir con comodidad. La unidad cuenta con portería 24 horas, juegos infantiles, salón social, gimnasio y zona de mascotas. 📍 Distribución: Primer nivel: Garaje para dos vehículos (uno cubierto) Cuarto útil Sala - comedor amplia Baño social Cocina integral Patio Segundo nivel: Habitación principal con vestier, baño privado y balcón 2 habitaciones auxiliares con clóset Baño social completo con ducha Estudio ideal para teletrabajo o espacio adicional Una excelente opción para familias que buscan comodidad, seguridad y buena ubicación. ¡No dejes pasar esta oportunidad! Contáctanos para más información o agendar tu visita.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Colegios / Universidades", "Parqueadero visitantes", "Parques cercanos", "Patio", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes"],
  },
  {
    id: "p16", code: "9744271",
    title: "Apartamento de segundo piso en exclusiva unidad cerrada.",
    price: 365000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 70, areaLote: null, rooms: 2, baths: 2, garages: 1, estrato: 4, year: 2023,
    tags: ["Venta", "Unidad Cerrada"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9744271",
    photos: 9, cover: 3, order: [3, 9, 1, 2, 4, 5, 6, 8, 7],
    featured: false,
    desc: "Hermoso apartamento de 2º piso en exclusiva unidad cerrada, con salón social, parqueadero privado y cuarto útil. Ideal para quienes buscan comodidad, seguridad y una excelente ubicación. Características del apartamento: -Área construida: 60 m² --Terraza privada: 10 m² para disfrutar al aire libre. -Espaciosa cocina, zona de comedor y sala con acceso a balcón y terraza. -Habitación principal con amplio closet, baño privado y balcón. -Segunda habitación con closet y baño completo con ducha compartido. -Zona de ropas independiente. Adicionales: -Parqueadero privado. -Cuarto útil para almacenamiento adicional. Precio: $365 millones Ubicado en el corazón del Valle Central, con fácil acceso a vías principales y todos los servicios a tu alcance.",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Electricidad", "Gas domiciliario", "Suelo de cerámica / mármol", "Vista panorámica", "Zona de lavandería"],
    externas: ["Área Social", "Ascensor", "Garaje", "Parques cercanos", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zonas verdes"],
  },
  {
    id: "p43", code: "9930158",
    title: "Apartamento en venta – 2° piso, 80 m²",
    price: 348000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 80, areaLote: null, rooms: 3, baths: 2, garages: null, estrato: 3, year: 2020,
    floor: 2,
    tags: ["Venta"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9930158",
    photos: 12, cover: 1, order: [1, 12, 2, 4, 3, 6, 9, 8, 5, 10, 11, 7],
    featured: false,
    desc: "Ubicación: Segundo piso · Área: 80 m² · Estrato: 3 Distribución: • Balcón • Sala-comedor • Cocina integral • 3 habitaciones con clóset • Baño social • Habitación principal con baño privado Apartamento con excelente distribución, espacios cómodos y buena iluminación. Ideal para vivienda familiar o inversión. Para más información o agendar visita, contáctanos.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral"],
    externas: [],
  },
  {
    id: "p23", code: "9548654",
    title: "Apartamento en venta – 4° piso con ascensor – 66 m²",
    price: 414000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 66, areaLote: null, rooms: 3, baths: 2, garages: 1, estrato: 4, year: 2023,
    floor: 4, elevator: true,
    tags: ["Venta", "Ascensor"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9548654",
    photos: 14, cover: 4, order: [4, 5, 1, 2, 3, 6, 7, 8, 9, 10, 11, 13, 12, 14],
    featured: false,
    desc: "¡Tu nuevo hogar te está esperando! Disfruta de un apartamento moderno, con excelente iluminación y una distribución pensada para el confort. Cuenta con una acogedora sala-comedor con balcón, cocina integral, habitación principal con baño privado y closet, dos habitaciones adicionales con closet, baño social completo con ducha y zona de ropas independiente. Además, incluye parqueadero y cuarto útil. El edificio ofrece gimnasio, salón social y un ambiente tranquilo y seguro para toda la familia. 📍 ¡Una excelente opción para vivir o invertir!",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Ascensor", "Garaje", "Parques cercanos", "Salón Comunal", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p25", code: "9497592",
    title: "Apartamento en venta – Estrato 5",
    price: 470000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 61, areaLote: null, rooms: 2, baths: 2, garages: 1, estrato: 5, year: 2024,
    tags: ["Venta", "Unidad Cerrada", "Portería 24h"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9497592",
    photos: 10, cover: 1, order: [1, 3, 2, 5, 6, 7, 8, 4, 9, 10],
    featured: false,
    desc: "Ubicado en unidad cerrada con portería 24 horas, excelentes zonas comunes y zona húmeda. Características principales: • Área: 61 m² • Parqueadero privado y cuarto útil • 2 habitaciones: • Principal con vestier y baño • Auxiliar con clóset • Baño social completo • Sala comedor amplia e iluminada • Balcón con buena vista • Zona de ropas independiente",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Garaje", "Parqueadero visitantes", "Parques cercanos", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia"],
  },
  {
    id: "p26", code: "9482592",
    title: "Casa en venta en unidad abierta",
    price: 690000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 140, areaLote: null, rooms: 4, baths: 3, garages: 1, estrato: 4, year: 2023,
    tags: ["Venta", "Unidad Abierta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9482592",
    photos: 16, cover: 1, order: [1, 4, 7, 2, 3, 5, 8, 9, 11, 14, 15, 6, 10, 12, 13, 16],
    featured: false,
    desc: "Esta espaciosa y luminosa casa de dos niveles está ubicada en una unidad abierta, ideal para quienes buscan tranquilidad y comodidad en un entorno familiar. 🔹 Primer Nivel: - Garaje independiente - Jardín frontal - Sala y comedor amplios - Cocina integral - Zona de ropas independiente - Baño social completo - Habitación auxiliar - Cuarto útil 🔹 Segundo Nivel: - Habitación principal con vestier, baño privado y balcón - 2 habitaciones auxiliares, cada una con clóset - Baño social completo - Estudio 💰 Precio: $690.000.000 COP Una excelente opción por ubicación, espacio y distribución. ¡Lista para habitar!",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Colegios / Universidades", "Jardín", "Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p04", code: "9354046",
    title: "¡Se vende casa esquinera en unidad cerrada!",
    price: 755000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 150, areaLote: null, rooms: 4, baths: 3, garages: 1, estrato: 5, year: 2022,
    tags: ["Venta", "Unidad Cerrada", "Esquinera"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9354046",
    photos: 24, cover: 6, order: [6, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24],
    featured: false,
    desc: "Ubicada en una excelente zona residencial, esta acogedora casa esquinera de 2 niveles ofrece comodidad, seguridad y múltiples espacios para disfrutar en familia. ✅ Distribución del inmueble: Primer nivel: Cocina integral Sala - comedor 1 habitación auxiliar (sin clóset) Baño social Patio Zona de ropas Antejardín Garaje externo cubierto Segundo nivel: Habitación principal con clóset, baño privado, manzarda y balcón 2 habitaciones auxiliares con clóset 1 baño completo con ducha para las habitaciones auxiliares 🏘️ Zonas comunes de la unidad: Portería 24 horas Salón social Gimnasio Juegos infantiles Amplias zonas verdes Ideal para familias que buscan seguridad, tranquilidad y espacios funcionales. ¡Agenda tu visita y conoce tu nuevo hogar!",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Área Social", "Centros comerciales", "Garaje", "Jardín", "Parqueadero visitantes", "Parques cercanos", "Patio", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes"],
  },
  {
    id: "p11", code: "10000589",
    title: "Hermosa Casa en Venta",
    price: 820000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 154, areaLote: null, rooms: 4, baths: 3, garages: null, estrato: 4, year: 2026,
    tags: ["Venta", "Moderna"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/10000589",
    photos: 15, cover: 7, order: [7, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15],
    featured: false,
    desc: "Hermosa casa de dos niveles con diseño moderno, espacios amplios y excelentes acabados. Características principales: • Área construida: 154 m² • 2 niveles • Sala con chimenea • Cocina abierta con barra americana en cuarzo blanco extra • 4 habitaciones: 1 en el primer nivel y 3 en el segundo nivel. Cada habitación cuenta con clóset y escritorio de estudio incluido • 3 baños: baño social en el primer nivel, baño social en el segundo nivel y baño privado en la alcoba principal • Vestier en la habitación principal • Sala de estudio y TV en el segundo piso (incluye mueble) • Zona de ropas • Parqueadero • Balcón en la zona social del segundo piso • Balcón privado en la habitación principal Acabados: • Acabados de lujo • Enchapes de baños y pisos en porcelanato • Piso formato 1.20 x 0.60 Ideal para familias que buscan comodidad, amplitud y diseño contemporáneo en un ambiente elegante y funcional.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Chimenea", "Zona de lavandería"],
    externas: ["Cochera / Garaje"],
  },
  {
    id: "p05", code: "9548605",
    title: "Amplia casa en unidad cerrada, excelente ubicación y distribución",
    price: 770000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 156, areaLote: null, rooms: 3, baths: 3, garages: 2, estrato: 4, year: 2024,
    tags: ["Venta", "Unidad Cerrada"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9548605",
    photos: 15, cover: 10, order: [10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15],
    featured: false,
    desc: "Hermosa casa en unidad cerrada, rodeada de zonas verdes y con un diseño funcional de dos niveles. Primer nivel: una habitación adicional, baño completo con ducha, sala-comedor, cocina integral, zona de ropas, cuarto útil y doble garaje. Segundo nivel: habitación principal con baño privado y closet, segunda habitación con closet, estudio con dos balcones y un baño completo con ducha. Espacios amplios, excelente iluminación natural y un entorno tranquilo ideal para disfrutar en familia.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p03", code: "7822476",
    title: "VENDO CASA MEDIANERA EN UNIDAD ABIERTA EN LA CEJA, ANTIOQUIA",
    price: 770000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 149, areaLote: null, rooms: 3, baths: 3, garages: 2, estrato: 4, year: 2025,
    tags: ["Venta", "Unidad Abierta", "Vista Panorámica"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/7822476",
    photos: 24, cover: 11, order: [11, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24],
    featured: false,
    desc: "Se Vende Casa Medianera En Unidad Abierta, En el primer nivel cuenta con garaje doble para camioneta y automóvil, sala amplia, comedor amplio, cocina integral moderna con horno, un baño social, cuarto útil, patio cubierto con pérgola y zona de ropas independiente. En el segundo Nivel cuenta con 3 habitaciones, la primera es una habitación principal con Vestier, baño y balcón, 2 habitaciones más amplias con closet, un baño completo con ducha para las dos habitaciones y un estudio. Excelente ubicación, cerca al centro comercial Viva La Ceja, cerca de restaurantes, supermercados, zonas verdes, iglesias, colegios, hermosa panorámica y locación tranquila para vivir.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Colegios / Universidades", "Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p29", code: "9339174",
    title: "Casa Unifamiliar en Venta – Unidad Abierta en La Ceja",
    price: 640000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 150, areaLote: null, rooms: 4, baths: 4, garages: 1, estrato: 4, year: 2024,
    tags: ["Venta", "Unidad Abierta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9339174",
    photos: 20, cover: 13, order: [13, 1, 14, 2, 3, 4, 6, 7, 9, 10, 11, 12, 15, 16, 18, 19, 5, 8, 17, 20],
    featured: false,
    desc: "Te presentamos esta hermosa casa unifamiliar ubicada en una unidad abierta , ideal para quienes buscan tranquilidad, comodidad y cercanía a todo. 📍 Ubicación privilegiada: A pocos minutos del Centro Comercial Viva La Ceja , en un sector tranquilo, residencial y de fácil acceso. ✅ Características del inmueble: Primer Nivel: Moderna cocina integral Amplia sala-comedor Baño social 1 habitación con clóset y baño completo con ducha Cómodo patio con excelente iluminación Garaje con motor eléctrico para mayor comodidad y seguridad Segundo Nivel: Espaciosa habitación principal con vestier , baño privado y doble balcón 2 habitaciones adicionales con clóset 1 baño completo con ducha para las habitaciones auxiliares ✨ La casa está diseñada con espacios funcionales, excelente ventilación e iluminación natural, ideal para disfrutar en familia.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Unifamiliar", "Vista panorámica", "Chimenea"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p14", code: "9783783",
    title: "Apartamento en venta – $275.000.000",
    price: 275000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 60, areaLote: null, rooms: null, baths: null, garages: null, estrato: 4, year: 2022,
    floor: 2,
    tags: ["Venta"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9783783",
    photos: 14, cover: 1, order: [1, 6, 3, 2, 4, 5, 8, 10, 13, 7, 12, 9, 11, 14],
    featured: false,
    desc: "Apartamento en venta – $275.000.000 Área: 60 m² Estrato 4 Ubicado en un sector tranquilo y agradable para vivir, cerca de colegios y supermercados. El inmueble cuenta con: Una excelente opción para quienes buscan comodidad, buena ubicación y un entorno tranquilo.",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Cocina integral", "Electricidad", "Suelo de cerámica / mármol", "Vista panorámica"],
    externas: ["Colegios / Universidades"],
  },
  {
    id: "p07", code: "9755895",
    title: "CASA EN VENTA – SECTOR TRANQUILO.",
    price: 620000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 128, areaLote: null, rooms: 3, baths: 3, garages: 1, estrato: 4, year: 2023,
    tags: ["Venta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9755895",
    photos: 16, cover: 4, order: [4, 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16],
    featured: false,
    desc: "CASA EN VENTA – SECTOR TRANQUILO, CERCA A C.C. VIVA Se ofrece en venta casa de 128 m² de área construida, ubicada en estrato 4, en un sector residencial tranquilo, ideal para vivir en familia, con excelente cercanía al Centro Comercial Viva y zonas de fácil acceso. Distribución del inmueble: Primer nivel: -Garaje -Cocina integral -Sala–comedor -Baño social -Zona de ropas Segundo nivel: -Habitación principal con Vestier, baño privado y balcón -Segunda habitación con clóset y balcón -Tercera habitación sin clóset -Baño completo con ducha para las dos habitaciones auxiliares Valor de venta: $620.000.000 Excelente opción para quienes buscan comodidad, buena ubicación y valorización.",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Electricidad", "Unifamiliar", "Zona de lavandería"],
    externas: ["Centros comerciales", "Cerca zona urbana", "Colegios / Universidades", "Garaje", "Trans. público cercano", "Zona residencial", "Zonas verdes"],
  },
  {
    id: "p09", code: "7754352",
    title: "VENDO CASA MEDIANERA EN UNIDAD CERRADA EN LA CEJA, ANTIOQUIA",
    price: 650000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 140, areaLote: null, rooms: 3, baths: 3, garages: 1, estrato: 5, year: 2024,
    tags: ["Venta", "Unidad Cerrada", "Vista Panorámica"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/7754352",
    photos: 20, cover: 16, order: [16, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20],
    featured: false,
    desc: "Se Vende Casa Medianera En Unidad Cerrada, En el primer nivel cuenta con garaje, sala con cuarto útil - comedor, cocina integral moderna, baño social y zona de ropas. En el segundo Nivel cuenta con 3 habitaciones, la primera es una habitación principal con Vestier, baño y balcón, la segunda habitación con Closet, la tercera habitación con closet, un baño completo con ducha para las dos habitaciones y un estudio pequeño. Excelente ubicación, la unidad cuenta con portería 24 horas, juegos para niños, salón social, gimnasio y sauna, se encuentra cerca de zonas verdes, supermercados, restaurantes, hermosa panorámica y locación tranquila para vivir.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral"],
    externas: ["Cochera / Garaje", "Colegios / Universidades", "Garaje", "Parqueadero visitantes", "Parques cercanos", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes", "Gimnasio"],
  },
  {
    id: "p12", code: "9069142",
    title: "VENDO CASA MEDIANERA UNIFAMILIAR EN UNIDAD ABIERTA",
    price: 610000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 120, areaLote: null, rooms: 2, baths: 2, garages: 1, estrato: 4, year: 2024,
    tags: ["Venta", "Unidad Abierta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9069142",
    photos: 19, cover: 9, order: [9, 1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19],
    featured: false,
    desc: "¡Tu nuevo hogar te espera! Hermosa casa unifamiliar medianera, diseñada para ofrecer comodidad y funcionalidad en cada espacio. Primer nivel: Cocina integral moderna. Sala-comedor con excelente iluminación natural. Baño social. Patio interior ideal para zona verde o BBQ. Garaje con puerta eléctrica. Segundo nivel: Habitación principal amplia con vestier, baño privado tipo bañera y balcón. Habitación auxiliar con clóset. Baño social completo con ducha. Zona de ropas independiente. Ideal para quienes buscan un hogar confortable, bien distribuido y con excelente ubicación.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Unifamiliar", "Vista panorámica"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p22", code: "9561860",
    title: "Venta de Casa en Unidad Semi-Cerrada – La Ceja",
    price: 640000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 140, areaLote: null, rooms: 3, baths: 3, garages: 1, estrato: 4, year: 2022,
    tags: ["Venta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9561860",
    photos: 26, cover: 17, order: [17, 8, 14, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 13, 15, 16, 22, 23, 12, 21, 24, 25, 26, 18, 19, 20],
    featured: false,
    desc: "Hermosa casa ubicada en una tranquila unidad semi-cerrada, con amplios espacios y excelente iluminación natural. ✨ Primer nivel: Cocina integral moderna Sala independiente Comedor independiente Baño social Sala de TV o estar familiar Patio amplio con jardín Parqueadero privado ✨ Segundo nivel: Sala de estar o estudio con balcón 2 habitaciones auxiliares con clóset Habitación principal con clóset, baño privado y balcón Baño social completo con ducha 🏞️ Zonas comunes y entorno: Parque con zonas verdes Cerca al Hospital de La Ceja Cercanía a supermercados, iglesias y transporte público",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Cochera / Garaje", "Colegios / Universidades", "Jardín", "Parques cercanos", "Patio", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p27", code: "9435305",
    title: "Hermosa casa campestre en unidad cerrada",
    price: 530000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 76, areaLote: 127, rooms: 3, baths: 3, garages: 1, estrato: 5, year: 2022,
    tags: ["Venta", "Unidad Cerrada", "Campestre"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9435305",
    photos: 17, cover: 14, order: [14, 13, 1, 2, 3, 4, 7, 8, 15, 16, 17, 5, 6, 12, 11, 9, 10],
    featured: false,
    desc: "Ubicada en una unidad cerrada con portería 24 horas, zonas verdes y agradables áreas comunes, esta propiedad combina tranquilidad, seguridad y comodidad para toda la familia. Área del lote: 127 m² Área construida: 76 m² Distribución: • Primer nivel: sala comedor, cocina integral, zona de ropas independiente, baño social. • Segundo nivel: tres habitaciones (dos de ellas con clóset), baño social compartido, estudio o sala auxiliar y habitación principal con baño privado, vestier y balcón.",
    internas: ["Baño auxiliar", "Baño en habitación principal", "Biblioteca/Estudio", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Garaje", "Jardín", "Parqueadero visitantes", "Parques cercanos", "Patio", "Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zona infantil", "Zonas verdes"],
  },
  {
    id: "p32", code: "9081989",
    title: "VENDO HERMOSO APARTAMENTO 4 PISO CON ASCENSOR.",
    price: 385000000, operation: "venta", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 67, areaLote: null, rooms: 2, baths: 2, garages: 1, estrato: 4, year: 2021,
    floor: 4, elevator: true,
    tags: ["Venta", "Campestre", "Ascensor"],
    link: "https://info.wasi.co/apartamento-venta-la-ceja-la-ceja/9081989",
    photos: 16, cover: 2, order: [2, 10, 1, 3, 4, 5, 6, 7, 12, 15, 8, 13, 14, 16, 9, 11],
    featured: false,
    desc: "Piso: 4º (con ascensor) Parqueadero: 1 espacio privado Descripción del inmueble: Hermoso apartamento ubicado en zona campestre y segura, con excelente vista desde el cuarto piso. Cuenta con una distribución funcional y espacios bien aprovechados: • 2 habitaciones (la principal con baño privado y vestier; la secundaria con clóset) • 2 baños completos • Sala-comedor amplia y con buena iluminación natural • Cocina integral • Patio de ropas amplio • Balcón con hermosa vista Características adicionales: • Ascensor • Parqueadero privado • Zona tranquila y segura • Excelente ventilación e iluminación Ideal para quienes buscan tranquilidad, comodidad y un entorno natural sin alejarse de la ciudad.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Ascensor", "Colegios / Universidades", "Garaje", "Parques cercanos", "Trans. público cercano", "Zonas verdes"],
  },
  {
    id: "p02", code: "9998238",
    title: "Venta de Hermosa Casa Moderna",
    price: 760000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 120, areaLote: null, rooms: 3, baths: 3, garages: null, estrato: 4, year: 2026,
    tags: ["Venta", "Moderna"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9998238",
    photos: 18, cover: 5, order: [5, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18],
    featured: false,
    desc: "Hermosa casa de diseño moderno ubicada en uno de los sectores con mayor valorización de La Ceja, a solo 3 cuadras del Viva La Ceja. Área construida: 120 m² · 2 niveles · Acabados premium · Iluminación configurable. La propiedad cuenta con: • Cocina tipo isla con acabados modernos • Sala comedor amplia • Patio con pérgola en vidrio templado • Estudio o espacio para home office • Habitaciones con balcón • Alcoba principal con vestier, jacuzzi y solárium privado Ubicada en un sector estratégico y residencial, con alta proyección de valorización gracias a futuros proyectos viales y conexión hacia el aeropuerto y San Antonio. Precio: $760.000.000 Posibilidad de pago hasta 6 meses. Opción de crédito en reteventa. Ideal para vivir o invertir en una de las mejores zonas del Oriente Antioqueño. Contáctanos para más información, video completo o agendar visita.",
    internas: ["Balcón", "Baño en habitación principal", "Biblioteca/Estudio", "Clósets", "Cocina integral", "Jacuzzi"],
    externas: ["Centros comerciales", "Patio", "Trans. público cercano", "Zona residencial"],
  },
  {
    id: "p08", code: "9350589",
    title: "Casa en Venta en La Ceja – Excelente Ubicación y Comodidad",
    price: 630000000, operation: "venta", type: "Casa",
    city: "La Ceja", sector: null,
    area: 120, areaLote: null, rooms: 3, baths: 3, garages: 1, estrato: 4, year: 2023,
    tags: ["Venta"],
    link: "https://info.wasi.co/casa-venta-la-ceja-la-ceja/9350589",
    photos: 20, cover: 3, order: [3, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20],
    featured: false,
    desc: "Casa medianera de 2 niveles, perfecta para quienes buscan un hogar cómodo, moderno y bien ubicado. Primer nivel: • Cocina integral en excelente estado • Sala - comedor amplia y acogedora • Baño social • Zona de ropas independiente • Garaje con motor eléctrico Segundo nivel: • Habitación principal con vestier, baño privado y balcón • Segunda habitación con balcón • Tercera habitación con clóset • Baño completo con ducha para las habitaciones auxiliares 📍 Ubicación estratégica: a pocos minutos del Centro Comercial Viva La Ceja, con fácil acceso a todo lo que necesitas (supermercados, transporte, colegios, etc.) 🔑 Ideal para vivir, con espacios bien distribuidos y todos los servicios que una familia necesita.",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Clósets", "Cocina integral", "Zona de lavandería"],
    externas: ["Centros comerciales", "Cochera / Garaje", "Colegios / Universidades", "Trans. público cercano"],
  },
  {
    id: "p15", code: "9755830",
    title: "APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE",
    price: 315000000, operation: "venta", type: "Apartaestudio",
    city: "La Ceja", sector: null,
    area: 71, areaLote: null, rooms: 2, baths: 2, garages: null, estrato: 3, year: 2023,
    tags: ["Venta", "Unidad Abierta", "Campestre"],
    link: "https://info.wasi.co/apartaestudio-venta-la-ceja-la-ceja/9755830",
    photos: 13, cover: 3, order: [3, 1, 7, 2, 4, 5, 6, 8, 9, 10, 11, 12, 13],
    featured: false,
    desc: "APARTAMENTO EN VENTA – UNIDAD ABIERTA, SECTOR CAMPESTRE Se ofrece en venta apartamento de 71 m², ubicado en segundo piso, dentro de unidad abierta, estrato 3, en un entorno residencial tranquilo y de ambiente campestre. Distribución del inmueble: Cocina Zona de ropas Sala–comedor con balcón Habitación principal con clóset y baño privado Dos habitaciones auxiliares con clóset Baño social El apartamento cuenta con una distribución funcional, buena iluminación natural y espacios confortables. Ubicado en un sector tranquilo, ideal para quienes buscan calidad de vida, seguridad y un entorno agradable para vivir. Valor de venta: $315.000.000",
    internas: ["Agua", "Balcón", "Baño auxiliar", "Baño en habitación principal", "Cocina integral", "Electricidad", "Vista panorámica", "Zona de lavandería"],
    externas: ["Cerca zona urbana", "Colegios / Universidades", "Zonas verdes"],
  },
  {
    id: "p20", code: "9670077",
    title: "SE ARRIENDA APARTAMENTO 4 PISO EN UNIDAD CERRADA",
    price: 2000000, operation: "arriendo", type: "Apartamento",
    city: "La Ceja", sector: null,
    area: 64, areaLote: null, rooms: 2, baths: 2, garages: 1, estrato: 4, year: 2025,
    tags: ["Arriendo", "Unidad Cerrada", "Ascensor"],
    link: "https://info.wasi.co/apartamento-alquiler-la-ceja-la-ceja/9670077",
    photos: 11, cover: 1, order: [1, 3, 2, 4, 5, 6, 8, 10, 11, 7, 9],
    featured: false,
    desc: "Se alquila hermoso y cómodo apartamento en unidad cerrada con portería y vigilancia las 24 horas. La unidad cuenta con excelentes zonas comunes, ideales para disfrutar en familia. El apartamento tiene un área de 64 m², está ubicado en un cuarto piso con ascensor. Su distribución incluye sala-comedor, cocina, zona de ropas, balcón con hermosa vista exterior, baño social completo, una habitación auxiliar con clóset y una habitación principal con clóset y baño privado. ¡Contáctanos para más información o para agendar una visita!",
    internas: ["Balcón", "Baño auxiliar", "Baño en habitación principal", "Calentador", "Clósets", "Cocina integral", "Vista panorámica"],
    externas: ["Ascensor", "Colegios / Universidades", "Garaje", "Parques cercanos", "Portería / Recepción", "Salón Comunal", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zonas verdes"],
  },
  {
    id: "p28", code: "9359329",
    title: "HERMOSO LOTE EN PARCELACION EXCLUSIVA",
    price: 740000000, operation: "venta", type: "Lote",
    city: "El Retiro", sector: null,
    area: 2347, areaLote: null, rooms: null, baths: null, garages: null, estrato: 5, year: 2024,
    tags: ["Venta", "Lote", "Portería 24h"],
    link: "https://info.wasi.co/lote-terreno-venta-parque-principal-del-retiro-el-retiro/9359329",
    photos: 12, cover: 8, order: [8, 3, 5, 1, 2, 4, 6, 7, 9, 10, 11, 12],
    featured: true,
    desc: "Ubicado en parcelación con portería 24 horas, a solo 7 minutos del parque principal de El Retiro. Lote con hermosa vista, excelente entorno natural y topografía ideal para construir. Una gran opción para vivir o invertir en El Retiro.",
    internas: ["Vista panorámica"],
    externas: ["Portería / Recepción", "Trans. público cercano", "Urbanización Cerrada", "Vigilancia", "Zonas verdes"],
  },
  {
    id: "p41", code: "8143638",
    title: "VENDO HERMOSO LOTE INDEPENDIENTE EN LA VEREDA SAN NICOLAS",
    price: 650000000, operation: "venta", type: "Lote",
    city: "La Ceja", sector: "Vereda San Nicolás",
    area: 4502, areaLote: null, rooms: null, baths: null, garages: null, estrato: 3, year: 2010,
    tags: ["Venta", "Lote"],
    link: "https://info.wasi.co/lote-terreno-venta-la-ceja-la-ceja/8143638",
    photos: 9, cover: 8, order: [8, 3, 4, 1, 2, 5, 6, 7, 9],
    featured: false,
    desc: "Hermoso Lote Independiente Ubicado a 10 minutos del casco Urbano de La Ceja, con excelente Topografía, ideal para crear espacios soñados, zona de alta valorización, escrituras al 100%, buena vista, con acceso para cualquier vehículo.",
    internas: ["Vista panorámica"],
    externas: ["Trans. público cercano", "Zonas verdes"],
  }
];

/* Estructuras preparadas — se activan cuando existan datos reales. */
const TESTIMONIALS = [];
const STATS = [];
const BLOG_POSTS = [];

/* -------- helpers compartidos -------- */
const fmtCOP = (n) =>
  n == null ? "Consultar" :
  "$" + n.toLocaleString("es-CO", { maximumFractionDigits: 0 }).replace(/,/g, ".");

/* Las fotos pueden venir de dos sitios: de esta misma carpeta (las de
   siempre) o del almacenamiento en la nube (las que suba el panel). Si
   datos-vivos.js carga una fuente propia, manda esa. */
var FUENTE_FOTOS = null;

const imgSrc = (p, i, thumb = false) =>
  FUENTE_FOTOS
    ? FUENTE_FOTOS(p, i, thumb)
    : `assets/img/props/${p.id}/${String(i).padStart(2, "0")}${thumb ? "_t" : ""}.jpg`;

/* Si una foto no está en el almacenamiento —durante la migración, o si
   alguna se perdió— datos-vivos.js dice de dónde sacarla en su lugar. */
var RESPALDO_FOTO = null;

/* Pinta un fondo CSS. Si la imagen no carga y hay respaldo, lo usa. No se
   puede escuchar "error" en un fondo, así que se prueba con una imagen
   suelta y se corrige solo si falla. */
function ponerFondo(el, url) {
  if (!el || !url) return;
  el.style.backgroundImage = 'url("' + url + '")';
  if (typeof RESPALDO_FOTO !== "function") return;
  const alterna = RESPALDO_FOTO(url);
  if (!alterna) return;
  const sonda = new Image();
  sonda.onerror = () => { el.style.backgroundImage = 'url("' + alterna + '")'; };
  sonda.src = url;
}

/* Para los fondos que ya vienen escritos en el HTML: los repasa y corrige
   los que no carguen. */
function revisarFondos(raiz) {
  if (typeof RESPALDO_FOTO !== "function") return;
  (raiz || document).querySelectorAll('[style*="background-image"]').forEach((el) => {
    const m = /url\(['"]?([^'")]+)/.exec(el.style.backgroundImage || "");
    if (m) ponerFondo(el, m[1]);
  });
}

/* i-ésima foto según el orden de presentación (1-based sobre order) */
const orderedSrc = (p, k, thumb = false) => imgSrc(p, (p.order || [p.cover])[k] || p.cover, thumb);
const coverSrc = (p, thumb = true) => imgSrc(p, p.cover, thumb);

const priceLabel = (p) =>
  p.price == null ? "Precio a consultar"
  : fmtCOP(p.price) + (p.operation === "arriendo" ? " /mes" : "");

const waLink = (text) =>
  `https://wa.me/${CONTACT.whatsapp}?text=${encodeURIComponent(text)}`;

/* URL de la ficha en nuestro propio dominio (no la de wasi) */
/* Sin .html a proposito: el servidor redirige /propiedad.html a /propiedad,
   y un canonical que apunta a una redireccion es un error para Google.
   De aqui salen el canonical, el og:url que ve WhatsApp al compartir,
   los datos estructurados y los enlaces que manda la oficina. */
const propUrl = (p) => `${SITE}/propiedad?id=${p.id}`;

/* Ruta absoluta de una foto, para og:image y datos estructurados */
const absImg = (path) => `${SITE}/${path}`;

const propWaLink = (p) =>
  waLink(
    `Hola, REAL Bienes Raíces. Me interesa "${p.title}" (código ${p.code}, ${priceLabel(p)}). ${propUrl(p)}`
  );
