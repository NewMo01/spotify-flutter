import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/data/repo/songs_repo.dart';

part 'favorite_songs_state.dart';

class FavoriteSongsCubit extends Cubit<FavoriteSongsState> {
  FavoriteSongsCubit({required SongsRepo songsRepo})
    : _songsRepo = songsRepo,
      super(FavoriteSongsLoadingState());

  final SongsRepo _songsRepo;

  getFavSongs() async {
    await _songsRepo.fetchFavoriteSongs().then(
      (res) => res.fold(
        (left) => emit(FavoriteSongsFailedState(msg: left.msg)),
        (right) => emit(FavoriteSongsLoadedState(songs: right)),
      ),
    );
  }
}
