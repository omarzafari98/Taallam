import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/route_manager.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/features/courses/Widgets/courses_card.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StyleRepo.move,
      appBar: AppBar(
        backgroundColor: StyleRepo.move,
        automaticallyImplyLeading: false,
        leading: Center(
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: StyleRepo.white,
              size: 25,
            ),
          ),
        ),

        toolbarHeight: MediaQuery.of(context).size.height * 0.1,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: StyleRepo.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Text(
                StaticMessages.courses,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(color: StyleRepo.black),
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 0,
                  childAspectRatio: 0.8,
                ),
                itemCount: 50,
                itemBuilder: (context, index) => const CourseCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
