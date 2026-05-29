import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final SharedPreferences _prefs;

  AuthService(this._prefs);

  bool get isLoggedIn {
    return FirebaseAuth.instance.currentUser != null;
  }

  String get userId {
    return FirebaseAuth.instance.currentUser?.uid ?? '';
  }

  String get userEmail {
    return FirebaseAuth.instance.currentUser?.email ?? '';
  }

  Future<void> login(String email, String password) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> register(String email, String password) async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }

  Future<bool> refreshAuth() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;
    await user.reload();
    return FirebaseAuth.instance.currentUser != null;
  }
}
