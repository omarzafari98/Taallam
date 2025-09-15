import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/auth_card.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/features/auth/reset_password/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ResetPasswordPageController());
    return AuthCard(
      card: Form(
        key: controller.formKeyReset,
        child: ListView(
          children: [
            SizedBox(height: 60),
            Text(
              StaticMessages.reset_password,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 17),
            Text(
              StaticMessages.enter_new_password,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            SizedBox(height: 45),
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
            const SizedBox(height: 35),
            TextFormField(
              obscureText: true,
              obscuringCharacter: '*',
              decoration: InputDecoration(
                labelText: StaticMessages.Confirm_Password,
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 8),
                    Assets.icons.password.svg(),
                    const SizedBox(width: 8),
                    Assets.icons.line.svg(),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
              validator: (value) {
                if (value!.isEmpty)
                  return StaticMessages.This_field_is_required;
                if (value != controller.password.text)
                  return StaticMessages.Password_does_not_match;
                return null;
              },
            ),
            SizedBox(height: 34),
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
