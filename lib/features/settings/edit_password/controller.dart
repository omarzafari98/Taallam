import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';

class EditPasswordPageController extends GetxController {
  GlobalKey<FormState> formKeyResetPass = GlobalKey<FormState>();
  var passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );
  late TextEditingController oldpassword, password;
  final appBuilder = Get.find<AppBuilder>();

  @override
  onInit() {
    oldpassword = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  onClose() {
    password.dispose();
    oldpassword.dispose();
    super.onClose();
  }

  Future<void> confirm() async {
    if (!formKeyResetPass.currentState!.validate()) {
      return;
    }
    ResponseModel response = await appBuilder.fetchData(
      Request(
        endPoint: EndPoints.profile,
        method: RequestMethod.Put,

        body: {
          "currentPassword": oldpassword.text,
          "newPassword": password.text,
        },
      ),
    );

    if (response.success) {
      Get.back();
      showSnackbar(StaticMessages.Alarm, response.message);
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }
}
