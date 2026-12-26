<h1 align="center">🧪 tests</h1>

<p align="center">
  <strong>Banc de tests de ProjectUFW : charge, régression et validation du pare-feu.</strong><br>
  <sub>Scripts k6 (.js) · scripts Bash (.sh) · extensible à d'autres formats</sub>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/k6-Charge-7d64ff?style=for-the-badge&logo=k6&logoColor=white&labelColor=2b2b2b" alt="k6">
  <img src="https://img.shields.io/badge/JavaScript-.js-f7df1e?style=for-the-badge&logo=javascript&logoColor=black&labelColor=2b2b2b" alt="JavaScript">
  <img src="https://img.shields.io/badge/Bash-.sh-2ecc71?style=for-the-badge&logo=gnubash&logoColor=white&labelColor=2b2b2b" alt="Bash">
  <img src="https://img.shields.io/badge/ShellCheck-requis-e74c3c?style=for-the-badge&labelColor=2b2b2b" alt="ShellCheck">
</p>

---

## 🧭 Sommaire

- [🎯 Objet](#-objet)
- [🗂️ Arborescence](#️-arborescence)
- [🔄 Flux de test](#-flux-de-test)
- [📋 Prérequis](#-prérequis)
- [🚀 Utilisation](#-utilisation)
- [📜 Catalogue des fichiers](#-catalogue-des-fichiers)
- [➕ Ajouter un nouveau test](#-ajouter-un-nouveau-test)
- [📏 Conventions](#-conventions)
- [📊 Résultats](#-résultats)
- [🛡️ Règles de sécurité](#️-règles-de-sécurité)
- [🩺 Dépannage](#-dépannage)
- [🔗 Liens utiles](#-liens-utiles)

---

## 🎯 Objet

Ce dossier regroupe tout ce qui sert à **vérifier le comportement et les performances** d'UFW :

- 📈 mesurer le débit et la latence avec et sans pare-feu ;
- 🔒 contrôler que les règles (`allow`, `deny`, `limit`) produisent l'effet attendu ;
- 🔁 rendre les mesures reproductibles et comparables d'une version à l'autre ;
- 🧩 accueillir sans friction de nouveaux scénarios et de nouveaux formats de fichiers.

---

## 🗂️ Arborescence

```text
tests/
├── README.md              # Ce document
├── k6/                    # Scénarios k6 (.js)
│   └── http-smoke.js
├── sh/                    # Scripts Bash de test (.sh)
├── wrk/                   # Profils et notes wrk (à venir)
├── data/                  # Jeux de données, fichiers CSV/JSON (à venir)
├── lib/                   # Fonctions partagées (à venir)
└── results/               # Sorties générées (ignorées par Git)
    └── .gitkeep
```

> Les dossiers marqués « à venir » sont créés au premier fichier ajouté.

---

## 🔄 Flux de test

```mermaid
flowchart LR
    A["📏 Référence<br/>UFW off"] --> B["🛡️ Mesure<br/>UFW on"]
    B --> C["🔥 Charge<br/>k6 / wrk / iperf3"]
    C --> D["📸 Instantanés<br/>conntrack, ss, ufw"]
    D --> E["📊 results/"]
    E --> F["⚖️ Comparaison"]

    style A fill:#2980b9,color:#fff,stroke:#1f618d
    style B fill:#e74c3c,color:#fff,stroke:#922b21
    style C fill:#f39c12,color:#fff,stroke:#b9770e
    style D fill:#8e44ad,color:#fff,stroke:#6c3483
    style E fill:#16a085,color:#fff,stroke:#0e6655
    style F fill:#27ae60,color:#fff,stroke:#1e8449
```

---

## 📋 Prérequis

| Outil | Rôle | Installation |
|---|---|---|
| 🟣 k6 | Scénarios `.js` | Voir la [documentation k6](https://grafana.com/docs/k6/latest/set-up/install-k6/) |
| 🟢 wrk | Charge HTTP | `sudo apt install wrk` |
| 🔵 iperf3 | Débit réseau | `sudo apt install iperf3` |
| 🟠 ShellCheck | Lint des `.sh` | `sudo apt install shellcheck` |
| 🛡️ UFW | Cible du test | `sudo apt install ufw` |

---

## 🚀 Utilisation

### 🔹 Via le script orchestrateur

```bash
./apps/loadtest.sh -t 192.168.1.20 -p 443 --label ufw-off --dry-run   # simulation
./apps/loadtest.sh -t 192.168.1.20 -p 443 --label ufw-on              # exécution
```

### 🔸 Directement avec k6

```bash
k6 run -e TARGET_URL=https://192.168.1.20/ tests/k6/http-smoke.js
k6 run --vus 100 --duration 30s -e TARGET_URL=http://192.168.1.20:8080/ tests/k6/http-smoke.js
```

### 🔹 Directement avec wrk

```bash
wrk -t4 -c200 -d30s --latency https://192.168.1.20/
```

### 🔸 Lancer un script `.sh` du dossier

```bash
chmod +x tests/sh/*.sh
./tests/sh/<nom-du-script>.sh --help
```

---

## 📜 Catalogue des fichiers

| Fichier | Type | Description | Statut |
|---|---|---|---|
| `k6/http-smoke.js` | 🟨 JavaScript | Montée en charge HTTP avec seuils d'erreur et de latence (p95, p99) | ✅ Disponible |
| `sh/` | 🟩 Bash | Scripts de test et de vérification de règles | 🚧 À compléter |
| `wrk/` | 📄 Texte | Profils et commandes wrk documentés | 🚧 À compléter |
| `data/` | 🗃️ CSV/JSON | Jeux de données pour les scénarios | 🚧 À compléter |

> Tenez ce tableau à jour à chaque ajout de fichier.

---

## ➕ Ajouter un nouveau test

```mermaid
flowchart TD
    S["💡 Nouveau besoin de test"] --> T{"Type de fichier ?"}
    T -- ".js" --> J["📁 k6/<br/>nom-kebab-case.js"]
    T -- ".sh" --> B["📁 sh/<br/>nom-kebab-case.sh"]
    T -- "Autre" --> O["📁 dossier dédié<br/>+ section README"]
    J --> V["✅ Valider<br/>k6 inspect"]
    B --> V2["✅ shellcheck + --dry-run"]
    O --> V3["✅ Documenter"]
    V --> D["📝 Mettre à jour le catalogue"]
    V2 --> D
    V3 --> D

    style S fill:#8e44ad,color:#fff,stroke:#6c3483
    style T fill:#f39c12,color:#fff,stroke:#b9770e
    style J fill:#f1c40f,color:#000,stroke:#b7950b
    style B fill:#27ae60,color:#fff,stroke:#1e8449
    style O fill:#2980b9,color:#fff,stroke:#1f618d
    style D fill:#e74c3c,color:#fff,stroke:#922b21
```

### Modèle de script Bash

```bash
#!/usr/bin/env bash
# tests/sh/<nom>.sh - <description courte>
set -euo pipefail

DRY_RUN=0
usage() { echo "Usage : $0 [--dry-run] [-h]"; }

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) usage; exit 1 ;;
  esac
done

run() { if [[ "$DRY_RUN" -eq 1 ]]; then echo "[DRY] $*"; else "$@"; fi; }

run echo "Test en cours"
```

### Modèle de scénario k6

```javascript
import http from 'k6/http';
import { check, sleep } from 'k6';

const TARGET_URL = __ENV.TARGET_URL || 'http://localhost:8080/';

export const options = {
  vus: 50,
  duration: '30s',
  thresholds: { http_req_failed: ['rate<0.01'], http_req_duration: ['p(95)<500'] },
};

export default function () {
  check(http.get(TARGET_URL), { 'statut 200': (r) => r.status === 200 });
  sleep(1);
}
```

---

## 📏 Conventions

| Sujet | Règle |
|---|---|
| 🏷️ Nommage | `kebab-case`, verbe ou objet explicite (`ssh-limit-check.sh`) |
| 🐚 Scripts Bash | `set -euo pipefail`, option `--help`, option `--dry-run`, validés par ShellCheck |
| 🟨 Scénarios k6 | Cible via `__ENV.TARGET_URL`, seuils (`thresholds`) toujours définis |
| 🔢 Paramètres | Jamais d'adresse IP ou de secret écrits en dur |
| 🧾 Documentation | Une ligne ajoutée au catalogue pour chaque fichier |
| 🔁 Reproductibilité | Même durée, même cible, même niveau de log entre deux séries comparées |

---

## 📊 Résultats

Les sorties sont écrites dans `results/<horodatage>-<label>/` :

| Fichier | Contenu |
|---|---|
| `snapshot-before.txt` / `snapshot-after.txt` | Charge système, état UFW, conntrack, sockets |
| `iperf3.txt` | Débit mesuré |
| `wrk.txt` | Requêtes par seconde, distribution des latences |
| `k6.txt` / `k6-summary.json` | Rapport k6 et synthèse exploitable |

Ajoutez `results/*` au `.gitignore` en conservant `results/.gitkeep`.

> [!NOTE]
> `apps/loadtest.sh` écrit par défaut dans `results/` à la racine du dépôt (option `--outdir`). Pour regrouper les sorties ici, lancez-le avec `--outdir tests/results`.

### Modèle de comparaison

| Scénario | UFW | Log level | Débit (Gbit/s) | Req/s | Latence p99 (ms) | CPU (%) |
|---|---|---|---|---|---|---|
| Référence | off | n/a | | | | |
| Standard | on | low | | | | |
| Journalisation intensive | on | high | | | | |

---

## 🛡️ Règles de sécurité

> [!CAUTION]
> - Ne testez que des machines et réseaux dont vous êtes responsable.
> - Préférez un LAN isolé ou une VM.
> - Toute montée en charge vers un tiers est interdite.
> - Évitez les envois massifs de paquets (`--flood`) en dehors d'un laboratoire.

---

## 🩺 Dépannage

| Symptôme | Piste |
|---|---|
| 🚫 Connexion refusée | Vérifier la règle UFW du port testé (`sudo ufw status numbered`) |
| 🔌 iperf3 sans réponse | Lancer `iperf3 -s` sur la cible et ouvrir le port 5201 |
| 🔗 Erreurs en rafale | Comparer `nf_conntrack_count` et `nf_conntrack_max` |
| 📜 Disque saturé | Réduire `--log-level` pendant les mesures |
| 🔐 Erreur TLS dans k6 | Certificat auto-signé : `insecureSkipTLSVerify: true` en laboratoire uniquement |

---

## 🔗 Liens utiles

- 📘 [README principal](../README.md)
- ⚙️ [Script `apps/loadtest.sh`](../apps/loadtest.sh)
- 🔬 [Configuration avancée](../docs/advanced.md)
- 🤝 [Guide de contribution](../.github/CONTRIBUTING.md)

<p align="center"><sub>🧪 tests · ProjectUFW</sub></p>
