import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthService {
  AuthService({required FirebaseAuth auth}) : _auth = auth;
  final FirebaseAuth _auth;

  Future<UserCredential> signup(String email, String pass);
  Future<UserCredential> signin(String email, String pass);
  Future signout();
}

class AuthServiceImpl extends AuthService {
  AuthServiceImpl({required super.auth});

  @override
  Future<void> signout() {
    return _auth.signOut();
  }

  @override
  Future<UserCredential> signin(String email, String pass) {
    return _auth.signInWithEmailAndPassword(
      email: email,
      password: pass,
    );
  }

  @override
  Future<UserCredential> signup(String email, String pass) {
    return _auth.createUserWithEmailAndPassword(
      email: email,
      password: pass,
    );
  }
}
