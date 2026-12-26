#!/usr/bin/env bash
# ProjectUFW - Tests de charge (iperf3, wrk, k6) avec instantanés UFW/conntrack
# Usage : ./apps/loadtest.sh --help
set -euo pipefail
IFS=$'\n\t'

VERSION="1.3.0"
TARGET=""
PORT="443"
SCHEME="https"
DURATION="30"
CONNECTIONS="200"
THREADS="4"
TOOL="all"
LABEL="run"
OUTDIR="results"
K6_SCRIPT="tests/k6/http-smoke.js"
DRY_RUN=0
OWN_TARGET=0

C_RED=$'\033[31m'; C_GRN=$'\033[32m'; C_YEL=$'\033[33m'; C_BLU=$'\033[34m'; C_RST=$'\033[0m'
info() { printf '%s[INFO]%s %s\n' "$C_BLU" "$C_RST" "$*"; }
ok()   { printf '%s[ OK ]%s %s\n' "$C_GRN" "$C_RST" "$*"; }
warn() { printf '%s[WARN]%s %s\n' "$C_YEL" "$C_RST" "$*" >&2; }
die()  { printf '%s[FAIL]%s %s\n' "$C_RED" "$C_RST" "$*" >&2; exit 1; }

usage() {
  cat <<EOF
ProjectUFW loadtest v${VERSION}

Usage : $0 -t <cible> [options]

Options :
  -t, --target <hôte|ip>     Cible du test (obligatoire)
  -p, --port <port>          Port du service HTTP(S)          (défaut : ${PORT})
      --scheme <http|https>  Schéma pour wrk et k6            (défaut : ${SCHEME})
  -d, --duration <sec>       Durée de chaque test             (défaut : ${DURATION})
  -c, --connections <n>      Connexions/VUs simultanées       (défaut : ${CONNECTIONS})
      --threads <n>          Threads wrk                      (défaut : ${THREADS})
      --tool <outil>         iperf3 | wrk | k6 | all          (défaut : ${TOOL})
      --label <nom>          Étiquette du run (ex. ufw-on)    (défaut : ${LABEL})
      --outdir <dossier>     Dossier des résultats            (défaut : ${OUTDIR})
      --k6-script <fichier>  Script k6                        (défaut : ${K6_SCRIPT})
      --i-own-target         Autorise une cible hors réseau privé
      --dry-run              Affiche les commandes sans les exécuter
  -h, --help                 Affiche cette aide

Exemples :
  $0 -t 192.168.1.20 -p 443 --label ufw-off --dry-run
  $0 -t 192.168.1.20 --tool wrk -d 60 -c 400 --label ufw-on
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -t|--target)      TARGET="${2:?valeur manquante}"; shift 2 ;;
    -p|--port)        PORT="${2:?valeur manquante}"; shift 2 ;;
    --scheme)         SCHEME="${2:?valeur manquante}"; shift 2 ;;
    -d|--duration)    DURATION="${2:?valeur manquante}"; shift 2 ;;
    -c|--connections) CONNECTIONS="${2:?valeur manquante}"; shift 2 ;;
    --threads)        THREADS="${2:?valeur manquante}"; shift 2 ;;
    --tool)           TOOL="${2:?valeur manquante}"; shift 2 ;;
    --label)          LABEL="${2:?valeur manquante}"; shift 2 ;;
    --outdir)         OUTDIR="${2:?valeur manquante}"; shift 2 ;;
    --k6-script)      K6_SCRIPT="${2:?valeur manquante}"; shift 2 ;;
    --i-own-target)   OWN_TARGET=1; shift ;;
    --dry-run)        DRY_RUN=1; shift ;;
    -h|--help)        usage; exit 0 ;;
    *) usage; die "Option inconnue : $1" ;;
  esac
done

[[ -n "$TARGET" ]] || { usage; die "La cible (-t) est obligatoire."; }
[[ "$PORT" =~ ^[0-9]+$ && "$PORT" -ge 1 && "$PORT" -le 65535 ]] || die "Port invalide : $PORT"
[[ "$DURATION" =~ ^[0-9]+$ && "$CONNECTIONS" =~ ^[0-9]+$ && "$THREADS" =~ ^[0-9]+$ ]] \
  || die "Durée, connexions et threads doivent être des entiers."
