# TaskFlow

Aplicación móvil desarrollada con Flutter para la gestión y organización
de tareas académicas de estudiantes universitarios.

## Alcance de TaskFlow

**Problema:** las actividades académicas pueden quedar dispersas y es
difícil saber cuáles siguen pendientes.

**Usuario objetivo:** estudiante universitario que organiza sus tareas
y entregas de la semana.

## Funcionalidades implementadas

- Visualización de tareas.
- Consulta del detalle de una tarea.
- Creación, edición y eliminación de tareas.
- Cambio de estado entre pendiente y completada.
- Navegación mediante GoRouter.
- Gestión de estado mediante Provider y ChangeNotifier.
- Consumo de API REST mediante Dio.
- Manejo de errores y estados de carga.
- Actualización manual de tareas.
- Configuración y persistencia de preferencias del usuario.
- Almacenamiento del nombre del usuario mediante SharedPreferences.
- Búsqueda de tareas por título.
- Filtro de tareas pendientes.
- Limpieza de búsqueda y filtros.
- Mensaje cuando no existen resultados.
- Mejoras básicas de accesibilidad.

## Tareas de ejemplo

- Preparar exposición — prioridad alta — pendiente.
- Revisar apuntes de clase — prioridad alta — pendiente.
- Revisar navegación de TaskFlow — prioridad baja — completada.
- Organizar entregas de la semana — prioridad alta — pendiente.
- Avanzar proyecto académico — prioridad media — pendiente.

## Historias de usuario y criterios de aceptación

1. Como estudiante, quiero ver mis tareas para identificar qué debo hacer.  
   **Criterio:** la lista muestra el título, la prioridad y el estado
   de cada tarea.

2. Como estudiante, quiero abrir una tarea para consultar su información.  
   **Criterio:** al tocar una tarjeta aparece el detalle de esa tarea.

3. Como estudiante, quiero crear una tarea para registrar un pendiente.  
   **Criterio:** al guardar una tarea válida, aparece en la lista.

4. Como estudiante, quiero editar una tarea para corregir sus datos.  
   **Criterio:** los cambios guardados aparecen en la lista y en el detalle.

5. Como estudiante, quiero eliminar una tarea para organizar mi lista.  
   **Criterio:** después de confirmar la eliminación, la tarea desaparece.

6. Como estudiante, quiero guardar mis preferencias personales.  
   **Criterio:** el nombre del usuario se conserva al reiniciar la aplicación.

7. Como estudiante, quiero buscar tareas por título.  
   **Criterio:** la lista muestra únicamente las tareas que coinciden
   con el texto ingresado, independientemente de las mayúsculas.

8. Como estudiante, quiero filtrar las tareas pendientes.  
   **Criterio:** al activar el filtro, se ocultan las tareas completadas.

9. Como estudiante, quiero limpiar los filtros aplicados.  
   **Criterio:** la búsqueda se vacía y se recupera la lista completa.

10. Como estudiante, quiero saber cuándo una búsqueda no tiene resultados.  
    **Criterio:** la aplicación muestra un mensaje informativo.

## Modelo de datos

La entidad `Task` contiene:

| Campo | Tipo | Descripción |
| --- | --- | --- |
| id | int | Identificador único de la tarea |
| title | String | Título de la tarea |
| description | String | Descripción de la tarea |
| priority | String | Prioridad alta, media o baja |
| isCompleted | bool | Estado de cumplimiento |
| userId | int | Identificador del usuario |

## Pantallas implementadas

- **Lista:** visualización de tareas, búsqueda y filtros.
- **Detalle:** información completa de una tarea.
- **Formulario:** creación y edición de tareas.
- **Configuración:** preferencias personales del usuario.

## Tecnologías utilizadas

- Flutter.
- Dart.
- Material Design.
- GoRouter.
- Provider.
- ChangeNotifier.
- Dio.
- SharedPreferences.
- JSONPlaceholder.
- Flutter Test.

## Arquitectura del proyecto

TaskFlow utiliza una organización por funcionalidades, separando
las responsabilidades de presentación, dominio y acceso a datos.

