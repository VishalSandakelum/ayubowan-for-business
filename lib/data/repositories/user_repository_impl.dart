import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../models/user_model.dart';

// Concrete repository implementation
class UserRepositoryImpl implements UserRepository {
  // In a real app, these would be injected via dependency injection
  // For demo purposes, we'll create mock data
  
  // Mock user data
  static final List<UserModel> _mockUsers = [
    UserModel(
      id: '1',
      name: 'Kumara Silva',
      email: 'kumara@example.com',
      profileImage: 'https://example.com/kumara.jpg',
      phoneNumber: '+94 71 234 5678',
      userType: 'vendor',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      isVerified: true,
    ),
    UserModel(
      id: '2',
      name: 'Nimal Perera',
      email: 'nimal@example.com',
      profileImage: null,
      phoneNumber: '+94 77 345 6789',
      userType: 'customer',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      isVerified: false,
    ),
    UserModel(
      id: '3',
      name: 'Admin User',
      email: 'admin@ayubowan.com',
      profileImage: null,
      phoneNumber: null,
      userType: 'admin',
      createdAt: DateTime.now().subtract(const Duration(days: 100)),
      isVerified: true,
    ),
  ];

  @override
  Future<UserEntity?> getUserById(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    try {
      final user = _mockUsers.firstWhere((user) => user.id == id);
      return user.toEntity();
    } catch (e) {
      return null; // User not found
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    
    // For demo, return the first user as current user
    return _mockUsers.first.toEntity();
  }

  @override
  Future<UserEntity> updateUser(UserEntity user) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Find and update user in mock data
    final index = _mockUsers.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      final updatedUser = UserModel.fromEntity(user);
      _mockUsers[index] = updatedUser;
      return updatedUser.toEntity();
    }
    
    throw Exception('User not found');
  }

  @override
  Future<bool> deleteUser(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1000));
    
    final index = _mockUsers.indexWhere((user) => user.id == id);
    if (index != -1) {
      _mockUsers.removeAt(index);
      return true;
    }
    return false;
  }

  @override
  Future<List<UserEntity>> searchUsers(String query) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));
    
    if (query.isEmpty) return _mockUsers.map((u) => u.toEntity()).toList();
    
    final filteredUsers = _mockUsers.where((user) =>
        user.name.toLowerCase().contains(query.toLowerCase()) ||
        user.email.toLowerCase().contains(query.toLowerCase())
    ).toList();
    
    return filteredUsers.map((u) => u.toEntity()).toList();
  }

  @override
  Future<List<UserEntity>> getUsersByType(String userType) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));
    
    final filteredUsers = _mockUsers.where((user) => user.userType == userType).toList();
    return filteredUsers.map((u) => u.toEntity()).toList();
  }

  @override
  Future<bool> verifyUser(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 700));
    
    final index = _mockUsers.indexWhere((user) => user.id == id);
    if (index != -1) {
      final user = _mockUsers[index];
      _mockUsers[index] = user.copyWith(isVerified: true);
      return true;
    }
    return false;
  }
}
