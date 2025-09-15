import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/image.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/features/auth/complete_information/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

class CompleteInformationPage extends StatelessWidget {
  const CompleteInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CompleteInformationPageController());

    return Scaffold(
      backgroundColor: StyleRepo.move,

      body: Form(
        key: controller.formKeyComplete,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                // Container الأبيض للفورم
                Container(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight / 0.75,
                  margin: EdgeInsets.only(top: constraints.maxHeight / 5),
                  padding: EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: StyleRepo.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: ListView(
                    children: [
                      const SizedBox(height: 50), // مساحة للصورة
                      // الاسم
                      TextFormField(
                        controller: controller.name,
                        decoration: InputDecoration(
                          labelText: StaticMessages.User_name,
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(width: 8),
                              Assets.icons.user.svg(),
                              const SizedBox(width: 8),
                              Assets.icons.line.svg(),
                              const SizedBox(width: 8),
                            ],
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty)
                            return StaticMessages.This_field_is_required;
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      // كلمة المرور
                      TextFormField(
                        controller: controller.password,
                        obscureText: true,
                        obscuringCharacter: '*',
                        decoration: InputDecoration(
                          labelText: StaticMessages.Password,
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
                          if (!controller.passwordRegex.hasMatch(value))
                            return StaticMessages.password_must_be_more_secure;

                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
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
                      const SizedBox(height: 20),
                      // الجنس
                      DropdownButtonFormField<String>(
                        borderRadius: BorderRadius.circular(30),
                        dropdownColor: StyleRepo.white,

                        decoration: InputDecoration(
                          hintText: StaticMessages.Male,
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(width: 8),
                              Assets.icons.user.svg(),
                              const SizedBox(width: 8),
                              Assets.icons.line.svg(),
                              const SizedBox(width: 8),
                            ],
                          ),
                        ),
                        style: Theme.of(context).textTheme.labelLarge,
                        hint: Text(StaticMessages.Gender),
                        value:
                            controller.gender.text.isNotEmpty
                                ? controller.gender.text
                                : null,
                        onChanged: (value) => controller.gender.text = value!,
                        items: [
                          DropdownMenuItem(
                            value: StaticMessages.Male,
                            child: Text(
                              StaticMessages.Male,
                              style: Theme.of(context).textTheme.labelLarge!
                                  .copyWith(color: StyleRepo.black),
                            ),
                          ),
                          DropdownMenuItem(
                            value: StaticMessages.Female,
                            child: Text(
                              StaticMessages.Female,
                              style: Theme.of(context).textTheme.labelLarge!
                                  .copyWith(color: StyleRepo.black),
                            ),
                          ),
                        ],

                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return StaticMessages.This_field_is_required;
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: controller.birthDate,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: StaticMessages.select_date,
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(width: 8),
                              Assets.icons.calendar.svg(),
                              SizedBox(width: 8),
                              Assets.icons.line.svg(),
                              SizedBox(width: 8),
                            ],
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return StaticMessages.This_field_is_required;
                          return null;
                        },
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2025),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                            locale: const Locale("ar"),
                          );

                          if (pickedDate != null) {
                            controller.birthDate.text =
                                "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                          }
                        },
                      ),
                      SizedBox(height: 35),

                      Center(
                        child: LoadingButton(
                          onPressed: () => controller.confirm(),
                          text: StaticMessages.Create_Account,
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
                Positioned(
                  top: constraints.maxHeight / 5 - 65,
                  child: Obx(
                    () => Stack(
                      children: [
                        controller.profileImage.isEmpty
                            ? Container(
                              height: 130,
                              width: 130,
                              decoration: BoxDecoration(
                                color: StyleRepo.grayL3,
                                shape: BoxShape.circle,
                                border: Border.all(color: StyleRepo.move),
                              ),
                            )
                            : AppImage(
                              path: controller.profileImage.value,
                              type: ImageType.File,
                              height: 130,
                              width: 130,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(),
                              ),
                            ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: InkWell(
                            onTap: () async {
                              await controller.pickImage();
                            },
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: StyleRepo.move,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Assets.icons.add.svg(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
