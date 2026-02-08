# Rick and Morty Multi-verse Explorer

A premium Rick and Morty character explorer built with Flutter.

## Features
- **Character List**: Paginated list with infinite scroll and character traits (Status, Species, Origin).
- **Favorites System**: Star specimens to save them. Includes sorting (Name, Status) and persistence.
- **Offline Caching**: Advanced incremental caching for both the character database and favorites.
- **Futuristic UI**: Glassmorphic "Cyber-Portal" design with Dark/Light mode support.
- **Theme Persistence**: Remembers your theme preference across app restarts.
- **Android 15+ Ready**: Full safe-area support for modern mobile gestures.
- **Dynamic Performance**: Powered by GetX for reactive, high-performance state management.


## Tech Stack
- **Framework**: Flutter (3.6.0)
- **State Management**: [GetX](https://pub.dev/packages/get)
- **Networking**: [Dio](https://pub.dev/packages/dio)
- **Local Storage**: [SharedPreferences](https://pub.dev/packages/shared_preferences)
- **UI Components**: CachedNetworkImage, Google Fonts, Shimmer, Animations.

## Project Structure
```
lib/
├── core/         # Theme and configuration
├── data/         # Models, API services, and repositories
├── domain/       # Use cases
└── presentation/ # Controllers, pages, and widgets
```

## Setup and Run
1. Ensure you have Flutter installed (`flutter --version` >= 3.6.0).
2. Clone the repository.
3. Run `flutter pub get` to install dependencies.
4. Run the app using `flutter run`.

## Dependencies
- get: ^4.7.2
- dio: ^5.7.0
- shared_preferences: ^2.5.2
- cached_network_image: ^3.4.1
- google_fonts: ^6.2.1
- shimmer: ^3.0.0
- animations: ^2.0.11
