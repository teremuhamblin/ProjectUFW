# Applications

Ce dossier présente les deux outils utilisés dans **ProjectUFW** pour gérer le pare-feu sous Linux Mint et Ubuntu.

## UFW

**UFW** (Uncomplicated Firewall) est un pare-feu en ligne de commande. Il simplifie la gestion des règles `iptables`/`nftables`.

- Politique par défaut : bloquer le trafic entrant, autoriser le trafic sortant
- Règles par port, protocole, service ou adresse IP
- Journalisation configurable

```bash
sudo ufw status verbose
sudo ufw allow 443/tcp
sudo ufw deny 23
```

## GUFW

**GUFW** est l'interface graphique d'UFW. Elle permet de gérer les mêmes règles sans passer par le terminal.

- Activation et désactivation du pare-feu d'un clic
- Ajout de règles simples, préconfigurées ou avancées
- Consultation des journaux et des règles en vigueur

| Système | Lancement |
|---|---|
| Linux Mint | Menu **Pare-feu** |
| Ubuntu | Commande `gufw` ou menu des applications |

## Comparatif

| Critère | UFW | GUFW |
|---|---|---|
| Interface | Terminal | Graphique |
| Automatisation (scripts) | Oui | Non |
| Prise en main | Rapide pour les habitués | Intuitive pour les débutants |
| Accès distant (SSH) | Adapté | Peu adapté |

UFW et GUFW partagent les mêmes règles : une règle créée dans l'un apparaît dans l'autre.

## Documentation

- [Guide d'installation](install.md)
- [Retour au README principal](../README.md)
- [Documentation du projet](../docs/README.md)
