#!/usr/bin/env bash
# run_tests.sh — lance les tests d'un rendu et compare au verdict attendu.
#
# Usage : ./run_tests.sh [DOSSIER_DU_RENDU] [TIMEOUT_EN_SECONDES]
#   DOSSIER_DU_RENDU contient tests.csv (modele;propriete;attendu;justification),
#   dont la première ligne non vide est un en-tête ; lignes commençant par # = commentaires, modeles/ et proprietes/ (défaut : .)
#   TIMEOUT par défaut : 10
# Variable d'environnement IMITATOR : chemin du binaire (défaut : imitator)
#
# Sortie : une ligne par test, puis un bilan.
#   OK      verdict IMITATOR = verdict attendu
#   DIFF    verdict IMITATOR ≠ verdict attendu (bug candidat… ou test faux)
#   ERREUR  pas de verdict (erreur de syntaxe, timeout, fichier manquant…)
#   REGLE   le modèle ne respecte pas les règles du sujet (section 2.1)

set -u
DIR="${1:-.}"
TIMEOUT="${2:-10}"
IMI="${IMITATOR:-imitator}"
CSV="$DIR/tests.csv"
OUT="$DIR/out"

[ -f "$CSV" ] || { echo "Fichier $CSV introuvable" >&2; exit 2; }
command -v "$IMI" >/dev/null 2>&1 || { echo "IMITATOR introuvable ($IMI)" >&2; exit 2; }
mkdir -p "$OUT"

# Vérifications légères des règles de la section 2.1 sur un modèle.
check_rules() {
  local f="$1"
  # Retire les commentaires (* ... *) avant d'analyser.
  local src
  src=$(perl -0777 -pe 's/\(\*.*?\*\)//gs' "$f")
  if grep -Eq ':[[:space:]]*(clock|parameter)' <<<"$src"; then
    echo "horloge ou paramètre déclaré"; return 1
  fi
  if grep -Eq '^[[:space:]]*(accepting[[:space:]]+)?loc[[:space:]]' <<<"$src"; then
    echo "location non urgente"; return 1
  fi
  return 0
}

ok=0; diff=0; err=0; rule=0; total=0
declare -A models

# Format : modele;propriete;attendu;justification
# - la première ligne non vide est un en-tête : toujours ignorée, quel que soit son contenu ;
# - les lignes vides et celles qui commencent par # sont ignorées (commentaires).
# La propriété sert aussi d'identifiant du test (T01, T02…).
header_seen=0
while IFS= read -r line || [ -n "$line" ]; do
  line=${line%$'\r'}                                   # fichiers enregistrés sous Windows
  [[ "$line" =~ ^[[:space:]]*$ ]] && continue          # ligne vide
  [[ "$line" =~ ^[[:space:]]*# ]] && continue          # commentaire
  if [ "$header_seen" -eq 0 ]; then header_seen=1; continue; fi
  IFS=';' read -r m t expected _rest <<<"$line"
  m=$(echo "$m" | tr -d '[:space:]'); t=$(echo "$t" | tr -d '[:space:]')
  expected=$(echo "$expected" | tr -d '[:space:]')
  total=$((total + 1)); models["$m"]=1
  model="$DIR/modeles/$m.imi"; prop="$DIR/proprietes/$t.imiprop"

  missing=""
  [ -f "$model" ] || missing="modèle introuvable : $model"
  if [ ! -f "$prop" ]; then
    [ -n "$missing" ] && missing="$missing ; "
    missing="${missing}propriété introuvable : $prop"
  fi
  if [ -n "$missing" ]; then
    echo "ERREUR $m / $t : $missing"; err=$((err + 1)); continue
  fi
  if ! why=$(check_rules "$model"); then
    echo "REGLE  $m / $t : $why"; rule=$((rule + 1))
  fi

  id="${m}_${t}"          # une même propriété peut servir à plusieurs modèles
  rm -f "$OUT/$id.res"
  timeout "$TIMEOUT" "$IMI" "$model" "$prop" -no-var-autoremove -output-prefix "$OUT/$id" \
    > "$OUT/$id.log" 2>&1
  got=$(sed -n '/BEGIN CONSTRAINT/,/END CONSTRAINT/p' "$OUT/$id.res" 2>/dev/null \
        | grep -v 'CONSTRAINT' | tr -d '[:space:]')

  if [ "$got" != "True" ] && [ "$got" != "False" ]; then
    echo "ERREUR $m / $t : pas de verdict (voir out/$id.log)"; err=$((err + 1))
  elif [ "$got" = "$expected" ]; then
    echo "OK     $m / $t : $got"; ok=$((ok + 1))
  else
    echo "DIFF   $m / $t : attendu $expected, IMITATOR $got"; diff=$((diff + 1))
  fi
done < "$CSV"

echo "----"
echo "Tests : $total | modèles distincts : ${#models[@]}"
echo "OK : $ok | DIFF : $diff | ERREUR : $err | REGLE : $rule"
