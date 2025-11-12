import 'package:flutter/material.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/presentation/widgets/button.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppImages.startedScreenBG,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: screenHeight * 0.0415,
                horizontal: screenWidth * 0.073,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  buildLogoImg(),
                  Spacer(),
                  const MyText(
                    txt: 'Enjoy Listening To Music',
                    size: 25.0,
                    weight: FontWeight.bold,
                    color: AppColors.textWhite,
                  ),
                  const SizedBox(height: 20),
                  const MyText(
                    txt:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sagittis enim purus sed phasellus. Cursus ornare id scelerisque aliquam.',
                    size: 18.0,
                    align: TextAlign.center,
                    weight: FontWeight.normal,
                    color: AppColors.textGrey,
                  ),
                  const SizedBox(height: 38),
                  MyButton(
                    pressed: () {
                      Navigator.pushNamed(context, AppRoutes.changeMode);
                    },
                    vertical: 30,
                    child: MyText(txt: 'Get Started'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
