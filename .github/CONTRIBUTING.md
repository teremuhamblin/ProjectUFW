# Contribuer à ProjectUFW

Merci de votre intérêt pour ProjectUFW. Ce guide explique comment proposer des améliorations à la documentation, aux guides et au script de configuration.

En participant, vous acceptez de respecter le [code de conduite](CODE_OF_CONDUCT.md).

## Types de contributions

- Corriger une faute, une commande ou un lien cassé
- Améliorer ou compléter la documentation (`docs/`, `apps/`)
- Ajouter un guide (nouveau cas d'usage, dépannage)
- Améliorer le script `apps/scripts/setup-ufw.sh`
- Signaler un bug ou proposer une idée via une issue

> Pour une faille de sécurité ou une règle de pare-feu dangereuse, n'ouvrez pas d'issue publique : suivez la [politique de sécurité](SECURITY.md).

## Signaler un problème

Avant d'ouvrir une issue, vérifiez qu'elle n'existe pas déjà. Indiquez :

1. Votre système et sa version (ex. Linux Mint 22, Ubuntu 24.04)
2. La version d'UFW (`sudo ufw version`)
3. Les commandes exécutées et le résultat obtenu
4. Le comportement attendu

Masquez vos adresses IP, noms d'hôtes et autres informations sensibles.

## Proposer une modification

1. Forkez le dépôt.
2. Clonez votre fork :
   ```bash
   git clone https://github.com/<votre-compte>/ProjectUFW.git
   cd ProjectUFW
   ```
3. Créez une branche :
   ```bash
   git checkout -b feature/ma-modification
   ```
4. Effectuez vos changements et testez-les.
5. Commitez avec un message clair :
   ```bash
   git commit -m "docs: ajoute un exemple de règle pour NGINX"
   ```
6. Poussez la branche et ouvrez une Pull Request vers `main`.

## Conventions de nommage des branches

| Préfixe | Usage |
|---|---|
| `docs/` | Documentation |
| `feature/` | Nouvelle fonctionnalité ou nouveau guide |
| `fix/` | Correction |
| `script/` | Modification des scripts |

## Messages de commit

Format recommandé : `type: description courte`

| Type | Signification |
|---|---|
| `docs` | Documentation |
| `feat` | Nouveauté |
| `fix` | Correction |
| `chore` | Maintenance |

## Règles de rédaction

- Rédigez en français, en Markdown (`.md`).
- Nommez les fichiers en minuscules, sans espaces (ex. `regles-courantes.md`).
- Utilisez des adresses IP et des ports fictifs (`192.168.1.50`, `203.0.113.10`).
- Ne publiez jamais vos fichiers `user.rules`, clés, certificats ou journaux réels.
- Ajoutez tout nouveau document au sommaire de `docs/README.md` et à `docs/structure.md`.
- Précisez les avertissements importants (ex. autoriser SSH avant `ufw enable`).

## Règles pour les scripts

- Commencez par `#!/usr/bin/env bash` et `set -euo pipefail`.
- Vérifiez les droits root et la présence d'UFW.
- Sauvegardez la configuration avant toute modification destructive.
- Testez sur Linux Mint et sur Ubuntu, de préférence dans une machine virtuelle.
- Passez le script dans [ShellCheck](https://www.shellcheck.net/) avant de proposer la modification.

## Checklist avant la Pull Request

- [ ] Les commandes ont été testées
- [ ] Aucune donnée personnelle ou sensible n'est incluse
- [ ] Les liens internes fonctionnent
- [ ] `docs/structure.md` est à jour si des fichiers ont été ajoutés
- [ ] Le message de commit est clair

## Licence

En contribuant, vous acceptez que votre travail soit distribué sous licence [GPL-3.0](../LICENSE).
