# Changelog

Tous les changements notables de ce projet sont documentés dans ce fichier.

Le format s'inspire de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/) et le projet suit le [versionnage sémantique](https://semver.org/lang/fr/).

Pour les évolutions prévues, voir la [ROADMAP](ROADMAP.md).

## Sécurité

- Pour signaler une vulnérabilité, suivez la procédure décrite dans [SECURITY.md](.github/SECURITY.md).
- Chaque correctif ou durcissement lié à la sécurité figure dans la sous-section **Sécurité** de la version concernée.
- Dernier durcissement notable : [1.3.0](#130---2026-12-26) (garde-fous du script de tests de charge).

## [Non publié]

### Prévu

- Voir la [ROADMAP](ROADMAP.md) pour les prochaines évolutions (qualité de la documentation et CI).

## [1.3.0] - 2026-12-26

Ajout d'un banc de tests de charge pour mesurer l'impact d'UFW sur le débit, la latence et la tenue en charge.

### Ajouté

- Script de tests de charge `apps/loadtest.sh` :
  - orchestration de `iperf3`, `wrk` et `k6` via l'option `--tool` (`iperf3`, `wrk`, `k6` ou `all`)
  - options `-t` (cible), `-p` (port), `--scheme`, `-d` (durée), `-c` (connexions), `--threads`, `--label`, `--outdir` et `--k6-script`
  - mode simulation `--dry-run`, cohérent avec `apps/setup-ufw.sh`
  - instantanés système avant et après chaque test (charge, état UFW, compteurs `conntrack`, sockets)
  - résultats horodatés dans `results/<horodatage>-<label>/`
- Dossier `tests/` :
  - `tests/README.md` : arborescence, prérequis, conventions, modèles de scripts et catalogue des fichiers
  - `tests/k6/http-smoke.js` : scénario k6 avec montée en charge et seuils (`http_req_failed`, p95, p99)
  - emplacements prévus : `tests/sh/`, `tests/wrk/`, `tests/data/`, `tests/lib/` et `tests/results/`
- Documentation :
  - section « Tests de charge » dans le `README.md` principal (méthodologie, iperf3, wrk, k6, hping3, limitation SSH, indicateurs à surveiller, modèle de rapport)
  - `docs/loadtest.md` : installation des outils et méthodologie détaillée
  - badges `iperf3`, `wrk`, `hping3`, `conntrack` et `k6`
- Intégration continue : analyse ShellCheck de `apps/loadtest.sh` et test en `--dry-run`.
- `.gitignore` : exclusion de `results/*` (le fichier `results/.gitkeep` est conservé).

### Modifié

- Refonte du `README.md` principal :
  - sections réorganisées par thème (vision, compatibilité, architecture, usage, sécurité, référence, dépannage, maintenance, gouvernance)
  - badges déplacés dans les sections concernées et palette de couleurs différenciée
  - sommaire reformulé, émoticônes par thème et diagrammes Mermaid (architecture, séquence du script, arbre de dépannage, méthodologie de test)
- Mise à jour de `docs/README.md`, `docs/structure.md` et `apps/README.md` pour référencer `loadtest.sh` et le dossier `tests/`.
- Badge de version du `README.md` porté à `v1.3.0`.

### Sécurité

- `apps/loadtest.sh` refuse par défaut toute cible hors réseau privé (`localhost`, `127.x`, `10.x`, `172.16-31.x`, `192.168.x`) ; l'option explicite `--i-own-target` est requise pour tester une autre cible.
- Validation stricte des paramètres avant toute exécution (port, durée, connexions, threads, schéma, outil, étiquette) pour éviter les entrées inattendues.
- Le script s'exécute avec `set -euo pipefail` et n'utilise `sudo -n` que pour lire l'état d'UFW, sans invite de mot de passe.
- Aucun envoi massif de paquets (`--flood`) n'est intégré au script ; la commande `hping3` documentée est bornée (`-i u1000 -c 10000`).
- Avertissements ajoutés à la documentation : tests réservés aux machines dont l'utilisateur est responsable, de préférence en réseau isolé ou en machine virtuelle.
- Recommandation de réduire `--log-level` pendant les mesures de performance pour éviter la saturation disque.

## [1.2.0] - 2026-12-25

### Ajouté

- Mode simulation `--dry-run`, option `--no-backup` et niveau de journalisation configurable `--log-level` dans `apps/setup-ufw.sh`.
- Sections du `README.md` : options du script, exemples de règles, dépannage, sauvegarde et restauration, désinstallation.
- Badge de version, sommaire et tableau de compatibilité.

### Modifié

- Commandes utiles enrichies (IP source, journaux).

## [1.1.0] - 2026-12-24
>> MISE A JOUR GLOBALE DE LA STRUCTURE

## [1.0.0] - 2026-12-24

Première version publique de ProjectUFW.

### Ajouté

- Script de configuration initiale `apps/setup-ufw.sh` :
  - vérification des droits root et installation d'UFW si absent
  - sauvegarde de `/etc/ufw` dans `/root/ufw-backup-*`
  - réinitialisation des règles et politiques par défaut (`deny incoming`, `allow outgoing`)
  - limitation SSH (`ufw limit`) avec options `-p` (port), `-a` (ports supplémentaires) et `-n` (sans SSH)
  - journalisation niveau `low` et activation du pare-feu
- Documentation :
  - `README.md` principal avec démarrage rapide et commandes utiles
  - `docs/README.md` (index), `docs/structure.md` et `docs/advanced.md`
  - `apps/README.md` et `apps/install.md`
- Fichiers communautaires : `CONTRIBUTING.md`, `SECURITY.md` et `CODE_OF_CONDUCT.md` dans `.github/`
- Intégration continue (`.github/workflows/ci.yml`) :
  - analyse ShellCheck de `apps/setup-ufw.sh`
  - test du script sur Ubuntu 22.04 et 24.04
- Licence GPL-3.0 et `.gitignore` adapté (éditeurs, logs, secrets, règles UFW exportées)

### Corrigé

- Vérification de la sauvegarde en CI : le motif `/root/ufw-backup-*` est désormais développé par un shell lancé avec `sudo`.

### Modifié

- Migration de `actions/checkout` vers la v7 (Node.js 24).

[Non publié]: https://github.com/teremuhamblin/ProjectUFW/compare/v1.3.0...HEAD
[1.3.0]: https://github.com/teremuhamblin/ProjectUFW/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/teremuhamblin/ProjectUFW/compare/v1.0.0...v1.2.0
[1.0.0]: https://github.com/teremuhamblin/ProjectUFW/releases/tag/v1.0.0
