part of 'favorite_songs_cubit.dart';

@immutable
sealed class FavoriteSongsState {}

final class FavoriteSongsLoadingState extends FavoriteSongsState {}

final class FavoriteSongsLoadedState extends FavoriteSongsState {
  final List<Song> songs;

  FavoriteSongsLoadedState({required this.songs});
}

final class FavoriteSongsFailedState extends FavoriteSongsState {
  final String msg;

  FavoriteSongsFailedState({required this.msg});
}
