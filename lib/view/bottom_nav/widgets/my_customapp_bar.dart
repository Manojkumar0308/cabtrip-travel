import 'package:customer/core/extensions/style_extension.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';



class MyCustomAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  String screenName = '';
  Color? backgroundColor = Colors.white;
  List<Widget>? actions;
  bool centerTitle;
  MyCustomAppbar(
      {super.key,
        required this.screenName,
        this.backgroundColor,
        this.actions,
        required this.centerTitle
       });
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: true,
      centerTitle: centerTitle?? true,
      title: Text(
        screenName,
        style: context.titleStyle.copyWith(
          fontSize: 18,
        ),
      ),
      actions: actions

    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
