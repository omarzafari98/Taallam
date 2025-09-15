import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/config/role.dart';
import 'package:taallam/core/services/rest_api/constants/end_points.dart';
import 'package:taallam/core/services/state_management/widgets/obs_widget.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/core/widgets/image.dart';
import 'package:taallam/features/Home/index.dart';
import 'package:taallam/features/main/controller.dart';
import 'package:taallam/gen/assets.gen.dart';

import 'widgets/nav_bar.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainPageController());
    return Scaffold(
      backgroundColor: StyleRepo.move,
      bottomNavigationBar: NavBar(),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * .2,
        flexibleSpace: Container(
          padding: const EdgeInsets.only(left: 16.0, right: 16, top: 60),
          color: StyleRepo.move,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Assets.icons.notification.svg(height: 35, width: 40),
                  Assets.icons.logoAuth.svg(height: 45, width: 65),
                  IconButton(
                    onPressed: () => controller.appBuilder.logout(),

                    icon: Assets.icons.stories.svg(height: 32, width: 32),
                  ),
                ],
              ),

              const SizedBox(height: 10),
              if (controller.appBuilder.role != Role.guest)
                ObsVariableBuilder(
                  obs: controller.Profile,
                  builder: (context, profile) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        AppImage(
                          height: 70,
                          width: 70,
                          path: EndPoints.baseUrl + profile.avatarUrl!,
                          type: ImageType.CachedNetwork,
                          decoration: BoxDecoration(shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StaticMessages.welcome,

                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(color: StyleRepo.white),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              profile.name,
                              style: Theme.of(context).textTheme.titleSmall!
                                  .copyWith(color: StyleRepo.yellowL2),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
      body: Obx(
        () => switch (controller.selectedIndex.value) {
          0 => HomePage(),
          1 => HomePage(),
          2 => HomePage(),
          _ => ColoredBox(color: StyleRepo.move),
        },
      ),
    );
  }
}
