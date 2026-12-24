# ProjectUFW

Guide et ressources pour configurer le pare-feu **UFW** (Uncomplicated Firewall) en ligne de commande, et son interface graphique **GUFW**, sous **Linux Mint** et **Ubuntu**.

## Contenu du dépôt

| Dossier | Description |
|---|---|
| [`docs/`](docs/) | Documentation et structure du projet |
| [`apps/`](apps/) | Installation et utilisation d'UFW / GUFW |
| [`.github/`](.github/) | Contribution, sécurité, code de conduite |

## Systèmes compatibles

- Linux Mint (édition Cinnamon, MATE, Xfce)
- Ubuntu (versions LTS recommandées)

## Démarrage rapide

```bash
sudo apt update && sudo apt install ufw gufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw enable
sudo ufw status verbose
```

> ⚠️ Sur une machine distante, autorisez SSH **avant** d'activer UFW, sinon vous risquez de perdre l'accès.

## Commandes utiles

| Action | Commande |
|---|---|
| Voir l'état | `sudo ufw status verbose` |
| Autoriser un port | `sudo ufw allow 443/tcp` |
| Bloquer un port | `sudo ufw deny 23` |
| Supprimer une règle | `sudo ufw delete allow 443/tcp` |
| Lister avec numéros | `sudo ufw status numbered` |
| Désactiver | `sudo ufw disable` |
| Réinitialiser | `sudo ufw reset` |

## Interface graphique (GUFW)

- Linux Mint : menu **Pare-feu**
- Ubuntu : commande `gufw` ou menu des applications

## Documentation

- [Structure du projet](docs/structure.md)
- [Installation détaillée](apps/install.md)

## Contribuer

Consultez [CONTRIBUTING.md](.github/CONTRIBUTING.md), [CODE_OF_CONDUCT.md](.github/CODE_OF_CONDUCT.md) et [SECURITY.md](.github/SECURITY.md).

## Licence

Ce projet est distribué sous licence **GPL-3.0**. Voir le fichier [LICENSE](LICENSE).
