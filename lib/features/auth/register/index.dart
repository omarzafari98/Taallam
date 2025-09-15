import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/style/repo.dart' show StyleRepo;
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/auth_card.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/gen/assets.gen.dart';

import 'controller.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterPageController());
    return AuthCard(
      card: Form(
        key: controller.formKeyReg,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60),
            Text(
              StaticMessages.Create_Account,
              textAlign: TextAlign.left,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 45),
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
                              Text(controller.selectedCountry.value!.flagEmoji),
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

            Flexible(fit: FlexFit.loose, child: SizedBox(height: 180)),
            LoadingButton(
              onPressed: () => controller.confirm(),
              text: StaticMessages.Confirm,
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
