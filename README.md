# TareasUni

Aplicación Flutter para organizar tareas universitarias. Usa Firebase Authentication con correo y contraseña y Cloud Firestore para guardar tareas por usuario.

## Requisitos

- Flutter y Dart instalados.
- Un proyecto de Firebase.
- Android Studio con emulador Android o un dispositivo Android; también se puede configurar Web.
- Firebase CLI y FlutterFire CLI.

## Configuración de Firebase

1. En Firebase Console, crea un proyecto y activa **Authentication → Proveedores de acceso → Correo electrónico/contraseña**.
2. Crea la base **Cloud Firestore** en modo producción.
3. Desde la carpeta `TareasUni`, instala y ejecuta FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Selecciona el proyecto Firebase y las plataformas que vas a ejecutar. El comando genera `lib/firebase_options.dart`; ese archivo es propio de tu proyecto Firebase.

4. Publica las reglas de acceso incluidas en `docs/firestore.rules` desde Firebase Console → Firestore → Reglas.
5. Obtén un usuario de prueba desde el formulario **Crear cuenta** de la app.

## Ejecutar

Abre una terminal en la carpeta `TareasUni` y ejecuta:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

No ejecutes `flutter create .` si abriste el ZIP completo: ya contiene las plataformas Flutter.

En Windows, si Flutter informa `Building with plugins requires symlink support`, habilita **Modo de desarrollador** en Configuración de Windows y vuelve a ejecutar `flutter run`. Como alternativa, si configuraste una app Web en Firebase, puedes usar `flutter run -d chrome`.

## Funciones

- Crear cuenta, iniciar y cerrar sesión con Firebase Authentication.
- Crear, leer, editar, completar y eliminar tareas en Cloud Firestore.
- Cada usuario accede a sus tareas en `users/{uid}/tasks/{taskId}`.
- Validación de correo, contraseña y título de tarea.
- Pruebas unitarias y de widgets con repositorio falso.

## Alcance de esta práctica

Authentication y Firestore aplican. FCM, Storage y API REST externa quedan fuera del alcance. Las pruebas manuales que requieren proyecto Firebase/dispositivo deben registrarse después de ejecutarlas; no se deben reportar como aprobadas sin evidencia.
