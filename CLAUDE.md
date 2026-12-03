# Reglas del Proyecto: FutBarrio

## Contexto

Aplicación web para organizar pachangas de fútbol en pistas públicas de s'Arenal (Palma y Llucmajor). Proyecto académico de 2º de CFGM SMX.

## Stack Tecnológico (ESTRICTO)

- **Back-end:** Node.js + Express (API REST sencilla).
- **Base de datos:** MySQL usando `mysql2/promise` (consultas SQL directas, SIN ORMs como Prisma o Sequelize).
- **Front-end:** HTML5, CSS3 moderno (sin Bootstrap ni Tailwind) y JavaScript vanilla (sin React, Vue ni TypeScript).
- **Mapa:** Leaflet.js + OpenStreetMap (gratuito, sin API de Google Maps).
- **Autenticación y Avisos:** Google OAuth 2.0 y Telegram Bot API (`fetch` nativo).

## Reglas de Código (OBLIGATORIAS)

1. **Simplicidad y claridad:** El código debe ser fácil de leer, lineal y muy comentado en español para poder explicarlo en una defensa oral.
2. **Estructura de archivos:**
   - `server.js` (servidor principal, OAuth, Telegram y tareas automáticas).
   - `db.js` (conexión al pool de MySQL).
   - `routes/api.js` (rutas de pistas, partidos, inscripciones y valoraciones).
   - `public/` (`index.html`, `style.css`, `app.js`).
3. **Reglas de negocio clave:**
   - Los partidos duran **1 hora y 30 minutos** desde `data_hora`; pasado ese tiempo pasan a estado `'Finalitzat'` y desaparecen del mapa.
   - No permitir inscribirse si `places_ocupades >= places_totals` ni repetir `dorsal` dentro del mismo `equip` (`'A'` o `'B'`).
   - Enviar aviso por Telegram al crearse/llenarse un partido, 1 hora antes y 2 horas después para puntuar (1-10).