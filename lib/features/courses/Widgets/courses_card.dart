import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:taallam/core/demo/media.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/widgets/image.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(Pages.doctors.value),
      child: Column(
        children: [
          SizedBox(
            height: 180,
            width: 180,
            child: AppImage(
              path: DemoMedia.getRandomImage,
              type: ImageType.CachedNetwork,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Flutter',
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(color: StyleRepo.move),
          ),
        ],
      ),
    );
  }
}
