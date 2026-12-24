# ProjectUFW
[![CI](https://github.com/teremuhamblin/ProjectUFW/actions/workflows/ci.yml/badge.svg)](https://github.com/teremuhamblin/ProjectUFW/actions/workflows/ci.yml)

Guide et ressources pour configurer le pare-feu **UFW** (Uncomplicated Firewall) en ligne de commande, et son interface graphique **GUFW**, sous **Linux Mint** et **Ubuntu**.

---

![Licence](https://img.shields.io/badge/licence-GPL--3.0-red)
![Plateformes](https://img.shields.io/badge/plateformes-Linux%20Mint%20%7C%20Ubuntu-red)

---

## Objectifs

- Installer et activer UFW / GUFW rapidement
- Appliquer une configuration initiale sécurisée via un script
- Comprendre les réglages avancés (règles ciblées, journalisation, IPv6, Docker)

## Systèmes compatibles

- Linux Mint (Cinnamon, MATE, Xfce)
- Ubuntu (versions LTS recommandées)

## Contenu du dépôt

| Dossier / fichier | Description |
|---|---|
| [`docs/`](docs/) | Documentation générale, structure et configuration avancée |
| [`apps/`](apps/) | Installation d'UFW / GUFW et script de configuration |
| [`.github/`](.github/) | Contribution, sécurité, code de conduite |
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
git clone https://github.com/<votre-compte>/ProjectUFW.git
cd ProjectUFW
chmod +x apps/scripts/setup-ufw.sh
sudo ./apps/scripts/setup-ufw.sh -p 22 -a "80/tcp 443/tcp"
```

Le script sauvegarde `/etc/ufw`, réinitialise les règles, applique les politiques par défaut, limite SSH, autorise les ports demandés, active la journalisation et démarre le pare-feu.

> ⚠️ Sur une machine distante, vérifiez le port SSH avant d'activer UFW, sinon vous risquez de perdre l'accès.

## Commandes utiles

| Action | Commande |
|---|---|
| Voir l'état | `sudo ufw status verbose` |
| Autoriser un port | `sudo ufw allow 443/tcp` |
| Bloquer un port | `sudo ufw deny 23` |
| Lister avec numéros | `sudo ufw status numbered` |
| Supprimer une règle | `sudo ufw delete 3` |
| Recharger | `sudo ufw reload` |
| Désactiver | `sudo ufw disable` |
| Réinitialiser | `sudo ufw reset` |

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

## Licence

Ce projet est distribué sous licence **GPL-3.0**. Voir le fichier [LICENSE](LICENSE).
