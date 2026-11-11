#!/usr/bin/env bash
# Levanta el emulador de Android (si no hay ya un dispositivo conectado),
# redirige el puerto 8080 del dispositivo al backend de la maquina y corre la
# app. Uso: ./levantar.sh [nombre del AVD]. Sin argumento usa CARGAUY_AVD o,
# si no esta definida, el primero de emulator -list-avds. El emulador queda
# abierto al salir de flutter run
set -euo pipefail
cd "$(dirname "$0")"

# Segundos que se espera a que el emulador termine de arrancar
LIMITE_ARRANQUE=240

dispositivo() {
    adb devices | awk 'NR > 1 && $2 == "device" { print $1; exit }'
}

emulador=""
if [ -z "$(dispositivo)" ]; then
    avd="${1:-${CARGAUY_AVD:-$(emulator -list-avds | head -n 1)}}"
    if [ -z "$avd" ]; then
        echo "No hay ningun emulador creado (crear uno desde Android Studio)" >&2
        exit 1
    fi
    echo "Iniciando el emulador $avd"
    nohup emulator -avd "$avd" > /dev/null 2>&1 &
    emulador=$!
fi

inicio=$SECONDS
esperar() {
    if [ -n "$emulador" ] && ! kill -0 "$emulador" 2> /dev/null; then
        echo "El emulador se cerro antes de terminar de arrancar" >&2
        exit 1
    fi
    if [ $((SECONDS - inicio)) -ge "$LIMITE_ARRANQUE" ]; then
        echo "El dispositivo no termino de arrancar en $LIMITE_ARRANQUE s." >&2
        echo "Cerrarlo y probar con otro AVD (./levantar.sh <AVD>, ver" \
            "emulator -list-avds) o con Cold Boot desde Android Studio" >&2
        exit 1
    fi
    sleep 1
}

echo "Esperando a que el dispositivo termine de arrancar"
until [ -n "$(dispositivo)" ]; do esperar; done
export ANDROID_SERIAL="$(dispositivo)"
until [ "$(adb shell getprop sys.boot_completed 2> /dev/null | tr -d '\r')" = 1 ]; do
    esperar
done

adb reverse tcp:8080 tcp:8080

flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d "$ANDROID_SERIAL"