[[ "$SCHEME" =~ ^https?$ ]] || die "Schéma invalide : $SCHEME"
[[ "$TOOL" =~ ^(iperf3|wrk|k6|all)$ ]] || die "Outil invalide : $TOOL"
[[ "$LABEL" =~ ^[A-Za-z0-9._-]+$ ]] || die "Étiquette invalide (A-Z a-z 0-9 . _ -)."

is_private_target() {
  [[ "$1" =~ ^(localhost|127\.|10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[01])\.) ]]
}

if ! is_private_target "$TARGET" && [[ "$OWN_TARGET" -ne 1 ]]; then
  die "Cible hors réseau privé. Ajoutez --i-own-target si vous en êtes responsable."
fi

need() {
  if command -v "$1" >/dev/null 2>&1; then return 0; fi
  if [[ "$DRY_RUN" -eq 1 ]]; then warn "Outil absent (ignoré en dry-run) : $1"; return 0; fi
  die "Outil requis introuvable : $1 (voir docs/loadtest.md)"
}

STAMP="$(date +%Y%m%d-%H%M%S)"
RUN_DIR="${OUTDIR}/${STAMP}-${LABEL}"
URL="${SCHEME}://${TARGET}:${PORT}/"

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '%s[DRY ]%s %s\n' "$C_YEL" "$C_RST" "$*"
  else
    "$@"
  fi
}

run_logged() {
  local logfile="$1"; shift
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '%s[DRY ]%s %s > %s\n' "$C_YEL" "$C_RST" "$*" "$logfile"
  else
    "$@" 2>&1 | tee "$logfile"
  fi
}

snapshot() {
  local name="$1" file="${RUN_DIR}/snapshot-${1}.txt"
  info "Instantané système : ${name}"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '%s[DRY ]%s snapshot -> %s\n' "$C_YEL" "$C_RST" "$file"
    return 0
  fi
  {
    echo "== date ==";      date -Is
    echo "== loadavg ==";   cat /proc/loadavg
    echo "== ufw ==";       { sudo -n ufw status verbose 2>/dev/null || echo "ufw: sudo requis"; }
    echo "== conntrack =="
    for f in nf_conntrack_count nf_conntrack_max; do
      [[ -r "/proc/sys/net/netfilter/$f" ]] && echo "$f=$(cat "/proc/sys/net/netfilter/$f")"
    done
    echo "== sockets ==";   ss -s
  } >"$file"
}

run_iperf3() {
  need iperf3
  info "iperf3 vers ${TARGET} (serveur à lancer : iperf3 -s)"
  run_logged "${RUN_DIR}/iperf3.txt" iperf3 -c "$TARGET" -t "$DURATION" -P 4
}

run_wrk() {
  need wrk
  info "wrk sur ${URL}"
  run_logged "${RUN_DIR}/wrk.txt" wrk -t"$THREADS" -c"$CONNECTIONS" -d"${DURATION}s" --latency "$URL"
}

run_k6() {
  need k6
  [[ -f "$K6_SCRIPT" || "$DRY_RUN" -eq 1 ]] || die "Script k6 introuvable : $K6_SCRIPT"
  info "k6 sur ${URL}"
  run_logged "${RUN_DIR}/k6.txt" k6 run \
    -e TARGET_URL="$URL" \
    --vus "$CONNECTIONS" --duration "${DURATION}s" \
    --summary-export "${RUN_DIR}/k6-summary.json" \
    "$K6_SCRIPT"
}

info "ProjectUFW loadtest v${VERSION} | cible=${URL} | outil=${TOOL} | label=${LABEL}"
[[ "$DRY_RUN" -eq 1 ]] && warn "Mode simulation : aucune commande exécutée."
run mkdir -p "$RUN_DIR"

snapshot before
case "$TOOL" in
  iperf3) run_iperf3 ;;
  wrk)    run_wrk ;;
  k6)     run_k6 ;;
  all)    run_iperf3; run_wrk; run_k6 ;;
esac
snapshot after

ok "Terminé. Résultats : ${RUN_DIR}"
