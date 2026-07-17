#!/usr/bin/env bash
# Despliegue reproducible del "Flujo del día" a GitHub Pages.
#
# Uso:
#   1. Edita el contenido en:  ../Flujo del Dia - Encuesta Ronda 3.html
#   2. Corre:  GH_TOKEN=xxxxx ./deploy.sh "mensaje del commit"
#
# La primera vez crea el repo local, lo conecta a GitHub y hace push.
# Las siguientes veces solo copia los cambios y hace push.
#
# Requisitos: un Personal Access Token (classic) con scope 'repo' en $GH_TOKEN.

set -euo pipefail

USER="oscarmdiazb"
REPO="flujo-encuestadores"
SRC="../Flujo del Dia - Encuesta Ronda 3.html"
MSG="${1:-Update flujo del día}"

cd "$(dirname "$0")"

# 1. Sincroniza la última versión del HTML fuente como index.html
cp "$SRC" index.html

# 2. Inicializa git la primera vez
if [ ! -d .git ]; then
  git init
  git branch -M main
fi

# 3. Configura el remoto con el token (no se guarda en el historial)
if [ -z "${GH_TOKEN:-}" ]; then
  echo "ERROR: define GH_TOKEN con tu Personal Access Token." >&2
  exit 1
fi
git remote remove origin 2>/dev/null || true
git remote add origin "https://${USER}:${GH_TOKEN}@github.com/${USER}/${REPO}.git"

# 4. Commit y push
git add index.html deploy.sh README.md
git commit -m "$MSG" || echo "(sin cambios que commitear)"
git push -u origin main

echo ""
echo "✔ Push listo. Página:  https://${USER}.github.io/${REPO}/"
echo "  Si es la primera vez, activa Pages:"
echo "  github.com/${USER}/${REPO} → Settings → Pages → Branch: main → / (root) → Save"
