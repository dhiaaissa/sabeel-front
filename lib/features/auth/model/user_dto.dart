class UserDto {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final Set<String> roles;
  final String? skills; // Make `skills` nullable

  UserDto({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.roles,
    this.skills, // This can be null
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as String,
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      roles: (json['roles'] as List<dynamic>).map((e) => e as String).toSet(),
      skills: json['skills'] as String?, // Handle potential null value
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'roles': roles.toList(),
      'skills': skills, // Can be null
    };
  }
}
