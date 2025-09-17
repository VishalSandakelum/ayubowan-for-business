import '../../domain/entities/user_entity.dart';

// Data model - extends entity and adds data layer capabilities
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.profileImage,
    super.phoneNumber,
    required super.userType,
    required super.createdAt,
    required super.isVerified,
  });

  // Factory constructor for JSON deserialization
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      profileImage: json['profileImage'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      userType: json['userType'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isVerified: json['isVerified'] as bool,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'phoneNumber': phoneNumber,
      'userType': userType,
      'createdAt': createdAt.toIso8601String(),
      'isVerified': isVerified,
    };
  }

  // Convert from entity to model
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      profileImage: entity.profileImage,
      phoneNumber: entity.phoneNumber,
      userType: entity.userType,
      createdAt: entity.createdAt,
      isVerified: entity.isVerified,
    );
  }

  // Convert model to entity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      email: email,
      profileImage: profileImage,
      phoneNumber: phoneNumber,
      userType: userType,
      createdAt: createdAt,
      isVerified: isVerified,
    );
  }

  // Copy with method
  @override
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    String? phoneNumber,
    String? userType,
    DateTime? createdAt,
    bool? isVerified,
  }) {
    return UserModel(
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
