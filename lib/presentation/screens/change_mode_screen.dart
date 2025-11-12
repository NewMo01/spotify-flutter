import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/logic/cubit/mode_cubit.dart';
import 'package:spotify/presentation/widgets/button.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';

class ChangeModeScreen extends StatelessWidget {
  const ChangeModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppImages.modeScreenBG,
              filterQuality: FilterQuality.high,
              fit: BoxFit.fill,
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
                    txt: 'Choose Mode',
                    align: TextAlign.center,
                    color: AppColors.textWhite,
                    size: 22,
                    weight: FontWeight.bold,
                  ),
                  const SizedBox(height: 30.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildModeButton(
                        icon: Icons.nightlight_outlined,
                        txt: 'Dark Mode',
                        pressed: () {
                          context.read<ModeCubit>().changeMode(ThemeMode.dark);
                        },
                      ),
                      _buildModeButton(
                        icon: Icons.light_mode_outlined,
                        txt: 'Light Mode',
                        pressed: () {
                          context.read<ModeCubit>().changeMode(ThemeMode.light);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.077),
                  MyButton(
                    vertical: 30,
                    child: MyText(txt: 'Continue'),
                    pressed: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeButton({
    void Function()? pressed,
    required IconData icon,
    required String txt,
  }) {
    return Column(
      children: [
        IconButton(
          onPressed: pressed,
          padding: const EdgeInsets.all(18),
          icon: Icon(icon, color: AppColors.textWhite, size: 36),
          splashColor: AppColors.bgWhite,
          style: IconButton.styleFrom(
            backgroundColor: Color(0xff313A3D).withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 17),
        MyText(
          txt: txt,
          size: 17,
          weight: FontWeight.w500,
          color: AppColors.textWhite,
        ),
      ],
    );
  }
}
