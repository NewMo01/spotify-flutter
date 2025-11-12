import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/general/injection.dart';

abstract class SongsService {
  SongsService({required FirebaseFirestore firestore}) : _firestore = firestore;
  final FirebaseFirestore _firestore;

  Future<QuerySnapshot<Map<String, dynamic>>> fetchSongs(int? limit);
  Future<List<DocumentSnapshot<Map<String, dynamic>>>> fetchFavoriteSongs();
  Future<bool> checkFavorite(String songId);
  Future<bool> addOrRemoveFavorite({required String songId});
}

final class SongsServiceImpl extends SongsService {
  SongsServiceImpl({required super.firestore});

  @override
  Future<QuerySnapshot<Map<String, dynamic>>> fetchSongs(int? limit) {
    if (limit == null) {
      return _firestore
          .collection('songs')
          .orderBy('releaseDate', descending: true)
          .get();
    } else {
      return _firestore
          .collection('songs')
          .limit(limit)
          .orderBy('releaseDate', descending: true)
          .get();
    }
  }

  @override
  Future<bool> addOrRemoveFavorite({required String songId}) async {
    if (await checkFavorite(songId)) {
      await _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('favorites')
          .get()
          .then((snap) => snap.docs.first.reference.delete());

      return false;
    } else {
      await _firestore
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('favorites')
          .add({'songId': songId, 'timeAdded': Timestamp.now()});
      return true;
    }
  }

  @override
  Future<bool> checkFavorite(String songId) async {
    final favoritesSnap = await _firestore
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('favorites')
        .where('songId',isEqualTo: songId)
        .get();
    if (favoritesSnap.docs.isNotEmpty) {
      return true;
    }
    return false;
  }

  @override
  Future<List<DocumentSnapshot<Map<String, dynamic>>>> fetchFavoriteSongs() async {
    final List<DocumentSnapshot<Map<String, dynamic>>> favDocSnaps = [];
    final favSnap = await _firestore
        .collection('users')
        .doc(getIt<FirebaseAuth>().currentUser!.uid)
        .collection('favorites')
        .get();
    for (final item in favSnap.docs) {
      final docSnap = await _firestore
          .collection('songs')
          .doc(item.data()['songId'])
          .get();

      favDocSnaps.add(docSnap);
    }
    return favDocSnaps;
  }
}
