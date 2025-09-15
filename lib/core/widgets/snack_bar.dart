import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';

void showSnackbar(String title, String message) {
  final context = Get.context!;
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.all(16),
    backgroundColor: StyleRepo.white,
    borderRadius: 12,
    titleText: Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium!.copyWith(color: StyleRepo.black),
    ),
    messageText: Text(
      message,
      style: Theme.of(
        context,
      ).textTheme.labelLarge!.copyWith(color: StyleRepo.black),
    ),
  );
}
