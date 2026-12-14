# Presentación escrita de TaskFlow

## 1. Proyecto

- **Nombre:** TaskFlow.
- **Repositorio:** https://github.com/Wagner-Zambrano/taskflow
- **APK:** `app-release.apk`.
- **Problema que resuelve:** TaskFlow permite organizar tareas, consultar sus detalles y controlar cuáles están completadas o pendientes.
- **Usuario objetivo:** Estudiantes y personas que necesitan organizar sus actividades diarias.
- **Historial:** El repositorio contiene el desarrollo del proyecto realizado durante las 16 sesiones del curso.

## 2. Resultado de la aplicación

### Lista de tareas
![Listado de tareas](capturas/lista.jpeg)

Muestra las tareas disponibles y permite buscar y filtrar actividades.

### Detalle de una tarea
![Detalle de una tarea](capturas/detalle.jpeg)

Permite consultar la información, editar y eliminar una tarea, y cambiar su estado.

### Formulario
![Formulario de tarea](capturas/formulario.jpeg)

Permite registrar nuevas tareas y validar los campos obligatorios.

### Manejo de errores
![Manejo de errores](capturas/error.jpeg)

Muestra cómo la aplicación informa sobre problemas de conexión y permite reintentar.

## 3. Cómo funciona

- **Arquitectura:** View → ViewModel → Repository → TaskApiService → API.
- **Tecnología:** Flutter y Dart.
- **Gestión de estado:** Provider.
- **Navegación:** GoRouter.
- **Almacenamiento de preferencias:** SharedPreferences.
- **API utilizada:** https://jsonplaceholder.typicode.com

### Endpoints utilizados

- GET `/todos?userId=1`: consulta las tareas.
- POST `/todos`: simula la creación de una tarea.
- PATCH `/todos/{id}`: simula la actualización de una tarea.
- DELETE `/todos/{id}`: simula la eliminación de una tarea.

### Pruebas realizadas

- `dart format lib test`
- `flutter analyze`
- `flutter test`
- Instalación y ejecución del APK en Android.

Los controles y las pruebas se ejecutaron correctamente.

### Limitación conocida

JSONPlaceholder es una API de prueba. Las operaciones de creación, actualización y eliminación simulan respuestas, pero los cambios no se guardan permanentemente en el servidor.

## 4. Conclusión

TaskFlow permitió aplicar los conocimientos adquiridos durante las 16 sesiones, desarrollando una aplicación móvil con navegación, gestión de tareas, conexión a una API, almacenamiento de preferencias, pruebas y compilación para Android.