import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/gen/assets.gen.dart';

import '../controller.dart';

class NavBar extends StatelessWidget {
  final controller = Get.put(MainPageController());

  List<Widget> items(Color color, double height, double width) {
    return [
      Assets.icons.home.svg(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        height: height,
        width: width,
      ),
      Assets.icons.video.svg(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        height: height,
        width: width,
      ),
      Assets.icons.download.svg(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        height: height,
        width: width,
      ),
      Assets.icons.setting.svg(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        height: height,
        width: width,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: StyleRepo.move,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Obx(
        () => Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(4, (index) {
            final bool selected = index == controller.selectedIndex.value;

            return GestureDetector(
              onTap: () => controller.changeIndex(index),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: selected ? 1 : 0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.decelerate,
                builder: (context, value, child) {
                  double scale = 1 + (0.2 * value);
                  double translateY = -37 * value;
                  return Transform(
                    transform:
                        Matrix4.identity()
                          ..translate(0.0, translateY)
                          ..scale(scale),
                    child:
                        selected
                            ? Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Assets.icons.navbar.svg(
                                  width: 60,
                                  height: 50,
                                  colorFilter: ColorFilter.mode(
                                    StyleRepo.move,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                Container(
                                  width: 70,
                                  height: 70,
                                  padding: const EdgeInsets.all(2),
                                  margin: const EdgeInsets.only(top: 15),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: StyleRepo.yellowL3,
                                      width: 2,
                                    ),
                                  ),
                                  child: Center(
                                    child:
                                        items(
                                          StyleRepo.yellowL3,
                                          40,
                                          40,
                                        )[index],
                                  ),
                                ),
                              ],
                            )
                            : Container(
                              width:
                                  (MediaQuery.of(context).size.width / 4) - 10,
                              height: 80,
                              color: StyleRepo.transparent,
                              child: Center(
                                child: items(StyleRepo.white, 25, 25)[index],
                              ),
                            ),
                  );
                },
              ),
            );
          }),
        ),
      ),
    );
  }
}
