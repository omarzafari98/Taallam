import 'package:get/get.dart';
import 'package:taallam/core/routes/routes.dart';

class SplashScreenTwoController extends GetxController {
  loadData() async {
    await 2.seconds.delay();
    Get.offNamed(Pages.home.value);
  }

  @override
  void onInit() {
    loadData();
    super.onInit();
  }
}
