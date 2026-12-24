#!/usr/bin/env bash
# setup-ufw.sh : configuration initiale d'UFW (Linux Mint / Ubuntu)
# Usage : sudo ./setup-ufw.sh [-p PORT_SSH] [-a "80/tcp 443/tcp"] [-n]
#   -p  port SSH (défaut : 22)
#   -a  ports supplémentaires à autoriser, séparés par des espaces
#   -n  ne pas autoriser SSH (machine locale uniquement)
set -euo pipefail

SSH_PORT=22
EXTRA_PORTS=""
ALLOW_SSH=true

while getopts "p:a:nh" opt; do
  case "$opt" in
    p) SSH_PORT="$OPTARG" ;;
    a) EXTRA_PORTS="$OPTARG" ;;
    n) ALLOW_SSH=false ;;
    *) sed -n '2,6p' "$0"; exit 1 ;;
  esac
done

if [[ $EUID -ne 0 ]]; then
  echo "Erreur : lancez ce script avec sudo." >&2
  exit 1
fi

if ! command -v ufw >/dev/null 2>&1; then
  echo "UFW absent : installation..."
  apt-get update && apt-get install -y ufw
fi

# Sauvegarde de la configuration existante
BACKUP="/root/ufw-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP"
cp -a /etc/ufw "$BACKUP"/
echo "Sauvegarde : $BACKUP"

# Réinitialisation propre
ufw --force reset

# Politiques par défaut
ufw default deny incoming
ufw default allow outgoing

# SSH avec limitation du nombre de connexions (anti brute-force)
if $ALLOW_SSH; then
  ufw limit "${SSH_PORT}/tcp" comment 'SSH'
fi

# Ports supplémentaires
for p in $EXTRA_PORTS; do
  ufw allow "$p" comment "Port $p"
done

# Journalisation
ufw logging low

# Activation
ufw --force enable
ufw status verbose
echo "Configuration terminée."
