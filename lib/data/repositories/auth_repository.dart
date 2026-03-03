import 'package:firebase_auth/firebase_auth.dart';
import 'package:yuno/data/sources/firebase/auth_firebase_service.dart';

class AuthRepository {
  final AuthFirebaseService _service = AuthFirebaseService();

  Future<User?> login(String email, String password) {
    return _service.login(email: email, password: password);
  }
}
