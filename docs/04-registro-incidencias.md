# 04. Registro de incidencias

Se registran hallazgos del código original y sus regresiones observadas el 20/11/2026. Las incidencias de integración Firebase siguen pendientes de prueba manual.

| ID | Severidad | Prioridad | Origen | Causa raíz | Corrección aplicada | Regresión |
|---|---|---|---|---|---|---|
| INC-001 | Alta | P1 | `lib/screens/task_dialog.dart` estaba vacío aunque `TasksScreen` lo importaba y construía | Faltaba la implementación del formulario de tarea | Se implementó formulario, validación de título y retorno de campos al guardar | Aprobada: test de widget crea y muestra una tarea; suite completa con 16 aprobadas |
| INC-002 | Media | P2 | `test/widget_test.dart` | El test plantilla comprobaba un contador y `MyApp`, componentes que no existen en TareasUni | Se reemplazó por pruebas de flujo de tareas con fake de `TaskRepository` | Aprobada: `flutter test`, 16 aprobadas |
| INC-003 | Alta | P1 | Acceso/sesión y lista en memoria | El acceso era demostrativo, salir abría una pantalla falsa y cerrar la app borraba las tareas | Se integraron Firebase Authentication, Firestore y cierre de sesión real; reglas por usuario documentadas | Pendiente: probar crear cuenta, acceso y cerrar sesión contra Firebase (CP-05/06) |
| INC-004 | Alta | P1 | Guardado de tareas | La lista local no persistía cambios ni separaba datos por cuenta | Repositorio Firestore por UID para crear, leer, actualizar y borrar | Pendiente: probar CRUD y persistencia real en Firestore (CP-07/10) |

