# Sucre Tours — Brief de diseño UI/UX

> Pega este documento como primer mensaje en un proyecto nuevo de claude.ai/design
> llamado "Sucre Tours", con una instrucción como:
> "Con este brief, crea el sistema de diseño y los mockups de las pantallas principales."

## Producto

App móvil Android construida en **Flutter con Material 3**. Conecta a un guía
turístico bilingüe (español/francés) de **Sucre, Bolivia** con sus clientes:
turistas, mayormente franceses. La app permite ver recorridos, reservar, chatear
con el guía y compartir experiencias (fotos + reseñas) de otros viajeros.

- Idiomas de la interfaz y del contenido: **español, francés e inglés**.
- Una sola app con dos roles: **cliente** (turista) y **admin** (el guía, único).
- Sin pagos dentro de la app: la reserva se solicita y el guía la confirma; se paga en persona.

## Usuarios

**Turista (cliente):** 25–65 años, francés/europeo, planifica desde su teléfono,
valora fotos reales y reseñas de otros viajeros. Puede tener conexión irregular
mientras viaja: la app debe ser clara, con jerarquía fuerte y estados de carga cuidados.

**Guía (admin):** gestiona todo desde el celular entre recorridos. Necesita
acciones rápidas y de pocos taps: confirmar una reserva, responder un chat,
aprobar una reseña.

## Identidad visual

- Sucre es la **"Ciudad Blanca"**: base blanca/crema dominante.
- Color primario: **terracota/tierra** (techos coloniales).
- Acento: **azul cielo andino**.
- Tema claro y oscuro.
- La **fotografía es protagonista**: cards grandes con imagen de portada.
- Tipografía legible y cálida; sensación artesanal-moderna, no corporativa.

## Pantallas — Cliente

Bottom navigation con 4 tabs: **Recorridos · Experiencias · Chat · Perfil**.

1. Splash + selector de idioma (primera vez).
2. Login / registro (email+contraseña y Google Sign-In) + recuperar contraseña.
3. Catálogo de recorridos: cards con foto, duración, precio en Bs, rating.
4. Detalle de recorrido: galería, descripción, itinerario, punto de encuentro,
   reseñas aprobadas, CTA fijo **"Reservar"**.
5. Flujo de reserva: fecha, número de personas, nota opcional → confirmación.
6. Mis reservas: lista con chips de estado (pendiente / confirmada / rechazada /
   completada / cancelada).
7. Muro de experiencias: fotos + reseñas con estrellas de otros clientes.
8. Subir experiencia: fotos, texto y calificación 1–5 (solo tras recorrido completado;
   pasa por aprobación del guía).
9. Chat 1-a-1 con el guía: texto e imágenes, en tiempo real.
10. Perfil público del guía: foto, bio, botón de chat.
11. Perfil propio y ajustes (foto, país, idioma).

## Pantallas — Admin

Bottom navigation con 5 tabs: **Recorridos · Reservas · Moderación · Chats · Perfil**.

1. Lista de recorridos con crear/editar/desactivar.
2. Formulario de recorrido: campos multiidioma (tabs es/fr/en), galería de fotos,
   precio, duración, punto de encuentro.
3. Gestión de reservas: filtros por estado; acciones confirmar / rechazar (con nota) /
   marcar completada.
4. Cola de moderación de reseñas: aprobar / rechazar.
5. Bandeja de chats: lista de conversaciones con badge de no leídos.
6. Edición de su perfil público (bio multiidioma).

## Componentes a diseñar

- Tour card (foto grande, título, duración, precio, rating).
- Review card (avatar, nombre, estrellas, texto, miniaturas de fotos).
- Chips de estado de reserva (5 estados, con color semántico).
- Burbuja de chat (texto e imagen, propia vs. ajena, hora, leído).
- Avatar con badge de rol/no-leídos.
- Formulario multiidioma con tabs es/fr/en.
- Rating de estrellas (lectura y entrada).
- Estados vacíos ilustrados (sin reservas, sin mensajes, sin reseñas).
- Skeleton/shimmer de carga.
- Selector de idioma (onboarding y ajustes).

## Principios

- Textos 100% localizados; el diseño debe tolerar textos largos en francés.
- Touch targets ≥ 48dp; contraste AA.
- Jerarquía: foto → título → dato clave → acción.
- Máximo 2 taps para reservar desde el detalle de un recorrido.
- Mobile-first, Android (Material 3); densidad cómoda para uso en la calle.
