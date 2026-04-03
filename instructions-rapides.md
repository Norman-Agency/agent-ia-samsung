# Comment installer ton Agent IA

## Tu as besoin de :
- Ton Samsung connecté au Wi-Fi
- Termux installé (depuis F-Droid, PAS le Play Store)
- Le téléphone branché sur un chargeur

## UNE SEULE CHOSE À FAIRE :

### Ouvre Termux et copie-colle cette commande :

```
curl -sL https://raw.githubusercontent.com/ggerganov/llama.cpp/master/README.md > /dev/null && echo "Internet OK" && pkg install -y wget curl git cmake make clang python binutils && cd ~ && cat > setup.sh << 'ENDSCRIPT'
#!/data/data/com.termux/files/usr/bin/bash
set -e
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'
clear
echo -e "${CYAN}===== INSTALLATION AGENT IA =====${NC}"
echo -e "${YELLOW}Ca prend 30-60 min. Laisse tourner !${NC}"
echo ""
sleep 3
echo -e "${BLUE}[1/5] Mise a jour...${NC}"
yes | pkg update && yes | pkg upgrade
echo -e "${BLUE}[2/5] Installation outils...${NC}"
yes | pkg install -y python nodejs git wget curl nano openssh cmake make clang binutils net-tools termux-api
echo -e "${BLUE}[3/5] Compilation du moteur IA...${NC}"
cd ~ && git clone https://github.com/ggerganov/llama.cpp 2>/dev/null; cd llama.cpp && git pull && cmake -B build && cmake --build build --config Release -j$(nproc)
echo -e "${BLUE}[4/5] Telechargement du modele IA (~1Go)...${NC}"
mkdir -p ~/models && wget -q --show-progress -O ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf "https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf"
echo -e "${BLUE}[5/5] Configuration...${NC}"
echo '#!/data/data/com.termux/files/usr/bin/bash
clear
echo "=== AGENT IA DE NORMAN ==="
echo "Pose ta question ! /exit pour quitter"
echo ""
cd ~/llama.cpp && ./build/bin/llama-cli -m ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf --conversation -n 512 --temp 0.7' > ~/agent && chmod +x ~/agent
echo '#!/data/data/com.termux/files/usr/bin/bash
clear
IP=$(ifconfig wlan0 2>/dev/null | grep "inet " | awk "{print \$2}")
echo "=== SERVEUR IA ==="
echo "Ouvre http://${IP}:8080 depuis un autre appareil"
cd ~/llama.cpp && ./build/bin/llama-server -m ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf --host 0.0.0.0 --port 8080' > ~/agent-serveur && chmod +x ~/agent-serveur
grep -q "alias ia=" ~/.bashrc 2>/dev/null || echo -e '\nalias ia="~/agent"\nalias serveur="~/agent-serveur"\necho "Tape: ia (chat) ou serveur (Wi-Fi)"' >> ~/.bashrc
echo -e "${GREEN}===== INSTALLATION TERMINEE ! =====${NC}"
echo "Tape: ia (pour parler a l'IA) ou serveur (acces Wi-Fi)"
ENDSCRIPT
bash setup.sh
```

> **IMPORTANT** : Si Termux te demande d'autoriser le stockage, appuie sur **Autoriser**.

## Après l'installation, c'est simple :

| Tu tapes... | Il se passe... |
|---|---|
| `ia` | Tu parles à ton IA en direct |
| `serveur` | L'IA est accessible depuis ton PC via le Wi-Fi |

C'est tout !
