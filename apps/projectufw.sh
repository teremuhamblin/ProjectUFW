#!/usr/bin/env bash
set -e
mkdir -p ProjectUFW/{docs,apps,.github} && cd ProjectUFW
git init -b main

# Licence GPL-3.0 (texte officiel)
curl -fsSL https://www.gnu.org/licenses/gpl-3.0.txt -o LICENSE

cat > README.md <<'EOF'
# ProjectUFW

Guide et ressources pour configurer le pare-feu **UFW** (en ligne de commande) et son interface graphique **GUFW** sous **Linux Mint** et **Ubuntu**.

## Contenu
- `docs/` : documentation et structure du projet
- `apps/` : installation et utilisation d'UFW / GUFW
- `.github/` : contribution, sécurité, code de conduite

## Démarrage rapide
```bash
sudo apt update && sudo apt install ufw gufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw enable
sudo ufw status verbose
