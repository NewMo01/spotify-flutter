import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:spotify/data/repo/auth_repo.dart';
import 'package:spotify/data/repo/songs_repo.dart';
import 'package:spotify/data/sources/firebase/auth_service.dart';
import 'package:spotify/data/sources/firebase/songs_service.dart';

final GetIt getIt = GetIt.instance;

setup() {
  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<AuthService>(
    AuthServiceImpl(auth: getIt<FirebaseAuth>()),
  );
  getIt.registerSingleton<AuthRepo>(
    AuthrepoImpl(service: getIt<AuthService>()),
  );

  getIt.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  getIt.registerSingleton<SongsService>(
    SongsServiceImpl(firestore: getIt<FirebaseFirestore>()),
  );
  getIt.registerSingleton<SongsRepo>(
    SongRepoImpl(songsService: getIt<SongsService>()),
  );

}
