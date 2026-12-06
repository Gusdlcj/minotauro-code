# Temas de color (compatible con bash y zsh)
MC_THEMES="rojo azul verde morado naranja cian"
mcode_theme() {
  case "$1" in
    azul)    MC_GRAD="17 18 19 20 27 33";        MC_ACCENT=33  ;;
    verde)   MC_GRAD="22 28 34 40 46 82";        MC_ACCENT=46  ;;
    morado)  MC_GRAD="53 54 91 128 129 177";     MC_ACCENT=135 ;;
    naranja) MC_GRAD="94 130 166 202 208 214";   MC_ACCENT=208 ;;
    cian)    MC_GRAD="23 30 37 44 45 51";        MC_ACCENT=45  ;;
    *)       MC_GRAD="88 124 160 196 197 203";   MC_ACCENT=196 ;;
  esac
}
