import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:spotify/data/models/current_user.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/data/repo/songs_repo.dart';
import 'package:spotify/general/injection.dart';
import 'package:spotify/logic/cubit/favorite_songs_cubit.dart';
import 'package:spotify/logic/cubit/song_player_cubit.dart';
import 'package:spotify/logic/cubit/songs_cubit.dart';
import 'package:spotify/presentation/screens/change_mode_screen.dart';
import 'package:spotify/presentation/screens/home_screen.dart';
import 'package:spotify/presentation/screens/profile_screen.dart';
import 'package:spotify/presentation/screens/register_screen.dart';
import 'package:spotify/presentation/screens/register_details.dart';
import 'package:spotify/presentation/screens/song_player_screen.dart';
import 'general.dart';
import '../presentation/screens/get_started_screen.dart';

class MyRouter {
  Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.getStarted:
        return MaterialPageRoute(builder: (_) => GetStartedScreen());
      case AppRoutes.changeMode:
        return MaterialPageRoute(builder: (_) => ChangeModeScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case AppRoutes.registerDetails:
        return MaterialPageRoute(
          builder: (_) =>
              RegisterDetailsScreen(isSignin: settings.arguments! as bool),
        );
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<SongsCubit>(
            create: (context) =>
                SongsCubit(repo: getIt<SongsRepo>())..getSongs(),

            child: HomeScreen(),
          ),
        );
      case AppRoutes.songPlayer:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SongPlayerCubit(audioPlayer: AudioPlayer()),
            child: SongPlayerScreen(
              song: args['song'] as Song,
              useHero: args['hero'] as bool,
            ),
          ),
        );
      case AppRoutes.profile:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                FavoriteSongsCubit(songsRepo: getIt<SongsRepo>())
                  ..getFavSongs(),
            child: ProfileScreen(user: settings.arguments as CurrentUser),
          ),
        );
      default:
        return null;
    }
  }
}
