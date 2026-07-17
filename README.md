# Flujo del día — Encuesta Ronda 3

Página web para los encuestadores (checklist diario, transversal a tratamiento/control).
Publicada con **GitHub Pages** desde este repo.

- **Fuente editable:** `../Flujo del Dia - Encuesta Ronda 3.html`
- **Lo que se publica:** `index.html` (copia de la fuente)
- **URL pública:** https://oscarmdiazb.github.io/flujo-encuestadores/

## Cómo actualizar (reproducible)

1. Edita el HTML fuente (o pídeme a mí que lo cambie).
2. Corre el despliegue con tu token:

```bash
cd "materiales campo/flujo-encuestadores-site"
GH_TOKEN=tu_token ./deploy.sh "descripción del cambio"
```

Eso copia la última versión a `index.html`, hace commit y `git push`. GitHub Pages
actualiza la página en 1–2 minutos.

## Primera vez

Después del primer `push`, activa Pages una sola vez:
`github.com/oscarmdiazb/flujo-encuestadores` → **Settings → Pages → Branch: `main` → `/ (root)` → Save**.

## Notas

- El progreso del checklist se guarda en el celular de cada encuestador (`localStorage`) y se reinicia cada día.
- No lleva marca de la intervención (uso en colegios de tratamiento y control).
