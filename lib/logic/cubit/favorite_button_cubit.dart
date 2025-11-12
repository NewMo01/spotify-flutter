import 'package:bloc/bloc.dart';
import 'package:spotify/data/repo/songs_repo.dart';

abstract class FavoriteBtnState {}

final class FavoriteCheckingState extends FavoriteBtnState {}

final class FavoriteCheckedState extends FavoriteBtnState {
  final bool isFav;

  FavoriteCheckedState({required this.isFav});
}

final class FavoriteCheckFailedState extends FavoriteBtnState {
  final String msg;

  FavoriteCheckFailedState({required this.msg});
}

class FavoriteBtnCubit extends Cubit<FavoriteBtnState> {
  FavoriteBtnCubit({required SongsRepo repo})
    : _songsRepo = repo,
      super(FavoriteCheckingState());

  final SongsRepo _songsRepo;

  updateFavorite(String songId) async {
    await _songsRepo
        .addOrRemoveFavorite(songId)
        .then(
          (res) => res.fold(
            (l) => emit(FavoriteCheckFailedState(msg: l.msg)),
            (r) => emit(FavoriteCheckedState(isFav: r)),
          ),
        );
  }
}
