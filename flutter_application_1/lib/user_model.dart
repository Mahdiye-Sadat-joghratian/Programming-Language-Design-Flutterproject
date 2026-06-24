class UserData {
  static String username = '';
  static String email = '';

  static void updateProfile(String newName, String newEmail) {
    username = newName;
    email = newEmail;
  }
}
