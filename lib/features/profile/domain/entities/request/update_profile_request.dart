class UpdateProfileRequest {
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  const UpdateProfileRequest({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
  });
}
