# Product Management – Flutter Application

## Project Overview

A modern Flutter application for managing products and categories through a secure ASP.NET Core Web API.

The application provides an organized interface for user authentication, product management, category management, and dashboard summaries.

It follows **Clean Architecture** principles and uses GetX for state management, dependency injection, and navigation. The application also supports Arabic and English localization, along with light and dark themes.

## Technologies Used

- Flutter
- Dart
- GetX – State Management, Dependency Injection, and Navigation
- Dio – HTTP Client and API Communication
- GetStorage – Local Data Storage
- Intl – Internationalization Support
- Clean Architecture
- Material Design
- Git and GitHub

## Features

### 1. Authentication

- User registration.
- User login.
- JWT-based authentication.
- Secure token storage.
- Automatic token attachment to API requests.
- Authentication guard and protected navigation.
- Session management and logout.

### 2. Dashboard

- Dashboard overview.
- Product and category summary information.
- Organized navigation to application features.

### 3. Product Management

Complete product management functionality:

- Display all products.
- View product details.
- Add new products.
- Update existing products.
- Delete products.
- Assign products to categories.
- Filter products by category.
- Form validation and error handling.

### 4. Category Management

Complete category management functionality:

- Display all categories.
- Add new categories.
- Update existing categories.
- Delete categories.
- Organize products by category.

### 5. Localization

The application supports two languages:

- English.
- Arabic.

Localization is implemented using GetX translations, allowing the interface to switch between supported languages.

### 6. Theme Support

- Light theme.
- Dark theme.
- Centralized theme configuration.
- Consistent application colors and text styles.

### 7. User Interface

- Material Design interface.
- Reusable widgets.
- Consistent dialogs and confirmation messages.
- Form validation.
- Loading indicators.
- Error and success notifications.

## Application Architecture

The application follows Clean Architecture principles, separating responsibilities into three main layers:

### Data Layer

Responsible for communication with the API and handling data.

- Data sources.
- Models.
- Repository implementations.

### Domain Layer

Contains the application's core business logic and abstractions.

- Entities.
- Repository contracts.

### Presentation Layer

Responsible for the user interface and application interaction.

- Screens.
- Controllers.
- Bindings.
- Widgets.

## Project Structure

```text
Product Management/
│
├── lib/
│   │
│   ├── core/
│   │   ├── constants/
│   │   ├── errors/
│   │   ├── locale/
│   │   ├── network/
│   │   ├── services/
│   │   ├── theme/
│   │   └── widgets/
│   │       ├── buttons/
│   │       ├── dialogs/
│   │       └── settings/
│   │
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── categories/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── dashboard/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   └── products/
│   │       ├── data/
│   │       ├── domain/
│   │       └── presentation/
│   │
│   ├── routes/
│   │
│   └── main.dart
│
├── android/
├── ios/
├── test/
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

## API Integration

The Flutter application communicates with a separately hosted ASP.NET Core Web API.

**API Base URL:**

```text
https://products-api.runasp.net/api
```

**Swagger Documentation:**

[Open API Documentation](https://products-api.runasp.net/swagger)

The API provides authentication, product management, and category management endpoints.

Dio is used for HTTP requests, while the authentication interceptor handles JWT token attachment to authorized requests.

## Prerequisites

Install the following tools before running the application:

- Flutter SDK.
- Dart SDK (included with Flutter).
- Visual Studio Code or Android Studio.
- Flutter and Dart extensions.
- Android Emulator or a physical Android device.

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/mak8924/Product-Management-App.git
cd Product-Management-App
```

Replace `YOUR_FLUTTER_REPOSITORY_URL` with the actual GitHub repository URL.

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure API Connection

Check the API configuration in:

```text
lib/core/constants/api_constants.dart
```

Make sure the API base URL points to the hosted API:

```text
https://products-api.runasp.net/api
```

### 4. Run the Application

```bash
flutter run
```

## Code Quality

The project uses Flutter's static analysis tools to check code quality and identify potential issues.

Run the analyzer using:

```bash
flutter analyze
```

## Project Status

- Flutter application development: Completed.
- Clean Architecture implementation: Completed.
- Authentication integration: Implemented.
- Product management: Implemented.
- Category management: Implemented.
- Dashboard: Implemented.
- Arabic and English localization: Implemented.
- Light and dark themes: Implemented.
- API integration: Implemented.

## Author

Developed by [mak8924](https://github.com/mak8924)