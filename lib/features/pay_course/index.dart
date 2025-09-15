import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/features/pay_course/controller.dart';

class PayCoursePage extends StatelessWidget {
  // @override
  // Widget build(BuildContext context) {
  //   // تسجيل Controller
  //   final c = Get.put(PayCoursePageController());

  //   return Scaffold(
  //     appBar: AppBar(title: Text("🎥 فيديو مشفر")),
  //     body: Center(
  //       child: Obx(() {
  //         if (c.isLoading.value) {
  //           return CircularProgressIndicator();
  //         }

  //         if (c.videoController != null &&
  //             c.videoController!.value.isInitialized) {
  //           return AspectRatio(
  //             aspectRatio: c.videoController!.value.aspectRatio,
  //             child: VideoPlayer(c.videoController!),
  //           );
  //         }

  //         return Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             ElevatedButton(
  //               onPressed: () async {
  //                 await c.encryptAssetAndSave(
  //                   "assets/videos/ss.mp4",
  //                   "my_video",
  //                 );
  //               },
  //               child: Text("🔒 تشفير وحفظ"),
  //             ),
  //             ElevatedButton(
  //               onPressed: () async {
  //                 await c.decryptAndPlay("my_video");
  //               },
  //               child: Text("▶️ تشغيل الفيديو"),
  //             ),
  //           ],
  //         );
  //       }),
  //     ),
  // floatingActionButton: Obx(() {
  //   if (c.videoController == null ||
  //       !c.videoController!.value.isInitialized) {
  //     return SizedBox.shrink();
  //   }
  //   return FloatingActionButton(
  //     onPressed: () => c.togglePlay(),
  //     child: Icon(c.isPlaying.value ? Icons.pause : Icons.play_arrow),
  //   );
  // }),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StyleRepo.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100), // ارتفاع الشريط
        child: AppBar(),
      ),

      body: Container(
        decoration: BoxDecoration(
          color: StyleRepo.white,

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: ListView(
          children: [
            SizedBox(height: 95),
            Stack(
              children: [
                Positioned(
                  //top: 0,
                  // left: 0,
                  // right: 0,
                  child: Container(
                    height: 800,

                    width: 360,

                    decoration: BoxDecoration(
                      color: StyleRepo.black,

                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Expanded(
            //   child: ListView.separated(
            //     padding: const EdgeInsets.symmetric(horizontal: 10),
            //     itemCount: 50,
            //     separatorBuilder:
            //         (context, index) => const SizedBox(height: 20),
            //     itemBuilder: (context, index) => DoctorsCard(),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
