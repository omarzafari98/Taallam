import 'dart:convert';

class ProfileModel {
  int id;
  String phone;
  String name;
  DateTime birthDate;
  String? avatarUrl;
  String role;
  String sex;
  String country;
  String countryCode;

  ProfileModel({
    required this.id,
    required this.phone,
    required this.name,
    required this.birthDate,
    this.avatarUrl,
    required this.role,
    required this.sex,
    required this.country,
    required this.countryCode,
  });

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    id: json["id"],
    phone: json["phone"],
    name: json["name"],
    birthDate: DateTime.parse(json["birthDate"]),
    avatarUrl: json["avatarUrl"] != null ? json["avatarUrl"] : "",
    role: json["role"],
    sex: json["sex"],
    country: json["country"],
    countryCode: json["countryCode"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "phone": phone,
    "name": name,
    "birthDate":
        "${birthDate.year.toString().padLeft(4, '0')}-${birthDate.month.toString().padLeft(2, '0')}-${birthDate.day.toString().padLeft(2, '0')}",
    "avatarUrl": avatarUrl,
    "role": role,
    "sex": sex,
    "country": country,
    "countryCode": countryCode,
  };
}
