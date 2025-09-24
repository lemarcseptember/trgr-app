class AppUser {
  final String uid;
  final String first_name;
  final String last_name;
  final String email_address;

  AppUser({
    required this.uid,
    required this.first_name,
    required this.last_name,
    required this.email_address,
  });

  factory AppUser.fromMap(String uid, Map<String, dynamic> data) {
    return AppUser(
      uid: uid,
      email_address: data['email_address'] ?? '',
      first_name: data['first_name'] ?? '',
      last_name: data['last_name'] ?? '',
    );
  }
}
