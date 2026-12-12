#!/usr/bin/env bash
# Publie une archive .tar.gz via GitHub Releases (contourne la limite 100 Mo du git push).
#
# Usage :
#   ./PUBLIER_RELEASE.sh <tag> <chemin/archive.tar.gz> "Titre ou notes courtes"
#
# Exemple (Pseudos déjà publié) :
#   ./PUBLIER_RELEASE.sh v1.4.1 \
#     /home/hiadsi/generation_pseudos/dist/generation_pseudos_v1.4_2026-11-20_corrige.tar.gz \
#     "Pseudopotential Generator v1.4 corrigé (2026-11-20)"
#
# Ensuite : bouton Download du site → data-file="https://github.com/hiadsi1959/interfaces-qe-hiadsi/releases/download/<tag>/<nom>.tar.gz"
set -euo pipefail

REPO="${GITHUB_REPOSITORY:-hiadsi1959/interfaces-qe-hiadsi}"

if [[ $# -lt 3 ]]; then
    echo "Usage: $0 <tag> <archive.tar.gz> \"notes\"" >&2
    exit 1
fi

TAG="$1"
ARCHIVE="$2"
NOTES="$3"

if [[ ! -f "$ARCHIVE" ]]; then
    echo "[PUBLIER] ERREUR : fichier introuvable : $ARCHIVE" >&2
    exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
    echo "[PUBLIER] ERREUR : installe GitHub CLI (gh) et connecte-toi : gh auth login" >&2
    exit 1
fi

BASENAME="$(basename "$ARCHIVE")"
SZ=$(( $(stat -c%s "$ARCHIVE" 2>/dev/null || stat -f%z "$ARCHIVE") / 1024 / 1024 ))
echo "[PUBLIER] $BASENAME (${SZ} Mo) → release $TAG sur $REPO"

if gh release view "$TAG" -R "$REPO" >/dev/null 2>&1; then
    echo "[PUBLIER] Tag $TAG existe — upload de l'asset (remplace si même nom)."
    gh release upload "$TAG" "$ARCHIVE" -R "$REPO" --clobber
else
    gh release create "$TAG" "$ARCHIVE" -R "$REPO" --title "$NOTES" --notes "$NOTES"
fi

echo ""
echo "Lien direct :"
echo "  https://github.com/$REPO/releases/download/$TAG/$BASENAME"
echo ""
echo "Copie ce lien dans index.html (attribut data-file du bouton Download)."