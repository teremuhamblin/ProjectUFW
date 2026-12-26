<p align="center">
  <img src="docs/assets/banner.svg" alt="ProjectUFW" width="100%">
</p>

<h1 align="center">🛡️ GuiUFW Firewall</h1>

<p align="center">
  <strong>Durcissement du pare-feu Linux, de façon reproductible, auditable et réversible.</strong><br>
  <sub>UFW en ligne de commande · GUFW en interface graphique · Linux Mint & Ubuntu</sub>
</p>

<p align="center">
  <a href="https://github.com/teremuhamblin/ProjectUFW/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/teremuhamblin/ProjectUFW/ci.yml?branch=main&style=flat-square&label=CI&labelColor=2b2b2b&logo=githubactions&logoColor=white" alt="CI"></a>
  <a href="https://github.com/teremuhamblin/ProjectUFW/releases"><img src="https://img.shields.io/github/v/release/teremuhamblin/ProjectUFW?style=flat-square&label=version&labelColor=2b2b2b&color=e74c3c" alt="Version"></a>
  <a href="https://github.com/teremuhamblin/ProjectUFW/commits"><img src="https://img.shields.io/github/last-commit/teremuhamblin/ProjectUFW?style=flat-square&labelColor=2b2b2b&color=3498db" alt="Dernier commit"></a>
  <a href="https://github.com/teremuhamblin/ProjectUFW/issues"><img src="https://img.shields.io/github/issues/teremuhamblin/ProjectUFW?style=flat-square&labelColor=2b2b2b&color=f39c12" alt="Issues"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/licence-GPL--3.0-2ecc71?style=flat-square&labelColor=2b2b2b" alt="Licence"></a>
  <a href=".github/CONTRIBUTING.md"><img src="https://img.shields.io/badge/PRs-bienvenues-9b59b6?style=flat-square&labelColor=2b2b2b" alt="PRs bienvenues"></a>
</p>

---

## 🧭 Sommaire

