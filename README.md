# Ayubovan Flutter App

**Ayubovan** is a Flutter-based mobile application (with potential web support) designed to help Sri Lankan citizens and tourists discover and access services across Sri Lanka.

This document explains the project architecture, folder usage, and setup guidelines.

---

## 📌 Project Overview

- **Purpose**: A service discovery platform for users to browse, search, filter, and review services, and for vendors to list their businesses.
- **Platforms**: Android, iOS, and potentially Web.
- **Architecture**: Clean Architecture with **Riverpod** for state management, ensuring scalability, maintainability, and testability.
- **Key Features**:
  - User & vendor registration
  - Service listing management
  - Search & filter
  - Reviews & ratings
  - Map integration
  - Notifications
  - Admin panel

---

## 📂 Folder Structure and Usage

### `lib/`

Main source code directory, structured for **Clean Architecture**.

---

### 🔹 `lib/core/`

Shared utilities and configurations used across the app.

- **constants/** → App-wide constants (API base URLs, colors, pagination configs).
  - Example: `api_constants.dart`, `theme_constants.dart`
- **di/** → Dependency Injection setup with Riverpod.
  - Example: `di.dart` provides `UserRepository`, `ApiService`.
- **extensions/** → Dart extensions for common tasks.
  - Example: `StringExtensions` for email validation.
- **network/** → HTTP client config with Dio, interceptors for JWT, error handling.
  - Example: `api_client.dart`
- **theme/** → Global theming, fonts, colors, Material 3 setup.
  - Example: `app_theme.dart`
- **utils/** → Helpers (date formatter, error handler, notification manager).
  - Example: `error_handler.dart`

---

### 🔹 `lib/data/`

Implements the **Data Layer**.

- **datasources/**
  - **remote/**: API service classes (Dio + backend).
    - Example: `UserApiService.dart`
  - **local/**: Local storage (Hive/SQLite).
    - Example: `ListingLocalDataSource.dart`
- **models/**: Data models (via `json_serializable`).
  - Example: `ListingModel.dart`
- **repositories/**: Repository implementations bridging domain + data.
  - Example: `ListingRepositoryImpl.dart`

---

### 🔹 `lib/domain/`

Contains **business logic** (independent of Flutter).

- **entities/**: Pure Dart business objects.
  - Example: `ListingEntity.dart`
- **repositories/**: Abstract repository interfaces.
  - Example: `UserRepository.dart`
- **usecases/**: Business use cases, orchestrating data flow.
  - Example: `SearchListingsUseCase.dart`

---

### 🔹 `lib/presentation/`

Manages **UI, state, and navigation**.

- **providers/**: Riverpod state providers.
  - Example: `authProvider.dart`, `listingProvider.dart`
- **routes/**: Navigation with GoRouter.
  - Example: `app_router.dart`
- **screens/** (organized by feature):
  - `auth/` → Login, register, reset password
  - `profile/` → User & vendor profiles
  - `listings/` → Browse, filter, listing details
  - `reviews/` → Write, edit, report reviews
  - `admin/` → Dashboard, moderation
  - `common/` → Home, splash
- **widgets/**: Reusable UI components.
  - Example: `ListingCardWidget.dart`, `MapWidget.dart`

---

### 🔹 `lib/main.dart`

App entry point: initializes Flutter, Riverpod, theming, and navigation.

---

## 📂 Other Key Directories

- **`assets/`** → Static files (images, fonts, icons).
  - Example: `assets/images/logo.png`
- **`test/`** → Unit, widget, and integration tests.
  - Example: `search_listings_test.dart`, `login_screen_test.dart`

---

## ⚙️ Config Files

- **`pubspec.yaml`** → Dependencies, metadata, assets, fonts.
  - Includes: `flutter_riverpod`, `dio`, `google_maps_flutter`, `firebase_messaging`
- **`analysis_options.yaml`** → Dart linter rules enforcing Clean Architecture standards.

---

## 🚀 Getting Started

### Setup

```bash
# Install dependencies
flutter pub get

# Generate model code
flutter pub run build_runner build
```
