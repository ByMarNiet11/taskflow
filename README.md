# TaskFlow

Aplicación Flutter para que un estudiante organice tareas académicas, consulte sus detalles y guarde localmente el nombre que desea mostrar.

## Funciones actuales

- Consulta tareas desde JSONPlaceholder.
- Muestra la lista y el detalle de cada tarea.
- Permite crear tareas mediante un formulario.
- Permite actualizar la lista y muestra estados de carga, vacío y error.
- Ofrece una pantalla de Configuración para guardar un nombre en el dispositivo.
- Recupera el nombre guardado al volver a abrir la aplicación.

## Tareas de ejemplo

- Preparar exposición — prioridad alta — pendiente.
- Revisar apuntes de clase — prioridad alta — pendiente.
- Revisar navegación de TaskFlow — prioridad baja — completada.
- Organizar entregas de la semana — prioridad alta — pendiente.
- Avanzar proyecto académico — prioridad media — pendiente.

## Historias de usuario

1. Como estudiante, quiero ver mis tareas para identificar qué debo hacer.
2. Como estudiante, quiero abrir una tarea para consultar su información.
3. Como estudiante, quiero crear una tarea para registrar un pendiente.
4. Como estudiante, quiero editar o completar una tarea para mantener sus datos actualizados.
5. Como estudiante, quiero guardar mi nombre mostrado para encontrarlo al volver a abrir la aplicación.

## Modelo de datos

`Task` contiene:

- `id`: identificador de la tarea.
- `title`: título.
- `description`: descripción.
- `priority`: prioridad alta, media o baja.
- `isCompleted`: indica si está completada.
- `userId`: identificador del usuario de prueba.

## Pantallas y navegación

- **Lista de tareas:** muestra las tareas, permite actualizarlas y acceder a Configuración.
- **Detalle de tarea:** muestra la información de una tarea.
- **Formulario:** permite ingresar el título, la descripción y la prioridad.
- **Configuración:** permite guardar y recuperar el nombre mostrado.

## API de tareas

TaskFlow consulta JSONPlaceholder:

`https://jsonplaceholder.typicode.com/todos?userId=2`

El parámetro `userId` filtra las tareas del usuario de prueba. La API entrega `userId`, `id`, `title` y `completed`. La aplicación completa `description` y `priority` con valores de ejemplo.

JSONPlaceholder es una API de práctica: los cambios enviados a la API no se guardan de forma permanente. Por eso, algunos cambios de tareas pueden perderse al recargar la aplicación.

## Preferencia local

El nombre mostrado se guarda en el dispositivo con `shared_preferences`, usando la clave `user_name`. Si todavía no se ha guardado un nombre, se muestra **Estudiante**.

Esta preferencia local no es una cuenta ni una sesión autenticada. TaskFlow no guarda contraseñas ni tokens de acceso.

## Calidad y comprobación

La aplicación contempla estados de carga, lista vacía y error de conexión. La navegación utiliza rutas con `GoRouter` y el estado de tareas se administra con `Provider`.