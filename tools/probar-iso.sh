#!/usr/bin/env bash
# Arranca la ISO en una máquina virtual (QEMU con UEFI) sin pantalla y hace
# capturas periódicas para comprobar hasta dónde llega el arranque.
#
# Uso: sudo tools/probar-iso.sh ondalia.iso carpeta-de-capturas [segundos]
set -Eeuo pipefail

ISO=$(realpath "$1")
OUT=$(realpath -m "$2")
DURACION=${3:-420}     # tiempo total de observación
INTERVALO=15

mkdir -p "$OUT"
TMP=$(mktemp -d)
trap 'kill "$(cat "$TMP/qemu.pid" 2>/dev/null)" 2>/dev/null || true; rm -rf "$TMP"' EXIT

CODE=""; VARS=""
for f in /usr/share/OVMF/OVMF_CODE_4M.fd /usr/share/OVMF/OVMF_CODE.fd; do [[ -f $f ]] && { CODE=$f; break; }; done
for f in /usr/share/OVMF/OVMF_VARS_4M.fd /usr/share/OVMF/OVMF_VARS.fd; do [[ -f $f ]] && { VARS=$f; break; }; done
[[ -n $CODE && -n $VARS ]] || { echo "No se encuentra el firmware UEFI (paquete ovmf)"; exit 1; }
cp "$VARS" "$TMP/vars.fd"
qemu-img create -q -f qcow2 "$TMP/disco.qcow2" 40G

ACCEL=(-machine q35)
# shellcheck disable=SC2054  # las comas son parte de la opción de QEMU
if [[ -w /dev/kvm ]]; then ACCEL=(-machine q35,accel=kvm -cpu host); fi

echo "Arrancando la ISO en QEMU (${ACCEL[*]})"
qemu-system-x86_64 "${ACCEL[@]}" -m 6144 -smp 4 \
    -drive if=pflash,format=raw,readonly=on,file="$CODE" \
    -drive if=pflash,format=raw,file="$TMP/vars.fd" \
    -drive file="$ISO",media=cdrom,readonly=on \
    -drive file="$TMP/disco.qcow2",if=virtio \
    -device virtio-vga -display none \
    -netdev user,id=red -device virtio-net-pci,netdev=red \
    -monitor unix:"$TMP/monitor.sock",server,nowait \
    -serial file:"$OUT/consola-serie.log" \
    -pidfile "$TMP/qemu.pid" -daemonize

monitor() { echo "$1" | socat - UNIX-CONNECT:"$TMP/monitor.sock" >/dev/null; }

# Pulsa Intro en el menú de arranque para no esperar a la cuenta atrás.
sleep 12
monitor "screendump $TMP/menu.ppm"
convert "$TMP/menu.ppm" "$OUT/00-menu-arranque.png"
monitor "sendkey ret"

# Capturas cada 3 s durante el arranque (para ver textos que pasan rápido)
# y luego cada INTERVALO segundos.
n=1
t=0
while ((t < DURACION)); do
    if ((t < 75)); then paso=3; else paso=$INTERVALO; fi
    sleep "$paso"
    t=$((t + paso))
    printf -v name '%03d-%03ds' "$n" "$t"
    monitor "screendump $TMP/shot.ppm" || break
    convert "$TMP/shot.ppm" "$OUT/$name.png"
    n=$((n + 1))
done

# Hoja resumen con todas las capturas.
montage "$OUT"/[0-9]*.png -tile 8x -geometry 320x180+4+4 -background '#0F1B2A' "$OUT/resumen.png"

# Comprobación sencilla: la última captura debe tener contenido (un escritorio
# tiene miles de colores; una pantalla negra o una consola, muy pocos).
ULTIMA=$(find "$OUT" -maxdepth 1 -name '[0-9]*.png' | sort | tail -n1)
COLORES=$(convert "$ULTIMA" -format '%k' info:)
echo "Última captura: $(basename "$ULTIMA") con $COLORES colores distintos"
if ((COLORES < 400)); then
    echo "::error::La sesión en vivo no parece llegar al escritorio (última captura casi vacía)"
    exit 1
fi
echo "La sesión en vivo llega a mostrar contenido gráfico"
