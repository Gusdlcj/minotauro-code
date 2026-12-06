# Minotauro Code

Laboratorio para Termux con logo de toro animado, panel de datos del dispositivo, prompt personalizado y cursos interactivos y casi 70 herramientas en seis secciones: **aprender**, **programación**, **ciberseguridad ética**, **servidores**, **inteligencia artificial** y **utilidades**.

Todo lo que instales por tu cuenta con `pkg` o `npm` aparece solo en el menú, en "Mis otras herramientas".

![Minotauro Code](docs/captura.jpg)

## Instalación
```bash
pkg install -y git
git clone https://github.com/Gusdlcj/minotauro-code.git
cd minotauro-code
bash install.sh
```
Cierra Termux por completo y ábrelo de nuevo. Guía paso a paso y errores comunes: [INSTALL.md](INSTALL.md).

## Aprender
Seis cursos donde practicas con comandos reales y el laboratorio comprueba si lo hiciste bien (62 pasos):
`terminal`, `git`, `python`, `redes`, `web` y `retos` (seguridad defensiva).

```bash
mcode curso terminal     # empieza o continúa
mcode curso              # lista de cursos
```
Dentro de una lección: `pista`, `solucion`, `saltar`, `salir`, `ayuda` e `ia <pregunta>` (el tutor).
Los comandos se ejecutan de verdad, con tus permisos, dentro de `~/mcode-aprender/<curso>`; las lecciones bloquean `sudo` y borrados fuera de esa carpeta.
Para mantenedores: `mcode-learn selftest` comprueba que todos los pasos se pueden completar.

## Comandos
| Comando | Qué hace |
|---|---|
| `mcode` | Menú numerado |
| `mcode 15` | Usa la herramienta 15 (se instala si falta) |
| `mcode curso git` | Curso interactivo |
| `mcode tutor` | Tutor de IA |
| `mcode list ia` | Lista una sección: `learn` `prog` `cyb` `srv` `ia` `util` `extra` |
| `mcode upgrade` | Actualiza paquetes y herramientas |
| `mcode upgrade 15` | Actualiza solo esa herramienta |
| `mcode check` | Indica si hay actualizaciones |
| `mcode selfupdate` | Actualiza Minotauro Code desde GitHub (antes: `mcode repo URL`) |
| `mcode doctor` | Diagnóstico de la instalación |
| `mcode uninstall` | Desinstala todo |
| `mcode theme azul` | Colores: rojo, azul, verde, morado, naranja, cian |
| `mcode name Texto` / `mcode user Texto` | Personaliza el prompt |
| `mcode hide nombre` | Oculta una herramienta detectada |

## Inteligencia artificial
- **Claude, Gemini y OpenAI/compatible** por API (herramientas 35 a 37). Tú pones tu clave con la 41 (solo la pegas: el laboratorio prueba los modelos y elige uno que funcione con tu cuenta; con `/auto` dentro del chat busca otro si se agota la cuota); se guarda en `~/.minotauro/ai.json` con permisos 600. La clave de API se obtiene en la consola de cada proveedor y se factura aparte de cualquier suscripción de chat.
- **Tutor IA** (herramienta 55 o `mcode tutor`): explica en español lo que no entiendas, también dentro de los cursos.
- **Ollama** para modelos locales (38).
- **Gemini CLI**: fork de la comunidad, no oficial (39). Se pide confirmación antes de instalar.
- **Claude Code**: no tiene instalación oficial para Termux; la herramienta 40 explica las opciones.

## Notas
- `tcpdump` (68) normalmente necesita root en Android y ClamAV (69) requiere configurar `freshclam`; son opcionales y pueden no funcionar en todos los teléfonos.

## Historial
→ acepta la sugerencia, ↑ busca por prefijo, Ctrl+R busca con fzf, `hs palabra` filtra el historial.

## Uso responsable
La sección de ciberseguridad es para equipos propios o con autorización expresa. El escaneo de red local se niega a trabajar sobre direcciones que no sean de red privada.

## Licencia
MIT
