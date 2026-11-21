# 05. Reflexión final

La integración separó la interfaz de tareas del servicio que guarda la información en Firestore.
El formulario vacío impedía crear tareas; al implementarlo, una prueba de widget pudo proteger ese flujo.
La prueba de fecha también mostró que Firestore conserva instantes y Dart puede representarlos en otra zona horaria.
Comparar la fecha en UTC corrigió el fallo sin cambiar el dato almacenado.
Después de los cambios, `flutter analyze` no encontró problemas y las 16 pruebas automatizadas pasaron, incluyendo edición, completar/eliminar tareas y validaciones negativas.
Queda por ejecutar y documentar el flujo completo con Authentication y Firestore reales, incluidos reinicio, reglas y capturas.

