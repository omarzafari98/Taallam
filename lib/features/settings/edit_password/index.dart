import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/auth_card.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/features/settings/edit_password/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

class EditPasswordPage extends StatelessWidget {
  const EditPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditPasswordPageController());
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: StyleRepo.move,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        toolbarHeight: MediaQuery.of(context).size.height * 0.2,
        automaticallyImplyLeading: false,
        flexibleSpace: Stack(
          children: [
            Center(child: Assets.icons.logoAuth.svg()),
            Positioned(
              top: 44,
              right: 10,
              child: IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.arrow_back_ios_new_outlined,
                  color: StyleRepo.white,
                ),
              ),
            ),
          ],
        ),
      ),

      body: Container(
        clipBehavior: Clip.hardEdge,
        height: MediaQuery.of(context).size.height * 0.8,
        padding: EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: StyleRepo.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Form(
          key: controller.formKeyResetPass,
          child: ListView(
            children: [
              SizedBox(height: 60),
              Text(
                StaticMessages.editPass,
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 17),
              Text(
                StaticMessages.enter_new_password,
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: 60),
              TextFormField(
                controller: controller.oldpassword,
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
                  labelText: StaticMessages.Old_password,
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return StaticMessages.This_field_is_required;
                  }
                  return null;
                },
              ),
              SizedBox(height: 35),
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
                  if (!controller.passwordRegex.hasMatch(value)) {
                    return StaticMessages.password_must_be_more_secure;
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
      ),
    );
  }
}