```text
lib/
├── app/
├── core/
├── features/
│   └── tasks/
│       ├── data/
│       ├── domain/
│       └── presentation/
│           ├── task_detail_screen.dart
│           ├── task_form_screen.dart
│           ├── task_list_screen.dart
│           ├── task_search_controls.dart
│           └── tasks_view_model.dart
└── main.dart
```

### Capas

- **Presentación:** pantallas, widgets y ViewModels.
- **Dominio:** modelo de datos de las tareas.
- **Datos:** repositorios y servicios de comunicación con la API.

## API de tareas

La aplicación utiliza JSONPlaceholder como API REST de práctica.

Endpoint:

https://jsonplaceholder.typicode.com/todos?userId=2

El parámetro `userId` permite consultar las tareas del usuario 2.
La API proporciona los campos `userId`, `id`, `title` y `completed`.

TaskFlow complementa los campos `description` y `priority` con valores
de ejemplo, debido a que estos no son proporcionados por la API.

### Operaciones REST

| Método | Endpoint | Operación |
| --- | --- | --- |
| GET | /todos | Listar tareas |
| GET | /todos/:id | Consultar una tarea |
| POST | /todos | Crear una tarea |
| PATCH | /todos/:id | Actualizar una tarea |
| DELETE | /todos/:id | Eliminar una tarea |

JSONPlaceholder simula las operaciones de escritura, pero no almacena
permanentemente los cambios en el servidor.

## Sesión 13: Configuración y persistencia

Se incorporó SharedPreferences para almacenar preferencias personales
del usuario.

Funcionalidades:

- Pantalla de configuración.
- Personalización del nombre del usuario.
- Persistencia local de preferencias.
- Recuperación de preferencias al reiniciar la aplicación.

## Sesión 14: Búsqueda, filtros y accesibilidad

Se implementaron mecanismos para facilitar la organización y
localización de tareas dentro de la aplicación.

### Búsqueda

- Búsqueda por título en tiempo real.
- Comparación independiente de mayúsculas y minúsculas.
- Actualización automática de los resultados.

### Filtros

- Filtro de tareas pendientes mediante un interruptor.
- Combinación de búsqueda y filtro de estado.
- Botón para limpiar todos los filtros.
- Mensaje informativo cuando no existen coincidencias.

### Accesibilidad

- Etiquetas descriptivas en los botones.
- Etiquetas semánticas para los estados de las tareas.
- Etiqueta semántica en el indicador de carga.
- Mensajes comprensibles para el usuario.
- Identificación del estado de las tareas mediante iconos.

### Archivos principales modificados

- `tasks_view_model.dart`: lógica de búsqueda y filtrado.
- `task_search_controls.dart`: controles de búsqueda y filtros.
- `task_list_screen.dart`: integración de los controles, resultados
  filtrados y mejoras de accesibilidad.

## Instalación y ejecución

Instalar las dependencias:

```bash
flutter pub get
```

Ejecutar en Microsoft Edge:

```bash
flutter run -d edge
```

Ejecutar en un dispositivo o emulador Android:

```bash
flutter run
```

## Pruebas y calidad del código

Formatear el código:

```bash
dart format lib
```

Realizar análisis estático:

```bash
flutter analyze
```

Ejecutar las pruebas automatizadas:

```bash
flutter test
```

### Validaciones de la sesión 14

- Búsqueda por título.
- Búsqueda con mayúsculas y minúsculas.
- Filtrado de tareas pendientes.
- Combinación de búsqueda y filtros.
- Búsqueda sin resultados.
- Limpieza de filtros.
- Funcionamiento de las operaciones anteriores.

## Estado del proyecto

**Sesión actual:** 14 — Búsqueda, filtros y accesibilidad.

**Estado:** completada.

TaskFlow cuenta con funcionalidades de gestión de tareas, comunicación
con una API REST, persistencia de preferencias, búsqueda, filtros
y mejoras básicas de accesibilidad.

## Autor

Marcelo Nieto

Universidad Laica Eloy Alfaro de Manabí (ULEAM)

Carrera de Tecnologías de la Información

Asignatura: Aplicaciones Móviles.