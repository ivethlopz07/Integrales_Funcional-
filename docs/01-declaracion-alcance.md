# 01. Declaración de alcance

## Alcance implementado en el código

| Módulo / servicio | ¿Aplica? | Observación |
|---|---|---|
| Autenticación | Sí | Firebase Authentication por correo y contraseña; incluye creación de cuenta, acceso y cierre de sesión. |
| Base de datos | Sí | Cloud Firestore, colección `users/{uid}/tasks/{taskId}`. |
| Almacenamiento | No | La app no sube archivos. |
| Notificaciones push (FCM) | No | Fuera del alcance acordado para esta versión. |
| API REST externa | No | No se consume una API externa. |
| Otros | No | No se integran Analytics, Crashlytics ni Remote Config. |

## Configuración del entorno

El código usa `firebase_core`, `firebase_auth` y `cloud_firestore`. En la copia local ya se generó `lib/firebase_options.dart` con FlutterFire y se creó Firestore en `nam5`; la propietaria confirmó que publicó las reglas por usuario. El proveedor Email/Password y los flujos reales aún deben confirmarse con una prueba de acceso y escritura.

## Límites de evidencia

La salida de `flutter analyze` y `flutter test` ya está guardada en `docs/evidencias/pruebas-y-analisis/`. Siguen pendientes las pruebas manuales contra Firebase, las capturas de la aplicación y Firebase Console. No se marcan resultados no observados como aprobados.
