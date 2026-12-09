class UserModel {
  String id;
  String firstName;
  String lastName;
  String email;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,

  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'firstName': this.firstName,
      'lastName': this.lastName,
      'email': this.email,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      email: map['email'] as String,
    );
  }
}