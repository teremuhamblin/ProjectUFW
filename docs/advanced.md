# Configuration avancée d'UFW

Ce document complète le [guide d'installation](../apps/install.md). Les exemples utilisent des adresses et ports fictifs.

## Règles ciblées

| Besoin | Commande |
|---|---|
| Autoriser une IP | `sudo ufw allow from 192.168.1.50` |
| Autoriser un réseau vers un port | `sudo ufw allow from 192.168.1.0/24 to any port 22 proto tcp` |
| Bloquer une IP | `sudo ufw deny from 203.0.113.10` |
| Restreindre à une interface | `sudo ufw allow in on eth0 to any port 80 proto tcp` |
| Plage de ports | `sudo ufw allow 6000:6007/tcp` |
| Limiter les tentatives (anti brute-force) | `sudo ufw limit ssh` |

## Gérer l'ordre des règles

UFW applique la première règle qui correspond. Pour insérer une règle en position précise :

```bash
sudo ufw status numbered
sudo ufw insert 1 deny from 203.0.113.10
sudo ufw delete 3
```

## Profils d'applications

```bash
sudo ufw app list
sudo ufw app info "Nginx Full"
sudo ufw allow "Nginx Full"
```

Vous pouvez créer vos propres profils dans `/etc/ufw/applications.d/`.

## Journalisation

| Niveau | Commande |
|---|---|
| Désactivée | `sudo ufw logging off` |
| Faible (défaut) | `sudo ufw logging low` |
| Moyenne / élevée / complète | `sudo ufw logging medium` / `high` / `full` |

Les journaux se trouvent dans `/var/log/ufw.log`. Les niveaux élevés génèrent beaucoup de lignes : utilisez-les temporairement.

## IPv6

Vérifiez dans `/etc/default/ufw` que la ligne `IPV6=yes` est présente, puis rechargez :

```bash
sudo ufw reload
```

## Transfert et routage

Pour un poste faisant office de routeur ou de passerelle :

1. Dans `/etc/default/ufw`, définissez `DEFAULT_FORWARD_POLICY="ACCEPT"`.
2. Dans `/etc/ufw/sysctl.conf`, activez `net/ipv4/ip_forward=1`.
3. Ajoutez des règles `ufw route allow ...` selon vos besoins, puis `sudo ufw reload`.

## Fichiers de configuration

| Fichier | Rôle |
|---|---|
| `/etc/default/ufw` | Options générales (IPv6, politique de transfert) |
| `/etc/ufw/ufw.conf` | Activation au démarrage, niveau de journalisation |
| `/etc/ufw/before.rules` | Règles appliquées avant les règles UFW (ICMP, etc.) |
| `/etc/ufw/after.rules` | Règles appliquées après |
| `/etc/ufw/user.rules` | Règles créées par l'utilisateur (ne pas éditer à la main) |

Les fichiers `user.rules` peuvent révéler votre réseau : ne les publiez pas (ils sont dans le `.gitignore`).

## Docker et UFW

Docker modifie directement `iptables` : les ports publiés par un conteneur (`-p 8080:80`) peuvent rester accessibles même si UFW les bloque. Pour limiter l'exposition, publiez les ports uniquement en local (`-p 127.0.0.1:8080:80`) ou configurez les règles dans la chaîne `DOCKER-USER`.

## Sauvegarde et restauration

```bash
sudo cp -a /etc/ufw ~/ufw-backup
sudo cp -a ~/ufw-backup/ufw/. /etc/ufw/
sudo ufw reload
```

## Dépannage avancé

- Règles actives côté noyau : `sudo iptables -S` ou `sudo nft list ruleset`
- Test de connexion : `nc -zv adresse port`
- Voir les paquets bloqués : `sudo grep "UFW BLOCK" /var/log/ufw.log`
