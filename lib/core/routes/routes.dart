// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/features/Doctors/index.dart';
import 'package:taallam/features/Home/controller.dart';
import 'package:taallam/features/Home/index.dart';
import 'package:taallam/features/auth/Verify/index.dart';
import 'package:taallam/features/auth/complete_information/index.dart';
import 'package:taallam/features/auth/login/index.dart';
import 'package:taallam/features/auth/register/index.dart';
import 'package:taallam/features/auth/reset_password/index.dart';
import 'package:taallam/features/courses/index.dart';
import 'package:taallam/features/intro/index.dart';
import 'package:taallam/features/main/index.dart';
import 'package:taallam/features/pay_course/index.dart';
import 'package:taallam/features/splash/splash_one/index.dart';
import 'package:taallam/features/splash/splash_two/index.dart';

class AppRouting {
  static GetPage unknownRoute = GetPage(
    name: "/unknown",
    page: () => SizedBox(),
  );

  static GetPage initialRoute = GetPage(
    name: "/",
    page: () => SplashScreenOne(),
  );

  static List<GetPage> routes = [
    initialRoute,
    ...Pages.values.map((e) => e.page),
  ];
}

enum Pages {
  // intro
  splashTwo,
  intro,
  //Auth
  login,
  resetPassword,
  register,
  verify,
  completeProfile,
  //home
  home,
  courses,
  doctors,
  PayCourse
  //
  ;

  String get value => '/$name';

  GetPage get page => switch (this) {
    //intro
    splashTwo => GetPage(name: value, page: () => SplashScreenTwo()),
    intro => GetPage(name: value, page: () => IntroPage()),
    //Auth
    login => GetPage(name: value, page: () => LoginPage()),
    verify => GetPage(name: value, page: () => VerifyPage()),
    register => GetPage(name: value, page: () => RegisterPage()),
    resetPassword => GetPage(name: value, page: () => ResetPasswordPage()),
    completeProfile => GetPage(
      name: value,
      page: () => CompleteInformationPage(),
    ),
    //Home
    home => GetPage(name: value, page: () => MainPage()),
    courses => GetPage(name: value, page: () => CoursesPage()),
    doctors => GetPage(name: value, page: () => DoctorsPage()),
    PayCourse => GetPage(name: value, page: () => PayCoursePage()),
  };
}
