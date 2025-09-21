class User {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final List<String> favoriteVehicles;
  final Map<String, bool> alertPreferences;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.favoriteVehicles,
    required this.alertPreferences,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      photoUrl: json['photoUrl'],
      favoriteVehicles: List<String>.from(json['favoriteVehicles'] ?? []),
      alertPreferences: Map<String, bool>.from(json['alertPreferences'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'favoriteVehicles': favoriteVehicles,
      'alertPreferences': alertPreferences,
    };
  }
}
