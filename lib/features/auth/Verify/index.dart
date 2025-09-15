import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/auth_card.dart';
import 'controller.dart';

class VerifyPage extends StatelessWidget {
  const VerifyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyPageController());
    return AuthCard(
      card: Form(
        key: controller.formKeyVerfiy,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * .04),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                StaticMessages.code,

                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            SizedBox(height: 17),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                " أدخل رمز التحقق المؤلف من 6 خانات",

                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            SizedBox(height: 10),
            Directionality(
              textDirection: TextDirection.ltr,
              child: PinCodeTextField(
                controller: controller.otp,
                appContext: context,
                length: 6,
                obscureText: false,
                animationType: AnimationType.fade,
                keyboardType: TextInputType.number,
                autovalidateMode: AutovalidateMode.disabled,
                validator: (value) {
                  if (value!.isEmpty || value.length != 6) {
                    return StaticMessages.Password_is_incorrect;
                  }
                  return null;
                },
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 53,
                  fieldWidth: 53,
                  activeColor: StyleRepo.move,
                  selectedColor: StyleRepo.yellowL3,
                  inactiveColor: StyleRepo.move,
                  activeFillColor: StyleRepo.white,
                  selectedFillColor: StyleRepo.white,
                  inactiveFillColor: StyleRepo.white,
                ),
                animationDuration: Duration(milliseconds: 300),
                enableActiveFill: true,
                onCompleted: (value) {
                  controller.confirm();
                },
              ),
            ),
            SizedBox(height: 20),
            Obx(
              () => Text(
                controller.formattedTime + "  " + StaticMessages.seconde,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
            SizedBox(height: 10),
            Obx(
              () => GestureDetector(
                onTap:
                    controller.isResendActive.value
                        ? () {
                          controller.ResendPass();
                          controller.startTimer();
                        }
                        : null,
                child: Text(
                  StaticMessages.resend_code,
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    color:
                        controller.isResendActive.value
                            ? StyleRepo.move
                            : StyleRepo.grayL2,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Obx(
              () => Text(
                controller.ss.toString(),
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: StyleRepo.move),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
