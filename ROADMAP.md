# Hoja de ruta de Ondalia OS

Aquí se apunta todo lo que sale al probar la distro y lo que queda por hacer.
Estados: **Hecho** (corregido en el código, entra en la próxima ISO), **Pendiente**, **Idea**.

## Fallos encontrados en las pruebas

| Fecha | Versión | Dónde | Problema | Estado |
| --- | --- | --- | --- | --- |
| 2026-12-05 | 0.2 | AutoFirma | Ventanas con aspecto antiguo (estilo Java por defecto), arranca lento y muestra un aviso sobre la versión de Java. Idea: usar la versión de Java que pide AutoFirma, estilo de ventanas del sistema y texto suavizado solo para AutoFirma | Pendiente |
| 2026-12-05 | 0.2 (prueba en QEMU) | Entrada al escritorio | Sale la pantalla de carga de KDE ("Plasma, creado por KDE") | Hecho: pantalla de carga propia con la ola |
| 2026-12-05 | 0.2 (compilación) | Arranque | El tema de arranque en modo texto de Kubuntu decía "Kubuntu 26.04" | Hecho: tema de texto propio "Ondalia OS" |
| 2026-12-05 | 0.1 (USB, PC real) | Rendimiento | La sesión en vivo desde el pen va lenta; falta saber si es por el USB o por drivers (comparar tras instalar en disco) | En parte: nueva opción "Probar Ondalia OS en memoria (más rápido)" en el menú de arranque; falta comparar tras instalar |
| 2026-12-05 | 0.1 (USB, PC real) | Firefox | Webs como elpais.com y marca.com se ven con aspecto de fuentes antiguas. Probable causa: las fuentes de sustitución por defecto (DejaVu, Liberation) y el suavizado del texto. Idea: fuentes modernas por defecto (Inter, Noto), equivalentes de Georgia, Helvetica o Segoe UI, y mejor suavizado | Hecho: Inter y Noto por defecto, equivalentes de Arial, Helvetica, Georgia, Segoe UI y Times, y suavizado nítido |
| 2026-12-05 | 0.1 | Arranque | Sigue apareciendo el texto "Kubuntu..." al arrancar (falta concretar en qué pantalla) | Hecho (a confirmar): el arranque se regenera después de cambiar el nombre; la prueba automática hace capturas cada 3 s para verlo |
| 2026-12-05 | 0.1 | LibreOffice | Sigue sin la interfaz de pestañas: el ajuste de Ondalia no se aplica | Hecho: se cambiaba un ajuste equivocado; el correcto (Applications/Writer/Active) se ha comprobado con LibreOffice |
| 2026-12-04 | 0.1 (prueba en QEMU) | Sesión en vivo | Aparecen dos iconos "Instalar Ondalia OS" en el escritorio | Hecho: queda uno solo |
| 2026-12-04 | 0.1 (prueba en QEMU) | Sesión en vivo | En el escritorio quedan los iconos de Kubuntu "HOW-TO Guides" y otro enlace web | Hecho: se quitan al entrar en la sesión en vivo |
| 2026-12-04 | 0.1 (prueba en QEMU) | Primer inicio | Se abre el "Centro de bienvenida" de KDE con su mascota Konqi, no uno de Ondalia | Hecho: se quita hasta tener el asistente propio |
| 2026-12-04 | 0.1 (prueba en QEMU) | Dock | El tercer icono (LibreOffice) sale como un documento genérico | Hecho: el dock abre directamente el procesador de textos |
| 2026-12-04 | 0.1 (prueba en QEMU) | Sesión en vivo | La pantalla se oscurece a los 5 minutos sin tocar nada | Hecho: en la sesión en vivo no se oscurece, apaga ni bloquea |
| 2026-11-20 | 0.1 (compilación 44700436087) | Sesión en vivo | Tras la pantalla de arranque queda una pantalla negra con el puntero y no llega al escritorio. Causa: el sustituto de la pantalla de Kubuntu no cerraba el kwin provisional | Hecho: ahora lo cierra, como hacía el original |
| 2026-11-20 | 0.1 | Arranque en vivo | Se queda en la consola `(initramfs)`: al regenerar el initrd se pierde la orden `boot=casper` | Hecho: se añade `boot=casper` al menú de arranque |
| 2026-11-20 | 0.1 | Sistema | Se presenta como "Kubuntu 26.04" | Hecho: os-release, lsb-release e issue dicen "Ondalia OS 0.1" |
| 2026-11-20 | 0.1 | Sesión en vivo | Sale la pantalla "Try or Install Kubuntu" | Hecho: se entra directo al escritorio con el icono "Instalar Ondalia OS" |
| 2026-11-20 | 0.1 | Instalador | Diapositivas, enlaces y nombres de Kubuntu | Hecho: diapositivas propias de Ondalia y enlaces al proyecto |
| 2026-11-20 | 0.1 | Menú de arranque (GRUB) | "gráficos básicos" se ve como "gr?ficos b?sicos": la fuente de GRUB no tiene tildes | Hecho: ahora dice "modo grafico seguro", sin tildes |
| 2026-11-20 | 0.1 | Menú de arranque (GRUB) | La entrada "OEM install (for manufacturers)" sale en inglés | Hecho: "Instalacion OEM (para fabricantes)" |
| 2026-11-20 | 0.1 | Menú de arranque (GRUB) | El texto de ayuda de abajo ("Use the ↑ and ↓ keys…") sale en inglés | Hecho: menú de arranque con tema propio y textos en español con tildes |
| 2026-11-20 | 0.1 | AutoFirma | Se instala la 1.8.3 en lugar de la 1.9 actual: la web oficial enlaza ambas | Hecho: se descargan todas y se instala la versión más alta |

