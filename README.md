<p align="center">
  <img src="docs/assets/banner.svg" alt="ProjectUFW" width="100%">
</p>

<p align="center">
  <!-- vos badges for-the-badge ici -->
</p>

<p align="center">

[![CI](https://img.shields.io/github/actions/workflow/status/teremuhamblin/ProjectUFW/ci.yml?branch=main&style=flat-square&label=CI&labelColor=2b2b2b&color=red)](https://github.com/teremuhamblin/ProjectUFW/actions/workflows/ci.yml)
[![Version](https://img.shields.io/github/v/release/teremuhamblin/ProjectUFW?style=flat-square&label=version&labelColor=2b2b2b&color=red)](https://github.com/teremuhamblin/ProjectUFW/releases)
[![Licence](https://img.shields.io/badge/licence-GPL--3.0-red?style=flat-square&labelColor=2b2b2b)](LICENSE)
![Plateformes](https://img.shields.io/badge/plateformes-Linux%20Mint%20%7C%20Ubuntu-red?style=flat-square&labelColor=2b2b2b)
![Pare-feu](https://img.shields.io/badge/pare--feu-UFW%20%7C%20GUFW-red?style=flat-square&labelColor=2b2b2b)
![Shell](https://img.shields.io/badge/shell-Bash-red?style=flat-square&logo=gnubash&logoColor=white&labelColor=2b2b2b)
[![Dernier commit](https://img.shields.io/github/last-commit/teremuhamblin/ProjectUFW?style=flat-square&labelColor=2b2b2b&color=red)](https://github.com/teremuhamblin/ProjectUFW/commits)
[![Issues](https://img.shields.io/github/issues/teremuhamblin/ProjectUFW?style=flat-square&labelColor=2b2b2b&color=red)](https://github.com/teremuhamblin/ProjectUFW/issues)
[![PRs bienvenues](https://img.shields.io/badge/PRs-bienvenues-red?style=flat-square&labelColor=2b2b2b)](.github/CONTRIBUTING.md)
</p>

---

# ProjectUFW

Guide et ressources pour configurer le pare-feu **UFW** (Uncomplicated Firewall) en ligne de commande, et son interface graphique **GUFW**, sous **Linux Mint** et **Ubuntu**.

![UFW](https://img.shields.io/badge/UFW-Firewall-red?style=for-the-badge&logo=linux&logoColor=white&labelColor=2b2b2b)
![GUFW](https://img.shields.io/badge/GUFW-GUI-red?style=for-the-badge&logo=gtk&logoColor=white&labelColor=2b2b2b)
![Bash](https://img.shields.io/badge/Bash-Script-red?style=for-the-badge&logo=gnubash&logoColor=white&labelColor=2b2b2b)
![iptables](https://img.shields.io/badge/Netfilter-iptables%20%7C%20nftables-red?style=for-the-badge&logo=linux&logoColor=white&labelColor=2b2b2b)
![Docker](https://img.shields.io/badge/Docker-Compatible-red?style=for-the-badge&logo=docker&logoColor=white&labelColor=2b2b2b)

***

## Sommaire

- [Objectifs](#objectifs)
- [Systèmes compatibles](#systèmes-compatibles)
- [Contenu du dépôt](#contenu-du-dépôt)
- [Démarrage rapide](#démarrage-rapide)
- [Options du script](#options-du-script)
- [Exemples de règles](#exemples-de-règles)
- [Commandes utiles](#commandes-utiles)
- [Dépannage](#dépannage)
- [Sauvegarde et restauration](#sauvegarde-et-restauration)
- [Désinstallation](#désinstallation)
- [Interface graphique (GUFW)](#interface-graphique-gufw)
- [Documentation](#documentation)
- [Contribuer](#contribuer)
- [Changelog](#changelog)
- [Licence](#licence)

***

## Objectifs

- Installer et activer UFW / GUFW rapidement
- Appliquer une configuration initiale sécurisée via un script
- Comprendre les réglages avancés (règles ciblées, journalisation, IPv6, Docker)
- Sauvegarder, tester et restaurer sa configuration en toute sécurité

## Systèmes compatibles

| Distribution | Versions |
|---|---|
| Linux Mint (Cinnamon, MATE, Xfce) | 21.x, 22.x |
| Ubuntu | LTS recommandées (22.04, 24.04) |

![Linux Mint](https://img.shields.io/badge/Linux%20Mint-21.x%20%7C%2022.x-red?style=for-the-badge&logo=linuxmint&logoColor=white&labelColor=2b2b2b)
![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%20%7C%2024.04-red?style=for-the-badge&logo=ubuntu&logoColor=white&labelColor=2b2b2b)
![APT](https://img.shields.io/badge/Paquets-APT-red?style=for-the-badge&logo=debian&logoColor=white&labelColor=2b2b2b)

## Contenu du dépôt

| Dossier / fichier | Description |
|---|---|
| [`docs/`](docs/) | Documentation générale, structure et configuration avancée |
| [`apps/`](apps/) | Installation d'UFW / GUFW et script de configuration |
| [`.github/`](.github/) | Contribution, sécurité, code de conduite, CI |
| [`CHANGELOG.md`](CHANGELOG.md) | Historique des versions |
| [`LICENSE`](LICENSE) | Licence GPL-3.0 |

## Démarrage rapide

### Option 1 : commandes manuelles

```bash
sudo apt update && sudo apt install ufw gufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw limit ssh
sudo ufw enable
sudo ufw status verbose
```

### Option 2 : script de configuration initiale

```bash
git clone https://github.com/teremuhamblin/ProjectUFW.git
cd ProjectUFW
chmod +x apps/setup-ufw.sh
sudo ./apps/setup-ufw.sh --dry-run -p 22 -a "80/tcp 443/tcp"   # simulation
sudo ./apps/setup-ufw.sh -p 22 -a "80/tcp 443/tcp"             # application
```

Le script sauvegarde `/etc/ufw`, réinitialise les règles, applique les politiques par défaut, limite SSH, autorise les ports demandés, active la journalisation et démarre le pare-feu.

> ⚠️ Sur une machine distante, vérifiez le port SSH avant d'activer UFW, sinon vous risquez de perdre l'accès. Gardez une seconde session SSH ouverte pendant le test.

## Options du script

| Option | Description | Défaut |
|---|---|---|
| `-p <port>` | Port SSH à limiter | `22` |
| `-a "<liste>"` | Ports/protocoles à autoriser | aucun |
| `--dry-run` | Affiche les commandes sans les exécuter | désactivé |
| `--no-backup` | Ne sauvegarde pas `/etc/ufw` | désactivé |
| `--log-level <niveau>` | `off`, `low`, `medium`, `high`, `full` | `low` |
| `-h`, `--help` | Affiche l'aide | n/a |

## Exemples de règles

```bash
sudo ufw app list                                              # profils disponibles
sudo ufw allow "Nginx Full"                                    # profil d'application
sudo ufw allow from 192.168.1.0/24 to any port 22 proto tcp    # SSH depuis le LAN
sudo ufw allow from 203.0.113.10                               # IP source de confiance
```

## Commandes utiles

| Action | Commande |
|---|---|
| Voir l'état | `sudo ufw status verbose` |
| Autoriser un port | `sudo ufw allow 443/tcp` |
| Bloquer un port | `sudo ufw deny 23` |
| Autoriser une IP source | `sudo ufw allow from 203.0.113.10` |
| Lister avec numéros | `sudo ufw status numbered` |
| Supprimer une règle | `sudo ufw delete 3` |
| Journaux | `sudo tail -f /var/log/ufw.log` |
| Recharger | `sudo ufw reload` |
| Désactiver | `sudo ufw disable` |
| Réinitialiser | `sudo ufw reset` |

## Dépannage

| Problème | Piste |
|---|---|
| Accès SSH perdu | Accès console, puis `sudo ufw allow <port>/tcp` |
| Règle sans effet | `sudo ufw reload`, puis vérifier l'ordre avec `status numbered` |
| Docker contourne UFW | Voir [Configuration avancée](docs/advanced.md) |
| IPv6 non filtré | Vérifier `IPV6=yes` dans `/etc/default/ufw` |

## Sauvegarde et restauration

```bash
sudo ufw disable
sudo cp -a /etc/ufw.bak-<date>/. /etc/ufw/
sudo ufw enable
```

![IPv6](https://img.shields.io/badge/IPv6-Support%C3%A9-red?style=for-the-badge&labelColor=2b2b2b)
![Deny Incoming](https://img.shields.io/badge/Politique-Deny%20Incoming-red?style=for-the-badge&logo=letsencrypt&logoColor=white&labelColor=2b2b2b)
![ShellCheck](https://img.shields.io/badge/ShellCheck-Valid%C3%A9-red?style=for-the-badge&logo=gnubash&logoColor=white&labelColor=2b2b2b)
![Dry Run](https://img.shields.io/badge/Mode-Dry--Run-red?style=for-the-badge&labelColor=2b2b2b)

## Désinstallation

```bash
sudo ufw disable
sudo apt remove --purge gufw ufw
```

## Interface graphique (GUFW)

- Linux Mint : menu **Pare-feu**
- Ubuntu : commande `gufw` ou menu des applications

## Documentation

- [Index de la documentation](docs/README.md)
- [Structure du projet](docs/structure.md)
- [Configuration avancée](docs/advanced.md)
- [Présentation des applications](apps/README.md)
- [Guide d'installation](apps/install.md)

## Contribuer

Les contributions sont les bienvenues. Consultez :

- [CONTRIBUTING.md](.github/CONTRIBUTING.md)
- [CODE_OF_CONDUCT.md](.github/CODE_OF_CONDUCT.md)
- [SECURITY.md](.github/SECURITY.md) pour signaler une vulnérabilité

## Changelog

### v1.2.0

- Ajout du mode simulation `--dry-run`, de `--no-backup` et du niveau de log configurable `--log-level`
- Nouvelles sections : options du script, exemples de règles, dépannage, sauvegarde/restauration, désinstallation
- Badge de version, sommaire et tableau de compatibilité
- Commandes utiles enrichies (IP source, journaux)

Historique complet : [CHANGELOG.md](CHANGELOG.md).

## Licence

Ce projet est distribué sous licence **GPL-3.0**. Voir le fichier [LICENSE](LICENSE).

<p align="center">
  <img src="https://img.shields.io/badge/ProjectUFW-v1.2.0-red?style=for-the-badge&logo=linux&logoColor=white&labelColor=2b2b2b" alt="ProjectUFW v1.2.0">
</p>

##### README.md >> markdown
>> Version 1.2.0
