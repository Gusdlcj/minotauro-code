# Instalar y desinstalar Minotauro Code

## Requisitos
- Termux de **F-Droid** o de **GitHub** (la versión de Play Store está desactualizada).
- Internet durante la instalación.

## Opción A: desde GitHub (recomendada)
```bash
pkg install -y git
git clone https://github.com/Gusdlcj/minotauro-code.git
cd minotauro-code
bash install.sh
```

## Opción B: desde un zip
```bash
termux-setup-storage                       # solo la primera vez; acepta el permiso
pkg install -y unzip
cp ~/storage/downloads/minotauro-code.zip ~
cd ~ && unzip -o minotauro-code.zip
cd minotauro-code
bash install.sh
```
Después **cierra Termux por completo** (desliza la notificación o ciérralo desde recientes) y ábrelo.

## Actualizar sin repetir todo
```bash
bash install.sh --rapido     # no actualiza paquetes, conserva tu configuración
```
O, ya con GitHub configurado: `mcode repo https://github.com/Gusdlcj/minotauro-code.git` y luego `mcode selfupdate`.

## Desinstalar
```bash
mcode uninstall              # pregunta antes de borrar cada cosa
mcode uninstall --todo       # borra todo sin preguntar
```
Si `mcode` ya no responde: `bash ~/.minotauro/uninstall.sh`.
Se conserva `~/minotauro-install.log`.

## Si algo falla
Ejecuta `mcode doctor`: marca en rojo lo que falta y dice cómo arreglarlo. El instalador guarda todo en `~/minotauro-install.log`.

| Síntoma | Causa probable | Solución |
|---|---|---|
| `termux-setup-storage` no hace nada o no existe `~/storage` | No diste el permiso | Acepta el aviso de Android; si no aparece, Ajustes → Apps → Termux → Permisos → Archivos |
| `cp: cannot stat '.../minotauro-code.zip'` | El zip tiene otro nombre | `ls ~/storage/downloads \| grep -i minotauro` y usa ese nombre (por ejemplo `minotauro-code (1).zip`) |
| `unzip: command not found` | Falta unzip | `pkg install -y unzip` |
| `install.sh: No such file or directory` | No entraste a la carpeta | `cd ~/minotauro-code` |
| `[X] No encuentro bin/mcode...` | Zip descomprimido a medias o carpeta equivocada | Borra la carpeta y vuelve a descomprimir |
| `[!!] zsh-autosuggestions no se pudo descargar` | Sin internet | Conéctate y ejecuta `bash install.sh --rapido` |
| `Permission denied` al ejecutar `mcode` | Falta permiso de ejecución | `chmod +x ~/.minotauro/bin/mcode` |
| Dibujos rotos o `?` en lugar de símbolos | Codificación o fuente sin esos símbolos | Revisa `mcode doctor` (UTF-8) y cambia la fuente de Termux |
| No puedo pegar la clave de API | Termux no tiene menú de pegar visible | Mantén pulsada la pantalla y elige «Pegar», o toca el icono del portapapeles de tu teclado. Al pegar debes ver la clave y el mensaje «✔ Clave recibida» |
| «no aceptó la clave» | Clave copiada incompleta o con espacios | Copia de nuevo la clave completa desde el sitio del proveedor (Gemini: AI Studio → Get API key) |
| «sin cuota» / error 429 con Gemini | Algunos modelos del plan gratuito no tienen cuota | No tienes que elegir: `mcode 41` prueba los modelos y se queda con uno que funcione. Si todos fallan, espera unos minutos o revisa https://ai.dev/rate-limit |
| Las flechas de la barra se ven raras | La fuente no tiene flechas | Ya se muestran como texto (`UP`, `DOWN`...) |
| No aparece el logo al abrir | Termux no reinició o falló `chsh` | Cierra Termux por completo; `chsh -s zsh` |
| El toro sale chico | Pantalla estrecha | `mcode art mid` (o `wide`) y `mcode banner` |

## Después de instalar
```bash
mcode help          # todos los comandos
mcode curso terminal   # tu primer curso
mcode doctor        # si algo no se ve bien
```

## Mis notas de instalación
Anota aquí cada paso y cada error que veas:

- Paso 1:
- Error:
- Solución:
