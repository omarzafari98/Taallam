import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taallam/core/style/repo.dart';

class LoadingButton extends StatelessWidget {
  final Future<void> Function() onPressed;
  final String text;
  Color? color;

  LoadingButton({required this.onPressed, required this.text, this.color});

  final RxBool _isLoading = false.obs;

  Future<void> _handlePress() async {
    _isLoading.value = true;
    try {
      await Future.delayed(Duration(milliseconds: 300));
      await onPressed();
    } finally {
      _isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ElevatedButton(
        onPressed: _isLoading.value ? null : _handlePress,
        child:
            _isLoading.value
                ? const SizedBox(
                  width: 30,
                  height: 30,
                  child: CupertinoActivityIndicator(
                    radius: 15,
                    color: StyleRepo.move,
                  ),
                )
                : Text(
                  text,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: color ?? StyleRepo.white,
                  ),
                ),
      );
    });
  }
}
