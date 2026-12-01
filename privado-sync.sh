#!/usr/bin/env bash
# Copia a Drive (carpeta privada) los archivos locales que git ignora. Solo transfiere lo que cambió
# y nunca borra nada. La lista vive en .privado.list (ignorada): una ruta relativa por línea.
#   ./privado-sync.sh         local → Drive
#   ./privado-sync.sh pull    Drive → local (no pisa archivos locales más nuevos)
#   ./privado-sync.sh check   muestra diferencias sin copiar
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
DEST="${PRIVADO_REMOTE:-gd-musica:workspace-privado}"
LIST=.privado.list

case "${1:-push}" in
  push)
    [[ -f $LIST ]] || { echo "Falta $LIST" >&2; exit 1; }
    # Nada que git pueda publicar: cada ruta debe estar ignorada y fuera del índice
    while IFS= read -r f; do
      [[ -z $f || $f == \#* ]] && continue
      git check-ignore -q -- "$f" || { echo "No está ignorado por git: $f" >&2; exit 1; }
      [[ -z $(git ls-files -- "$f") ]] || { echo "Está en el índice de git: $f" >&2; exit 1; }
    done < "$LIST"
    rclone copy . "$DEST" --files-from "$LIST" --checksum --stats-one-line -v
    ;;
  pull)
    rclone copy "$DEST/$LIST" .
    rclone copy "$DEST" . --files-from "$LIST" --update --stats-one-line -v
    ;;
  check) rclone check . "$DEST" --files-from "$LIST" ;;
  *) echo "Uso: $0 [push|pull|check]" >&2; exit 2 ;;
esac
