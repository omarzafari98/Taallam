import 'package:get/get.dart';

import '../../../core/config/app_builder.dart';

class SplashScreenController extends GetxController {
  ///Must not be more than 4 seconds
  loadData() async {
    await 3.seconds.delay();
    // await Future.delayed(Duration(seconds: 2));
    await Get.find<AppBuilder>().init();
  }

  @override
  void onInit() {
    loadData();
    super.onInit();
  }
}
