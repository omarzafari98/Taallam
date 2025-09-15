// ignore_for_file: constant_identifier_names, non_constant_identifier_names

abstract class EndPoints {
  //##########  Base Url  ##########
  static const String baseUrl = 'https://app.tallaam.com';
  //Auth
  static const signUp = "/api/otp/request";
  static const verifyoTP = "/api/otp/verify";
  static const refreshToken = "/api/auth/refresh";
  static const completeInformation = "/api/auth/register";
  static const login = "/api/auth/login";
  static const logOut = "/api/auth/logout";
  //forget password
  static const forgetRequestOtp = "/api/auth/forgot/request-otp";
  static const forgetVerifyOtp = "/api/auth/forgot/verify-otp";
  static const forgetReset = "/api/auth/forgot/reset";
  // home
  static const profile = "/api/auth/profile";
  static categorie(int id) => "customers/categories/$id";
}
