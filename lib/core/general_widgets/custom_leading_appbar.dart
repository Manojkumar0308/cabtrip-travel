import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';
import 'package:customer/core/extensions/style_extension.dart';

class CustomLeadingAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String screenName;
  final bool showActions;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool? centerTitle;
  final Widget? leading;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom; // 👈 Add this

  const CustomLeadingAppbar({
    super.key,
    required this.screenName,
    this.backgroundColor = Colors.white,
    this.iconColor = Colors.white,
    required this.showActions,
    this.centerTitle,
    this.leading,
    this.actions,
    this.bottom, // 👈 Constructor
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: true,
      centerTitle: centerTitle,
      leading: leading ??
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: iconColor,
            ),
          ),
      iconTheme: IconThemeData(
        color: iconColor,
      ),
      elevation: 0,
      title: CustomText(text:
        screenName,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      actions: actions,
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(bottom == null ? 70 : 70 + bottom!.preferredSize.height);
}
