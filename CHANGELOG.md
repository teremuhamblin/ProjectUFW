# Changelog

Tous les changements notables de ce projet sont documentés dans ce fichier.

Le format s'inspire de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/) et le projet suit le [versionnage sémantique](https://semver.org/lang/fr/).

Pour les évolutions prévues, voir la [ROADMAP](ROADMAP.md).

## [Non publié]

### Prévu

- Voir la [ROADMAP](ROADMAP.md) pour la v1.1.0 (qualité de la documentation et CI).

## [1.0.0] - 2026-12-31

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

[Non publié]: https://github.com/teremuhamblin/ProjectUFW/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/teremuhamblin/ProjectUFW/releases/tag/v1.0.0
