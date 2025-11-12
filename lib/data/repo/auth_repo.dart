import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/sources/firebase/auth_service.dart';
import 'package:spotify/general/general.dart';

abstract class AuthRepo {
  AuthRepo({required AuthService service}) : _authService = service;
  final AuthService _authService;

  Future<Either<AppErrors, String>> signup(
    String name,
    String email,
    String pass,
  );
  Future<Either<AppErrors, User>> signin(String email, String pass);
  Future signout();
}

class AuthrepoImpl extends AuthRepo {
  AuthrepoImpl({required super.service});

  @override
  Future<Either<AppErrors, User>> signin(String email, String pass) async {
    try {
      final res = await _authService.signin(email, pass);
      return Right(res.user!);
    } on FirebaseAuthException catch (e) {
      log.d(e.code);
      switch (e.code) {
        case 'user-not-found':
          return Left(AuthError(msg: 'No account exists with that email.'));
        case 'wrong-password':
          return Left(AuthError(msg: 'The password is incorrect.'));
        case 'invalid-email':
          return Left(AuthError(msg: 'The email format is invalid.'));
        case 'network-request-failed':
          return Left(
            AuthError(msg: 'Network error—check your internet connection.'),
          );
        case 'invalid-credential':
        return Left(
            AuthError(msg: 'authentication credential you are using is either malformed or expired'),
          );
        default:
          return Left(
            AuthError(msg: 'Something wrong, please try again later'),
          );
      }
    }
  }

  @override
  Future signout() {
    return _authService.signout();
  }

  @override
  Future<Either<AppErrors, String>> signup(
    String name,
    String email,
    String pass,
  ) async {
    try {
      final res = await _authService.signup(email, pass);
      await res.user!.updateDisplayName(name);
      return Right(res.user!.uid);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return Left(
            AuthError(msg: 'The email address is already registered'),
          );
        case 'invalid-email':
          return Left(AuthError(msg: 'The email format is incorrect'));
        case 'weak-password':
          return Left(
            AuthError(
              msg: 'The password is too weak (must be less than 6 characters).',
            ),
          );
        case 'network-request-failed':
          return Left(
            AuthError(msg: 'Network error—check your internet connection.'),
          );
        default:
          return Left(
            AuthError(msg: 'Something wrong, please try again later'),
          );
      }
    }
  }
}
