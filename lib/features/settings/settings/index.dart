import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/svg_icon.dart';
import 'package:taallam/features/settings/settings/controller.dart';
import 'package:taallam/features/settings/settings/widgets/list_tile.dart';
import 'package:taallam/gen/assets.gen.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsPageController());
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: StyleRepo.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: ListView(
        children: [
          ListTileSetting(
            icon: Assets.icons.profile.svg(),
            title: StaticMessages.profile,
            onPressed: () => Get.toNamed(Pages.editProfile.value),
          ),
          ListTileSetting(
            icon: Assets.icons.editPass.svg(),
            title: StaticMessages.editPass,
            onPressed: () => Get.toNamed(Pages.editPassword.value),
          ),
          ListTileSetting(
            icon: Assets.icons.policyPrivacy.svg(),
            title: StaticMessages.policyPrivacy,
            onPressed: () {},
          ),
          ListTileSetting(
            icon: Assets.icons.opinion.svg(),
            title: StaticMessages.opinion,
            onPressed: () {},
          ),
          ListTileSetting(
            icon: Assets.icons.callus.svg(),
            title: StaticMessages.callus,
            onPressed: () {},
          ),
          ListTileSetting(
            icon: Assets.icons.whous.svg(),
            title: StaticMessages.whous,
            onPressed: () {},
          ),
          ListTileSetting(
            icon: Assets.icons.logout.svg(),
            title: StaticMessages.logout,
            onPressed: () => controller.appBuilder.logout(),
          ),
        ],
      ),
    );
  }
}
