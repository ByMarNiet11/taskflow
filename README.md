# TaskFlow

Aplicación móvil desarrollada con Flutter para la gestión y organización
de tareas académicas de estudiantes universitarios.

## 1. Alcance del proyecto

**Problema:** las actividades académicas pueden quedar dispersas y es
difícil saber cuáles siguen pendientes.

**Usuario objetivo:** estudiante universitario que organiza sus tareas
y entregas de la semana.

**Objetivo:** proporcionar una aplicación que permita registrar,
consultar, modificar, eliminar, buscar y organizar tareas académicas.

## 2. Funcionalidades implementadas

- Visualización de tareas.
- Consulta del detalle de una tarea.
- Creación, edición y eliminación de tareas.
- Cambio de estado entre pendiente y completada.
- Navegación mediante GoRouter.
- Gestión de estado mediante Provider y ChangeNotifier.
- Consumo de API REST mediante Dio.
- Manejo de errores y estados de carga.
- Actualización manual de tareas.
- Pantalla de configuración.
- Persistencia del nombre del usuario mediante SharedPreferences.
- Búsqueda de tareas por título.
- Filtro de tareas pendientes.
- Limpieza de búsqueda y filtros.
- Mensaje cuando no existen resultados.
- Mejoras básicas de accesibilidad.

## 3. Historias de usuario y criterios de aceptación

| Historia de usuario | Criterio de aceptación |
| --- | --- |
| Visualizar mis tareas | Se muestra el título, prioridad y estado. |
| Consultar una tarea | Se abre el detalle de la tarea seleccionada. |
| Crear una tarea | La tarea válida aparece en el listado. |
| Editar una tarea | Los cambios se reflejan en la aplicación. |
| Eliminar una tarea | La tarea desaparece después de confirmar. |
| Guardar preferencias | El nombre se conserva al reiniciar. |
| Buscar tareas | Se muestran las coincidencias por título. |
| Filtrar pendientes | Se ocultan las tareas completadas. |
| Limpiar filtros | Se recupera el listado completo. |
| Consultar búsquedas sin resultados | Se muestra un mensaje informativo. |

## 4. Modelo de datos

La entidad `Task` contiene los siguientes atributos:

| Campo | Tipo | Descripción |
| --- | --- | --- |
| id | int | Identificador único de la tarea. |
| title | String | Título de la tarea. |
| description | String | Descripción de la tarea. |
| priority | String | Prioridad alta, media o baja. |
| isCompleted | bool | Estado de cumplimiento. |
| userId | int | Identificador del usuario. |

## 5. Tecnologías utilizadas

| Tecnología | Propósito |
| --- | --- |
| Flutter | Desarrollo de la aplicación. |
| Dart | Lenguaje de programación. |
| Material Design | Diseño de la interfaz. |
| GoRouter | Navegación entre pantallas. |
| Provider | Gestión de estado. |
| ChangeNotifier | Notificación de cambios. |
| Dio | Comunicación HTTP con la API. |
| SharedPreferences | Persistencia de preferencias. |
| JSONPlaceholder | API REST de práctica. |
| Flutter Test | Pruebas automatizadas. |
| Git y GitHub | Control de versiones. |

## 6. Requisitos de instalación

- Flutter SDK instalado y configurado.
- Dart SDK incluido en Flutter.
- Git.
- Visual Studio Code o Android Studio.
- Microsoft Edge para ejecución web.
- Android SDK y emulador para ejecución móvil.
- Conexión a Internet para consultar la API.

Verificar el entorno de desarrollo:

```bash
flutter doctor
```

## 7. Instalación y ejecución

### Clonar el repositorio

```bash
git clone https://github.com/ByMarNiet11/taskflow.git
cd taskflow
```

### Instalar las dependencias

```bash
flutter pub get
```

### Consultar los dispositivos disponibles

```bash
flutter devices
```

### Ejecutar en Microsoft Edge

```bash
flutter run -d edge
```

