# 02. Mapa de flujos críticos

1. El usuario puede crear una cuenta con correo válido y contraseña de al menos seis caracteres.
2. El usuario puede iniciar sesión y volver a la pantalla de tareas después de reiniciar la aplicación.
3. El usuario puede crear una tarea y verla en la lista después de que Firestore confirme el guardado.
4. El usuario puede editar, completar y eliminar una tarea; los cambios se reflejan en Firestore.
5. El usuario puede cerrar sesión y volver a la pantalla de acceso.

Los flujos requieren completar `flutterfire configure`, habilitar Email/Password, crear Firestore y publicar sus reglas. Ejecutar cada flujo manual y guardar evidencia en `docs/evidencias/`.
