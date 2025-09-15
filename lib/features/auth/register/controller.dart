import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';

class RegisterPageController extends GetxController {
  GlobalKey<FormState> formKeyReg = GlobalKey<FormState>();
  late TextEditingController phoneController;
  late Rxn<Country> selectedCountry = Rxn<Country>();
  final appBuilder = Get.find<AppBuilder>();
  @override
  onInit() {
    phoneController = TextEditingController();

    super.onInit();
  }

  @override
  onClose() {
    phoneController.dispose();
    selectedCountry.close();
    super.onClose();
  }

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

  Future<void> confirm() async {
    if (!formKeyReg.currentState!.validate()) return;

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.signUp,
        method: RequestMethod.Post,
        body: {
          "phone":
              "+" + selectedCountry.value!.phoneCode + phoneController.text,
        },
      ),
    );

    if (response.success == true) {
      if (response.data['isAlreadyVerified'] == false) {
        Get.offAllNamed(
          Pages.verify.value,
          arguments: {
            "phone":
                "+" + selectedCountry.value!.phoneCode + phoneController.text,
            "isforget": false,
            "ss": response.message,
          },
        );
      } else if (response.data['isAlreadyVerified'] == true) {
        {
          Get.offAllNamed(
            Pages.completeProfile.value,
            arguments:
                "+" + selectedCountry.value!.phoneCode + phoneController.text,
          );
        }
      }
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }
}
