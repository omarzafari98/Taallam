import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:taallam/core/config/app_builder.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/snack_bar.dart';

class VerifyPageController extends GetxController {
  AppBuilder appBuilder = Get.find();
  late final String phoneNumber;
  RxInt secondsLeft = 60.obs;
  RxBool isResendActive = false.obs;
  late RxString ss = "".obs;
  late final bool isforget;
  late TextEditingController otp;
  Timer? _timer;
  GlobalKey<FormState> formKeyVerfiy = GlobalKey<FormState>();

  void startTimer() {
    secondsLeft.value = 60;
    isResendActive.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsLeft.value == 0) {
        isResendActive.value = true;
        timer.cancel();
      } else {
        secondsLeft.value--;
      }
    });
  }

  String get formattedTime {
    final minutes = (secondsLeft.value ~/ 60).toString().padLeft(2, '0');
    final secs = (secondsLeft.value % 60).toString().padLeft(2, '0');
    return '$minutes : $secs';
  }

  @override
  void onClose() {
    _timer?.cancel();
    otp.dispose;
    super.onClose();
  }

  @override
  onInit() {
    final arguments = Get.arguments as Map<String, dynamic>;
    phoneNumber = arguments['phone'];
    isforget = arguments['isforget'];
    ss.value = arguments['ss'];
    otp = TextEditingController();
    startTimer();
    super.onInit();
  }

  ResendPass() async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: isforget ? EndPoints.forgetRequestOtp : EndPoints.signUp,
        method: RequestMethod.Post,
        body: {"phone": phoneNumber},
      ),
    );

    if (response.success == true) {
      ss.value = response.message;
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
  }

  confirm() async {
    if (!formKeyVerfiy.currentState!.validate()) {
      return;
    }
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: isforget ? EndPoints.forgetVerifyOtp : EndPoints.verifyoTP,
        method: RequestMethod.Post,
        body: {"phone": phoneNumber, "code": otp.text},
      ),
    );

    if (response.success) {
      if (isforget == true) {
        Get.offNamed(
          Pages.resetPassword.value,
          arguments: response.data['resetToken'],
        );
      } else {
        Get.offNamed(Pages.completeProfile.value, arguments: phoneNumber);
      }
    } else {
      showSnackbar(StaticMessages.Alarm, response.message);
    }
    otp.clear();
  }
}
