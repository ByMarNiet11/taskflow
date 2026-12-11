# Presentación escrita de TaskFlow

## Universidad Laica Eloy Alfaro de Manabí

**Carrera:** Tecnologías de la Información

**Asignatura:** Aplicaciones Móviles

**Estudiante:** Marcelo Nieto

**Proyecto:** TaskFlow

**Sesión:** 16 - APK y presentación final

## 1. Presentación del proyecto

TaskFlow es una aplicación móvil desarrollada mediante Flutter,
orientada a la gestión y organización de tareas académicas de
estudiantes universitarios.

El proyecto fue desarrollado progresivamente durante las 16 sesiones
del curso, incorporando funcionalidades, buenas prácticas de
programación, arquitectura de software, consumo de servicios REST,
gestión de estado, pruebas automatizadas y compilación para Android.

### Información del proyecto

| Elemento | Información |
| --- | --- |
| Nombre | TaskFlow |
| Autor | Marcelo Nieto |
| Framework | Flutter |
| Lenguaje | Dart |
| Plataforma de entrega | Android |
| Versión de entrega | v1.0.0 |
| Arquitectura | MVVM |
| API | JSONPlaceholder |
| Estado del desarrollo | Completado |

### Enlaces de entrega

- Repositorio:
  https://github.com/ByMarNiet11/taskflow

- APK:
  https://github.com/ByMarNiet11/taskflow/releases/tag/v1.0.0

- Historial de commits:
  https://github.com/ByMarNiet11/taskflow/commits/main/

## 2. Problema y usuario objetivo

### Problema

Los estudiantes universitarios realizan diferentes actividades
académicas durante cada período de clases, incluyendo tareas,
proyectos, exposiciones y entregas.

Cuando estas actividades se encuentran dispersas en diferentes
medios, resulta difícil identificar cuáles están pendientes,
organizar sus prioridades y realizar un seguimiento adecuado.

### Usuario objetivo

La aplicación está dirigida a estudiantes universitarios que
necesitan organizar sus actividades académicas mediante una
herramienta móvil sencilla.

### Objetivo

Desarrollar una aplicación móvil que permita consultar, registrar,
modificar, eliminar, buscar y organizar tareas académicas, aplicando
los conocimientos adquiridos durante el curso de Flutter.

## 3. Resultado de la aplicación

### 3.1. Listado de tareas

![Listado de tareas](capturas/lista.png)

La pantalla principal permite visualizar las tareas obtenidas
desde la API REST.

Cada tarea presenta su título, prioridad y estado de cumplimiento.

También dispone de controles de búsqueda, filtro de tareas
pendientes y opciones para actualizar el listado.

### 3.2. Detalle de una tarea

![Detalle de una tarea](capturas/detalle.png)

Esta pantalla permite consultar la información de la tarea
seleccionada, incluyendo su título, descripción, prioridad y
estado.

Desde esta pantalla se puede acceder a las operaciones disponibles
para gestionar la tarea.

### 3.3. Formulario de creación

![Formulario de creación](capturas/formulario.png)

El formulario permite registrar una nueva tarea mediante los
campos de título, descripción y prioridad.

La aplicación realiza las validaciones correspondientes antes
de procesar la solicitud de creación.

Una vez completada la operación, la tarea se incorpora al listado
de la aplicación.

### 3.4. Manejo de errores

![Manejo de errores](capturas/error.png)

La aplicación dispone de mecanismos para gestionar problemas
durante la comunicación con la API.

Cuando se produce un error de carga, se muestra un mensaje
informativo y un botón para reintentar la operación.

Esto permite mejorar la experiencia del usuario y evitar que
la aplicación presente errores sin explicación.

## 4. Funcionalidades implementadas

- Consulta y visualización de tareas.
- Visualización del detalle.
- Creación de nuevas tareas.
- Edición de tareas existentes.
- Eliminación de tareas.
- Cambio de estado de cumplimiento.
- Actualización manual del listado.
- Búsqueda por título.
- Filtrado de tareas pendientes.
- Limpieza de filtros.
- Manejo de estados vacíos.
- Manejo de errores de comunicación.
- Configuración del usuario.
- Persistencia local de preferencias.
- Mejoras básicas de accesibilidad.

## 5. Arquitectura y funcionamiento

TaskFlow utiliza una arquitectura basada en MVVM
(Model-View-ViewModel), que permite separar las responsabilidades
de la interfaz, la lógica de presentación y el acceso a datos.

### 5.1. Diagrama de arquitectura

```mermaid
flowchart TD
    A[Usuario] --> B[Pantallas Flutter]
    B --> C[TasksViewModel]
    C --> D[TaskRepository]
    D --> E[RemoteTaskRepository]
    D --> F[LocalTaskRepository]
    E --> G[TaskApiService]
    G --> H[API REST JSONPlaceholder]
    C --> I[Modelo Task]
    C -. ChangeNotifier .-> B
    A --> J[SettingsScreen]
    J --> K[UserPreferences]
    K --> L[SharedPreferences]
```

