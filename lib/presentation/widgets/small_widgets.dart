import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify/general/general.dart';

Widget buildLogoImg({double size = 35}) =>
    SvgPicture.asset(AppVectors.logo, width: size, height: size);

Widget buildPlayIcon({
  required BuildContext context,
  double radius = 12,
  double iconSize = 18,
}) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: Theme.of(context).brightness == Brightness.dark
        ? const Color(0xff2C2C2C)
        : const Color(0xffE6E6E6),
    child: Icon(
      Icons.play_arrow,
      size: iconSize,
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xff959595)
          : const Color(0xff555555),
    ),
  );
}