## Próxima versión (0.2)

- [x] Nombres de las apps en menú, dock y buscador con el formato "Función (Programa)": descripción de KDE para todas y nombre propio para las principales (Explorador de archivos, Navegador, Editor de texto...)
- [x] Los iconos (Papirus) siguen sin convencer: cambiados a Colloid en verde azulado (pendiente de valorar)
- [x] Prueba automática: cada ISO se arranca en una máquina virtual y las capturas quedan en la rama [capturas](https://github.com/carlosaragones-commits/ondalia-os/tree/capturas)
- [x] Barra superior y dock algo translúcidos, con desenfoque del fondo (pendiente de valorar)
- [x] Estilo de ventanas Klassy (redondeado)
- [x] LibreOffice con pestañas tipo cinta, iconos Colibre e integración con Plasma
- [x] Menú de arranque con aspecto de Ondalia: fondo azul, logo y tipografía con tildes (tema de GRUB)
- [x] Texto de ayuda del menú de arranque en español
- [x] Elegir siempre la versión más reciente de AutoFirma
- [ ] Revisar todo lo que salga al probar la 0.1 en VirtualBox y en un PC real
- [ ] Iconos del dock con borde blanco (fondo blanco propio de Colloid): decidido cambiar a Fluent en verde azulado (estilo Windows 11, sin fondo blanco, carpetas a juego con Ondalia). Revisar el icono de la tienda, que en Fluent queda soso
- [ ] Cambiar el icono de "Instalar Ondalia OS" (ahora sale el de la tienda de apps con una flecha): usar uno propio con la ola de Ondalia
- [ ] AutoFirma más integrada y rápida:
    - Instalar Java 21 (la versión que espera AutoFirma) y que solo AutoFirma la use, para quitar el aviso de versión
    - Estilo de ventanas del sistema y texto suavizado solo para AutoFirma
    - Ajustes de arranque de Java para que abra más rápido
    - Antes: comprobar qué versión de Java pide AutoFirma 1.9 y cómo la busca

## Más adelante

- [ ] Pantalla propia de bienvenida en la sesión en vivo ("Probar" o "Instalar", elegir idioma), en lugar de entrar directamente al escritorio

- [ ] Asistente de bienvenida: "¿Vienes de Windows o de Mac?", modo claro u oscuro, apps recomendadas, Steam
- [ ] Idea (inspirada en Zorin OS): que el asistente ofrezca varias distribuciones de escritorio con un clic, "como Windows" (barra abajo con menú de inicio), "como Mac" (la actual, con dock) y una propia de Ondalia, sin perder la identidad visual (ola, colores, coral) para no parecerse a elementary OS
- [ ] Navegador en el asistente de bienvenida: preguntar qué navegador usa (Firefox, Chrome o Edge), instalarlo con un clic y ofrecer iniciar sesión para sincronizar favoritos, contraseñas e historial
    - Que el DNIe y los certificados funcionen también en Chrome y Edge, no solo en Firefox
    - Alternativa sin cuenta: importar favoritos desde un archivo HTML exportado en Windows (por ejemplo, desde un USB), con instrucciones para exportarlos antes de instalar
- [ ] Nube integrada como en Windows: Escritorio, Documentos, Imágenes, etc. sincronizados con OneDrive o Google Drive
    - OneDrive: cliente de sincronización real (paquete onedrive) como servicio en segundo plano, y las carpetas del usuario apuntando a las de OneDrive, compatibles con la copia de seguridad de carpetas de Windows
    - Google Drive: sin cliente oficial para Linux; valorar rclone (bisync) o una opción de pago como Insync
    - Configuración desde el asistente de bienvenida: iniciar sesión, elegir carpetas y mover lo que ya haya
    - Avisos: conflictos si se edita el mismo archivo en dos equipos, y cuentas de empresa que pueden bloquear programas de terceros
- [ ] Lanzador de programas de Windows: doble clic en un .exe para abrirlo con Bottles
- [ ] Importador de certificados .p12/.pfx para Firefox y AutoFirma
- [ ] Centro de ayuda sin conexión, con guía de trámites online
- [ ] Estilo de Plasma propio: la muesca ondulada de la barra superior y etiquetas bajo los iconos del dock
- [ ] Volver a una instantánea desde el menú de arranque (grub-btrfs)
- [ ] Empaquetar los ajustes de Ondalia como paquete .deb propio, para que se actualicen con el sistema
- [ ] Elegir licencia del proyecto (sugerencia: GPL-3.0-or-later para el código y CC BY-SA 4.0 para el arte)

## Decisiones pendientes

- [ ] Correo: incluir Thunderbird o dejarlo en la tienda
- [x] Nombres en el menú: decidido, combinación de función y programa, por ejemplo "Explorador de archivos (Dolphin)"
- [ ] Modo oscuro automático según la hora
- [ ] Antes de publicar: dominio, búsqueda en EUIPO para "Ondalia" y compatibilidad como funcionario
