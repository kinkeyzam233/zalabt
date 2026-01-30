class AppUser {
  String name;
  String email;
  String? imageUrl;

  AppUser({
    required this.name,
    required this.email,
    this.imageUrl,
  });
}
