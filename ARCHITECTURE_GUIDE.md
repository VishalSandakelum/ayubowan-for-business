# Ayubowan App - Clean Architecture Guide

This project demonstrates a clean architecture implementation for a Flutter app with the following layers:

## 🏗️ Architecture Overview

```
lib/
├── core/                  # Shared utilities and configurations
├── domain/               # Business logic layer
├── data/                 # Data access layer
└── presentation/         # UI and state management layer
```

## 📱 How the Layers Work Together

### 1. **Domain Layer** (Pure Business Logic)

- **Entities**: Pure Dart classes with business rules
- **Use Cases**: Business logic implementation
- ** Repository Interfaces**: Contracts for data operations

**Example Flow:**

```
UserEntity (Business Object)
    ↓
GetUserProfileUseCase (Business Logic)
    ↓
UserRepository (Interface Contract)
```

### 2. **Data Layer** (Data Access)

- **Models**: Extend entities with JSON serialization
- **Repository Implementations**: Concrete data access logic
- **Data Sources**: API calls, local storage, etc.

**Example Flow:**

```
UserRepositoryImpl (Concrete Implementation)
    ↓
UserModel (Data Model)
    ↓
Mock Data / API Calls
```

### 3. **Presentation Layer** (UI & State)

- **Providers**: Riverpod state management
- **Screens**: UI components
- **Widgets**: Reusable UI elements

**Example Flow:**

```
UserProfileScreen (UI)
    ↓
UserProvider (State Management)
    ↓
GetUserProfileUseCase (Business Logic)
```

## 🔄 Data Flow Example

Let's trace how user data flows through the system:

### Step 1: UI Request

```dart
// In UserProfileScreen
final userAsync = ref.watch(userByIdProvider('1'));
```

### Step 2: Provider Layer

```dart
// In user_provider.dart
final userByIdProvider = FutureProvider.family<UserEntity?, String>((ref, userId) async {
  final useCase = ref.watch(getUserProfileUseCaseProvider);
  return await useCase.execute(userId);
});
```

### Step 3: Use Case Layer

```dart
// In GetUserProfileUseCase
Future<UserEntity?> execute(String userId) async {
  // Business logic validation
  if (userId.isEmpty) {
    throw ArgumentError('User ID cannot be empty');
  }

  // Get user from repository
  final user = await _userRepository.getUserById(userId);
  return user;
}
```

### Step 4: Repository Layer

```dart
// In UserRepositoryImpl
Future<UserEntity?> getUserById(String id) async {
  // Simulate network delay
  await Future.delayed(const Duration(milliseconds: 500));

  try {
    final user = _mockUsers.firstWhere((user) => user.id == id);
    return user.toEntity(); // Convert model to entity
  } catch (e) {
    return null;
  }
}
```

### Step 5: Data Model

```dart
// In UserModel
UserEntity toEntity() {
  return UserEntity(
    id: id,
    name: name,
    email: email,
    // ... other fields
  );
}
```

### Step 6: Back to UI

The data flows back up through the same layers, and the UI automatically rebuilds with the new data.

## 🎯 Key Benefits of This Architecture

1. **Separation of Concerns**: Each layer has a specific responsibility
2. **Testability**: Business logic can be tested independently
3. **Maintainability**: Changes in one layer don't affect others
4. **Scalability**: Easy to add new features or modify existing ones
5. **Dependency Inversion**: High-level modules don't depend on low-level modules

## 🚀 Running the Demo

1. **Install Dependencies**:

   ```bash
   flutter pub get
   ```

2. **Run the App**:

   ```bash
   flutter run
   ```

3. **Explore the Features**:
   - Home screen shows architecture overview
   - Profile screen demonstrates data flow
   - Switch between different users to see state management
   - Refresh button shows data invalidation

## 🔧 Adding New Features

### To add a new entity (e.g., Product):

1. **Domain Layer**:

   ```dart
   // lib/domain/entities/product_entity.dart
   class ProductEntity {
     final String id;
     final String name;
     final double price;
     // ... business logic methods
   }
   ```

2. **Data Layer**:

   ```dart
   // lib/data/models/product_model.dart
   class ProductModel extends ProductEntity {
     // JSON serialization methods
   }

   // lib/data/repositories/product_repository_impl.dart
   class ProductRepositoryImpl implements ProductRepository {
     // Data access implementation
   }
   ```

3. **Presentation Layer**:

   ```dart
   // lib/presentation/providers/product_provider.dart
   final productProvider = FutureProvider.family<ProductEntity?, String>((ref, id) async {
     // Provider implementation
   });

   // lib/presentation/screens/products/product_screen.dart
   class ProductScreen extends ConsumerWidget {
     // UI implementation
   }
   ```

## 📚 Dependencies Used

- **flutter_riverpod**: State management
- **go_router**: Navigation (ready for implementation)
- **dio**: HTTP client (ready for API integration)
- **hive**: Local storage (ready for offline support)
- **json_annotation**: JSON serialization (ready for API integration)

## 🎨 UI Components

The app includes:

- **UserProfileCard**: Reusable user display component
- **HomeScreen**: Architecture overview and navigation
- **UserProfileScreen**: Complete profile management demo
- **Sri Lankan themed colors**: Deep green, golden yellow, and red

## 🔍 Testing the Architecture

The current implementation uses mock data to demonstrate the architecture. In a real app, you would:

1. Replace mock data with real API calls
2. Add proper error handling and loading states
3. Implement local storage for offline support
4. Add comprehensive testing for each layer
5. Implement proper dependency injection

This architecture provides a solid foundation for building a scalable, maintainable Flutter application!