Si la plataforma web no está disponible en el proyecto clonado,
generar sus archivos mediante:

```bash
flutter create --platforms=web .
```

### Ejecutar en Android

Iniciar un emulador desde Android Studio o conectar un dispositivo
Android con la depuración USB habilitada.

```bash
flutter run
```

## 8. Arquitectura del proyecto

TaskFlow utiliza una arquitectura basada en MVVM
(Model-View-ViewModel), organizada por funcionalidades y con separación
de responsabilidades entre presentación, dominio y datos.

### Estructura de carpetas

```text
lib/
├── app/
│   └── taskflow_app.dart
├── core/
│   ├── app_theme.dart
│   ├── settings_screen.dart
│   ├── task_failure.dart
│   └── user_preferences.dart
├── features/
│   └── tasks/
│       ├── data/
│       │   ├── local_task_repository.dart
│       │   ├── remote_task_repository.dart
│       │   ├── task_api_service.dart
│       │   └── task_repository.dart
│       ├── domain/
│       │   └── task.dart
│       └── presentation/
│           ├── task_detail_screen.dart
│           ├── task_form_screen.dart
│           ├── task_list_screen.dart
│           ├── task_search_controls.dart
│           └── tasks_view_model.dart
└── main.dart
```

### Diagrama de arquitectura

```mermaid
flowchart TD
    A[Usuario] --> B[Views - Pantallas Flutter]
    B --> C[TasksViewModel]
    C --> D[TaskRepository]
    D --> E[RemoteTaskRepository]
    D --> F[LocalTaskRepository]
    E --> G[TaskApiService - Dio]
    G --> H[API JSONPlaceholder]
    C --> I[Modelo Task]
    C -. Notificación de cambios .-> B
    A --> J[SettingsScreen]
    J --> K[UserPreferences]
    K --> L[SharedPreferences]
```

### Responsabilidades de las capas

**Presentación:** contiene las pantallas, widgets y ViewModels
responsables de mostrar información y gestionar las interacciones
del usuario.

**Dominio:** contiene el modelo Task y la representación de los datos
de las tareas.

**Datos:** contiene los repositorios y servicios responsables de obtener
y gestionar la información.

**Core:** contiene componentes compartidos, preferencias, temas y
manejo de errores.

## 9. Navegación

La aplicación utiliza GoRouter para administrar sus rutas.

| Ruta | Pantalla |
| --- | --- |
| `/` | Listado de tareas. |
| `/new` | Formulario de creación. |
| `/task/:id` | Detalle de una tarea. |
| `/settings` | Configuración del usuario. |

## 10. API REST

TaskFlow utiliza JSONPlaceholder como API REST de práctica.

**URL base:**

https://jsonplaceholder.typicode.com

**Endpoint de consulta:**

https://jsonplaceholder.typicode.com/todos?userId=2

El parámetro `userId` permite consultar las tareas del usuario 2.

### Operaciones REST

| Método | Endpoint | Operación |
| --- | --- | --- |
| GET | /todos | Listar tareas. |
| GET | /todos/:id | Consultar una tarea. |
| POST | /todos | Crear una tarea. |
| PATCH | /todos/:id | Actualizar una tarea. |
| DELETE | /todos/:id | Eliminar una tarea. |

La API proporciona los campos `userId`, `id`, `title` y `completed`.
TaskFlow complementa la descripción y prioridad con valores de ejemplo.

JSONPlaceholder simula las operaciones de escritura, pero no almacena
permanentemente las modificaciones realizadas.

## 11. Persistencia de preferencias

La aplicación utiliza SharedPreferences para almacenar información
básica del usuario.

- Registro del nombre del usuario.
- Recuperación del nombre al reiniciar la aplicación.
- Almacenamiento local de preferencias.
- Pantalla de configuración.

Las preferencias se almacenan independientemente de las tareas
consultadas mediante la API.

## 12. Búsqueda, filtros y accesibilidad

Se implementaron las siguientes funcionalidades durante la sesión 14:

