# Task Manager — Flutter Fase 01

App móvil de gestión de tareas construida con Flutter como práctica de arquitectura limpia, Riverpod y persistencia local con Hive.

---

## Arquitectura

```
lib/
├── main.dart
├── di.dart                               # Inyección de dependencias (lazy singletons)
├── domain/
│   ├── enums/priority.dart               # enum Priority con labels en español
│   └── models/task.dart                  # Task model (HiveObject)
├── data/
│   ├── abstractions/
│   │   ├── task_repository.dart          # Contrato de negocio
│   │   └── task_storage_service.dart     # Contrato de almacenamiento
│   ├── repositories/
│   │   └── hive_task_repository.dart     # Implementación del repositorio
│   └── services/
│       ├── hive_service.dart             # Inicialización de Hive
│       └── hive_task_storage_service.dart
├── providers/
│   └── task_provider.dart                # TaskNotifier + taskProvider
└── ui/
    ├── screens/
    │   ├── task_list_screen.dart
    │   ├── task_detail_screen.dart
    │   └── task_form_screen.dart         # Pantalla de edición
    └── widgets/
        ├── task_list_item.dart           # Item de lista (sin dependencia del dominio)
        ├── task_form_dialog.dart         # Dialog de creación con callbacks
        └── empty_task_list.dart          # Estado vacío
```

### Principios aplicados

- Los widgets de UI no dependen del modelo de dominio — reciben solo primitivos y callbacks
- El repositorio no conoce Hive — delega al `TaskStorageService`
- La navegación pasa solo primitivos entre pantallas, nunca objetos mutables
- `di.dart` centraliza el wiring de dependencias (equivalente a `registerLazySingleton` de GetIt)

---

## Cómo correr el proyecto

**1. Instalar dependencias**

```bash
flutter pub get
```

**2. Generar adapters de Hive**

> Los archivos `.g.dart` están en `.gitignore` y deben generarse localmente.

```bash
dart run build_runner build
```

**3. Correr la app**

```bash
flutter run
```

---

## Modelo de tarea

| Campo | Tipo | Requerido |
|---|---|---|
| `id` | `String` (UUID) | Sí — auto generado |
| `title` | `String` | Sí — mín. 3, máx. 100 chars |
| `description` | `String` | No — máx. 300 chars |
| `priority` | `Priority` | Sí — Alta / Media / Baja |
| `dueDate` | `DateTime?` | No |
| `isCompleted` | `bool` | Sí — `false` por defecto |
| `createdAt` | `DateTime` | Sí — auto generado |
