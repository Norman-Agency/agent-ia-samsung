# 📱→🤖 Agent IA Samsung

> Transforme un vieux Samsung en agent IA personnel, gratuit et indépendant.

![TDAH-friendly](https://img.shields.io/badge/TDAH--friendly-Guide%20Visuel-7c3aed?style=for-the-badge)
![Gratuit](https://img.shields.io/badge/Co%C3%BBt-0%E2%82%AC-10b981?style=for-the-badge)
![Offline](https://img.shields.io/badge/Fonctionne-Hors--ligne-f59e0b?style=for-the-badge)

## C'est quoi ?

Un vieux Samsung (Android 12+) transformé en **mini-ordinateur avec IA embarquée** :

- **IA locale** qui tourne 100% sur le téléphone, sans internet
- **Accès aux IA cloud** (Claude, ChatGPT) quand tu as le Wi-Fi
- **Serveur IA** accessible depuis d'autres appareils sur ton réseau
- **Terminal Linux complet** via Termux

## Installation rapide

### Pré-requis
- Un Samsung sous Android 12+
- [Termux](https://f-droid.org/packages/com.termux/) installé depuis **F-Droid** (pas le Play Store !)
- Connexion Wi-Fi

### Une seule commande

Ouvre Termux et colle :

```bash
pkg update -y && pkg install -y git cmake make clang python wget curl nano net-tools && cd ~ && git clone https://github.com/ggerganov/llama.cpp && cd llama.cpp && cmake -B build && cmake --build build --config Release -j$(nproc) && mkdir -p ~/models && wget -O ~/models/model.gguf "https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf" && echo '#!/data/data/com.termux/files/usr/bin/bash
clear && echo "=== AGENT IA ===" && echo "Pose ta question ! /exit pour quitter" && cd ~/llama.cpp && ./build/bin/llama-cli -m ~/models/model.gguf --conversation -n 512 --temp 0.7' > ~/agent && chmod +x ~/agent && echo 'alias ia="~/agent"' >> ~/.bashrc && echo "TERMINE ! Tape: ia"
```

Attends 30-60 minutes. C'est automatique.

## Utilisation

| Commande | Action | Internet ? |
|----------|--------|------------|
| `ia` | Parler à l'IA en direct | Non |
| `serveur` | Accéder depuis un PC/autre tel | Wi-Fi local |
| `menu` | Menu avec toutes les options | Non |

## Fichiers

| Fichier | Description |
|---------|-------------|
| Guide complet | Tutoriel détaillé pas-à-pas (7 étapes) |
| Instructions rapides | Version courte avec la commande unique |
| Script d'installation | Script complet avec affichage coloré |
| Guide visuel TDAH | Interface interactive TDAH-friendly |

## Technologies

- **Termux** — Terminal Linux sur Android
- **llama.cpp** — Moteur IA optimisé pour mobile
- **Qwen 2.5 1.5B** — Modèle IA compact (~1 Go)
- **F-Droid** — Magasin d'apps open-source

## Comment ça marche ?

```
📱 Tu ouvres Termux
        ↓
   Tu as le Wi-Fi ?
      /        \
    OUI        NON
     ↓          ↓
  IA locale   IA locale
  + Claude    uniquement
  + ChatGPT   (tape: ia)
```

## Licence

Libre et gratuit. Fais-en ce que tu veux !

---

*Fait par Norman avec l'aide de Claude — Avril 2026*
