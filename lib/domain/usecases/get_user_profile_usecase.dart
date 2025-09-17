import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

// Use case - implements business logic
class GetUserProfileUseCase {
  final UserRepository _userRepository;

  GetUserProfileUseCase(this._userRepository);

  // Execute the use case
  Future<UserEntity?> execute(String userId) async {
    try {
      // Business logic validation
      if (userId.isEmpty) {
        throw ArgumentError('User ID cannot be empty');
      }

      // Get user from repository
      final user = await _userRepository.getUserById(userId);
      
      // Additional business logic can be added here
      // For example: check if user has permission to view this profile
      
      return user;
    } catch (e) {
      // Handle errors according to business rules
      rethrow;
    }
  }

  // Get current user profile
  Future<UserEntity?> getCurrentUserProfile() async {
    try {
      return await _userRepository.getCurrentUser();
    } catch (e) {
      rethrow;
    }
  }

  // Check if user can edit profile
  bool canEditProfile(UserEntity currentUser, UserEntity targetUser) {
    // Business rule: Users can only edit their own profile
    // Admins can edit any profile
    return currentUser.id == targetUser.id || currentUser.isAdmin;
  }
}
