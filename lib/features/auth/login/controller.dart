import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';

class LoginPageController extends GetxController {
  AppBuilder appBuilder = Get.find();
  GlobalKey<FormState> formKeyLogin = GlobalKey<FormState>();
  final phoneFocusNode = FocusNode();

  late TextEditingController password, phoneController;
  var selectedCountry = Rxn<Country>(); // الدولة المختارة

  void pickCountry(BuildContext context) {
    showCountryPicker(
      context: context,
      countryListTheme: const CountryListThemeData(
        flagSize: 25,
        backgroundColor: Colors.white,
        textStyle: TextStyle(fontSize: 16, color: Colors.black),
        bottomSheetHeight: 500,
      ),
      onSelect: (Country country) {
        selectedCountry.value = country;
      },
    );
  }

  @override
  onInit() {
    password = TextEditingController();
    phoneController = TextEditingController();
    super.onInit();
  }

  @override
  onClose() {
    password.dispose();
    phoneController.dispose();
    phoneFocusNode.dispose();
    super.onClose();
  }

  forgetPassword() async {
    if (phoneController.text.isEmpty) {
      showSnackbar(StaticMessages.Alarm, StaticMessages.set_phone_please);
      phoneFocusNode.requestFocus();

      return;
    } else if (selectedCountry.value == null) {
      showSnackbar(StaticMessages.Alarm, StaticMessages.set_country_code);
      phoneFocusNode.requestFocus();

      return;
    }

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.forgetRequestOtp,
        method: RequestMethod.Post,
        body: {
          "phone":
              "+" + selectedCountry.value!.phoneCode + phoneController.text,
        },
      ),
    );

    if (response.success) {
      Get.toNamed(
        Pages.verify.value,
        arguments: {
          "phone":
              "+" + selectedCountry.value!.phoneCode + phoneController.text,
          "isforget": true,
          "ss": response.message,
        },
      );
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }

  Future<void> confirm() async {
    if (!formKeyLogin.currentState!.validate()) return;

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.login,
        method: RequestMethod.Post,
        body: {
          "phone":
              "+" + selectedCountry.value!.phoneCode + phoneController.text,
          "password": password.text,
        },
      ),
    );

    if (response.success) {
      appBuilder.setRole(Role.user);
      appBuilder.setTokenAndRefreshToken(
        response.data["accessToken"],
        response.data["refreshToken"],
      );
      Get.offNamed(Pages.splashTwo.value);
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }
}
