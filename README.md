# NewUp - News Reader App

A modern Flutter news reader application built with Clean Architecture principles, providing users with the latest news articles from various sources.

## 📱 Screenshots

<p align="center">
  <img src="assets/Screenshot_20251205_201220.png" width="250" alt="Articles List Screen" />
  <img src="assets/Screenshot_20251205_201232.png" width="250" alt="Article Detail Screen" />
</p>

## 🏗️ Architecture

This project follows **Clean Architecture** principles to ensure scalability, testability, and maintainability. The codebase is organized into distinct layers with clear separation of concerns.

### Layer Structure

```
lib/
├── core/                    # Core functionality and utilities
│   ├── exceptions/         # Custom exception classes
│   ├── injections/         # Dependency injection setup
│   └── router/            # Navigation and routing
│
├── domain/                 # Business logic layer (innermost layer)
│   ├── entity/            # Business entities
│   ├── repository/        # Repository interfaces
│   └── usecase/          # Business use cases
│
├── data/                   # Data layer
│   ├── data_source/       # Remote/Local data sources
│   ├── models/            # Data models (DTOs)
│   └── repository/        # Repository implementations
│
└── presentation/           # Presentation layer
    └── article/
        ├── bloc/          # State management (BLoC)
        └── pages/         # UI screens
```

### Clean Architecture Benefits

- **Separation of Concerns**: Each layer has a specific responsibility
- **Testability**: Business logic is isolated from external dependencies
- **Maintainability**: Changes in one layer don't affect others
- **Scalability**: Easy to add new features without breaking existing code
- **Framework Independence**: Core business logic doesn't depend on Flutter

## 🚀 Features

- ✅ Browse latest news articles
- ✅ View detailed article information
- ✅ Beautiful dark mode UI
- ✅ Smooth animations and transitions
- ✅ Error handling with user-friendly messages
- ✅ External browser integration for full articles
- ✅ Responsive design

## 🛠️ Tech Stack

- **Flutter**: UI framework
- **Dart**: Programming language
- **BLoC**: State management
- **GetIt**: Dependency injection
- **GoRouter**: Navigation
- **Freezed**: Code generation for immutable classes
- **HTTP**: Network requests
- **URL Launcher**: External link handling

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  go_router: latest
  freezed_annotation: ^3.1.0
  json_annotation: ^4.9.0
  http: ^1.6.0
  get_it: ^9.2.0
  bloc: ^9.1.0
  flutter_bloc: ^9.1.1
  intl: ^0.20.2
  url_launcher: ^6.2.2
```

## 🏃‍♂️ Getting Started

### Prerequisites

- Flutter SDK (^3.9.0)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/new_up.git
cd new_up
```

2. Install dependencies
```bash
flutter pub get
```

3. Run code generation
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app
```bash
flutter run
```

## 🔧 Configuration

The app uses the News API for fetching articles. The API key is configured in:
```
lib/data/data_source/article_data_source.dart
```

To use your own API key:
1. Get a free API key from [newsapi.org](https://newsapi.org/)
2. Replace the existing key in the data source file

## 📱 Screens

### Articles List Screen
- Displays a grid of news articles
- Shows article thumbnails, titles, and publication dates
- Pull-to-refresh functionality
- Loading and error states

### Article Detail Screen
- Full article details with hero animation
- Article image, title, description, and metadata
- "Read Full Article" button to open in external browser
- Smooth navigation transitions

## 🎨 Design Features

- **Material Design 3**: Modern UI components
- **Dark Theme**: Optimized for low-light environments
- **Responsive Layout**: Adapts to different screen sizes
- **Custom Animations**: Smooth transitions and interactions
- **Error Handling**: User-friendly error messages

## 📂 Project Structure Details

### Domain Layer
- **Entities**: Pure business objects (`Article`)
- **Repository Interfaces**: Contracts for data operations
- **Use Cases**: Business logic implementation

### Data Layer
- **Models**: Data transfer objects with JSON serialization
- **Data Sources**: API communication and data fetching
- **Repository Implementations**: Concrete implementations of domain repositories

### Presentation Layer
- **BLoC**: Business Logic Components for state management
- **Pages**: UI screens and widgets
- **Events**: User interactions and triggers
- **States**: UI states (loading, loaded, error)

## 🧪 Testing

The clean architecture makes the app highly testable:

- **Unit Tests**: Test business logic in isolation
- **Widget Tests**: Test UI components
- **Integration Tests**: Test complete user flows

Run tests:
```bash
flutter test
```

## 🔍 Code Quality

- Follows Flutter best practices
- Clean code principles
- SOLID principles implementation
- Proper error handling
- Comprehensive documentation
