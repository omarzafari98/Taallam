import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';

import '../../../core/services/rest_api/rest_api.dart';

class ResetPasswordPageController extends GetxController {
  GlobalKey<FormState> formKeyReset = GlobalKey<FormState>();
  var passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );
  late TextEditingController password;
  final appBuilder = Get.find<AppBuilder>();

  late final String? resetToken;

  @override
  onInit() {
    resetToken = Get.arguments;
    password = TextEditingController();
    super.onInit();
  }

  @override
  onClose() {
    password.dispose();

    super.onClose();
  }

  Future<void> confirm() async {
    if (!formKeyReset.currentState!.validate()) {
      return;
    }
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.forgetReset,
        method: RequestMethod.Post,

        body: {"resetToken": resetToken, "newPassword": password.text},
      ),
    );

    if (response.success) {
      Get.until((route) => route.settings.name == Pages.login.value);
      showSnackbar(StaticMessages.Alarm, response.message);
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }
}
