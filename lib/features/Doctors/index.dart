import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';
import 'package:taallam/features/Doctors/Widgets/doctors_card.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});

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
        width: double.infinity,

        decoration: BoxDecoration(
          color: StyleRepo.white,

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0, top: 10),
              child: Text(
                StaticMessages.doctors,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: 50,
                separatorBuilder:
                    (context, index) => const SizedBox(height: 20),
                itemBuilder: (context, index) => DoctorsCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
