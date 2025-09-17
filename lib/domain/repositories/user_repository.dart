import '../entities/user_entity.dart';

// Abstract repository interface - defines the contract
abstract class UserRepository {
  // Get user by ID
  Future<UserEntity?> getUserById(String id);
  
  // Get current authenticated user
  Future<UserEntity?> getCurrentUser();
  
  // Update user profile
  Future<UserEntity> updateUser(UserEntity user);
  
  // Delete user account
  Future<bool> deleteUser(String id);
  
  // Search users
  Future<List<UserEntity>> searchUsers(String query);
  
  // Get users by type (customer, vendor, admin)
  Future<List<UserEntity>> getUsersByType(String userType);
  
  // Verify user account
  Future<bool> verifyUser(String id);
}
