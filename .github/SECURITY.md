# Politique de sécurité

La sécurité est au cœur de ProjectUFW. Ce dépôt contient de la documentation et des scripts de configuration de pare-feu : une erreur peut exposer un système. Merci de nous aider à garder le projet fiable.

## Versions prises en charge

| Version | Support |
|---|---|
| Branche `main` | Correctifs de sécurité appliqués |
| Anciennes versions / forks | Non prises en charge |

## Ce qu'il faut signaler

- Une vulnérabilité dans un script (ex. `apps/scripts/setup-ufw.sh`) : injection de commande, gestion dangereuse des droits, fichiers temporaires non sécurisés
- Une règle ou une recommandation de la documentation qui ouvre un accès involontaire ou affaiblit le pare-feu
- Une commande susceptible de couper l'accès à distance ou de supprimer des règles sans avertissement
- Des données sensibles publiées par erreur dans le dépôt (clés, adresses IP réelles, fichiers `user.rules`)
- Une dépendance ou un lien externe malveillant ou compromis

Les failles dans UFW, GUFW ou le noyau Linux eux-mêmes doivent être signalées en amont :

- UFW et GUFW : via le [suivi de bugs Launchpad d'UFW](https://bugs.launchpad.net/ufw)
- Ubuntu : via la [procédure de sécurité d'Ubuntu](https://ubuntu.com/security/report)
- Linux Mint : via les canaux du projet Linux Mint

## Comment signaler

**N'ouvrez pas d'issue publique** pour une vulnérabilité.

1. Utilisez le signalement privé de GitHub : onglet **Security** du dépôt, puis **Report a vulnerability** (Security advisories).
2. À défaut, contactez le mainteneur par e-mail : `<votre-adresse-de-contact>`.

Indiquez dans votre message :

- une description du problème et son impact
- les étapes pour le reproduire
- votre système (Linux Mint / Ubuntu, version) et la version d'UFW
- un correctif ou une piste, si vous en avez un

Masquez toute information personnelle ou sensible dans vos captures et journaux.

## Délais de traitement

| Étape | Délai indicatif |
|---|---|
| Accusé de réception | 5 jours |
| Première évaluation | 10 jours |
| Correctif ou mesure d'atténuation | selon la gravité, en général sous 30 jours |

Ces délais sont indicatifs : le projet est maintenu bénévolement.

## Divulgation responsable

- Laissez-nous un délai raisonnable pour corriger avant toute publication.
- Nous vous tiendrons informé de l'avancement et vous créditerons dans la note de correctif, si vous le souhaitez.
- Nous ne poursuivons pas les personnes qui signalent de bonne foi et respectent cette politique.

## Bonnes pratiques pour les utilisateurs

- Testez toute règle dans une machine virtuelle avant de l'appliquer en production.
- Autorisez SSH avant d'activer UFW sur une machine distante.
- Lisez les scripts avant de les exécuter avec `sudo`.
- Sauvegardez `/etc/ufw` avant toute modification.
- Ne publiez jamais vos fichiers `user.rules`, journaux ou clés.
- Gardez le système à jour : `sudo apt update && sudo apt upgrade`.

## Voir aussi

- [Guide de contribution](CONTRIBUTING.md)
- [Code de conduite](CODE_OF_CONDUCT.md)
- [README principal](../README.md)