### 5.2. Capa de presentación

Contiene las pantallas, widgets y ViewModels responsables de
gestionar las interacciones del usuario y mostrar la información.

Provider permite acceder al ViewModel, mientras que ChangeNotifier
notifica los cambios necesarios para actualizar la interfaz.

### 5.3. Capa de dominio

Contiene el modelo Task, encargado de representar los datos de
las tareas utilizadas dentro de la aplicación.

### 5.4. Capa de datos

Contiene los repositorios y servicios responsables de obtener
y gestionar la información de las tareas.

La comunicación con la API REST se realiza mediante Dio.

### 5.5. Flujo de funcionamiento

1. El usuario interactúa con una pantalla.
2. La pantalla solicita una operación al ViewModel.
3. El ViewModel utiliza el repositorio correspondiente.
4. El repositorio utiliza el servicio de acceso a la API,
   cuando corresponde.
5. La API devuelve una respuesta.
6. El ViewModel actualiza el estado de la aplicación.
7. ChangeNotifier notifica los cambios.
8. La interfaz presenta la información actualizada.

## 6. Consumo de API REST

TaskFlow utiliza JSONPlaceholder como servicio REST de práctica.

**URL base:**

https://jsonplaceholder.typicode.com

**Endpoint principal:**

https://jsonplaceholder.typicode.com/todos?userId=2

La comunicación HTTP se realiza mediante Dio.

### Operaciones

| Método HTTP | Operación |
| --- | --- |
| GET | Consultar tareas. |
| POST | Crear tareas. |
| PATCH | Actualizar tareas. |
| DELETE | Eliminar tareas. |

La API proporciona los identificadores, títulos y estados de
cumplimiento de las tareas.

La aplicación complementa la información con los campos de
descripción y prioridad.

Debido a que JSONPlaceholder es un servicio de práctica, las
operaciones de escritura son simuladas y no se almacenan
permanentemente en el servidor.

## 7. Persistencia de preferencias

La aplicación utiliza SharedPreferences para almacenar
localmente las preferencias del usuario.

Mediante la pantalla de configuración, el usuario puede
registrar su nombre y recuperarlo después de reiniciar
la aplicación.

Esta persistencia funciona independientemente de la API
utilizada para consultar las tareas.

## 8. Búsqueda, filtros y accesibilidad

Se incorporó una búsqueda por título que permite localizar
tareas independientemente del uso de mayúsculas o minúsculas.

También se implementó un filtro para visualizar únicamente
las tareas pendientes.

Ambos mecanismos pueden utilizarse simultáneamente.

La aplicación dispone de un botón para limpiar los filtros
y recuperar el listado completo.

Como parte de las mejoras de accesibilidad, se incorporaron
etiquetas semánticas, descripciones de botones y mensajes
informativos para facilitar la interacción con la interfaz.

## 9. Pruebas y validación

Durante el desarrollo del proyecto se realizaron pruebas
automatizadas y verificaciones funcionales.

### 9.1. Análisis estático

```bash
flutter analyze
```

Resultado: análisis completado correctamente, sin problemas
reportados.

### 9.2. Pruebas automatizadas

```bash
flutter test
```

Resultado: pruebas automatizadas superadas.

### 9.3. Pruebas funcionales

| Prueba | Resultado |
| --- | --- |
| Inicio de la aplicación | Satisfactorio |
| Conexión con la API REST | Satisfactorio |
| Visualización de tareas | Satisfactorio |
| Consulta del detalle | Satisfactorio |
| Creación de tareas | Satisfactorio |
| Edición de tareas | Satisfactorio |
| Eliminación de tareas | Satisfactorio |
| Cambio de estado | Satisfactorio |
| Búsqueda por título | Satisfactorio |
| Filtro de pendientes | Satisfactorio |
| Limpieza de filtros | Satisfactorio |
| Persistencia de preferencias | Satisfactorio |
| Manejo de errores | Satisfactorio |
| Ejecución en Microsoft Edge | Satisfactorio |
| Ejecución en Android | Satisfactorio |
| Generación del APK release | Satisfactorio |
| Instalación del APK | Satisfactorio |
| Funcionamiento del APK instalado | Satisfactorio |

## 10. Generación del APK

Para preparar la entrega final, se realizó la compilación
de TaskFlow en modo release.

### Comando de compilación

```bash
flutter build apk --release
```

### Archivo generado

```text
build/app/outputs/flutter-apk/app-release.apk
```

### Información del instalador

| Elemento | Información |
| --- | --- |
| Nombre de distribución | TaskFlow-v1.0.0.apk |
| Formato | APK |
| Plataforma | Android |
| Modo de compilación | Release |
| Medio de distribución | GitHub Releases |

