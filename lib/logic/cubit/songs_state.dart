part of 'songs_cubit.dart';

@immutable
sealed class SongsState {}



final class SongsCubitLoadingState extends SongsState {}

final class SongsCubitFailureState extends SongsState {
  final AppErrors error;

  SongsCubitFailureState({required  this.error});
}

final class SongsCubitLoadedState extends SongsState {
  final List<Song> songs;

  SongsCubitLoadedState({required this.songs});
}
