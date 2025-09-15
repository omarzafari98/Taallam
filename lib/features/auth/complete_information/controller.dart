import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:image_picker/image_picker.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';

class CompleteInformationPageController extends GetxController {
  GlobalKey<FormState> formKeyComplete = GlobalKey<FormState>();
  final appBuilder = Get.find<AppBuilder>();
  var passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );
  late TextEditingController name, gender, National_number, password, birthDate;
  Rx<String> profileImage = "".obs;
  late final String? phone;

  pickImage() async {
    final picker = ImagePicker();
    XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    profileImage.value = picked.path;
  }

  @override
  onInit() {
    phone = Get.arguments;
    name = TextEditingController();
    birthDate = TextEditingController();
    National_number = TextEditingController();
    gender = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  onClose() {
    name.dispose();
    password.dispose();
    birthDate.dispose();
    National_number.dispose();
    gender.dispose();
    super.onClose();
  }

  Future<void> confirm() async {
    if (!formKeyComplete.currentState!.validate()) {
      return;
    }
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.completeInformation,
        method: RequestMethod.Post,

        body: FormData.fromMap({
          "phone": phone,
          "name": name.text,
          "password": password.text,
          "birthDate": birthDate.text,
          "sex": gender.text,
          "avatar":
              profileImage.value.isNotEmpty
                  ? await MultipartFile.fromFile(profileImage.value)
                  : null,
        }),
      ),
    );

    if (response.success) {
      appBuilder.setRole(Role.user);
      appBuilder.setTokenAndRefreshToken(
        response.data["accessToken"],
        response.data["refreshToken"],
      );
      Get.offAllNamed(Pages.home.value);
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }
}
