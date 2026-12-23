# Product Management System

A full-stack product management system consisting of a Flutter mobile application and a Django REST Framework backend API.

The system provides user authentication, product management, category management, and dashboard summaries through a RESTful API.

The Flutter application follows **Clean Architecture** principles and uses GetX for state management, dependency injection, and navigation. The backend is built with Django REST Framework and uses JWT authentication to protect application resources.

The application supports Arabic and English localization, as well as light and dark themes.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Technologies Used](#technologies-used)
- [Features](#features)
- [System Architecture](#system-architecture)
- [Project Structure](#project-structure)
- [Live Deployment](#live-deployment)
- [API Integration](#api-integration)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting-started)
- [Code Quality](#code-quality)
- [Project Status](#project-status)
- [Author](#author)

---

## Project Overview

Product Management System is designed to simplify the management of products and their categories through a mobile application.

It consists of two main components:

- **Frontend:** A Flutter mobile application that provides the user interface and communicates with the backend API.
- **Backend:** A Django REST Framework API responsible for authentication, business logic, and database operations.

The application uses JWT authentication to authorize protected API requests and PostgreSQL to store production data.

---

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
- WhiteNoise – Static Files Management

### Database

- PostgreSQL – Production Database
- SQLite – Local Development Database
- Neon – Managed PostgreSQL Hosting

### Deployment

- Vercel – Backend API Hosting
- Neon – Cloud Database Hosting

### Development Tools

- Git and GitHub
- Visual Studio Code
- Android Studio

---

## Features

### 1. Authentication

- User registration.
- User login using email and password.
- JWT-based authentication.
- Local token storage.
- Automatic JWT attachment to API requests.
- Protected API endpoints.
- Authentication guards for protected navigation.
- Session management and logout.

### 2. Dashboard

- Dashboard overview.
- Product and category summary information.
- Navigation to the main application features.

### 3. Product Management

- Display all products.
- View individual product details.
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
- Prevent duplicate category names.
- Prevent deleting categories that are associated with products.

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

---

## System Architecture

The project consists of two main components.

### Flutter Application

The frontend follows Clean Architecture principles, separating responsibilities into three layers.

**Data Layer**

Responsible for retrieving and managing data.

- Remote data sources.
- Models.
- Repository implementations.

**Domain Layer**

Responsible for application business abstractions.

- Entities.
- Repository contracts.

**Presentation Layer**

Responsible for displaying the user interface and handling user interactions.

- Screens.
- Controllers.
- Bindings.
- Widgets.

GetX is used for state management, dependency injection, and navigation.

### Django REST Framework API

The backend is organized into three Django applications:

- **accounts:** User registration, login, and authentication.
- **categories:** Category management.
- **products:** Product management.

Django REST Framework provides the API endpoints and handles HTTP requests. Simple JWT is used to authenticate users and protect category and product operations.

---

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

---

## Live Deployment

The Django REST Framework backend is deployed on **Vercel**, with a **PostgreSQL** database hosted on Neon.

### Production API

**API Base URL:**

https://product-management-pqm26300g-mak-8924.vercel.app/api

**Backend Hosting:** Vercel

**Database Hosting:** Neon PostgreSQL

The Flutter application is configured to communicate with the deployed HTTPS API.

> Note: Database connection strings and environment secrets are configured on the hosting platform and are not included in this repository.

---

## API Integration

The Flutter application communicates with the Django REST Framework API using Dio.

### Authentication

- JWT authentication is implemented using Simple JWT.
- Users authenticate through the registration and login endpoints.
- The API returns authentication tokens after successful login.
- The Flutter application stores the tokens locally.
- An authentication interceptor automatically attaches the access token to protected API requests.
- Protected endpoints require a valid access token.

### Main API Endpoints

The API follows REST conventions. The HTTP method determines the operation performed on an endpoint.

#### Authentication Endpoints

| HTTP Method | Endpoint | Purpose |
|---|---|---|
| POST | `/api/Auth/register` | Register a new user |
| POST | `/api/Auth/login` | Authenticate an existing user |

#### Category Endpoints

| HTTP Method | Endpoint | Purpose |
|---|---|---|
| GET | `/api/Categories/` | Retrieve all categories |
| POST | `/api/Categories/` | Create a new category |
| GET | `/api/Categories/{id}` | Retrieve a specific category |
| PUT | `/api/Categories/{id}` | Update a category |
| PATCH | `/api/Categories/{id}` | Partially update a category |
| DELETE | `/api/Categories/{id}` | Delete a category |

#### Product Endpoints

| HTTP Method | Endpoint | Purpose |
|---|---|---|
| GET | `/api/Products/` | Retrieve all products |
| POST | `/api/Products/` | Create a new product |
| GET | `/api/Products/{id}` | Retrieve a specific product |
| PUT | `/api/Products/{id}` | Update a product |
| PATCH | `/api/Products/{id}` | Partially update a product |
| DELETE | `/api/Products/{id}` | Delete a product |

### CRUD Implementation

The backend uses Django REST Framework generic class-based views to implement CRUD operations.

**ListCreateAPIView**

Used for collection endpoints:

- `GET` retrieves all records.
- `POST` creates a new record.

**RetrieveUpdateDestroyAPIView**

Used for individual record endpoints:

- `GET` retrieves one record.
- `PUT` updates an existing record.
- `PATCH` partially updates an existing record.
- `DELETE` removes a record.

This means that different CRUD operations can share the same URL while using different HTTP methods.

### Additional Business Rules

**Categories:**

- Duplicate category names are rejected with HTTP `409 Conflict`.
- A category cannot be deleted while it has associated products. The API returns HTTP `400 Bad Request`.

**Products:**

- Product queries use `select_related("category")` to retrieve the associated category efficiently.

Category and product endpoints require authentication.

---

## Prerequisites

Before running the project, make sure the following tools are installed:

- Flutter SDK.
- Dart SDK (included with Flutter).
- Python 3.12 or a compatible version.
- Visual Studio Code or Android Studio.
- Git.
- Android Emulator or a physical Android device.

---

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/mak8924/ProductManagement-Django.git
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

Install the required dependencies:

```bash
pip install -r requirements.txt
```

Configure the environment variables required by the Django settings and your local database connection. Keep sensitive values out of source control.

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

For local development, configure the API base URL:

```dart
static const String baseUrl =
    'http://127.0.0.1:8000/api';
```

For a physical Android device connected through USB, configure ADB reverse:

```bash
adb reverse tcp:8000 tcp:8000
```

For the deployed backend, use the production HTTPS API base URL:

```dart
static const String baseUrl =
    'https://product-management-pqm26300g-mak-8924.vercel.app/api';
```

### 4. Install Flutter Dependencies

From the project root:

```bash
flutter pub get
```

### 5. Run the Flutter Application

```bash
flutter run
```

---

## Code Quality

### Flutter Static Analysis

Run Flutter static analysis to check for potential issues:

```bash
flutter analyze
```

### Django Configuration Check

Run the Django system check:

```bash
python manage.py check
```

---

## Project Status

- Flutter application: Completed.
- Clean Architecture implementation: Completed.
- Django REST Framework backend: Implemented.
- JWT authentication integration: Implemented.
- Product management CRUD: Implemented and tested.
- Category management CRUD: Implemented and tested.
- Dashboard: Implemented.
- Arabic and English localization: Implemented.
- Light and dark themes: Implemented.
- Flutter and Django API integration: Tested.
- PostgreSQL database deployment: Completed.
- Backend API deployment on Vercel: Completed.
- Production API integration: Successfully tested.

---

## Author

Developed by [mak8924](https://github.com/mak8924)