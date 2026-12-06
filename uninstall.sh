#!/data/data/com.termux/files/usr/bin/bash
# Minotauro Code - desinstalador   (uso: bash uninstall.sh [--todo])
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
M="$HOME/.minotauro"
ALL=0; [ "$1" = "--todo" ] && ALL=1
yn() { [ "$ALL" = 1 ] && return 0; read -rp "$1 (s/N): " r; [[ $r =~ ^[sS]$ ]]; }
cd "$HOME" || exit 1

echo "Esto quita Minotauro Code de Termux."
echo "Se borra ~/.minotauro (incluye tus claves de IA en ai.json)."
yn "¿Continuar?" || { echo "Cancelado."; exit 0; }

echo "[1/5] Restaurando shell..."
if [ -f "$HOME/.zshrc" ] && grep -q minotauro "$HOME/.zshrc"; then
  if [ -f "$HOME/.zshrc.bak" ]; then mv "$HOME/.zshrc.bak" "$HOME/.zshrc"; echo "  restaurado ~/.zshrc anterior"; else rm -f "$HOME/.zshrc"; echo "  quitado ~/.zshrc"; fi
fi
chsh -s bash >/dev/null 2>&1 && echo "  shell por defecto: bash"

echo "[2/5] Barra de teclas..."
TP="$HOME/.termux/termux.properties"
if [ -f "$TP" ] && grep -q minotauro-code "$TP"; then
  if [ -f "$TP.bak" ] && ! grep -q minotauro-code "$TP.bak"; then mv "$TP.bak" "$TP"; else rm -f "$TP"; fi
  echo "  restaurada"
fi
command -v termux-reload-settings >/dev/null && termux-reload-settings

echo "[3/5] Comandos..."
rm -f "$PREFIX/bin/mcode" "$PREFIX/bin/Mcode"
[ -f "$M/.created_hushlogin" ] && rm -f "$HOME/.hushlogin"

echo "[4/5] Archivos de Minotauro Code..."
rm -rf "$M" && echo "  borrado ~/.minotauro"
if yn "¿Borrar también tus carpetas ~/mcode-www, ~/mcode-proyectos y ~/mcode-aprender?"; then rm -rf "$HOME/mcode-www" "$HOME/mcode-proyectos" "$HOME/mcode-aprender"; echo "  borrados"; fi

echo "[5/5] Carpeta de instalación y zips..."
if yn "¿Borrar ~/minotauro-code y los .zip (Inicio y Descargas)?"; then
  rm -rf "$HOME/minotauro-code"
  rm -f "$HOME"/minotauro-code*.zip "$HOME"/storage/downloads/minotauro-code*.zip "$HOME"/storage/shared/Download/minotauro-code*.zip 2>/dev/null
  echo "  borrados"
fi

echo
echo "Listo. Cierra Termux por completo."
echo "Se conserva ~/minotauro-install.log para tus notas (bórralo con: rm ~/minotauro-install.log)."
echo "Los paquetes (zsh, git, nmap...) siguen instalados; para quitarlos: pkg uninstall <nombre>"
