#!/data/data/com.termux/files/usr/bin/bash
# ============================================
#   INSTALLATION AGENT IA - SAMSUNG DE NORMAN
#   Script tout-en-un : colle et c'est parti !
# ============================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

clear
echo ""
echo -e "${CYAN}=========================================${NC}"
echo -e "${CYAN}  INSTALLATION DE TON AGENT IA${NC}"
echo -e "${CYAN}  Samsung -> Mini Ordi IA${NC}"
echo -e "${CYAN}=========================================${NC}"
echo ""
echo -e "${YELLOW}Tout va s'installer automatiquement.${NC}"
echo -e "${YELLOW}Ca peut prendre 30-60 minutes.${NC}"
echo ""

# ETAPE 1
echo -e "${BLUE}[ETAPE 1/5] Mise a jour de Termux...${NC}"
yes | pkg update && yes | pkg upgrade
echo -e "${GREEN}[OK] Termux a jour !${NC}"

# ETAPE 2
echo -e "${BLUE}[ETAPE 2/5] Installation des outils...${NC}"
yes | pkg install -y python nodejs git wget curl nano openssh cmake make clang binutils termux-api net-tools
echo -e "${GREEN}[OK] Outils installes !${NC}"

# ETAPE 3
echo -e "${BLUE}[ETAPE 3/5] Compilation du moteur IA...${NC}"
cd ~
if [ -d "llama.cpp" ]; then
  cd llama.cpp && git pull
else
  git clone https://github.com/ggerganov/llama.cpp && cd llama.cpp
fi
cmake -B build
cmake --build build --config Release -j$(nproc)
echo -e "${GREEN}[OK] Moteur IA compile !${NC}"

# ETAPE 4
echo -e "${BLUE}[ETAPE 4/5] Telechargement du cerveau IA (~1 Go)...${NC}"
mkdir -p ~/models
MODEL_FILE="$HOME/models/qwen2.5-1.5b-instruct-q4_k_m.gguf"
if [ -f "$MODEL_FILE" ]; then
  echo "Modele deja telecharge."
else
  wget -q --show-progress -O "$MODEL_FILE" \
    "https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf"
fi
echo -e "${GREEN}[OK] Cerveau IA telecharge !${NC}"

# ETAPE 5
echo -e "${BLUE}[ETAPE 5/5] Configuration...${NC}"

cat > ~/agent << 'SCRIPT'
#!/data/data/com.termux/files/usr/bin/bash
clear
echo "=== AGENT IA DE NORMAN ==="
echo "Pose ta question ! /exit pour quitter"
echo ""
cd ~/llama.cpp
./build/bin/llama-cli -m ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf --conversation -n 512 --temp 0.7
SCRIPT
chmod +x ~/agent

cat > ~/agent-serveur << 'SCRIPT'
#!/data/data/com.termux/files/usr/bin/bash
clear
IP=$(ifconfig wlan0 2>/dev/null | grep 'inet ' | awk '{print $2}')
echo "=== SERVEUR IA ==="
echo "Ouvre http://${IP}:8080 depuis un autre appareil"
cd ~/llama.cpp
./build/bin/llama-server -m ~/models/qwen2.5-1.5b-instruct-q4_k_m.gguf --host 0.0.0.0 --port 8080
SCRIPT
chmod +x ~/agent-serveur

grep -q "alias ia=" ~/.bashrc 2>/dev/null || cat >> ~/.bashrc << 'BASHRC'

# AGENT IA CONFIG
alias ia='~/agent'
alias serveur='~/agent-serveur'
echo "Commandes: ia (chat) | serveur (Wi-Fi)"
BASHRC

echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}  INSTALLATION TERMINEE !${NC}"
echo -e "${GREEN}=========================================${NC}"
echo ""
echo "  ia       -> Parler a l'IA"
echo "  serveur  -> Acceder depuis un autre appareil"
echo ""
