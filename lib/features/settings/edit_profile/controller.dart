import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:image_picker/image_picker.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/services/state_management/obs.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';
import 'package:taallam/features/main/Model/profile_model.dart';
import 'package:http_parser/http_parser.dart';

class EditProfilePageController extends GetxController {
  GlobalKey<FormState> formKeyProfile = GlobalKey<FormState>();
  AppBuilder appBuilder = Get.find();
  final _countryService = CountryService();
  late TextEditingController name, number;
  late Rxn<Country> selectedCountry = Rxn<Country>();
  late RxString selectedCountryY = "".obs;
  RxString profileImage = "".obs;
  RxString oldImage = "".obs;
  ObsVar<ProfileModel> profile = ObsVar(null);

  Future<void> pickImage() async {
    XFile? picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      profileImage.value = picked.path;
    }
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

  @override
  onInit() {
    name = TextEditingController();
    number = TextEditingController();
    fetchProfile();
    super.onInit();
  }

  @override
  onClose() {
    name.dispose();
    number.dispose();
    selectedCountry.close();

    super.onClose();
  }

  fetchProfile() async {
    ResponseModel response = await appBuilder.fetchData(
      Request(
        endPoint: EndPoints.profile,
        method: RequestMethod.Get,
        fromJson: ProfileModel.fromJson,
      ),
    );

    if (response.success) {
      profile.value = response.data;
      name.text = profile.value!.name;
      number.text = profile.value!.phone.replaceFirst(
        profile.value!.countryCode,
        "",
      );

      if (profile.value?.countryCode != null) {
        selectedCountry.value = _countryService.findByPhoneCode(
          profile.value!.countryCode.replaceAll("+", ""),
        );
        ;
      }

      oldImage.value = EndPoints.baseUrl + (profile.value?.avatarUrl ?? "");
    } else {
      profile.error = response.message;
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }

  Future<void> confirm() async {
    if (!formKeyProfile.currentState!.validate()) {
      return;
    }
    ResponseModel response = await appBuilder.fetchData(
      Request(
        endPoint: EndPoints.profile,
        method: RequestMethod.Post,

        body: FormData.fromMap({
          "name": name.text,
          "phone": "+" + selectedCountry.value!.phoneCode + number.text,
          if (profileImage.value.isNotEmpty)
            "avatar": await MultipartFile.fromFile(
              profileImage.value,
              contentType: MediaType('image', 'png'),
            ),
        }),
      ),
    );

    if (response.success) {
      Get.until((route) => route.settings.name == Pages.home.value);
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }
}
