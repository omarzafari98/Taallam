import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/gen/assets.gen.dart';

class IntroPageController extends GetxController {
  final PageController pageController = PageController();
  final appBuilder = Get.find<AppBuilder>();
  var currentPage = 0.obs;

  final List<Map<String, String>> pages = [
    {
      "title": "تطبيق تَعلّم",
      "subtitle":
          "هذا نص افتراضي يُستخدم فقط لأغراض التصميم على فيغما.يمكن استبداله لاحقًا بالمحتوى الحقيقي عند اكتمال العمل.",
    },
    {
      "title": "تطبيق تَعلّم",
      "subtitle":
          "هذا نص افتراضي يُستخدم فقط لأغراض التصميم على فيغما.يمكن استبداله لاحقًا بالمحتوى الحقيقي عند اكتمال العمل.",
    },
    {
      "title": "تطبيق تَعلّم",
      "subtitle":
          "هذا نص افتراضي يُستخدم فقط لأغراض التصميم على فيغما.يمكن استبداله لاحقًا بالمحتوى الحقيقي عند اكتمال العمل.",
    },
  ];
  final List images = [
    Assets.icons.introImage.path,
    Assets.icons.introImage2.path,
    Assets.icons.introImage3.path,
  ];

  nextPage() {
    if (currentPage.value == pages.length - 1) {
      appBuilder.setRole(Role.unregistered);
      Get.offAllNamed(Pages.login.value);
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  /// عند تغيير الصفحة
  void onPageChanged(int index) {
    currentPage.value = index;
  }

  /// زر التخطي
  skip() {
    appBuilder.setRole(Role.unregistered);
    Get.offAllNamed(Pages.login.value);
  }
}
