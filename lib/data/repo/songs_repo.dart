import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/data/sources/firebase/songs_service.dart';
import 'package:spotify/general/general.dart';

abstract class SongsRepo {
  SongsRepo({required songsService}) : _service = songsService;
  final SongsService _service;

  Future<Either<AppErrors, List<Song>>> fetchSongs(int? limit);
  Future<Either<AppErrors, List<Song>>> fetchFavoriteSongs();
  Future<Either<AppErrors, bool>> checkFavorite(String songId);
  Future<Either<AppErrors, bool>> addOrRemoveFavorite(String songId);
}

class SongRepoImpl extends SongsRepo {
  SongRepoImpl({required super.songsService});

  @override
  Future<Either<AppErrors, List<Song>>> fetchSongs(int? limit) async {
    final List<Song> songs = [];
    try {
      final query = await _service.fetchSongs(limit);
      for (final docSnap in query.docs) {
        final song = Song.fromJson(docSnap.data());
        song.songId = docSnap.reference.id;
        song.isFavorite = await _service.checkFavorite(song.songId!);
        songs.add(song);
      }
      return Right(songs);
    } catch (e) {
      return Left(SongsError(msg: e.toString()));
    }
  }

  @override
  Future<Either<AppErrors, bool>> addOrRemoveFavorite(String songId) async {
    try {
      return right(await _service.addOrRemoveFavorite(songId: songId));
    } catch (e) {
      return left(SongsError(msg: e.toString()));
    }
  }

  @override
  Future<Either<AppErrors, bool>> checkFavorite(String songId) async {
    try {
      return right(await _service.checkFavorite(songId));
    } catch (e) {
      return left(SongsError(msg: e.toString()));
    }
  }

  @override
  Future<Either<AppErrors, List<Song>>> fetchFavoriteSongs() async {
    final List<Song> songs = [];
    try {
      final docSnaps = await _service.fetchFavoriteSongs();

      for (final doc in docSnaps) {
        final song = Song.fromJson(doc.data()!);
        song.songId = doc.reference.id;
        song.isFavorite = true;
        songs.add(song);
      }
      return right(songs);
    } catch (e) {
      return left(SongsError(msg: e.toString()));
    }
  }
}
