# Installation d'UFW et GUFW

Ce guide couvre l'installation, l'activation et la vérification d'UFW et GUFW sous **Linux Mint** et **Ubuntu**.

## Prérequis

- Linux Mint ou Ubuntu (version LTS recommandée)
- Un compte avec les droits `sudo`
- Une connexion Internet

## 1. Vérifier si UFW est déjà installé

```bash
sudo ufw version
sudo ufw status
```

UFW est souvent présent par défaut sur Ubuntu et Linux Mint, mais il est généralement désactivé (`Status: inactive`).

## 2. Installer UFW et GUFW

```bash
sudo apt update
sudo apt install ufw gufw
```

Pour installer uniquement UFW (serveur, sans interface graphique) :

```bash
sudo apt install ufw
```

## 3. Définir les politiques par défaut

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

## 4. Autoriser les services nécessaires

> ⚠️ Sur une machine distante, autorisez SSH **avant** d'activer UFW, sinon vous perdrez l'accès.

```bash
sudo ufw allow ssh
# Exemples facultatifs
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
```

## 5. Activer le pare-feu

```bash
sudo ufw enable
sudo ufw status verbose
```

Pour l'activer automatiquement au démarrage, `ufw enable` suffit : le service est alors configuré pour se lancer à chaque démarrage.

## 6. Utiliser l'interface graphique

| Système | Lancement |
|---|---|
| Linux Mint | Menu **Pare-feu** |
| Ubuntu | Commande `gufw` ou menu des applications |

Dans GUFW, basculez l'interrupteur **État** sur activé, puis ajoutez vos règles dans l'onglet **Règles**.

## 7. Activer la journalisation (facultatif)

```bash
sudo ufw logging on
sudo tail -f /var/log/ufw.log
```

## Désinstallation et réinitialisation

Réinitialiser toutes les règles :

```bash
sudo ufw reset
```

Désactiver le pare-feu :

```bash
sudo ufw disable
```

Désinstaller :

```bash
sudo apt remove ufw gufw
```

## Dépannage

| Problème | Solution |
|---|---|
| `ufw: command not found` | Installer avec `sudo apt install ufw` |
| Connexion SSH coupée | Accéder physiquement à la machine, puis `sudo ufw allow ssh` |
| Une règle ne s'applique pas | Vérifier l'ordre avec `sudo ufw status numbered` |
| GUFW absent du menu | Réinstaller avec `sudo apt install --reinstall gufw` |

## Liens

- [Présentation des applications](README.md)
- [README principal](../README.md)
- [Documentation du projet](../docs/README.md)
- [Configuration avancée](../docs/advanced.md) et - Script automatisé : [setup-ufw.sh](scripts/setup-ufw.sh).
