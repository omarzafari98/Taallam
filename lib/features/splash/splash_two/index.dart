import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/features/splash/splash_two/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

class SplashScreenTwo extends StatelessWidget {
  const SplashScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenTwoController());
    return Scaffold(
      backgroundColor: StyleRepo.white,
      body: Center(child: Assets.icons.logo.svg()),
    );
  }
}
