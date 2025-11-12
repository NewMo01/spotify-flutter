import 'package:flutter/material.dart';
import 'package:logger/web.dart';

double screenWidth = 0.0; //411.43
double screenHeight = 0.0; // 914.29
final log = Logger();

class AppRoutes {
  static const getStarted = 'started';
  static const changeMode = 'started/change_mode';
  static const register = 'started/change_mode/register';
  static const registerDetails = 'started/change_mode/register/details';
  static const home = '/';
  static const songPlayer = '/songplayer';
  static const profile = '/profile';
}

sealed class AppErrors implements Exception {
  final String msg;

  AppErrors({required this.msg});
}

class AuthError extends AppErrors {
  AuthError({required super.msg});
}

class SongsError extends AppErrors {
  SongsError({required super.msg});
}

class AppFontFamily {
  static const String figtree = 'Figtree';
}

const Map<String, String> songsAudios = {
  'Billie Eilish':
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/songs%2FBillie%20Eilish%20%2C%20Khalid%20-%20lovely.mp3?alt=media',
  "Calvin Harris":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/songs%2FCalvin%20Harris%20%2C%20Dua%20Lipa%20%20-%20One%20Kiss.mp3?alt=media',
  "Drake":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/songs%2FDrake%20-%20In%20My%20Feelings.mp3?alt=media',
  "Ed Sheeran":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/songs%2FEd%20Sheeran%20-%20Shape%20Of%20You.mp3?alt=media',
  "Enrique Iglesias":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/songs%2FEnrique%20Iglesias%20-%20Tonight.mp3?alt=media',
  "Rihanna":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/songs%2FRihanna%20-%20Diamonds.mp3?alt=media',
};

const Map<String, String> songsImgs = {
  'Billie Eilish':
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/covers%2FBillie%20Eilish%20%2C%20Khalid%20-%20lovely.jpg?alt=media',
  "Calvin Harris":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/covers%2FCalvin%20Harris%20%2C%20Dua%20Lipa%20%20-%20One%20Kiss.jpg?alt=media',
  "Drake":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/covers%2FDrake%20-%20In%20My%20Feelings.jpg?alt=media',
  "Ed Sheeran":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/covers%2FEd%20Sheeran%20-%20Shape%20Of%20You.jpg?alt=media',
  "Enrique Iglesias":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/covers%2FEnrique%20Iglesias%20-%20Tonight.jpg?alt=media',
  "Rihanna":
      'https://firebasestorage.googleapis.com/v0/b/spotify0101.appspot.com/o/covers%2FRihanna%20-%20Diamonds.jpg?alt=media',
};

class AppColors {
  static const green = Color(0xff42C83C);
  static const bgWhite = Color(0xffF2F2F2);
  static const bgBlack = Color(0xff1C1B1B);
  static const textThinGrey = Color(0xffBEBEBE);
  static const textWhite = Color(0xffDADADA);
  static const textGrey = Color(0xff797979);
  static const textHint = Color(0xff383838);
  static const textClickableBlue = Color(0xff288CE9);
  static const textClickableGreen = Color(0xff38B432);
  static const grey = Color(0xffB4B4B4);
}

class AppThemes {
  static final light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.bgWhite,
    primaryColor: AppColors.green,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.green,
        foregroundColor: Color(0xffF6F6F6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        textStyle: TextStyle(
          fontFamily: AppFontFamily.figtree,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    fontFamily: AppFontFamily.figtree,
    inputDecorationTheme: InputDecorationTheme(
      hoverColor: AppColors.textThinGrey,
      hintStyle: TextStyle(
        color: AppColors.textHint,
        fontFamily: AppFontFamily.figtree,
        fontSize: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.25)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Colors.red.withValues(alpha: 0.25)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.25)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.0),
        borderSide: BorderSide(color: Colors.red),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.0),
        borderSide: BorderSide(color: Colors.black),
      ),
    ),
  );
  static final dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bgBlack,
    primaryColor: AppColors.green,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.green,
        foregroundColor: Color(0xffF6F6F6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        textStyle: TextStyle(fontFamily: AppFontFamily.figtree, fontSize: 20),
      ),
    ),
    fontFamily: AppFontFamily.figtree,
    inputDecorationTheme: InputDecorationTheme(
      hoverColor: AppColors.textThinGrey,
      hintStyle: TextStyle(
        color: AppColors.textWhite,
        fontFamily: AppFontFamily.figtree,
        fontSize: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.25)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Colors.red.withValues(alpha: 0.25)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.0),
        borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.25)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(35.0),
        borderSide: BorderSide(color: Colors.red),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(35.0),
        borderSide: BorderSide(color: Colors.grey),
      ),
    ),
  );
}

class AppVectors {
  static const String _basePath = 'assets/vectors/';
  static const String _format = '.svg';
  static const appleIcon = '${_basePath}apple$_format';
  static const googleIcon = '${_basePath}google_icon$_format';
  static const logo = '${_basePath}logo$_format';
  static const topPattern = '${_basePath}top_pattern$_format';
  static const bottomPattern = '${_basePath}bottom_pattern$_format';
}

class AppImages {
  static const String _basePath = 'assets/imgs/';
  static const modeScreenBG = '${_basePath}mode_screen_bg.png';
  static const startedScreenBG = '${_basePath}started.png';
  static const registerImg = '${_basePath}register_img.png';
  static const homeCardImg = '${_basePath}home_card_img.png';
  static const homeCard = '${_basePath}home_card.png';
}
