# 03. Plantilla de pruebas

Registra el resultado real y enlaza el archivo de evidencia. Estado inicial: Pendiente; no representa una ejecución.

| ID | Módulo | Datos de entrada / acción | Resultado esperado | Resultado obtenido | Estado | Evidencia |
|---|---|---|---|---|---|---|
| CP-01 | Arranque | Abrir app Android con Firebase configurado | Muestra acceso sin excepción | Pendiente de ejecutar | Pendiente | — |
| CP-02 | Validación | Enviar correo y contraseña vacíos | Presenta errores y no llama Auth | Pendiente de ejecutar | Pendiente | — |
| CP-03 | Validación | `alumno@uni.edu`, contraseña `clave123` | Pasa la validación del formulario | Pendiente de ejecutar | Pendiente | — |
| CP-04 | Auth negativo | Correo no registrado y contraseña válida | Mensaje claro; permanece en acceso | Pendiente de ejecutar | Pendiente | — |
| CP-05 | Auth | Crear cuenta de prueba con correo nuevo y `clave123` | Firebase crea usuario y muestra tareas | Pendiente; requiere Firebase | Pendiente | — |
| CP-06 | Navegación | Cerrar sesión desde tareas | Vuelve al acceso; datos privados no visibles | Pendiente; requiere Firebase | Pendiente | — |
| CP-07 | Firestore crear | Título `Estudiar`, descripción `Repasar Flutter` | Tarea aparece y se guarda en `users/{uid}/tasks` | Pendiente; requiere Firebase | Pendiente | — |
| CP-08 | Firestore leer | Reiniciar app luego de CP-07 | La tarea del usuario sigue visible | Pendiente; requiere Firebase | Pendiente | — |
| CP-09 | Firestore actualizar | Cambiar título a `Estudiar Dart` y marcar completada | UI y documento muestran los nuevos valores | Pendiente; requiere Firebase | Pendiente | — |
| CP-10 | Firestore eliminar | Eliminar `Estudiar Dart` | Desaparece de UI y Firestore | Pendiente; requiere Firebase | Pendiente | — |
| CP-11 | Seguridad | Usuario B intenta consultar ruta de usuario A | Reglas deniegan la lectura | Pendiente; requiere dos cuentas/reglas | Pendiente | — |
| CP-12 | Error | Abrir lista sin conexión / simular error de lectura | Muestra mensaje; la app no se cierra | Pendiente; requiere Firebase | Pendiente | — |

## Resultados de pruebas automatizadas (20/11/2026)

| Comando | Resultado obtenido | Estado | Evidencia |
|---|---|---|---|
| `flutter analyze` | No issues found (0 errores, 0 avisos) | Aprobado | `evidencias/pruebas-y-analisis/flutter-analyze.txt` |
| `flutter test` | 16 pruebas aprobadas; todas las suites finalizaron | Aprobado | `evidencias/pruebas-y-analisis/flutter-test.txt` |
| `flutter build web --release` | Compilación finalizada; se generó `build/web` | Aprobado | `evidencias/pruebas-y-analisis/flutter-web-build.txt` |

## Pruebas automatizadas ejecutadas

- `test/unit/validators_test.dart`: validadores de correo, contraseña y título.
- `test/unit/task_model_test.dart`: conversión del modelo tarea a/desde datos Firestore.
- `test/widget/login_screen_test.dart`: validación del formulario y callback de autenticación.
- `test/widget_test.dart`: estado vacío, crear tarea y rechazo de título vacío con repositorio falso; edición, completar/eliminar y salida.

Los casos CP-01 a CP-12 son manuales y siguen pendientes de ejecución contra la app/Firebase; los resultados automatizados no sustituyen esos casos.

