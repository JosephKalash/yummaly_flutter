# Yummaly Flutter

A modern food delivery application built with Flutter that connects users with restaurant meals. Browse restaurants, discover meals, and manage your culinary journey with an intuitive mobile experience.

## Features

- **Authentication System**: User registration, login, and secure session management
- **Restaurant Discovery**: Browse and search restaurants with filtering capabilities
- **Meal Exploration**: Discover meals by cuisine type, restaurant, and preferences
- **User Profiles**: Manage personal information and preferences
- **Modern UI**: Clean, responsive design with smooth animations
- **Offline Support**: Smart caching for seamless offline experience

## Architecture

This project follows Clean Architecture principles with a feature-first organization:

```
lib/
├── core/                      # Shared utilities and base classes
│   ├── data/                  # Repository helpers
│   ├── logical/               # Business logic abstractions
│   ├── services/              # Network and other services
│   └── UI/                    # Shared UI components
├── features/                  # Feature modules
│   ├── authentication/        # Auth feature
│   ├── meals/                 # Meals feature
│   └── restaurants/           # Restaurants feature
└── injectable/                # Dependency injection setup
```

### Key Patterns

- **Repository Pattern**: Centralized data access with clean separation
- **BLoC/Cubit**: State management with flutter_bloc
- **Dependency Injection**: Using get_it and injectable
- **Error Handling**: Unified error handling with Either type (dartz)
- **Network Layer**: Centralized network service with connectivity checks

## Tech Stack

- **Flutter**: Cross-platform mobile framework
- **flutter_bloc**: State management
- **get_it & injectable**: Dependency injection
- **dartz**: Functional programming (Either, Option)
- **flutter_screenutil**: Responsive UI
- **easy_localization**: Internationalization support

## Getting Started

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- iOS Simulator / Android Emulator

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/yummaly_flutter.git
   cd yummaly_flutter
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run code generation:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. Run the app:
   ```bash
   flutter run
   ```

### Demo Account

Use these credentials to test the app:
- Email: `demo@yummaly.com`
- Password: `demo12345`

## Development

### Code Generation

This project uses code generation for dependency injection and serialization:

```bash
# Watch mode (auto-regenerate on changes)
flutter pub run build_runner watch --delete-conflicting-outputs

# One-time build
flutter pub run build_runner build --delete-conflicting-outputs
```

### Running Tests

```bash
flutter test
```

### Code Analysis

```bash
flutter analyze
```

## Project Structure

### Core Layer
- **repository_helper.dart**: Centralized error handling and network checking for all repositories
- **network_service.dart**: Connectivity monitoring and network state management
- **failures.dart**: Custom error types for domain-specific failures

### Feature Modules

Each feature follows a layered architecture:
- **Domain**: Business logic, entities, and repository interfaces
- **Data**: Repository implementations and data sources (remote/local)
- **Presentation**: UI components, pages, and state management (Cubits)

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Flutter team for the amazing framework
- Community packages that made this project possible
