import 'package:flutter/material.dart';
import 'package:spotify/general/general.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({
    super.key,
    this.title,
    this.hidebackBtn = false,
    this.refresh = false,
    this.actions,
    this.bgColor,
  });
  final Widget? title;
  final Color? bgColor;
  final bool hidebackBtn;
  final List<Widget>? actions;
  final bool refresh;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: bgColor ?? Colors.transparent,
      centerTitle: true,
      title: title,

      actions: actions,
      leading: hidebackBtn
          ? null
          : InkWell(
              onTap: () {
                refresh
                    ? Navigator.pushNamedAndRemoveUntil(
                        context,
                        AppRoutes.home,
                        (_) => false,
                      )
                    : Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios_new_sharp, size: 18),
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
