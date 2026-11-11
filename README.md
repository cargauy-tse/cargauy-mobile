# CargaUY Mobile

Aplicación móvil de CargaUY (Flutter) para el chofer: consulta las guías asignadas y registra los eventos del viaje. Funciona sin conexión (offline-first) y sincroniza con el backend en segundo plano.

## Requisitos

- Flutter SDK (Dart `^3.13.4`) y Android SDK, con `flutter`, `adb` y `emulator` en el `PATH`.
- Un emulador creado desde Android Studio (Device Manager).
- El backend (`cargauy-backend`) levantado en el puerto `8080`.

## Configuración

**Google Maps.** El mapa de la ruta de cada guía necesita una API key con *Maps SDK for Android* y *Maps SDK for iOS* habilitados. La clave no se versiona:

- **Android**: agregar `MAPS_API_KEY=<clave>` en `android/local.properties` (o definir la variable de entorno `MAPS_API_KEY`).
- **iOS**: crear `ios/Flutter/Secrets.xcconfig` con `MAPS_API_KEY=<clave>`.

Sin clave, la app funciona pero el mapa se ve en gris.

**Backend.** Por defecto la app apunta a `http://localhost:8080/api`. Para usar otro: `flutter run --dart-define=API_BASE_URL=https://mi-servidor/api`.

## Levantar todo

```sh
./levantar.sh [nombre del AVD]
```

1. Si no hay un dispositivo conectado, inicia el emulador y espera a que termine de arrancar. Usa el AVD indicado, o el de la variable `CARGAUY_AVD`, o el primero de `emulator -list-avds`. Si no arranca en 4 minutos, el script se corta: probar con otro AVD.
2. Redirige el puerto `8080` del dispositivo a la máquina (`adb reverse tcp:8080 tcp:8080`), para que la app llegue al backend y funcione el login con gub.uy.
3. Instala las dependencias (`flutter pub get`), regenera el código (`dart run build_runner build`) y corre la app (`flutter run`), que queda mostrando sus logs.

Al salir de `flutter run` (tecla `q`) el emulador queda abierto. La redirección del puerto se pierde si se reinicia el emulador o se desconecta el dispositivo: volver a correr el script.

## Arquitectura

MVVM con Riverpod (codegen) y drift como fuente de verdad local. Ver [CLAUDE.md](CLAUDE.md) para más detalles sobre la estructura y las convenciones del proyecto.
