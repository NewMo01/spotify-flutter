import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/presentation/widgets/appbar.dart';
import 'package:spotify/presentation/widgets/button.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            const MyAppBar(),
            Align(
              alignment: Alignment.topRight,
              child: SvgPicture.asset(AppVectors.topPattern),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: SvgPicture.asset(AppVectors.bottomPattern),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Image.asset(AppImages.registerImg),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.073),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  buildLogoImg(size: screenWidth * 0.17),
                  const SizedBox(height: 55),
                  MyText(
                    txt: 'Enjoy Listening To Music',
                    weight: FontWeight.bold,
                    size: screenWidth * 0.063,
                    align: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const MyText(
                    txt:
                        'Spotify is a proprietary Swedish audio streaming and media services provider ',
                    color: AppColors.textGrey,
                    size: 17,
                    weight: FontWeight.w500,
                    align: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  _buildRowButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRowButton(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          flex: 1,
          child: MyButton(
            vertical: 22,
            child: const MyText(txt: 'Register'),
            pressed: () {
              Navigator.pushNamed(context, AppRoutes.registerDetails,arguments: false);
            },
          ),
        ),
        Expanded(
          flex: 1,
          child: TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.registerDetails,arguments: true);
            },
            child: MyText(txt: 'Sign in', size: 20, weight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
