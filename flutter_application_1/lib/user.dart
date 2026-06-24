class User {
  final int id;
  final String name;
  final String email;
  final String password;
  final double walletBalance;
  final bool isAdmin;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.walletBalance,
    required this.isAdmin,
  });
}
