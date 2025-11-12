import 'package:bloc/bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/data/models/current_user.dart';
import 'package:spotify/data/repo/auth_repo.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthCubitState> with HydratedMixin {
  AuthCubit({required AuthRepo repo})
    : _authRepo = repo,
      super(AuthCubitInitState()) {
    hydrate();
  }

  final AuthRepo _authRepo;

  void signup(String name, String email, String pass) async {
    emit(AuthCubitCheckingState());
    final res = await _authRepo.signup(name,email, pass);
    res.fold(
      (error) => emit(AuthCubitFailedState(msg: error.msg)),
      (id) => emit(
        AuthCubitUserSignedState(
          user: CurrentUser(name: name, email: email, pass: pass, id: id),
        ),
      ),
    );
  }

  void signin(String email, String pass) async {
    emit(AuthCubitCheckingState());
    final res = await _authRepo.signin(email, pass);
    res.fold(
      (error) => emit(AuthCubitFailedState(msg: error.msg)),
      (user) => emit(
        AuthCubitUserSignedState(
          user: CurrentUser(name: user.displayName!, email: email, pass: pass, id: user.uid),
        ),
      ),
    );
  }

  void signout() async {
    emit(AuthCubitCheckingState());
    await _authRepo.signout();
  }

  @override
  AuthCubitState? fromJson(Map<String, dynamic> json) {
    return AuthCubitUserSignedState(user: CurrentUser.fromJson(json));
  }

  @override
  Map<String, dynamic>? toJson(AuthCubitState state) {
    if (state is AuthCubitUserSignedState) {
      return state.user.toJson();
    }
    return null;
  }
}
