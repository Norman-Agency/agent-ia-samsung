# Transformer ton vieux Samsung en Agent IA personnel

**Niveau : Débutant** · **Temps estimé : 1-2 heures** · **Coût : 0€**

---

## L'idée en résumé

Ton vieux Samsung va devenir un mini-ordinateur portable avec :
- Un **terminal Linux** complet (comme un vrai PC)
- Une **IA locale** qui fonctionne même sans internet
- Un **accès aux IA cloud** (ChatGPT, Claude, etc.) quand tu as le Wi-Fi
- Un **assistant vocal** maison
- Des **automatisations** pour te simplifier la vie

---

## Étape 1 : Préparer le téléphone

### 1.1 — Réinitialiser le Samsung (optionnel mais recommandé)
Ça le rend plus rapide en supprimant tout l'ancien bazar.

1. Va dans **Paramètres > Gestion générale > Réinitialiser**
2. Choisis **Réinitialiser toutes les données**
3. Confirme (assure-toi d'avoir sauvegardé ce que tu veux garder avant !)

### 1.2 — Optimiser pour une utilisation "station"
1. **Paramètres > Batterie > Optimisation de la batterie** → désactive-la pour les apps que tu vas installer
2. **Paramètres > Écran > Mise en veille** → mets sur 10 minutes ou plus
3. **Paramètres > Connexions > Wi-Fi** → connecte-le à ton Wi-Fi
4. Branche-le sur un chargeur pour qu'il reste allumé en permanence

### 1.3 — Installer un clavier pratique (optionnel)
Si tu veux taper des commandes plus facilement, installe **Hacker's Keyboard** depuis le Play Store.

---

## Étape 2 : Installer Termux (ton terminal Linux)

### 2.1 — Installer F-Droid
> ⚠️ La version de Termux sur le Play Store est obsolète. Il faut passer par F-Droid.

1. Ouvre le navigateur de ton Samsung
2. Va sur **https://f-droid.org**
3. Télécharge et installe l'app F-Droid
4. Si ton téléphone bloque l'installation, autorise les "Sources inconnues"

### 2.2 — Installer Termux depuis F-Droid
1. Ouvre F-Droid
2. Cherche **Termux**
3. Installe-le
4. Installe aussi **Termux:API**

### 2.3 — Premiers pas dans Termux
\`\`\`bash
pkg update && pkg upgrade
pkg install python nodejs git wget curl nano openssh
termux-setup-storage
\`\`\`

---

## Étape 3 : Installer une IA locale (SANS internet)

### 3.1 — Installer llama.cpp
\`\`\`bash
pkg install cmake make clang
git clone https://github.com/ggerganov/llama.cpp
cd llama.cpp
cmake -B build
cmake --build build --config Release
\`\`\`

### 3.2 — Télécharger un modèle léger
\`\`\`bash
mkdir -p ~/models && cd ~/models
wget https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf
\`\`\`

### 3.3 — Lancer ta première conversation
\`\`\`bash
cd ~/llama.cpp
./build/bin/llama-cli -m ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf --conversation -n 256
\`\`\`

---

## Étape 4 : IA puissantes en Wi-Fi

Crée des raccourcis sur ton écran d'accueil vers :
- **https://claude.ai** (Claude)
- **https://chat.openai.com** (ChatGPT)
- **https://huggingface.co/chat** (HuggingChat, gratuit)

---

## Étape 5 : Serveur web (accès depuis d'autres appareils)

\`\`\`bash
cd ~/llama.cpp
./build/bin/llama-server -m ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf --host 0.0.0.0 --port 8080
\`\`\`

Puis ouvre \`http://[IP-DU-SAMSUNG]:8080\` depuis un autre appareil.

---

## Résumé

| Fonctionnalité | Comment | Internet ? |
|---|---|---|
| IA locale (chat) | \`ia\` | Non |
| IA puissante | Navigateur | Oui |
| Terminal Linux | Termux | Non |
| Serveur IA | \`serveur\` | Wi-Fi local |

*Guide créé le 1er avril 2026*
