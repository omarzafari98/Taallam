import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/auth_card.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/gen/assets.gen.dart';

import 'controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginPageController());
    return AuthCard(
      card: SingleChildScrollView(
        child: Form(
          key: controller.formKeyLogin,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 10),
              Text(
                "أهلاً بك في تطبيق تعلم",

                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 30),
              Obx(() {
                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return StaticMessages.This_field_is_required;
                      }
                      if (controller.selectedCountry.value == null) {
                        return StaticMessages.set_country_code;
                      }
                      return null;
                    },

                    controller: controller.phoneController,
                    focusNode: controller.phoneFocusNode,

                    keyboardType: TextInputType.phone,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.left,

                    decoration: InputDecoration(
                      labelText: StaticMessages.phone,
                      border: const OutlineInputBorder(),
                      prefixIcon: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Assets.icons.phone.svg(),
                            const SizedBox(width: 8),
                            Assets.icons.line.svg(),
                          ],
                        ),
                      ),
                      suffixIcon: InkWell(
                        onTap: () => controller.pickCountry(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Assets.icons.line.svg(),
                              const Icon(Icons.keyboard_arrow_down),
                              const SizedBox(width: 5),
                              if (controller.selectedCountry.value != null) ...[
                                Text(
                                  '${controller.selectedCountry.value!.phoneCode}+',
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  controller.selectedCountry.value!.flagEmoji,
                                ),
                                const SizedBox(width: 4),
                              ] else
                                const Text(StaticMessages.select_country),
                              const SizedBox(width: 5),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),

              SizedBox(height: 20),
              TextFormField(
                controller: controller.password,
                obscureText: true,
                obscuringCharacter: '*',
                decoration: InputDecoration(
                  prefixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(width: 8),
                      Assets.icons.password.svg(),
                      SizedBox(width: 8),
                      Assets.icons.line.svg(),
                      SizedBox(width: 8),
                    ],
                  ),
                  labelText: StaticMessages.Password,
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return StaticMessages.This_field_is_required;
                  }

                  return null;
                },
              ),
              SizedBox(height: 35),
              LoadingButton(
                onPressed: () => controller.confirm(),
                text: StaticMessages.Log_in,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    StaticMessages.dont_have_account,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall!.copyWith(color: StyleRepo.black),
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Pages.register.value),
                    child: Text(
                      StaticMessages.Create_Account,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall!.copyWith(color: StyleRepo.move),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.topCenter,
                child: IconButton(
                  onPressed: () => controller.forgetPassword(),
                  icon: Text(
                    StaticMessages.forget_password,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall!.copyWith(color: StyleRepo.move),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    StaticMessages.Or,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall!.copyWith(color: StyleRepo.black),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.appBuilder.setTokenAndRefreshToken(null, null);
                      controller.appBuilder.setRole(Role.guest);
                      Get.offAllNamed(Pages.home.value);
                    },
                    child: Text(
                      StaticMessages.sign_in_as_guest,
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: StyleRepo.yellowL2,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
