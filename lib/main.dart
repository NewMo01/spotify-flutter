import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:spotify/data/repo/auth_repo.dart';
import 'package:spotify/firebase_options.dart';
import 'package:spotify/general/injection.dart';
import 'package:spotify/logic/cubit/auth_cubit.dart';
import 'package:spotify/logic/cubit/mode_cubit.dart';
import 'general/general.dart';
import 'general/router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory(
            (await getApplicationDocumentsDirectory()).path,
          ),
  );

  setup();

  runApp(MyApp(router: MyRouter()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});

  final MyRouter router;

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    log.d('Width : $screenWidth , Height: $screenHeight');

    return MultiBlocProvider(
      providers: [
        BlocProvider<ModeCubit>(create: (context) => ModeCubit()),
        BlocProvider(create: (context) => AuthCubit(repo: getIt<AuthRepo>())),
      ],
      child: BlocBuilder<ModeCubit, ThemeMode>(
        builder: (context, state) {
          return MaterialApp(
            themeMode: state,
            debugShowCheckedModeBanner: false,
            initialRoute: getIt<FirebaseAuth>().currentUser == null
                ? AppRoutes.getStarted
                : AppRoutes.home,
            onGenerateRoute: router.generateRoute,
            theme: AppThemes.light,
            darkTheme: AppThemes.dark,
          );
        },
      ),
    );
  }
}
