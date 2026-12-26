# 🗺️ Roadmap

Cette feuille de route décrit l'évolution prévue de **ProjectUFW** jusqu'à la **v2.0.0**. Elle est indicative : les priorités peuvent changer selon les retours de la communauté.

Historique des versions publiées : [CHANGELOG](CHANGELOG.md).

## 📊 Vue d'ensemble

| Version | Thème | Période visée | Statut |
|---|---|---|---|
| v1.0.0 | Socle initial | Décembre 2026 | ✅ Terminée |
| v1.1.0 | Qualité et automatisation | Decembre 2026 | ✅ Terminée |
| v1.2.0 | Simulation, sauvegarde et journalisation | Décembre 2026 | ✅ Terminée |
| v1.3.0 | Banc de tests de charge | Décembre 2026 | ✅ Terminée |
| v1.4.0 | Profils et exemples de règles | T1 2027 | 🗓️ Planifiée |
| v1.5.0 | Script modulaire et sûr | T2 2027 | 🗓️ Planifiée |
| v1.6.0 | Guides GUFW et dépannage | T2 2027 | 🗓️ Planifiée |
| v1.7.0 | Tests approfondis et publication | T3 2027 | 🗓️ Planifiée |
| v2.0.0 | Outil complet et paquet installable | T4 2027 | 🗓️ Planifiée |

```mermaid
timeline
    title Trajectoire ProjectUFW
    Décembre 2026 : v1.0.0 Socle : v1.2.0 Simulation et logs : v1.3.0 Tests de charge
    T1 2027 : v1.1.0 Qualité et CI : v1.4.0 Profils et exemples
    T2 2027 : v1.5.0 Script modulaire : v1.6.0 Guides GUFW
    T3 2027 : v1.7.0 Tests et publication
    T4 2027 : v2.0.0 Paquet installable
```

## ✅ v1.0.0 - Socle initial

- [x] Structure du dépôt (`docs/`, `apps/`, `.github/`)
- [x] Script `setup-ufw.sh` (sauvegarde, politiques, SSH limité, ports)
- [x] Documentation d'installation et de configuration avancée
- [x] CI : ShellCheck et tests sur Ubuntu 22.04 et 24.04
- [x] Fichiers communautaires et licence GPL-3.0

## 🧪 v1.1.0 - Qualité et automatisation

Objectif : fiabiliser la documentation et la CI.

- [ ] Lint Markdown (markdownlint) en CI
- [ ] Vérification automatique des liens (lychee)
- [ ] Contrôle de la structure du dépôt (fichiers requis)
- [ ] Dependabot pour les actions GitHub
- [ ] Modèles d'issues (bug, amélioration, question) et de Pull Request
- [x] Badges supplémentaires dans le README (dernière release, licence)

## ✅ v1.2.0 - Simulation, sauvegarde et journalisation

Objectif : rendre le script plus sûr à l'usage.

- [x] Option `--dry-run` : afficher les actions sans rien modifier
- [x] Option `--no-backup`
- [x] Option `--log-level` configurable
- [x] Sections du README : options, exemples de règles, dépannage, sauvegarde et restauration, désinstallation

## ✅ v1.3.0 - Banc de tests de charge

Objectif : mesurer l'impact d'UFW sur le débit, la latence et la tenue en charge.

- [x] Script `apps/loadtest.sh` (iperf3, wrk, k6, `--dry-run`, instantanés système)
- [x] Dossier `tests/` avec scénario k6 et conventions
- [x] Garde-fou : cibles hors réseau privé refusées sans `--i-own-target`
- [x] Section « Tests de charge » du README et `docs/loadtest.md`
- [x] Refonte du README (sections, badges, diagrammes Mermaid)

## 📦 v1.4.0 - Profils et exemples de règles

Objectif : fournir des cas d'usage prêts à l'emploi.

- [ ] Dossier `examples/` avec règles fictives documentées
- [ ] Profils d'applications UFW (`/etc/ufw/applications.d/`) : serveur web, SSH, DNS, base de données
- [ ] Scénarios : poste de travail, serveur web, serveur SSH, réseau local
- [ ] Guide de durcissement SSH associé à UFW
- [ ] Section sur les adresses IP, réseaux et interfaces

## 🔧 v1.5.0 - Script modulaire et sûr

Objectif : rendre le script plus flexible et plus sûr.

- [ ] Option `--restore` : restaurer une sauvegarde `/etc/ufw`
- [ ] Profils intégrés : `--profile desktop`, `--profile server`, `--profile web`
- [ ] Détection automatique du port SSH en cours d'utilisation
- [ ] Protection contre le blocage d'une session SSH active
- [ ] Mode non interactif et codes de sortie documentés
- [ ] Option `--help` complète sur tous les scripts

## 🪟 v1.6.0 - Guides GUFW et dépannage

Objectif : couvrir l'interface graphique et les problèmes courants.

- [ ] Guide GUFW pas à pas (règles simples, préconfigurées, avancées)
- [ ] Captures d'écran Linux Mint et Ubuntu
- [ ] Guide de dépannage (SSH coupé, règle inactive, conflit avec Docker)
- [ ] FAQ
- [ ] Section IPv6 approfondie
- [ ] Journalisation : lecture et analyse de `/var/log/ufw.log`

## 🧬 v1.7.0 - Tests approfondis et publication

Objectif : renforcer la confiance dans le script.

- [ ] Tests automatisés avec Bats
- [ ] Tests de non-régression des options (`-p`, `-a`, `-n`, profils, `--dry-run`, `--restore`)
- [ ] Intégration des tests de charge en CI (comparaison avec seuils k6)
- [ ] Test sur Ubuntu 26.04 LTS une fois disponible dans les runners
- [ ] Génération automatique des notes de release
- [ ] Vérification de somme SHA-256 des scripts publiés
- [ ] Publication des versions avec archives signées

## 🚀 v2.0.0 - Outil complet et paquet installable

Objectif : passer d'un guide avec script à un outil installable et documenté.

- [ ] Commande unique `projectufw` (sous-commandes : `setup`, `status`, `backup`, `restore`, `profile`, `loadtest`)
- [ ] Paquet `.deb` installable sur Ubuntu et Linux Mint
- [ ] Page de manuel (`man projectufw`) et complétion shell
- [ ] Audit de configuration : détection des règles dangereuses ou redondantes
- [ ] Export et import de configuration (sans données sensibles)
- [ ] Documentation bilingue (français et anglais)
- [ ] Guide de migration depuis la v1.x

> ⚠️ La v2.0.0 peut contenir des changements non rétrocompatibles (noms d'options, structure du dépôt). Ils seront listés dans le CHANGELOG et le guide de migration.

## 💡 Idées à étudier (hors calendrier)

- Prise en charge d'autres distributions (Debian)
- Intégration avec Fail2ban
- Assistant interactif en terminal
- Comparaison avec nftables et firewalld
- Rapports de tests de charge exportables (CSV, graphiques)

## 🤝 Comment participer

- Proposer une idée : ouvrez une issue avec le label `enhancement`.
- Contribuer : consultez [CONTRIBUTING.md](.github/CONTRIBUTING.md).
- Suivre l'avancement : chaque version correspond à un milestone GitHub.
