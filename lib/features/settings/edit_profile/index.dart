import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:taallam/core/services/rest_api/rest_api.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/image.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/features/settings/edit_profile/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfilePageController());

    return Scaffold(
      backgroundColor: StyleRepo.move,
      appBar: AppBar(
        backgroundColor: StyleRepo.move,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: StyleRepo.white),
        ),
      ),
      body: Form(
        key: controller.formKeyProfile,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                // Container الأبيض للفورم
                Container(
                  clipBehavior: Clip.hardEdge,
                  width: constraints.maxWidth,
                  height: constraints.maxHeight / 0.7,
                  margin: EdgeInsets.only(top: constraints.maxHeight / 3.5),
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: StyleRepo.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: ListView(
                    children: [
                      const SizedBox(height: 150),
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
                      const SizedBox(height: 50),
                      Directionality(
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

                          controller: controller.number,
                          keyboardType: TextInputType.phone,
                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.left,

                          decoration: InputDecoration(
                            labelText: StaticMessages.phone,
                            border: const OutlineInputBorder(),
                            prefixIcon: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Assets.icons.phone.svg(),
                                  const SizedBox(width: 8),
                                  Assets.icons.line.svg(),
                                ],
                              ),
                            ),
                            suffixIcon: Obx(() {
                              return InkWell(
                                onTap: () => controller.pickCountry(context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Assets.icons.line.svg(),
                                      const Icon(Icons.keyboard_arrow_down),
                                      const SizedBox(width: 5),
                                      if (controller.selectedCountry.value !=
                                          null) ...[
                                        Text(
                                          '${controller.selectedCountry.value!.phoneCode}+',
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          controller
                                              .selectedCountry
                                              .value!
                                              .flagEmoji,
                                        ),
                                        const SizedBox(width: 4),
                                      ] else
                                        const Text(
                                          StaticMessages.select_country,
                                        ),
                                      const SizedBox(width: 5),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                      SizedBox(height: 125),
                      Center(
                        child: LoadingButton(
                          onPressed: () => controller.confirm(),
                          text: StaticMessages.Save,
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
                Positioned(
                  top: constraints.maxHeight / 3.5 - 102,
                  child: Stack(
                    children: [
                      Obx(() {
                        return AppImage(
                          path:
                              controller.profileImage.value.isNotEmpty
                                  ? controller.profileImage.value
                                  : controller.oldImage.value.isNotEmpty
                                  ? (EndPoints.baseUrl +
                                      controller.oldImage.value)
                                  : "",
                          type:
                              controller.profileImage.value.isNotEmpty
                                  ? ImageType.File
                                  : ImageType.CachedNetwork,
                          height: 205,
                          width: 205,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: StyleRepo.move, width: 1),
                          ),
                        );
                      }),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: () async {
                            await controller.pickImage();
                          },
                          child: Container(
                            height: 56,
                            width: 56,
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
              ],
            );
          },
        ),
      ),
    );
  }
}
