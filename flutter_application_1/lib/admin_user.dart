class AdminUser {
  final int id;
  final String name;
  final String email;
  final String role; // "admin", "user"
  final DateTime joinDate;

  AdminUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.joinDate,
  });
}
