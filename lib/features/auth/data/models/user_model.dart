import '../../domain/entities/user.dart';

// User model - data layer (extends domain entity)
class UserModel extends User {
  const UserModel({
    super.refresh,
    super.access,
    super.id,
    super.name,
    super.place,
    super.email,
  });

  // Convert JSON to UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      refresh: json["refresh"] as String?,
      access: json["access"] as String?,
      id: json["id"] as int?,
      name: json["name"] as String?,
      place: json["place"] as String?,
      email: json["email"] as String?,
    );
  }

  // Convert UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      "refresh": refresh,
      "access": access,
      "id": id,
      "name": name,
      "place": place,
      "email": email,
    };
  }
}
