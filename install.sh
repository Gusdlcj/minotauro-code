#!/data/data/com.termux/files/usr/bin/bash
# Minotauro Code - instalador   (uso: bash install.sh [--rapido])
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
M="$HOME/.minotauro"
SRC="$(cd "$(dirname "$0")" && pwd)"
LOG="$HOME/minotauro-install.log"
FAILS=()
exec > >(tee -a "$LOG") 2>&1
echo "=== Minotauro Code $(cat "$SRC/VERSION" 2>/dev/null) | $(date) ==="

# --- comprobaciones previas con mensajes claros ---
if [ ! -d "$PREFIX" ] || ! command -v pkg >/dev/null 2>&1; then
  echo "[X] Esto solo funciona dentro de Termux (F-Droid o GitHub, no Play Store)."; exit 1
fi
for f in bin/mcode bin/mcode-ai bin/mcode-learn lessons/terminal.json lib/zshrc lib/themes.sh assets/toro_small.txt VERSION uninstall.sh; do
  if [ ! -f "$SRC/$f" ]; then
    echo "[X] No encuentro $f en $SRC"
    echo "    ¿Descomprimiste el zip y entraste a la carpeta?  →  cd ~/minotauro-code"
    exit 1
  fi
done

if [ "$1" != "--rapido" ]; then
  echo "[1/6] Actualizando paquetes..."
  pkg update -y && pkg upgrade -y || FAILS+=("pkg upgrade")
  echo "[2/6] Instalando base (el resto se instala al usarlo)..."
  for p in zsh git curl fzf procps ncurses-utils; do
    out=$(pkg install -y "$p" 2>&1) && echo "  [ok] $p" || { echo "  [!!] $p"; echo "$out" | tail -3; FAILS+=("pkg:$p"); }
  done
else
  echo "[1-2/6] Modo rápido: sin actualizar paquetes."
fi

echo "[3/6] Copiando archivos a $M..."
mkdir -p "$M/plugins" "$M/run"
cp -r "$SRC/bin" "$SRC/lib" "$SRC/assets" "$SRC/examples" "$SRC/lessons" "$M/" || FAILS+=("copiar archivos")
cp "$SRC/VERSION" "$SRC/uninstall.sh" "$M/"
chmod +x "$M/bin/mcode" "$M/bin/mcode-ai" "$M/bin/mcode-learn"
[ -f "$M/config.sh" ] || cp "$SRC/lib/config.default.sh" "$M/config.sh"
ln -sf "$M/bin/mcode" "$PREFIX/bin/mcode"
ln -sf "$M/bin/mcode" "$PREFIX/bin/Mcode"

echo "[4/6] Plugins de zsh (necesita internet)..."
for pl in zsh-autosuggestions zsh-syntax-highlighting; do
  if [ -d "$M/plugins/$pl" ]; then echo "  [ok] $pl"
  elif git clone --depth 1 "https://github.com/zsh-users/$pl" "$M/plugins/$pl" >>"$LOG" 2>&1; then echo "  [ok] $pl"
  else echo "  [!!] $pl no se pudo descargar (¿sin internet?)"; FAILS+=("plugin:$pl"); fi
done

echo "[5/6] Configurando zsh y barra de teclas..."
if [ -f "$HOME/.zshrc" ] && ! grep -q minotauro "$HOME/.zshrc"; then cp "$HOME/.zshrc" "$HOME/.zshrc.bak"; echo "  (respaldo en ~/.zshrc.bak)"; fi
echo 'source "$HOME/.minotauro/lib/zshrc"' > "$HOME/.zshrc"
TP="$HOME/.termux/termux.properties"; mkdir -p "$HOME/.termux"
if [ -f "$TP" ] && ! grep -q minotauro-code "$TP"; then cp "$TP" "$TP.bak"; echo "  (respaldo en $TP.bak)"; fi
cp "$M/lib/termux.properties" "$TP"
[ -f "$HOME/.hushlogin" ] || { touch "$HOME/.hushlogin"; touch "$M/.created_hushlogin"; }
command -v termux-reload-settings >/dev/null && termux-reload-settings
chsh -s zsh >/dev/null 2>&1 && echo "  [ok] zsh como shell por defecto" || { echo "  [!!] chsh falló"; FAILS+=("chsh"); }

echo "[6/6] Verificando..."
bash "$M/bin/mcode" doctor 2>&1 | grep -E '\[X\]' && true

echo
if [ ${#FAILS[@]} -gt 0 ]; then
  echo "[!] Terminó con avisos: ${FAILS[*]}"
  echo "    Mira ~/minotauro-install.log o ejecuta: mcode doctor"
else
  echo "[+] Instalación completa."
fi
echo "    Cierra Termux por completo y ábrelo de nuevo. Luego: mcode help"
