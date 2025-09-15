import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/widgets/image.dart';
import 'package:taallam/core/widgets/loading_button.dart';
import 'package:taallam/features/intro/controller.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntroPageController());

    return Scaffold(
      body: Column(
        children: [
          // PageView
          Expanded(
            child: PageView.builder(
              physics: const NeverScrollableScrollPhysics(),
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              itemCount: controller.pages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppImage(
                        path: controller.images[index]!,
                        type: ImageType.Asset,
                      ),
                      const SizedBox(height: 30),
                      Text(
                        controller.pages[index]["title"]!,
                        style: Theme.of(context).textTheme.displayLarge!
                            .copyWith(color: StyleRepo.black),

                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        controller.pages[index]["subtitle"]!,
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: StyleRepo.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Dots
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color:
                        controller.currentPage.value == index
                            ? StyleRepo.yellowL3
                            : StyleRepo.move,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Obx(
            () => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LoadingButton(
                    onPressed: () => controller.nextPage(),
                    text: "التالي",
                  ),
                  if (controller.currentPage.value != 2)
                    TextButton(
                      onPressed: controller.skip,
                      child: Text(
                        "التخطي",
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: StyleRepo.yellowL2,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
