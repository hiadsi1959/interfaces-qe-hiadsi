#!/usr/bin/env bash
# Refuse git push si un fichier *nouveau ou en staging* dépasse ~95 Mo
# (GitHub rejette au-delà de 100 Mo). Les archives déjà suivies ne sont pas rescannées.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$HERE"

LIMIT=$((95 * 1024 * 1024))
FAIL=0

check_size() {
    local f="$1"
    [[ -n "$f" && -f "$f" ]] || return 0
    local sz
    sz=$(stat -c%s "$f" 2>/dev/null || stat -f%z "$f" 2>/dev/null || echo 0)
    if (( sz >= LIMIT )); then
        local mib=$((sz / 1024 / 1024))
        echo "[VERIFIER] ERREUR : ${f} fait ${mib} Mo (limite git ~100 Mo)." >&2
        FAIL=1
    fi
}

# Staging (git add)
while IFS= read -r -d '' f; do
    check_size "$f"
done < <(git diff --cached --name-only -z 2>/dev/null || true)

# Non suivis (risque de git add telechargements/ par erreur)
while IFS= read -r -d '' f; do
    check_size "$f"
done < <(git ls-files -o --exclude-standard -z 2>/dev/null || true)

if (( FAIL )); then
    echo "" >&2
    echo "→ Archive > ~90 Mo : utilise ./PUBLIER_RELEASE.sh (GitHub Releases)," >&2
    echo "  puis mets le lien https://github.com/.../releases/download/... dans index.html." >&2
    exit 1
fi

echo "[VERIFIER] OK — rien de ≥ 95 Mo en staging / non suivi (git push possible)."