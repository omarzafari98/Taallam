import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:taallam/core/style/repo.dart';
import 'package:taallam/core/utils/static_messages.dart';

class ListTileSetting extends StatelessWidget {
  final Widget icon;
  final String title;
  final VoidCallback onPressed;
  const ListTileSetting({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(),
      child: Column(
        children: [
          ListTile(
            leading: icon,
            title: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color:
                    title == StaticMessages.logout
                        ? StyleRepo.yellowL2
                        : StyleRepo.black,
              ),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              color: StyleRepo.move,
            ),
          ),
          Divider(thickness: 1, color: StyleRepo.graywhite),
        ],
      ),
    );
  }
}
