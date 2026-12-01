# News App

A Flutter news application built with **Clean Architecture**, **Cubit (`flutter_bloc`)** for news state management, **`get_it` + `injectable`** for dependency injection, and **`Provider`** for theming and localization.

## Features

- **Browse by Category**: Explore 7 news categories (`General`, `Business`, `Sports`, `Technology`, `Entertainment`, `Health`, `Science`).
- **Filter by News Source**: Switch between sources per category with a scrollable tab bar.
- **Debounced Global Search**: Search articles across NewsAPI with 400ms debouncing.
- **Article Preview & Full Reading**: Preview article details in a bottom sheet and open the full article in an external browser.
- **Light & Dark Theming**: Persisted locally with `SharedPreferences` via `ConfigProvider` (`Provider`).
- **Localization (EN / AR)**: English and Arabic support via Flutter `gen-l10n` + localized `timeago` timestamps, persisted via `SharedPreferences`.

## Architecture

The project follows **Clean Architecture** with clear separation between **Data**, **Domain**, and **Presentation** layers:

- **State Management**:
  - `flutter_bloc` (`SourcesCubit`, `ArticlesCubit`, `SearchCubit`) + `equatable` for news data & search flows.
  - `provider` (`ConfigProvider`) for app-wide theming and localization.
- **Dependency Injection**: `get_it` + `injectable` (code-generated via `build_runner`).
- **Error Handling**: Data layer throws typed `Exception`s (`ServerException`, `NetworkException`); Repository catches and maps them into typed `Failure`s (`ServerFailure`, `NetworkFailure`, `UnexpectedFailure`) returned inside a Dart 3 sealed `Result<T>`.

### Project Structure

```text
lib/
├── config/theme/                         # Light & Dark ThemeData
├── core/
│   ├── di/                               # get_it + injectable setup & RegisterModule
│   ├── error/                            # Exceptions & Failures
│   ├── network/                          # API constants & NewsAPI config
│   ├── result/                           # Sealed Result<T> (Success / FailureResult)
│   ├── assets_manager.dart
│   ├── colors_manager.dart
│   └── routes_manager.dart
├── features/
│   └── main_layout/
│       └── presentation/
│           ├── pages/
│           │   ├── main_screen.dart
│           │   ├── categories/
│           │   │   ├── domain/           # CategoryEntity
│           │   │   └── presentation/     # HomeScreen, CategoryItem, localization ext
│           │   └── news/
│           │       ├── data/             # RemoteDataSource, Models, NewsRepositoryImpl
│           │       ├── domain/           # Entities, NewsRepository, UseCases
│           │       └── presentation/     # SourcesCubit, ArticlesCubit, SearchCubit, UI
│           └── widgets/
│               └── custom_drawer.dart
├── l10n/                                 # ARB & generated localization files
├── prefs_manager/                        # SharedPreferences wrapper
├── providers/                            # ConfigProvider (Theme & Locale)
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK (Dart `^3.13.3`)
- A [NewsAPI](https://newsapi.org/) API key

### Setup & Run

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate dependency injection & localization files** (whenever DI annotations or `.arb` files change):
   ```bash
   dart run build_runner build
   flutter gen-l10n
   ```

3. **Run the app** (optionally pass your own NewsAPI key):
   ```bash
   flutter run --dart-define=NEWS_API_KEY=your_api_key_here
   ```
