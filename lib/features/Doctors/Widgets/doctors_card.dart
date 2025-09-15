import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:taallam/core/demo/media.dart';
import 'package:taallam/core/routes/routes.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/widgets/image.dart';

class DoctorsCard extends StatelessWidget {
  const DoctorsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(Pages.PayCourse.value),
      child: Container(
        height: 180,
        width: 360,
        margin: EdgeInsets.only(top: 30),
        padding: EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(color: StyleRepo.move, spreadRadius: 0, blurRadius: 10),
          ],
        ),
        child: Row(
          children: [
            AppImage(
              path: DemoMedia.getRandomImage,
              type: ImageType.CachedNetwork,
              width: 180,
              height: 200, // مهم لتحديد ارتفاع
              fit: BoxFit.cover,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  SizedBox(height: 30),
                  Text(
                    'Dr. Ahmed Ali',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'وصف الدكتور بستة عشر كلمة ليتسع على ثلاث أسط',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: List.generate(5, (index) {
                      return Icon(
                        Icons.star,
                        color: index < 3 ? StyleRepo.move : StyleRepo.grayL2,
                        size: 20,
                      );
                    }),
                  ),
                  SizedBox(height: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
