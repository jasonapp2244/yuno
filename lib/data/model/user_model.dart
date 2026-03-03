class UserModel {
  final String uid;
  final String email;
  final String name;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
  });

  // From Firestore
  factory UserModel.fromJson(Map<String, dynamic> json, String uid) {
    return UserModel(
      uid: uid,
      email: json['email'] ?? '',
      name: json['name'] ?? '',
    );
  }

  // To Firestore
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
    };
  }
}