El APK generado permite instalar TaskFlow en dispositivos
Android compatibles sin necesidad de ejecutar el proyecto
desde Visual Studio Code.

## 11. Instalación y comprobación en Android

El APK fue instalado y comprobado mediante un emulador Android.

Durante el proceso de instalación se presentaron problemas con
ADB y el mecanismo de instalación mediante streaming.

Para solucionar el inconveniente, se realizó un arranque en frío
del emulador y se utilizó la instalación directa mediante ADB,
desactivando el mecanismo de streaming.

```bash
adb -s emulator-5554 install --no-streaming -r build/app/outputs/flutter-apk/app-release.apk
```

Posteriormente, se inició la aplicación mediante:

```bash
adb -s emulator-5554 shell am start -n com.example.taskflow/.MainActivity
```

La instalación fue completada correctamente y se verificó el
funcionamiento de la aplicación en modo release.

## 12. Problemas encontrados y soluciones

### 12.1. Compilación de Kotlin

Durante la preparación de la aplicación para Android se presentó
un problema relacionado con la compilación incremental de Kotlin
y la dependencia shared_preferences_android.

El proyecto estaba ubicado en la unidad G:, mientras que las
dependencias se encontraban en la unidad C:.

Para resolver este problema se incorporó la siguiente propiedad
en el archivo android/gradle.properties:

```properties
kotlin.incremental=false
```

### 12.2. Enlaces simbólicos de Flutter

También se presentó un problema al generar los enlaces simbólicos
de las dependencias desde una unidad administrada por Google Drive.

Como solución, se trasladó una copia actualizada del proyecto
a una ubicación local en la unidad C:, conservando el código
fuente, las capturas y el historial de Git.

Posteriormente, se ejecutaron los siguientes comandos:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
```

La aplicación pudo compilarse correctamente desde la nueva
ubicación.

### 12.3. Instalación del APK

Durante la instalación del APK, ADB presentó problemas al intentar
desinstalar la versión anterior y realizar una instalación
mediante streaming.

El problema se solucionó reiniciando ADB, realizando un arranque
en frío del emulador y utilizando la opción --no-streaming.

## 13. Limitaciones conocidas

- JSONPlaceholder es una API destinada a prácticas de desarrollo.
- Las operaciones de escritura no se almacenan permanentemente
  en el servidor.
- La consulta de tareas requiere conexión a Internet.
- No se dispone de un sistema de autenticación real.
- No existe una base de datos local permanente para las tareas.
- La descripción y prioridad utilizan valores complementarios.
- La aplicación fue desarrollada con fines académicos.
- No se ha realizado una publicación comercial en Google Play.

## 14. Posibles mejoras futuras

- Implementar una API REST propia.
- Incorporar una base de datos permanente.
- Implementar autenticación y autorización de usuarios.
- Agregar notificaciones y recordatorios.
- Incorporar fechas límite para las tareas.
- Permitir la sincronización entre dispositivos.
- Implementar almacenamiento local para trabajar sin conexión.
- Mejorar la personalización de la interfaz.
- Incorporar filtros adicionales por prioridad y fecha.
- Preparar la aplicación para su distribución comercial.

## 15. Control de versiones

El proyecto fue desarrollado utilizando Git y GitHub.

Durante las 16 sesiones del curso se realizaron cambios
progresivos en el código fuente, permitiendo mantener un historial
del desarrollo y de las funcionalidades incorporadas.

El historial completo se encuentra disponible en:

https://github.com/ByMarNiet11/taskflow/commits/main/

## 16. Entregables

| Entregable | Ubicación |
| --- | --- |
| Código fuente | Repositorio de GitHub |
| Documentación técnica | README.md |
| Presentación escrita | docs/entrega-final.md |
| Capturas de pantalla | docs/capturas/ |
| Pruebas automatizadas | test/ |
| Instalador Android | GitHub Releases v1.0.0 |

## 17. Conclusión

El desarrollo de TaskFlow permitió aplicar de forma práctica los
conocimientos adquiridos durante las 16 sesiones del curso de
Flutter.

A través del proyecto se implementaron interfaces móviles,
navegación, arquitectura MVVM, gestión de estado, comunicación
con servicios REST, persistencia de preferencias, búsqueda,
filtros, manejo de errores y pruebas automatizadas.

Además, se realizó la compilación e instalación del APK en modo
release, comprobando el funcionamiento de la aplicación en un
entorno Android.

Como resultado, se obtuvo una aplicación funcional orientada
a la organización de actividades académicas, con una estructura
de código organizada y documentación que facilita su comprensión
y mantenimiento.

TaskFlow representa la culminación del curso y constituye una
base para el desarrollo de futuras aplicaciones móviles.

**Avance académico del proyecto: 16 de 16 sesiones (100 %).**

**Estado del desarrollo: completado.**