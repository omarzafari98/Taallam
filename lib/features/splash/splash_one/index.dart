import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/features/splash/splash_one/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

class SplashScreenOne extends StatelessWidget {
  const SplashScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Center(child: Assets.icons.tallam.svg()),
    );
  }
}
