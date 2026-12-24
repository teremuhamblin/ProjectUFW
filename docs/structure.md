# Structure du projet

Ce document décrit l'organisation du dépôt **ProjectUFW** et le rôle de chaque fichier.

## Arborescence

```text
ProjectUFW/
├── README.md
├── LICENSE            (GPL-3.0)
├── .gitignore
├── docs/
│   ├── README.md
│   └── structure.md
├── apps/
│   ├── README.md
│   └── install.md
└── .github/
    ├── CONTRIBUTING.md
    ├── SECURITY.md
    └── CODE_OF_CONDUCT.md
```

## Fichiers à la racine

| Fichier | Rôle |
|---|---|
| [`README.md`](../README.md) | Présentation du projet, démarrage rapide et commandes utiles |
| [`LICENSE`](../LICENSE) | Texte officiel de la licence GPL-3.0 |
| [`.gitignore`](../.gitignore) | Fichiers exclus du suivi Git (éditeurs, logs, secrets, règles UFW exportées) |

## Dossier `docs/`

Documentation générale du projet.

| Fichier | Rôle |
|---|---|
| [`README.md`](README.md) | Index de la documentation |
| [`structure.md`](structure.md) | Ce document : organisation du dépôt |

## Dossier `apps/`

Guides relatifs aux applications UFW (ligne de commande) et GUFW (interface graphique).

| Fichier | Rôle |
|---|---|
| [`README.md`](../apps/README.md) | Présentation d'UFW et de GUFW |
| [`install.md`](../apps/install.md) | Installation, activation et lancement sous Linux Mint et Ubuntu |

## Dossier `.github/`

Fichiers communautaires reconnus automatiquement par GitHub.

| Fichier | Rôle |
|---|---|
| [`CONTRIBUTING.md`](../.github/CONTRIBUTING.md) | Procédure pour contribuer (fork, branche, Pull Request) |
| [`SECURITY.md`](../.github/SECURITY.md) | Politique de signalement des vulnérabilités |
| [`CODE_OF_CONDUCT.md`](../.github/CODE_OF_CONDUCT.md) | Règles de comportement dans la communauté |

## Conventions

- Les fichiers de documentation sont écrits en Markdown (`.md`).
- Chaque dossier principal contient un `README.md` qui sert d'index.
- Les exemples de règles de pare-feu doivent utiliser des adresses et ports fictifs, jamais votre configuration réelle.
- Toute nouvelle documentation est ajoutée dans `docs/` et référencée dans ce fichier.
