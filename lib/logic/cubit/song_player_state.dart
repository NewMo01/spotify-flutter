part of 'song_player_cubit.dart';

@immutable
sealed class SongPlayerState {}

final class SongPlayerLoadingState extends SongPlayerState {}

final class SongPlayerLoadedState extends SongPlayerState {
  
}

