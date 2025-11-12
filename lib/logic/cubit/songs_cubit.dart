import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/data/repo/songs_repo.dart';
import 'package:spotify/general/general.dart';

part 'songs_state.dart';

class SongsCubit extends Cubit<SongsState> {
  SongsCubit({required SongsRepo repo})
    : _songsRepo = repo,
      super(SongsCubitLoadingState());

  final SongsRepo _songsRepo;

  Future<void> getSongs({int? limit}) async {
    final res = await _songsRepo.fetchSongs(limit);

    res.fold(
      (e) => emit(SongsCubitFailureState(error: e)),
      (songs) => emit(SongsCubitLoadedState(songs: songs)),
    );
  }
}