- Búsqueda por título en tiempo real.
- Comparación independiente de mayúsculas y minúsculas.
- Filtro de tareas pendientes.
- Combinación de búsqueda y filtro.
- Botón para limpiar filtros.
- Mensaje cuando no existen coincidencias.
- Etiquetas semánticas en los estados de las tareas.
- Textos descriptivos en botones.
- Etiqueta semántica en el indicador de carga.

## 13. Manejo de errores

La aplicación contempla los siguientes escenarios:

- Problemas de conexión con la API.
- Errores durante la carga de información.
- Errores inesperados.
- Listado vacío.
- Búsqueda sin resultados.
- Identificador de tarea inexistente.
- Errores durante las operaciones de escritura.

Cuando ocurre un error de carga, se muestra un mensaje informativo
y una opción para reintentar la operación.

## 14. Capturas de pantalla

### Listado de tareas

![Listado de tareas](docs/capturas/lista.png)

### Detalle de una tarea

![Detalle de una tarea](docs/capturas/detalle.png)

### Formulario de creación

![Formulario de creación](docs/capturas/formulario.png)

### Manejo de errores

![Manejo de errores](docs/capturas/error.png)

## 15. Pruebas y calidad del código

### Formatear el código

```bash
dart format lib test
```

### Ejecutar análisis estático

```bash
flutter analyze
```

### Ejecutar pruebas automatizadas

```bash
flutter test
```

### Verificaciones realizadas

| Verificación | Resultado |
| --- | --- |
| Análisis estático | Correcto |
| Pruebas automatizadas | Correcto |
| Ejecución en Microsoft Edge | Correcto |
| Carga de tareas desde la API | Correcto |
| Consulta del detalle | Correcto |
| Creación de tareas | Correcto |
| Edición de tareas | Correcto |
| Eliminación de tareas | Correcto |
| Cambio de estado | Correcto |
| Búsqueda por título | Correcto |
| Filtro de pendientes | Correcto |
| Limpieza de filtros | Correcto |
| Persistencia de preferencias | Correcto |
| Manejo de errores | Correcto |

## 16. Limitaciones conocidas

- JSONPlaceholder es una API de prueba.
- Las modificaciones de tareas no se almacenan permanentemente
  en el servidor.
- Las tareas consultadas desde la API requieren conexión a Internet.
- No se dispone de autenticación real de usuarios.
- No existe una base de datos local permanente para las tareas.
- Los campos descripción y prioridad se complementan con valores
  de ejemplo.

## 17. Sesión 15: Refactorización, documentación y preparación de entrega

Durante esta sesión se realizaron las siguientes actividades:

- Revisión general de la estructura del proyecto.
- Formateo del código fuente.
- Ejecución del análisis estático.
- Ejecución de pruebas automatizadas.
- Validación de las funcionalidades implementadas.
- Corrección de la ruta `/new` en GoRouter para permitir el acceso
  al formulario de creación de tareas.
- Actualización de la documentación técnica.
- Elaboración del diagrama de arquitectura.
- Documentación de los requisitos de instalación.
- Incorporación de capturas de pantalla.
- Identificación de las limitaciones conocidas.
- Preparación del repositorio para la entrega final.

## 18. Estado del proyecto

| Sesión | Estado |
| --- | --- |
| Sesiones 1 a 12 | Completadas |
| Sesión 13: Preferencias y persistencia | Completada |
| Sesión 14: Búsqueda, filtros y accesibilidad | Completada |
| Sesión 15: Refactorización y documentación | Completada |
| Sesión 16: APK y presentación final | Pendiente |

**Avance del curso:** 15 de 16 sesiones (93,75 %).

## 19. Repositorio

https://github.com/ByMarNiet11/taskflow

## 20. Autor

**Marcelo Nieto**

Universidad Laica Eloy Alfaro de Manabí (ULEAM).

Carrera: Tecnologías de la Información.

Asignatura: Aplicaciones Móviles.