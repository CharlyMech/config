# new-flutter

Scaffold a new Flutter project with clean architecture.

## Usage
`/new-flutter <project-name>`

## Steps

1. `flutter create <project-name> --org com.charlymech --platforms ios,android`
2. Set up clean architecture:
   ```
   lib/
   ├── core/
   │   ├── constants/
   │   ├── errors/
   │   ├── network/
   │   └── utils/
   ├── features/
   │   └── <feature>/
   │       ├── data/
   │       │   ├── datasources/
   │       │   ├── models/
   │       │   └── repositories/
   │       ├── domain/
   │       │   ├── entities/
   │       │   ├── repositories/
   │       │   └── usecases/
   │       └── presentation/
   │           ├── bloc/
   │           ├── pages/
   │           └── widgets/
   └── main.dart
   ```
3. Add common dependencies to `pubspec.yaml`:
   - `flutter_bloc` / `bloc`
   - `go_router`
   - `dio`
   - `get_it` + `injectable`
   - `freezed` + `json_serializable`
   - `equatable`
4. Run `flutter pub get && flutter run`
