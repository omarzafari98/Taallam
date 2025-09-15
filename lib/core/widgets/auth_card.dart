import 'package:flutter/material.dart';

import 'package:taallam/core/style/repo.dart';
import 'package:taallam/gen/assets.gen.dart';

class AuthCard extends StatelessWidget {
  final Widget card;

  const AuthCard({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: StyleRepo.move,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        toolbarHeight: MediaQuery.of(context).size.height * 0.2,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Assets.icons.logoAuth.svg(),
      ),
      body: Container(
        clipBehavior: Clip.hardEdge,
        height: MediaQuery.of(context).size.height * 0.8,
        padding: EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: StyleRepo.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: card,
      ),
    );
  }
}
