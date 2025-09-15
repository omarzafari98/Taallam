import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/features/Home/Widgets/study_card.dart';
import 'package:taallam/features/Home/controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomePageController());
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: StyleRepo.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),
            Text(
              StaticMessages.main_categories,
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(color: StyleRepo.black),
            ),
            const SizedBox(height: 10),

            GridView.builder(
              shrinkWrap: true, // GridView يأخذ مساحة المحتوى فقط
              physics:
                  const NeverScrollableScrollPhysics(), // منع التمرير الداخلي
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: 50,
              itemBuilder: (context, index) => const StudyCard(),
            ),
          ],
        ),
      ),
    );
  }
}
