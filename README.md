# Product Management System

## Project Overview

A full-stack product management system consisting of a Flutter mobile application and a Django REST Framework backend API.

The system provides a complete solution for user authentication, product management, category management, and dashboard summaries.

The Flutter application follows **Clean Architecture** principles and uses GetX for state management, dependency injection, and navigation. The backend is built with Django REST Framework and uses JWT authentication to secure API endpoints.

The application also supports Arabic and English localization, along with light and dark themes.

## Technologies Used

### Frontend
- Flutter
- Dart
- GetX – State Management, Dependency Injection, and Navigation
- Dio – HTTP Client and API Communication
- GetStorage – Local Data Storage
- Intl – Internationalization Support
- Clean Architecture
- Material Design

### Backend
- Python
- Django
- Django REST Framework
- Simple JWT – JWT Authentication
- SQLite – Local Development Database
- PostgreSQL – Production Database (Planned)
- Gunicorn – WSGI Application Server
- WhiteNoise – Static Files Management

### Development Tools
- Git and GitHub
- Visual Studio Code
- Android Studio

## Features

### 1. Authentication
- User registration.
- User login using email and password.
- JWT-based authentication.
- Secure token storage.
- Automatic token attachment to API requests.
- Protected API endpoints.
- Authentication guard and protected navigation.
- Session management and logout.

### 2. Dashboard
- Dashboard overview.
- Product and category summary information.
- Organized navigation to application features.

### 3. Product Management
- Display all products.
- View product details.
- Add new products.
- Update existing products.
- Delete products.
- Assign products to categories.
- Filter products by category.
- Form validation and error handling.

### 4. Category Management
- Display all categories.
- Add new categories.
- Update existing categories.
- Delete categories.
- Organize products by category.

### 5. Localization
The application supports:
- English.
- Arabic.

Localization is implemented using GetX translations, allowing users to switch between supported languages.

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

## System Architecture

The project consists of two main parts:

### Flutter Application

The frontend follows Clean Architecture principles, separating responsibilities into three layers.

**Data Layer**
- Data sources.
- Models.
- Repository implementations.

**Domain Layer**
- Entities.
- Repository contracts.

**Presentation Layer**
- Screens.
- Controllers.
- Bindings.
- Widgets.

### Django REST Framework API

The backend is organized into three Django applications:

- **accounts:** User registration, login, and authentication.
- **categories:** Category management.
- **products:** Product management.

The API uses Django REST Framework and Simple JWT to handle authenticated requests and protect application resources.

## Project Structure

```text
ProductManagement-Django/
│
├── backend/
│   ├── config/
│   ├── accounts/
│   ├── categories/
│   ├── products/
│   ├── manage.py
│   ├── requirements.txt
│   └── .gitignore
│
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   ├── errors/
│   │   ├── locale/
│   │   ├── network/
│   │   ├── services/
│   │   ├── theme/
│   │   └── widgets/
│   │
│   ├── features/
│   │   ├── auth/
│   │   ├── categories/
│   │   ├── dashboard/
│   │   └── products/
│   │
│   ├── routes/
│   └── main.dart
│
├── android/
├── ios/
├── test/
├── pubspec.yaml
├── analysis_options.yaml
├── .gitignore
└── README.md
```

## API Integration

The Flutter application communicates with the Django REST Framework API using Dio.

**Authentication**
- JWT authentication using Simple JWT.
- Bearer tokens are automatically attached to protected requests.

**Main API Endpoints**

| Feature | Endpoint |
|---|---|
| Register | `/api/Auth/register` |
| Login | `/api/Auth/login` |
| Categories | `/api/Categories/` |
| Category Details | `/api/Categories/{id}` |
| Products | `/api/Products/` |
| Product Details | `/api/Products/{id}` |

Category and product endpoints require authentication.

## Prerequisites

- Flutter SDK.
- Dart SDK (included with Flutter).
- Python 3.12 or compatible version.
- Visual Studio Code or Android Studio.
- Git.
- Android Emulator or a physical Android device.

## Getting Started

### 1. Clone the Repository

```bash
git https://github.com/mak8924/ProductManagement-Django.git
cd ProductManagement-Django
```

### 2. Set Up the Django Backend

Navigate to the backend directory:

```bash
cd backend
```

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Apply database migrations:

```bash
python manage.py migrate
```

Start the Django development server:

```bash
python manage.py runserver
```

The local API will be available at:

```text
http://127.0.0.1:8000/api
```

### 3. Configure Flutter API Connection

Open:

```text
lib/core/constants/api_constants.dart
```

For local development, configure:

```dart
static const String baseUrl = 'http://127.0.0.1:8000/api';
```

For a physical Android device connected through USB, configure ADB reverse:

```bash
adb reverse tcp:8000 tcp:8000
```

For production, replace the local address with the deployed HTTPS API URL.

### 4. Install Flutter Dependencies

From the project root:

```bash
flutter pub get
```

### 5. Run the Flutter Application

```bash
flutter run
```

## Code Quality

Run Flutter static analysis:

```bash
flutter analyze
```

Check Django configuration:

```bash
python manage.py check
```

## Project Status

- Flutter application development: Completed.
- Clean Architecture implementation: Completed.
- Django REST Framework backend: Implemented.
- JWT authentication integration: Implemented.
- Product management CRUD: Implemented and tested.
- Category management CRUD: Implemented and tested.
- Dashboard: Implemented.
- Arabic and English localization: Implemented.
- Light and dark themes: Implemented.
- Flutter and Django local API integration: Successfully tested.
- Production deployment: Pending.

## Author

Developed by [mak8924](https://github.com/mak8924)