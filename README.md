# CargaUY Mobile

Aplicación móvil de CargaUY, desarrollada en Flutter. Permite consultar las guías de viaje asignadas y registrar eventos del viaje, funcionando sin conexión (offline-first) y sincronizando con el backend en segundo plano.

## Requisitos

- Flutter SDK (Dart `^3.13.4`)
- Backend de CargaUY corriendo localmente en el puerto `8080` (o la URL que se indique en `API_BASE_URL`)

## Puesta en marcha

```bash
flutter pub get
dart run build_runner build
flutter run
```

Por defecto la app apunta a `http://localhost:8080/api`. Para usar otro backend:

```bash
flutter run --dart-define=API_BASE_URL=https://mi-servidor/api
```

### Android

Para que funcione la autenticación con gub.uy al correr en Android (emulador o dispositivo físico), hay que redirigir el puerto `8080` del dispositivo hacia la máquina de desarrollo:

```bash
adb reverse tcp:8080 tcp:8080
```

Este comando debe ejecutarse cada vez que se conecta el dispositivo o se reinicia el emulador.

### Google Maps

El mapa de la ruta de cada guía usa el SDK de Google Maps, que necesita una API key con *Maps SDK for Android* y *Maps SDK for iOS* habilitados. La clave no se versiona:

- **Android**: agregar `MAPS_API_KEY=<clave>` en `android/local.properties` (o definir la variable de entorno `MAPS_API_KEY`).
- **iOS**: crear `ios/Flutter/Secrets.xcconfig` con `MAPS_API_KEY=<clave>`.

Sin clave, la app funciona pero el mapa se ve en gris.

## Arquitectura

MVVM con Riverpod (codegen) y drift como fuente de verdad local. Ver [CLAUDE.md](CLAUDE.md) para más detalles sobre la estructura y las convenciones del proyecto.
