class UserModel {
  final int id;
  final String phone;
  final String role;

  UserModel({required this.id, required this.phone, required this.role});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      phone: json['phone'],
      role: json['role'],
    );
  }
}
