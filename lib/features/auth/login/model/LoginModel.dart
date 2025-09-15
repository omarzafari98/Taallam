class LoginModel {
  String barcode;
  String password;

  LoginModel({
    required this.barcode,
    required this.password,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        barcode: json["barcode"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "barcode": barcode,
        "password": password,
      };
}
