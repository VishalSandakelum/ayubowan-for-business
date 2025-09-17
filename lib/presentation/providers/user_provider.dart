import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_user_profile_usecase.dart';

// Provider for UserRepository
final userRepositoryProvider = Provider<UserRepositoryImpl>((ref) {
  return UserRepositoryImpl();
});

// Provider for GetUserProfileUseCase
final getUserProfileUseCaseProvider = Provider<GetUserProfileUseCase>((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return GetUserProfileUseCase(repository);
});

// Provider for current user
final currentUserProvider = FutureProvider<UserEntity?>((ref) async {
  final useCase = ref.watch(getUserProfileUseCaseProvider);
  return await useCase.getCurrentUserProfile();
});

// Provider for user by ID
final userByIdProvider = FutureProvider.family<UserEntity?, String>((
  ref,
  userId,
) async {
  final useCase = ref.watch(getUserProfileUseCaseProvider);
  return await useCase.execute(userId);
});

// Provider for user search
final userSearchProvider = FutureProvider.family<List<UserEntity>, String>((
  ref,
  query,
) async {
  final repository = ref.watch(userRepositoryProvider);
  return await repository.searchUsers(query);
});

// Provider for users by type
final usersByTypeProvider = FutureProvider.family<List<UserEntity>, String>((
  ref,
  userType,
) async {
  final repository = ref.watch(userRepositoryProvider);
  return await repository.getUsersByType(userType);
});

// Notifier for user operations
class UserNotifier extends StateNotifier<AsyncValue<UserEntity?>> {
  final UserRepositoryImpl _repository;

  UserNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> loadUser(String userId) async {
    state = const AsyncValue.loading();
    try {
      final user = await _repository.getUserById(userId);
      state = AsyncValue.data(user);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateUser(UserEntity user) async {
    try {
      final updatedUser = await _repository.updateUser(user);
      state = AsyncValue.data(updatedUser);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteUser(String userId) async {
    try {
      await _repository.deleteUser(userId);
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

// Provider for UserNotifier
final userNotifierProvider =
    StateNotifierProvider<UserNotifier, AsyncValue<UserEntity?>>((ref) {
      final repository = ref.watch(userRepositoryProvider);
      return UserNotifier(repository);
    });
