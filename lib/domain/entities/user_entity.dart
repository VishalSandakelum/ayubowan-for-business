// Pure Dart entity - no dependencies on external libraries
class UserEntity {
  final String id;
  final String name;
  final String email;
  final String? profileImage;
  final String? phoneNumber;
  final String userType; // 'customer', 'vendor', 'admin'
  final DateTime createdAt;
  final bool isVerified;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.phoneNumber,
    required this.userType,
    required this.createdAt,
    required this.isVerified,
  });

  // Business logic methods
  bool get isVendor => userType == 'vendor';
  bool get isAdmin => userType == 'admin';
  bool get isCustomer => userType == 'customer';
  
  String get displayName => name.isNotEmpty ? name : 'Anonymous User';
  
  bool get canCreateListings => isVendor || isAdmin;
  bool get canModerateContent => isAdmin;
  
  // Copy with method for immutability
  UserEntity copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    String? phoneNumber,
    String? userType,
    DateTime? createdAt,
    bool? isVerified,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      userType: userType ?? this.userType,
      createdAt: createdAt ?? this.createdAt,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}
