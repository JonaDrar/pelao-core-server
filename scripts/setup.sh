#!/usr/bin/env bash
# setup.sh — bootstrap alternativo SIN txAdmin (instalación manual de Qbox).
# Úsalo solo si prefieres clonar el framework a mano en lugar del recipe de txAdmin.
# Ejecútalo en el PC destino, desde la raíz del repo.
set -euo pipefail

RES_DIR="server-data/resources"
QBX_DIR="${RES_DIR}/[qbox]"
STD_DIR="${RES_DIR}/[standalone]"

echo "==> Creando carpetas de recursos..."
mkdir -p "$QBX_DIR" "$STD_DIR"

clone() {
    local repo="$1" dest="$2"
    if [ -d "$dest/.git" ]; then
        echo "    ya existe: $dest (git pull)"
        git -C "$dest" pull --ff-only
    else
        echo "    clonando: $repo"
        git clone --depth 1 "$repo" "$dest"
    fi
}

echo "==> Dependencias standalone (Overextended)..."
clone https://github.com/overextended/oxmysql.git       "${STD_DIR}/oxmysql"
clone https://github.com/overextended/ox_lib.git         "${STD_DIR}/ox_lib"
clone https://github.com/overextended/ox_inventory.git   "${STD_DIR}/ox_inventory"

echo "==> Núcleo de Qbox..."
clone https://github.com/Qbox-project/qbx_core.git       "${QBX_DIR}/qbx_core"

cat <<'EOF'

==> Listo (instalación base).
    Pasos restantes:
      1. Importa el SQL de qbx_core a tu base de datos.
      2. En server.cfg, descomenta los 'ensure' del framework.
      3. Revisa https://github.com/Qbox-project para más recursos (qbx_*).
    NOTA: la vía recomendada sigue siendo el recipe de txAdmin (ver docs/DEPLOY.md).
EOF
