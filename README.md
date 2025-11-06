## Rick & Morty Flutter App

Приложение на Flutter для просмотра персонажей вселенной Rick & Morty с возможностями:
- список персонажей, пагинация и поиск;
- сохранение избранного локально (Hive);
- тема светлая/тёмная, настройки;
- роутинг через `go_router`;
- архитектура с использованием `flutter_bloc` и DI через `get_it`;
- поддержка `.env` через `flutter_dotenv`;

### Требования окружения
- Dart: >= 3.8.1 < 4.0.0
- Flutter: >= 3.29.0 (рекомендуется 3.29.x)

### Быстрый старт
1) Установите Flutter SDK и необходимые платформенные инструменты (Android/iOS/Web/Desktop).
2) Клонируйте репозиторий и перейдите в корень проекта.
3) Подготовьте файл окружения:
   - создайте файл `.env` в корне проекта (пример ключей — под ваши нужды; в проекте он подключён как ресурс).
4) Установите зависимости:

```bash
flutter pub get
```

5) (Опционально) Если вы изменяли модели Hive с `@HiveType`, сгенерируйте адаптеры:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

6) Запуск приложения:

```bash

flutter run
```

### Версии зависимостей
Ниже приведены основные зависимости (резолвнутые версии из `pubspec.lock`):

- Flutter SDK: >= 3.29.0
- Dart SDK: >= 3.8.1 < 4.0.0

- cupertino_icons: 1.0.8
- go_router: 16.3.0
- flutter_bloc: 9.1.1
- equatable: 2.0.7
- dio: 5.9.0
- get_it: 8.3.0
- talker_flutter: 5.0.2
- talker_dio_logger: 5.0.2
- talker_bloc_logger: 5.0.2
- provider: 6.1.5
- shared_preferences: 2.5.3
- flutter_dotenv: 6.0.0
- google_nav_bar: 5.0.7
- hive: 2.2.3
- hive_flutter: 1.1.0

Dev‑dependencies:
- build_runner: 2.5.4
- hive_generator: 2.0.1
- flutter_lints: 5.0.0
- flutter_test: SDK

### Структура (сверхууровнево)
- `lib/core`: тема, роутер, кубиты настроек и пр.
- `lib/features`: фичи приложения (main, favorites, settings и др.)
- `lib/injection.dart`: настройка DI (`get_it`)
- `lib/main.dart`: инициализация (Hive, dotenv, DI) и запуск приложения

