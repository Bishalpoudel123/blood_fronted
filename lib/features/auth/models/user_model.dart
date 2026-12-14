class UserModel {
  UserModel({required this.fullName, required this.email});
  final String fullName;
  final String email;

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
      fullName: j['fullName'] as String, email: j['email'] as String);
}