| | Section | | Section |
|---|---|---|---|
| 🎯 | [Vision et objectifs](#-vision-et-objectifs) | 🧰 | [Commandes de référence](#-commandes-de-référence) |
| 🖥️ | [Compatibilité](#️-compatibilité) | 🩺 | [Diagnostic et dépannage](#-diagnostic-et-dépannage) |
| 🏗️ | [Architecture](#️-architecture) | 💾 | [Sauvegarde et restauration](#-sauvegarde-et-restauration) |
| 📦 | [Structure du dépôt](#-structure-du-dépôt) | 🗑️ | [Désinstallation](#️-désinstallation) |
| 🚀 | [Démarrage rapide](#-démarrage-rapide) | 📚 | [Documentation](#-documentation) |
| ⚙️ | [Options du script](#️-options-du-script) | 🤝 | [Contribuer](#-contribuer) |
| 🔐 | [Garanties de sécurité](#-garanties-de-sécurité) | 📝 | [Journal des versions](#-journal-des-versions) |
| 🧪 | [Exemples de règles](#-exemples-de-règles) | ⚖️ | [Licence](#️-licence) |
| 📈 | [Tests de charge](#-tests-de-charge) |
| 🪟 | [Interface graphique GUFW](#-interface-graphique-gufw) | | |

---

## 🎯 Vision et objectifs

**ProjectUFW** réunit un guide et des ressources pour configurer **UFW** (*Uncomplicated Firewall*) en ligne de commande, ainsi que son interface graphique **GUFW**, sous **Linux Mint** et **Ubuntu**.

![UFW](https://img.shields.io/badge/UFW-Firewall-e74c3c?style=for-the-badge&logo=linux&logoColor=white&labelColor=2b2b2b)
![GUFW](https://img.shields.io/badge/GUFW-GUI-3498db?style=for-the-badge&logo=gtk&logoColor=white&labelColor=2b2b2b)
![Bash](https://img.shields.io/badge/Bash-Script-2ecc71?style=for-the-badge&logo=gnubash&logoColor=white&labelColor=2b2b2b)

- ⚡ **Déployer** UFW et GUFW rapidement.
- 🔒 **Appliquer** une configuration initiale sécurisée grâce à un script.
- 🧠 **Maîtriser** les réglages avancés : règles ciblées, journalisation, IPv6, Docker.
- 🛟 **Sauvegarder, tester et restaurer** sa configuration sans risque.

---

## 🖥️ Compatibilité

| Distribution | Versions prises en charge |
|---|---|
| 🌿 Linux Mint (Cinnamon, MATE, Xfce) | 21.x, 22.x |
| 🟠 Ubuntu | LTS recommandées (22.04, 24.04) |

![Linux Mint](https://img.shields.io/badge/Linux%20Mint-21.x%20%7C%2022.x-87cf3e?style=for-the-badge&logo=linuxmint&logoColor=white&labelColor=2b2b2b)
![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%20%7C%2024.04-e95420?style=for-the-badge&logo=ubuntu&logoColor=white&labelColor=2b2b2b)
![APT](https://img.shields.io/badge/Paquets-APT-a81d33?style=for-the-badge&logo=debian&logoColor=white&labelColor=2b2b2b)

---

## 🏗️ Architecture

UFW sert de surcouche simplifiée au-dessus de Netfilter. Le projet s'insère à deux niveaux : la configuration (script ou GUFW) et le filtrage effectif du noyau.

![Netfilter](https://img.shields.io/badge/Netfilter-iptables%20%7C%20nftables-f39c12?style=for-the-badge&logo=linux&logoColor=white&labelColor=2b2b2b)
![Docker](https://img.shields.io/badge/Docker-Compatible-2496ed?style=for-the-badge&logo=docker&logoColor=white&labelColor=2b2b2b)

```mermaid
flowchart LR
    A["👤 Administrateur"] --> B["📜 setup-ufw.sh"]
    A --> C["🪟 GUFW"]
    A --> D["⌨️ CLI ufw"]
    B --> E["🛡️ UFW"]
    C --> E
    D --> E
    E --> F["🔧 iptables / nftables"]
    F --> G["🐧 Netfilter (noyau)"]
    G --> H["🌐 Trafic réseau"]

    style A fill:#2c3e50,stroke:#ecf0f1,color:#fff
    style B fill:#27ae60,stroke:#1e8449,color:#fff
    style C fill:#2980b9,stroke:#1f618d,color:#fff
    style D fill:#8e44ad,stroke:#6c3483,color:#fff
    style E fill:#e74c3c,stroke:#922b21,color:#fff
    style F fill:#f39c12,stroke:#b9770e,color:#fff
    style G fill:#34495e,stroke:#1c2833,color:#fff
    style H fill:#16a085,stroke:#0e6655,color:#fff
```

---

## 📦 Structure du dépôt

| Élément | Rôle |
|---|---|
| 📖 [`docs/`](docs/) | Documentation générale, structure et configuration avancée |
| ⚙️ [`apps/`](apps/) | Installation d'UFW / GUFW et script de configuration |
| 🧬 [`.github/`](.github/) | Contribution, sécurité, code de conduite, CI |
| 📝 [`CHANGELOG.md`](CHANGELOG.md) | Historique des versions |
| ⚖️ [`LICENSE`](LICENSE) | Licence GPL-3.0 |

---

## 🚀 Démarrage rapide

### 🔹 Option 1 : commandes manuelles

```bash
sudo apt update && sudo apt install ufw gufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw limit ssh
sudo ufw enable
sudo ufw status verbose
```

### 🔸 Option 2 : script de configuration initiale

```bash
git clone https://github.com/teremuhamblin/ProjectUFW.git
cd ProjectUFW
chmod +x apps/setup-ufw.sh
sudo ./apps/setup-ufw.sh --dry-run -p 22 -a "80/tcp 443/tcp"   # simulation
sudo ./apps/setup-ufw.sh -p 22 -a "80/tcp 443/tcp"             # application
```

Le script exécute le déroulé suivant :

```mermaid
sequenceDiagram
    autonumber
    actor Admin as 👤 Admin
    participant S as 📜 setup-ufw.sh
    participant U as 🛡️ UFW
    Admin->>S: Lancement (--dry-run ou réel)
    S->>S: 💾 Sauvegarde de /etc/ufw
    S->>U: 🔄 Réinitialisation des règles
    S->>U: 🚫 deny incoming / ✅ allow outgoing
    S->>U: 🚦 Limitation SSH (port choisi)
    S->>U: 🌐 Ouverture des ports demandés
    S->>U: 📋 Activation de la journalisation
    S->>U: ▶️ Démarrage du pare-feu
    U-->>Admin: ✅ Statut détaillé
```

> [!WARNING]
> **Machine distante :** vérifiez le port SSH avant d'activer UFW, sous peine de perdre l'accès. Gardez une seconde session SSH ouverte pendant le test.

---

## ⚙️ Options du script

| Option | Description | Défaut |
|---|---|---|
| `-p <port>` | Port SSH à limiter | `22` |
| `-a "<liste>"` | Ports/protocoles à autoriser | aucun |
| `--dry-run` | Affiche les commandes sans les exécuter | désactivé |
| `--no-backup` | Ne sauvegarde pas `/etc/ufw` | désactivé |
| `--log-level <niveau>` | `off`, `low`, `medium`, `high`, `full` | `low` |
| `-h`, `--help` | Affiche l'aide | n/a |

---

## 🔐 Garanties de sécurité

![Deny Incoming](https://img.shields.io/badge/Politique-Deny%20Incoming-e74c3c?style=for-the-badge&logo=letsencrypt&logoColor=white&labelColor=2b2b2b)
![IPv6](https://img.shields.io/badge/IPv6-Support%C3%A9-3498db?style=for-the-badge&labelColor=2b2b2b)
![ShellCheck](https://img.shields.io/badge/ShellCheck-Valid%C3%A9-2ecc71?style=for-the-badge&logo=gnubash&logoColor=white&labelColor=2b2b2b)
![Dry Run](https://img.shields.io/badge/Mode-Dry--Run-f39c12?style=for-the-badge&labelColor=2b2b2b)

- 🚫 Politique par défaut : tout le trafic entrant est refusé.
- 🌍 IPv6 pris en charge (`IPV6=yes` dans `/etc/default/ufw`).
- 🧪 Script validé avec ShellCheck.
- 🔍 Mode simulation pour prévisualiser chaque changement.

---

## 🧪 Exemples de règles

```bash
sudo ufw app list                                              # profils disponibles
sudo ufw allow "Nginx Full"                                    # profil d'application
sudo ufw allow from 192.168.1.0/24 to any port 22 proto tcp    # SSH depuis le LAN
sudo ufw allow from 203.0.113.10                               # IP source de confiance
```

---

## 🧰 Commandes de référence

| Action | Commande |
|---|---|
| 👁️ Voir l'état | `sudo ufw status verbose` |
| ✅ Autoriser un port | `sudo ufw allow 443/tcp` |
| 🚫 Bloquer un port | `sudo ufw deny 23` |
| 🎯 Autoriser une IP source | `sudo ufw allow from 203.0.113.10` |
| 🔢 Lister avec numéros | `sudo ufw status numbered` |
| ❌ Supprimer une règle | `sudo ufw delete 3` |
| 📜 Journaux | `sudo tail -f /var/log/ufw.log` |
| 🔄 Recharger | `sudo ufw reload` |
| ⏸️ Désactiver | `sudo ufw disable` |
| ♻️ Réinitialiser | `sudo ufw reset` |

## 📈 Tests de charge

Cette section explique comment mesurer l'impact d'UFW sur le débit, la latence et la tenue en charge, et comment vérifier que les règles `limit` se déclenchent bien.

![iperf3](https://img.shields.io/badge/iperf3-D%C3%A9bit-3498db?style=for-the-badge&labelColor=2b2b2b)
![wrk](https://img.shields.io/badge/wrk-HTTP-2ecc71?style=for-the-badge&labelColor=2b2b2b)
![hping3](https://img.shields.io/badge/hping3-SYN-e74c3c?style=for-the-badge&labelColor=2b2b2b)
![conntrack](https://img.shields.io/badge/conntrack-Suivi-f39c12?style=for-the-badge&labelColor=2b2b2b)

> [!CAUTION]
> Ne réalisez ces tests que sur des machines et des réseaux dont vous êtes responsable, de préférence en environnement isolé (VM, LAN de test). Une inondation de paquets vers un tiers est illégale.

### 🧪 Méthodologie

```mermaid
flowchart LR
    A["📏 1. Référence<br/>UFW désactivé"] --> B["🛡️ 2. Mesure<br/>UFW actif"]
    B --> C["🔥 3. Montée en charge<br/>connexions / paquets"]
    C --> D["📊 4. Observation<br/>CPU, conntrack, logs"]
    D --> E["⚖️ 5. Comparaison<br/>et ajustement"]

    style A fill:#2980b9,color:#fff,stroke:#1f618d
    style B fill:#e74c3c,color:#fff,stroke:#922b21
    style C fill:#f39c12,color:#fff,stroke:#b9770e
    style D fill:#8e44ad,color:#fff,stroke:#6c3483
    style E fill:#27ae60,color:#fff,stroke:#1e8449
```

Réalisez chaque mesure trois fois au minimum et gardez la médiane. Utilisez la même machine cible, le même niveau de journalisation et la même durée pour toutes les séries.

### 🚦 Débit réseau (iperf3)

```bash
# Sur la machine protégée par UFW
sudo apt install iperf3
sudo ufw allow from 192.168.1.0/24 to any port 5201 proto tcp
iperf3 -s

# Sur la machine cliente
iperf3 -c <ip-cible> -t 30 -P 4        # 30 s, 4 flux parallèles
```

Lancez d'abord le test avec `sudo ufw disable`, puis avec `sudo ufw enable`. L'écart de débit entre les deux mesure le coût du filtrage.

### 🌐 Charge applicative HTTP (wrk)

```bash
sudo apt install wrk
wrk -t4 -c200 -d30s --latency https://<ip-cible>/
```

Comparez les requêtes par seconde et la latence au 99ᵉ centile, avec et sans règle `allow` explicite pour le service testé.

### 💥 Rafale de connexions (hping3)

```bash
sudo apt install hping3
# Envoi borné de paquets SYN, à ne jamais lancer en mode --flood hors labo
sudo hping3 -S -p 443 -i u1000 -c 10000 <ip-cible>
```

### 🔒 Vérification de la limitation SSH

La règle `ufw limit` refuse une adresse qui tente 6 connexions ou plus en 30 secondes.

```bash
for i in $(seq 1 10); do
  nc -zv -w2 <ip-cible> 22
done
```

Les dernières tentatives doivent échouer, et l'entrée `[UFW LIMIT BLOCK]` doit apparaître dans `/var/log/ufw.log`.

### 🔭 Indicateurs à surveiller

| Indicateur | Commande | Signal d'alerte |
|---|---|---|
| 🧠 Charge CPU | `top` ou `htop` | `ksoftirqd` élevé en continu |
| 🔗 Connexions suivies | `cat /proc/sys/net/netfilter/nf_conntrack_count` | Proche de `nf_conntrack_max` |
| 📦 Plafond conntrack | `cat /proc/sys/net/netfilter/nf_conntrack_max` | Table saturée, paquets rejetés |
| 📡 Sockets | `ss -s` | Explosion des états `SYN-RECV` ou `TIME-WAIT` |
| 📜 Journaux | `sudo tail -f /var/log/ufw.log` | Volume de logs excessif |
| 🧱 Compteurs de règles | `sudo iptables -L -v -n` | Règle inattendue très sollicitée |

> [!TIP]
> Sous forte charge, un `--log-level` élevé augmente nettement les écritures disque. Repassez à `low` pour les mesures de performance, puis ajustez selon vos besoins d'audit.

### 📝 Modèle de rapport

| Scénario | UFW | Log level | Débit (Gbit/s) | Req/s | Latence p99 (ms) | CPU (%) |
|---|---|---|---|---|---|---|
| Référence | off | n/a | | | | |
| Standard | on | low | | | | |
| Journalisation intensive | on | high | | | | |

---

## 🪟 Interface graphique GUFW

- 🌿 **Linux Mint** : menu **Pare-feu**
- 🟠 **Ubuntu** : commande `gufw` ou menu des applications

---

## 🩺 Diagnostic et dépannage

| Symptôme | Piste de résolution |
|---|---|
| 🔌 Accès SSH perdu | Accès console, puis `sudo ufw allow <port>/tcp` |
| 🧱 Règle sans effet | `sudo ufw reload`, puis vérifier l'ordre avec `status numbered` |
| 🐳 Docker contourne UFW | Voir [Configuration avancée](docs/advanced.md) |
| 🌍 IPv6 non filtré | Vérifier `IPV6=yes` dans `/etc/default/ufw` |

```mermaid
flowchart TD
    P["❓ Problème réseau"] --> Q1{"SSH inaccessible ?"}
    Q1 -- Oui --> R1["🖥️ Accès console<br/>ufw allow port/tcp"]
    Q1 -- Non --> Q2{"Règle sans effet ?"}
    Q2 -- Oui --> R2["🔄 ufw reload<br/>status numbered"]
    Q2 -- Non --> Q3{"Docker ou IPv6 ?"}
    Q3 -- Docker --> R3["🐳 docs/advanced.md"]
    Q3 -- IPv6 --> R4["🌍 IPV6=yes"]

    style P fill:#e74c3c,color:#fff,stroke:#922b21
    style Q1 fill:#f39c12,color:#fff,stroke:#b9770e
    style Q2 fill:#f39c12,color:#fff,stroke:#b9770e
    style Q3 fill:#f39c12,color:#fff,stroke:#b9770e
    style R1 fill:#27ae60,color:#fff,stroke:#1e8449
    style R2 fill:#27ae60,color:#fff,stroke:#1e8449
    style R3 fill:#2980b9,color:#fff,stroke:#1f618d
    style R4 fill:#2980b9,color:#fff,stroke:#1f618d
```

---

## 💾 Sauvegarde et restauration

```bash
sudo ufw disable
sudo cp -a /etc/ufw.bak-<date>/. /etc/ufw/
sudo ufw enable
```

---

## 🗑️ Désinstallation

```bash
sudo ufw disable
sudo apt remove --purge gufw ufw
```

---

## 📚 Documentation

- 🗂️ [Index de la documentation](docs/README.md)
- 🧱 [Structure du projet](docs/structure.md)
- 🔬 [Configuration avancée](docs/advanced.md)
- 📱 [Présentation des applications](apps/README.md)
- 📥 [Guide d'installation](apps/install.md)

---

## 🤝 Contribuer

Les contributions sont les bienvenues. Consultez :

- 📘 [CONTRIBUTING.md](.github/CONTRIBUTING.md)
- 🕊️ [CODE_OF_CONDUCT.md](.github/CODE_OF_CONDUCT.md)
- 🚨 [SECURITY.md](.github/SECURITY.md) pour signaler une vulnérabilité

---

## 📝 Journal des versions

### 🏷️ v1.2.0

- ✨ Ajout du mode simulation `--dry-run`, de `--no-backup` et du niveau de log configurable `--log-level`
- 📖 Nouvelles sections : options du script, exemples de règles, dépannage, sauvegarde/restauration, désinstallation
- 🏅 Badge de version, sommaire et tableau de compatibilité
- 🧰 Commandes utiles enrichies (IP source, journaux)

Historique complet : [CHANGELOG.md](CHANGELOG.md).

---

## ⚖️ Licence

Ce projet est distribué sous licence **GPL-3.0**. Voir le fichier [LICENSE](LICENSE).

<p align="center">
  <img src="https://img.shields.io/badge/ProjectUFW-v1.2.0-e74c3c?style=for-the-badge&logo=linux&logoColor=white&labelColor=2b2b2b" alt="ProjectUFW v1.2.0">
</p>

<p align="center"><sub>README.md · Version 1.2.0</sub></p>
